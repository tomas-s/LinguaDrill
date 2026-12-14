import WidgetKit
import SwiftUI

@main
struct LinguaDrillBundle: WidgetBundle {
    var body: some Widget {
        LinguaDrill()
        LinguaDrillLock()
        if #available(iOS 18.0, *) {
            AddCardControl()
        }
    }
}

/// Home screen widget. Keeps the original kind so widgets placed before
/// styles existed survive the update and get the default style.
struct LinguaDrill: Widget {
    let kind = "LinguaDrill"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: StyleConfigurationIntent.self, provider: HomeProvider()) { entry in
            LinguaDrillEntryView(entry: entry)
        }
        .configurationDisplayName("Flash Card")
        .description("Shows the current card from your deck.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

/// Lock screen widget, without a style option.
struct LinguaDrillLock: Widget {
    let kind = "LinguaDrillLock"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: LockProvider()) { entry in
            LinguaDrillEntryView(entry: entry)
        }
        .configurationDisplayName("Flash Card")
        .description("Shows the current card from your deck.")
        .supportedFamilies([.accessoryRectangular])
    }
}
