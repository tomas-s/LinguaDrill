import AppIntents
import Foundation
import WidgetKit

/// Reveals the hidden answer on quiz widgets. Runs in the widget extension
/// without opening the app.
struct RevealCardIntent: AppIntent {
    static var title: LocalizedStringResource = "Reveal Answer"
    static var isDiscoverable = false

    /// The reveal key of the card the user saw, taken from the rendered entry
    /// rather than from the current time: a tap on a stale entry just after
    /// the card changed reveals the card that was on screen.
    @Parameter(title: "Card")
    var key: String

    init() {}

    init(key: String) {
        self.key = key
    }

    func perform() async throws -> some IntentResult {
        WidgetSettings.revealedKey = key
        // WidgetKit reloads the tapped widget on its own; the reveal also
        // applies to every other home screen widget showing the same card.
        WidgetCenter.shared.reloadTimelines(ofKind: "LinguaDrill")
        return .result()
    }
}
