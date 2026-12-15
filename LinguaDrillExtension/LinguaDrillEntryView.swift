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

    private var hasSample: Bool { entry.sample != nil }

    /// With a sample both sizes tighten up to fit three blocks; the small
    /// widget also gives the question one line less.
    private var questionSize: CGFloat {
        isSmall ? (hasSample ? 22 : 26) : (hasSample ? 28 : 34)
    }
    private var questionLines: Int { isSmall ? (hasSample ? 2 : 3) : 2 }
    private var spacing: CGFloat { isSmall ? (hasSample ? 6 : 10) : (hasSample ? 8 : 14) }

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
                VStack(spacing: spacing) {
                    Text(entry.question)
                        .font(.custom("AvenirNext-HeavyItalic", size: questionSize))
                        .textCase(.uppercase)
                        .lineLimit(questionLines)
                        .minimumScaleFactor(0.4)
                    // The veiled answer never sees the answer, so its size and
                    // content give away nothing about the hidden text.
                    if entry.isHidden {
                        VeiledAnswer(isSmall: isSmall, color: textColor)
                            .transition(.opacity)
                    } else {
                        Text(entry.answer)
                            .font(.custom("AvenirNext-Italic", size: isSmall ? 15 : 19))
                            .lineLimit(2)
                            .minimumScaleFactor(0.6)
                            .transition(.opacity)
                    }
                    if let sample = entry.sample {
                        Text(sample)
                            .font(.custom("AvenirNext-Italic", size: isSmall ? 11 : 14))
                            .lineLimit(isSmall ? 3 : 2)
                            .minimumScaleFactor(0.6)
                            .contentTransition(.opacity)
                    }
                }
                .foregroundStyle(textColor)
            }
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

/// Stands in for a hidden answer: a capsule of fixed size holding a blurred
/// decoy text. It takes no answer, so nothing about the answer can leak.
private struct VeiledAnswer: View {
    let isSmall: Bool
    let color: Color

    @Environment(\.widgetRenderingMode) private var renderingMode

    /// Never shown readable; it only gives the blur the texture of words.
    private static let decoy = "hidden word"

    private var size: CGSize { isSmall ? CGSize(width: 92, height: 24) : CGSize(width: 124, height: 30) }

    var body: some View {
        Group {
            if renderingMode == .fullColor {
                ZStack {
                    Capsule().fill(color.opacity(0.10))
                    Text(verbatim: Self.decoy)
                        .font(.custom("AvenirNext-Italic", size: isSmall ? 15 : 19))
                        .foregroundStyle(color.opacity(0.85))
                        .lineLimit(1)
                        .fixedSize()
                        .blur(radius: 3.5)
                }
            } else {
                // Tinted and clear home screens draw in one color, where the
                // blur would smear into a blot; an empty capsule reads better.
                Capsule().fill(color.opacity(0.25))
            }
        }
        .frame(width: size.width, height: size.height)
        .clipShape(Capsule())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Hidden answer"))
    }
}
