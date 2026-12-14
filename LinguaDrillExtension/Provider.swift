import WidgetKit
import Foundation

struct FlashEntry: TimelineEntry {
    let date: Date
    let phrase: String
    let translation: String
    let isEmpty: Bool
    var style: WidgetStyle = .classic

    static func empty(at date: Date, style: WidgetStyle = .classic) -> FlashEntry {
        FlashEntry(date: date, phrase: "", translation: "", isEmpty: true, style: style)
    }

    static func placeholder(style: WidgetStyle = .classic) -> FlashEntry {
        FlashEntry(date: .now, phrase: "hands-on", translation: "praktický", isEmpty: false, style: style)
    }
}

/// Card computation shared by the home and lock screen providers.
struct CardTimeline {
    /// Upper bound on entries per timeline; the widget reloads after the last one.
    private let maxEntries = 48

    let surface: WidgetSurface
    var style: WidgetStyle = .classic

    func snapshot() -> FlashEntry {
        let cards = activeCards()
        let schedule = rotationSchedule(cardCount: cards.count)
        let now = Date.now
        guard let index = schedule.cardIndex(at: now, surface: surface, synced: WidgetSettings.syncLockAndHome) else {
            return .empty(at: now, style: style)
        }
        return entry(for: cards[index], at: now)
    }

    func timeline() -> Timeline<FlashEntry> {
        let cards = activeCards()
        guard !cards.isEmpty else {
            return Timeline(entries: [.empty(at: .now, style: style)], policy: .never)
        }

        let schedule = rotationSchedule(cardCount: cards.count)
        let now = Date.now
        let firstSlot = schedule.slot(at: now)
        let count = min(cards.count, maxEntries)
        let indices = schedule.cardIndices(
            fromSlot: firstSlot,
            count: count,
            surface: surface,
            synced: WidgetSettings.syncLockAndHome
        )

        // The first entry starts now; the rest start at their slot boundaries.
        let entries = indices.enumerated().map { offset, index in
            let date = offset == 0 ? now : schedule.startDate(ofSlot: firstSlot + offset)
            return entry(for: cards[index], at: date)
        }
        let reload = schedule.startDate(ofSlot: firstSlot + count)
        return Timeline(entries: entries, policy: .after(reload))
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
        FlashEntry(date: date, phrase: card.phrase, translation: card.translation, isEmpty: false, style: style)
    }

    private func activeCards() -> [Card] {
        guard let deckId = WidgetSettings.selectedDeckId else { return [] }
        return DeckStore().decks.first { $0.id == deckId }?.cards ?? []
    }
}

/// Home screen provider; the style comes from the widget's configuration.
struct HomeProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> FlashEntry {
        .placeholder()
    }

    func snapshot(for configuration: StyleConfigurationIntent, in context: Context) async -> FlashEntry {
        CardTimeline(surface: .home, style: configuration.style).snapshot()
    }

    func timeline(for configuration: StyleConfigurationIntent, in context: Context) async -> Timeline<FlashEntry> {
        CardTimeline(surface: .home, style: configuration.style).timeline()
    }
}

/// Lock screen provider; no configuration.
struct LockProvider: TimelineProvider {
    func placeholder(in context: Context) -> FlashEntry {
        .placeholder()
    }

    func getSnapshot(in context: Context, completion: @escaping (FlashEntry) -> Void) {
        completion(CardTimeline(surface: .lock).snapshot())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FlashEntry>) -> Void) {
        completion(CardTimeline(surface: .lock).timeline())
    }
}
