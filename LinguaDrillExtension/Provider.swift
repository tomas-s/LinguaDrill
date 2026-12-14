import WidgetKit
import Foundation

struct FlashEntry: TimelineEntry {
    let date: Date
    let phrase: String
    let translation: String
    let isEmpty: Bool

    static func empty(at date: Date) -> FlashEntry {
        FlashEntry(date: date, phrase: "", translation: "", isEmpty: true)
    }
}

struct FlashProvider: TimelineProvider {
    /// Upper bound on entries per timeline; the widget reloads after the last one.
    private let maxEntries = 48

    func placeholder(in context: Context) -> FlashEntry {
        FlashEntry(date: .now, phrase: "hands-on", translation: "praktický", isEmpty: false)
    }

    func getSnapshot(in context: Context, completion: @escaping (FlashEntry) -> Void) {
        let cards = activeCards()
        let schedule = rotationSchedule(cardCount: cards.count)
        let now = Date.now
        guard let index = schedule.cardIndex(at: now, surface: surface(for: context), synced: WidgetSettings.syncLockAndHome) else {
            completion(.empty(at: now))
            return
        }
        completion(entry(for: cards[index], at: now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FlashEntry>) -> Void) {
        let cards = activeCards()
        guard !cards.isEmpty else {
            completion(Timeline(entries: [.empty(at: .now)], policy: .never))
            return
        }

        let schedule = rotationSchedule(cardCount: cards.count)
        let now = Date.now
        let firstSlot = schedule.slot(at: now)
        let count = min(cards.count, maxEntries)
        let indices = schedule.cardIndices(
            fromSlot: firstSlot,
            count: count,
            surface: surface(for: context),
            synced: WidgetSettings.syncLockAndHome
        )

        // The first entry starts now; the rest start at their slot boundaries.
        let entries = indices.enumerated().map { offset, index in
            let date = offset == 0 ? now : schedule.startDate(ofSlot: firstSlot + offset)
            return entry(for: cards[index], at: date)
        }
        let reload = schedule.startDate(ofSlot: firstSlot + count)
        completion(Timeline(entries: entries, policy: .after(reload)))
    }

    private func surface(for context: Context) -> WidgetSurface {
        context.family == .accessoryRectangular ? .lock : .home
    }

    private func rotationSchedule(cardCount: Int) -> RotationSchedule {
        RotationSchedule(
            cardCount: cardCount,
            seed: WidgetSettings.rotationSeed,
            start: WidgetSettings.rotationStart,
            interval: WidgetSettings.interval.timeInterval
        )
    }

    private func entry(for card: Card, at date: Date) -> FlashEntry {
        FlashEntry(date: date, phrase: card.phrase, translation: card.translation, isEmpty: false)
    }

    private func activeCards() -> [Card] {
        guard let deckId = WidgetSettings.selectedDeckId else { return [] }
        return DeckStore().decks.first { $0.id == deckId }?.cards ?? []
    }
}
