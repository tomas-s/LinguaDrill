import SwiftUI
import WidgetKit

struct AddEditCardView: View {
    @EnvironmentObject var store: DeckStore
    @Environment(\.dismiss) var dismiss

    let deckId: UUID
    /// The card being edited, or nil when adding a new card.
    let card: Card?

    @State private var phrase: String
    @State private var translation: String
    @State private var sample: String
    @State private var showingDiscard = false
    @FocusState private var phraseFocused: Bool

    init(deckId: UUID, card: Card? = nil) {
        self.deckId = deckId
        self.card = card
        _phrase = State(initialValue: card?.phrase ?? "")
        _translation = State(initialValue: card?.translation ?? "")
        _sample = State(initialValue: card?.sample ?? "")
    }

    private let phraseLimit = 40
    private let translationLimit = 80
    private let sampleLimit = 100

    private var deck: Deck? {
        store.decks.first { $0.id == deckId }
    }

    private var duplicateDecks: [Deck] {
        store.decksContaining(phrase: phrase, excluding: card?.id)
    }

    /// The form's values as they would be saved, normalized the same way.
    private var draft: Card {
        Card(id: card?.id ?? UUID(), phrase: phrase, translation: translation, sample: sample)
    }

    /// Whether the form differs from the card being edited. Always true when
    /// adding, where only the required fields decide whether Save is enabled.
    private var hasChanges: Bool {
        guard let card else { return true }
        return draft != card
    }

    private var isComplete: Bool {
        !phrase.trimmingCharacters(in: .whitespaces).isEmpty &&
        !translation.trimmingCharacters(in: .whitespaces).isEmpty
    }

    /// Unsaved edits that closing the form would lose.
    private var hasUnsavedEdits: Bool {
        card != nil && hasChanges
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
            .navigationTitle(card == nil ? "New Card" : "Edit Card")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        if hasUnsavedEdits { showingDiscard = true } else { dismiss() }
                    }
                    // Anchored to Cancel, so on iPhone the question points at it.
                    .confirmationDialog(
                        "Discard changes to this card?",
                        isPresented: $showingDiscard,
                        titleVisibility: .visible
                    ) {
                        Button("Discard Changes", role: .destructive) { dismiss() }
                        Button("Keep Editing", role: .cancel) {}
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(!isComplete || !hasChanges)
                }
            }
        }
        .interactiveDismissDisabled(hasUnsavedEdits)
        .background(DismissAttemptObserver { showingDiscard = true })
    }

    private func save() {
        guard var updated = deck else { return }
        let isActiveDeck = WidgetSettings.selectedDeckId == deckId
        if card != nil {
            guard let index = updated.cards.firstIndex(where: { $0.id == draft.id }) else { return }
            updated.cards[index] = draft
            store.updateDeck(updated)
            // The card keeps its id and place, so the widget's rotation stays
            // valid: reload it to show the new text without starting over.
            if isActiveDeck { WidgetCenter.shared.reloadAllTimelines() }
        } else {
            updated.cards.append(draft)
            store.updateDeck(updated)
            if isActiveDeck {
                WidgetSettings.startNewRotation()
                WidgetCenter.shared.reloadAllTimelines()
            }
        }
        dismiss()
    }
}

/// Calls `onAttempt` when the user tries to swipe down a sheet whose
/// interactive dismissal is disabled. SwiftUI has no API for this, so it
/// wraps the sheet's presentation controller delegate and forwards every
/// other call to SwiftUI's own delegate.
private struct DismissAttemptObserver: UIViewControllerRepresentable {
    let onAttempt: () -> Void

    func makeUIViewController(context: Context) -> Controller {
        Controller(onAttempt: onAttempt)
    }

    func updateUIViewController(_ controller: Controller, context: Context) {
        controller.onAttempt = onAttempt
        controller.attach()
    }

    final class Controller: UIViewController {
        var onAttempt: () -> Void
        private let proxy = DelegateProxy()

        init(onAttempt: @escaping () -> Void) {
            self.onAttempt = onAttempt
            super.init(nibName: nil, bundle: nil)
        }

        required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            attach()
        }

        /// Puts the proxy in front of the delegate of the presented sheet.
        func attach() {
            var root: UIViewController = self
            while let parent = root.parent { root = parent }
            guard let presentation = root.presentationController else { return }
            proxy.onAttempt = { [weak self] in self?.onAttempt() }
            if presentation.delegate !== proxy {
                proxy.original = presentation.delegate
                presentation.delegate = proxy
            }
        }
    }

    final class DelegateProxy: NSObject, UIAdaptivePresentationControllerDelegate {
        weak var original: UIAdaptivePresentationControllerDelegate?
        var onAttempt: () -> Void = {}

        func presentationControllerDidAttemptToDismiss(_ presentationController: UIPresentationController) {
            onAttempt()
            original?.presentationControllerDidAttemptToDismiss?(presentationController)
        }

        override func responds(to selector: Selector!) -> Bool {
            super.responds(to: selector) || (original?.responds(to: selector) ?? false)
        }

        override func forwardingTarget(for selector: Selector!) -> Any? {
            original?.responds(to: selector) == true ? original : super.forwardingTarget(for: selector)
        }
    }
}
