import SwiftUI
import WidgetKit

@main
struct LinguaDrillApp: App {
    @StateObject private var deckStore = DeckStore()
    @AppStorage("appLanguage") private var appLanguage: String = "system"

    init() {
        // First launch after the update to shuffled rotation: start one.
        if !WidgetSettings.hasRotation {
            WidgetSettings.startNewRotation()
            WidgetCenter.shared.reloadAllTimelines()
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(deckStore)
                .environment(\.locale, resolvedLocale)
        }
    }

    private var resolvedLocale: Locale {
        guard appLanguage != "system" else { return .autoupdatingCurrent }
        return Locale(identifier: appLanguage)
    }
}
