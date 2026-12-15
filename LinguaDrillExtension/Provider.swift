import WidgetKit
import Foundation

struct FlashEntry: TimelineEntry {
    let date: Date
    /// Shown large on top: the phrase, or the translation when the phrase is the hidden part.
    let question: String
    /// Shown below the question once revealed.
    let answer: String
    let isEmpty: Bool
    /// The answer is veiled by a blurred capsule until the user taps the widget.
    var isHidden: Bool = false
    /// Passed to `RevealCardIntent` when the user taps a hidden card.
    var revealKey: String = ""
    /// The sample to show below the answer, or nil to show none.
    /// Only the home screen widgets show it; the lock screen ignores it.
    var sample: String?
    var style: WidgetStyle = .classic

    static func empty(at date: Date, style: WidgetStyle = .classic) -> FlashEntry {
        FlashEntry(date: date, question: "", answer: "", isEmpty: true, style: style)
    }

    static func placeholder(style: WidgetStyle = .classic) -> FlashEntry {
        FlashEntry(date: .now, question: "hands-on", answer: "praktický", isEmpty: false, style: style)
    }
}

/// Card computation shared by the home and lock screen providers.
struct CardTimeline {
    /// Upper bound on entries per timeline; the widget reloads after the last one.
    private let maxEntries = 48

    let surface: WidgetSurface
    var style: WidgetStyle = .classic
    /// Quiz modes apply to the home screen only; the lock screen always shows all.
    var mode: WidgetMode = .showAll

    func snapshot() -> FlashEntry {
        let cards = activeCards()
        let schedule = rotationSchedule(cardCount: cards.count)
        let now = Date.now
        guard let index = schedule.cardIndex(at: now, surface: surface, synced: WidgetSettings.syncLockAndHome) else {
            return .empty(at: now, style: style)
        }
        return entry(for: cards[index], slot: schedule.slot(at: now), schedule: schedule, at: now)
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
            let slot = firstSlot + offset
            let date = offset == 0 ? now : schedule.startDate(ofSlot: slot)
            return entry(for: cards[index], slot: slot, schedule: schedule, at: date)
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

    private func entry(for card: Card, slot: Int, schedule: RotationSchedule, at date: Date) -> FlashEntry {
        let hidesPhrase: Bool
        switch mode {
        case .showAll, .hideTranslation: hidesPhrase = false
        case .hidePhrase: hidesPhrase = true
        case .random: hidesPhrase = schedule.hidesPhrase(atSlot: slot)
        }
        let key = WidgetSettings.revealKey(forSlot: slot)
        let isHidden = mode != .showAll && key != WidgetSettings.revealedKey
        return FlashEntry(
            date: date,
            question: hidesPhrase ? card.translation : card.phrase,
            answer: hidesPhrase ? card.phrase : card.translation,
            isEmpty: false,
            isHidden: isHidden,
            revealKey: key,
            // The sample would give the hidden answer away, so it waits for the reveal.
            sample: isHidden ? nil : card.sample,
            style: style
        )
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
        CardTimeline(surface: .home, style: configuration.style, mode: configuration.mode).snapshot()
    }

    func timeline(for configuration: StyleConfigurationIntent, in context: Context) async -> Timeline<FlashEntry> {
        CardTimeline(surface: .home, style: configuration.style, mode: configuration.mode).timeline()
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
