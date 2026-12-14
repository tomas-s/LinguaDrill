import Foundation

enum CardInterval: String, CaseIterable, Codable {
    case oneHour   = "1h"
    case twoHours  = "2h"
    case fourHours = "4h"
    case eightHours = "8h"
    case oneDay    = "24h"
    case twoDays   = "2d"

    var displayName: String {
        switch self {
        case .oneHour:    return String(localized: "1 hour")
        case .twoHours:   return String(localized: "2 hours")
        case .fourHours:  return String(localized: "4 hours")
        case .eightHours: return String(localized: "8 hours")
        case .oneDay:     return String(localized: "24 hours")
        case .twoDays:    return String(localized: "2 days")
        }
    }

    var timeInterval: TimeInterval {
        switch self {
        case .oneHour:    return 3_600
        case .twoHours:   return 7_200
        case .fourHours:  return 14_400
        case .eightHours: return 28_800
        case .oneDay:     return 86_400
        case .twoDays:    return 172_800
        }
    }
}

enum WidgetSettings {
    static let appGroupIdentifier = "group.com.slizik.linguadrill"

    private static var defaults: UserDefaults {
        UserDefaults(suiteName: appGroupIdentifier) ?? .standard
    }

    static var selectedDeckId: UUID? {
        get {
            guard let str = defaults.string(forKey: "selectedDeckId") else { return nil }
            return UUID(uuidString: str)
        }
        set { defaults.set(newValue?.uuidString, forKey: "selectedDeckId") }
    }

    /// Seed of the current shuffled rotation. Stored as a string because
    /// UserDefaults has no UInt64. 0 until the app starts a rotation.
    static var rotationSeed: UInt64 {
        get { defaults.string(forKey: "rotationSeed").flatMap(UInt64.init) ?? 0 }
        set { defaults.set(String(newValue), forKey: "rotationSeed") }
    }

    /// When the current rotation began. Falls back to the reference date.
    static var rotationStart: Date {
        get { defaults.object(forKey: "rotationStart") as? Date ?? Date(timeIntervalSinceReferenceDate: 0) }
        set { defaults.set(newValue, forKey: "rotationStart") }
    }

    static var hasRotation: Bool {
        defaults.string(forKey: "rotationSeed") != nil
    }

    /// Starts a new shuffled cycle from now. Call when the active deck, its
    /// cards or the interval change, then reload the widgets.
    static func startNewRotation() {
        rotationSeed = UInt64.random(in: .min ... .max)
        rotationStart = .now
    }

    /// The card whose hidden answer the user revealed on a quiz widget, as
    /// built by `revealKey(forSlot:)`. Nil until the first reveal.
    static var revealedKey: String? {
        get { defaults.string(forKey: "revealedKey") }
        set { defaults.set(newValue, forKey: "revealedKey") }
    }

    /// Identifies one slot of the current rotation. Slots restart from 0 in
    /// every new rotation, so the key includes the rotation's seed and start:
    /// a reveal from an older rotation never matches a card of a newer one.
    static func revealKey(forSlot slot: Int) -> String {
        "\(rotationSeed):\(rotationStart.timeIntervalSinceReferenceDate):\(slot)"
    }

    /// Whether lock screen and home screen widgets show the same card.
    static var syncLockAndHome: Bool {
        get { defaults.object(forKey: "syncLockAndHome") as? Bool ?? true }
        set { defaults.set(newValue, forKey: "syncLockAndHome") }
    }

    static var interval: CardInterval {
        get {
            let raw = defaults.string(forKey: "interval") ?? CardInterval.oneHour.rawValue
            return CardInterval(rawValue: raw) ?? .oneHour
        }
        set { defaults.set(newValue.rawValue, forKey: "interval") }
    }

    static var pendingAddCard: Bool {
        get { defaults.bool(forKey: "pendingAddCard") }
        set { defaults.set(newValue, forKey: "pendingAddCard") }
    }
}
