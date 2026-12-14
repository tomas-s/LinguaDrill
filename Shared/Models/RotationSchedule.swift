import Foundation

/// Where a widget is placed. Lock and home can show different cards when
/// they are not kept in sync.
enum WidgetSurface {
    case home
    case lock
}

/// A small seedable random generator, so every widget computes the same
/// shuffle from the same seed. The system generator cannot be seeded.
struct SplitMix64: RandomNumberGenerator {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

/// Which card a widget shows at a given time.
///
/// Cards rotate in cycles: each cycle shows every card once in a shuffled
/// order, then the deck is shuffled again. The card is a pure function of
/// time, so a widget reload never restarts the rotation. Lock screen, when
/// not synced, runs half a cycle ahead of home inside the same order, so the
/// two never show the same card at once.
struct RotationSchedule {
    let cardCount: Int
    let seed: UInt64
    let start: Date
    let interval: TimeInterval

    private static let maxShuffleAttempts = 16

    /// The slot (0, 1, 2, ...) running at `date`. Times before `start` count as slot 0.
    func slot(at date: Date) -> Int {
        guard interval > 0 else { return 0 }
        let elapsed = date.timeIntervalSince(start)
        guard elapsed > 0 else { return 0 }
        return Int(floor(elapsed / interval))
    }

    /// When `slot` begins.
    func startDate(ofSlot slot: Int) -> Date {
        start.addingTimeInterval(Double(slot) * interval)
    }

    /// The card index shown at `date`, or nil for an empty deck.
    func cardIndex(at date: Date, surface: WidgetSurface, synced: Bool) -> Int? {
        cardIndices(fromSlot: slot(at: date), count: 1, surface: surface, synced: synced).first
    }

    /// Whether a "Random" quiz widget hides the phrase (rather than the
    /// translation) in `slot`. Fixed per slot, so reloads never flip it, and
    /// independent of the card order thanks to its own salt.
    func hidesPhrase(atSlot slot: Int) -> Bool {
        var generator = SplitMix64(
            seed: seed
                ^ (UInt64(max(0, slot)) &* 0x9E37_79B9_7F4A_7C15)
                ^ 0x5DEE_CE66_D1CE_4E5B
        )
        return generator.next() & 1 == 1
    }

    /// Card indices for `count` consecutive slots starting at `fromSlot`.
    func cardIndices(fromSlot: Int, count: Int, surface: WidgetSurface, synced: Bool) -> [Int] {
        let n = cardCount
        guard n > 0, count > 0 else { return [] }
        let firstSlot = max(0, fromSlot)
        let lastCycle = (firstSlot + count - 1) / n
        let orders = cycleOrders(through: lastCycle, from: firstSlot / n)
        let offset = (surface == .lock && !synced) ? n / 2 : 0

        return (firstSlot..<(firstSlot + count)).map { slot in
            let order = orders[slot / n - firstSlot / n]
            return order[(slot % n + offset) % n]
        }
    }

    /// Shuffled orders for cycles `from...through`. Each cycle depends on the
    /// one before it, so orders are always built forward from cycle 0.
    private func cycleOrders(through lastCycle: Int, from firstCycle: Int) -> [[Int]] {
        var result: [[Int]] = []
        var previous: [Int]? = nil
        for cycle in 0...lastCycle {
            let order = makeOrder(cycle: cycle, previous: previous)
            if cycle >= firstCycle { result.append(order) }
            previous = order
        }
        return result
    }

    private func makeOrder(cycle: Int, previous: [Int]?) -> [Int] {
        let n = cardCount
        guard let previous, n >= 2 else {
            return shuffled(cycle: cycle, attempt: 0)
        }
        for attempt in 0..<Self.maxShuffleAttempts {
            let candidate = shuffled(cycle: cycle, attempt: attempt)
            if fitsAfter(previous, candidate) { return candidate }
        }
        // Two cards can only alternate. For three or more, shifting the
        // previous order by one meets both boundary rules.
        if n == 2 { return previous }
        return (0..<n).map { previous[($0 + 1) % n] }
    }

    /// No card repeats across the cycle boundary, neither on home (position 0)
    /// nor on an unsynced lock screen (position n/2).
    private func fitsAfter(_ previous: [Int], _ next: [Int]) -> Bool {
        let n = cardCount
        let half = n / 2
        return next[0] != previous[n - 1]
            && next[half] != previous[(half + n - 1) % n]
    }

    private func shuffled(cycle: Int, attempt: Int) -> [Int] {
        var generator = SplitMix64(
            seed: seed
                ^ (UInt64(cycle) &* 0x9E37_79B9_7F4A_7C15)
                ^ (UInt64(attempt) &* 0xD1B5_4A32_D192_ED03)
        )
        var order = Array(0..<cardCount)
        var i = cardCount - 1
        while i > 0 {
            let j = Int(generator.next() % UInt64(i + 1))
            order.swapAt(i, j)
            i -= 1
        }
        return order
    }
}
