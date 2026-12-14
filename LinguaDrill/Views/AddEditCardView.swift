import SwiftUI
import WidgetKit

struct AddEditCardView: View {
    @EnvironmentObject var store: DeckStore
    @Environment(\.dismiss) var dismiss

    let deckId: UUID

    @State private var phrase = ""
    @State private var translation = ""
    @State private var sample = ""
    @FocusState private var phraseFocused: Bool

    private let phraseLimit = 40
    private let translationLimit = 80
    private let sampleLimit = 100

    private var deck: Deck? {
        store.decks.first { $0.id == deckId }
    }

    private var duplicateDecks: [Deck] {
        store.decksContaining(phrase: phrase)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(alignment: .center) {
                        TextField("Phrase", text: $phrase)
                            .textInputAutocapitalization(.never)
                            .focused($phraseFocused)
                            .onChange(of: phrase) { newValue in
                                let normalized = newValue.lowercasingFirstLetter()
                                let capped = normalized.count > phraseLimit
                                    ? String(normalized.prefix(phraseLimit))
                                    : normalized
                                if capped != phrase { phrase = capped }
                            }
                        Spacer()
                        Text("\(phrase.count)/\(phraseLimit)")
                            .font(.caption)
                            .foregroundStyle(phrase.count >= phraseLimit ? .red : .secondary)
                            .monospacedDigit()
                    }
                } header: {
                    Text("Phrase")
                } footer: {
                    if !duplicateDecks.isEmpty {
                        Label(
                            "Already in: \(duplicateDecks.map(\.name).joined(separator: ", "))",
                            systemImage: "exclamationmark.triangle.fill"
                        )
                        .foregroundStyle(.orange)
                    }
                }
                Section("Translation / Definition") {
                    HStack(alignment: .top) {
                        TextField("Translation", text: $translation, axis: .vertical)
                            .lineLimit(3)
                            .textInputAutocapitalization(.never)
                            .onChange(of: translation) { newValue in
                                let normalized = newValue.lowercasingFirstLetter()
                                let capped = normalized.count > translationLimit
                                    ? String(normalized.prefix(translationLimit))
                                    : normalized
                                if capped != translation { translation = capped }
                            }
                        Text("\(translation.count)/\(translationLimit)")
                            .font(.caption)
                            .foregroundStyle(translation.count >= translationLimit ? .red : .secondary)
                            .monospacedDigit()
                    }
                }
                Section {
                    HStack(alignment: .top) {
                        // The placeholder is example card content in the language
                        // being learned, not interface text, so it is not translated.
                        TextField(
                            "Sample",
                            text: $sample,
                            prompt: Text(verbatim: "She abandoned her car."),
                            axis: .vertical
                        )
                        .lineLimit(3)
                        .textInputAutocapitalization(.sentences)
                        .onChange(of: sample) { newValue in
                            let capped = newValue.count > sampleLimit
                                ? String(newValue.prefix(sampleLimit))
                                : newValue
                            if capped != sample { sample = capped }
                        }
                        Text("\(sample.count)/\(sampleLimit)")
                            .font(.caption)
                            .foregroundStyle(sample.count >= sampleLimit ? .red : .secondary)
                            .monospacedDigit()
                    }
                } header: {
                    Text("Sample")
                }
            }
            .onAppear { phraseFocused = true }
            .navigationTitle("New Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        guard var updated = deck else { return }
                        updated.cards.append(Card(phrase: phrase, translation: translation, sample: sample))
                        store.updateDeck(updated)
                        if WidgetSettings.selectedDeckId == deckId {
                            WidgetSettings.startNewRotation()
                            WidgetCenter.shared.reloadAllTimelines()
                        }
                        dismiss()
                    }
                    .disabled(
                        phrase.trimmingCharacters(in: .whitespaces).isEmpty ||
                        translation.trimmingCharacters(in: .whitespaces).isEmpty
                    )
                }
            }
        }
    }
}
