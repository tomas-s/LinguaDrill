import AppIntents
import SwiftUI
import WidgetKit

/// Color variants of the home screen widget. Each style only changes the
/// background and text color; fonts and layout stay the same.
enum WidgetStyle: String, AppEnum {
    case classic
    case ivoryInk
    case forestSand
    case terracotta
    case navyGold
    case blushBurgundy
    case sageCharcoal
    case mochaMousse
    case kleinBlue
    case lavenderPlum

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Style"

    static var caseDisplayRepresentations: [WidgetStyle: DisplayRepresentation] = [
        .classic: "Classic",
        .ivoryInk: "Ivory & Ink",
        .forestSand: "Forest & Sand",
        .terracotta: "Terracotta",
        .navyGold: "Navy & Gold",
        .blushBurgundy: "Blush & Burgundy",
        .sageCharcoal: "Sage & Charcoal",
        .mochaMousse: "Mocha Mousse",
        .kleinBlue: "Klein Blue",
        .lavenderPlum: "Lavender & Plum",
    ]

    /// (background, text) as 0xRRGGBB. Every pair has WCAG contrast ≥ 4.5:1.
    private var palette: (background: UInt32, text: UInt32) {
        switch self {
        case .classic: (0x000000, 0xC2C2C2)
        case .ivoryInk: (0xF4EFE6, 0x1F2A44)
        case .forestSand: (0x1E3D33, 0xE8DCC4)
        case .terracotta: (0xA3472D, 0xFBF1E3)
        case .navyGold: (0x14213D, 0xFCA311)
        case .blushBurgundy: (0xF4D9D4, 0x6D1A36)
        case .sageCharcoal: (0xB9C7B0, 0x2B2F2E)
        case .mochaMousse: (0x7A5544, 0xFFF7EC)
        case .kleinBlue: (0x1F3FBF, 0xF5F0E1)
        case .lavenderPlum: (0xE3DAF2, 0x3E1F5B)
        }
    }

    var background: Color { Color(hex: palette.background) }
    var text: Color { Color(hex: palette.text) }
}

/// What a home screen widget hides until the user taps it.
enum WidgetMode: String, AppEnum {
    case showAll
    case hideTranslation
    case hidePhrase
    case random

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Mode"

    static var caseDisplayRepresentations: [WidgetMode: DisplayRepresentation] = [
        .showAll: "Show all",
        .hideTranslation: "Hide translation",
        .hidePhrase: "Hide phrase",
        .random: "Random",
    ]
}

/// Home screen widget configuration. The type name stays the same so that
/// widgets placed earlier keep their style and get the default mode.
struct StyleConfigurationIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Style"

    @Parameter(title: "Style", default: .classic)
    var style: WidgetStyle

    @Parameter(title: "Mode", default: .showAll)
    var mode: WidgetMode
}

private extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
