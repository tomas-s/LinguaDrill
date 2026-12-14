import SwiftUI
import WidgetKit

struct LinguaDrillEntryView: View {
    let entry: FlashEntry

    @Environment(\.widgetFamily) private var family

    var body: some View {
        switch family {
        case .systemSmall, .systemMedium:
            HomeScreenView(entry: entry, isSmall: family == .systemSmall)
                .containerBackground(entry.style.background, for: .widget)
        default:
            LockScreenView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}

private struct LockScreenView: View {
    let entry: FlashEntry

    var body: some View {
        if entry.isEmpty {
            Text("Select a deck in the app")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        } else {
            VStack(alignment: .leading, spacing: 3) {
                Text(entry.question)
                    .font(.title)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Text(entry.answer)
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

private struct HomeScreenView: View {
    let entry: FlashEntry
    let isSmall: Bool

    private var textColor: Color { entry.style.text }

    var body: some View {
        if entry.isHidden && !entry.isEmpty {
            // The whole widget reveals the answer. Once revealed the entry has
            // no button, so a tap opens the app as before.
            Button(intent: RevealCardIntent(key: entry.revealKey)) {
                content
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        } else {
            content
        }
    }

    private var content: some View {
        Group {
            if entry.isEmpty {
                Text("Select a deck in the app")
                    .font(.custom("AvenirNext-Italic", size: 15))
                    .foregroundStyle(textColor)
            } else {
                VStack(spacing: isSmall ? 10 : 14) {
                    Text(entry.question)
                        .font(.custom("AvenirNext-HeavyItalic", size: isSmall ? 26 : 34))
                        .textCase(.uppercase)
                        .lineLimit(isSmall ? 3 : 2)
                        .minimumScaleFactor(0.4)
                    // "?" uses the answer's font and color and has no shape of
                    // its own, so it gives away nothing about the hidden text.
                    Text(entry.isHidden ? "?" : entry.answer)
                        .font(.custom("AvenirNext-Italic", size: isSmall ? 15 : 19))
                        .lineLimit(2)
                        .minimumScaleFactor(0.6)
                        .contentTransition(.opacity)
                }
                .foregroundStyle(textColor)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
