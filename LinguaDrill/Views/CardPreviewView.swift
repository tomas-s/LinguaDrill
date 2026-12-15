import SwiftUI
import WidgetKit

/// Shows one card the way the home screen widget does, with the way to edit
/// or delete it.
struct CardPreviewView: View {
    @EnvironmentObject var store: DeckStore
    @Environment(\.dismiss) var dismiss

    let deckId: UUID
    let cardId: UUID

    @State private var showingEdit = false
    @State private var showingDelete = false

    // The widget's "Ivory & Ink" colors, so the preview reads as a widget.
    private let cardBackground = Color(red: 0xF4 / 255, green: 0xEF / 255, blue: 0xE6 / 255)
    private let cardText = Color(red: 0x1F / 255, green: 0x2A / 255, blue: 0x44 / 255)

    private var deck: Deck? {
        store.decks.first { $0.id == deckId }
    }

    private var card: Card? {
        deck?.cards.first { $0.id == cardId }
    }

    var body: some View {
        Group {
            if let deck, let card {
                content(deck: deck, card: card)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: card == nil) { _, isGone in
            if isGone { dismiss() }
        }
    }

    private func content(deck: Deck, card: Card) -> some View {
        let otherDecks = store.decksContaining(phrase: card.phrase, excluding: card.id)
        return List {
            Section {
                cardView(card)
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }
            Section {
                LabeledContent("Deck", value: deck.name)
                if !otherDecks.isEmpty {
                    LabeledContent("Also in", value: otherDecks.map(\.name).joined(separator: ", "))
                }
            }
            Section {
                Button("Delete Card", role: .destructive) { showingDelete = true }
                    .frame(maxWidth: .infinity)
                    .confirmationDialog(
                        "Delete this card?",
                        isPresented: $showingDelete,
                        titleVisibility: .visible
                    ) {
                        Button("Delete", role: .destructive, action: delete)
                        Button("Cancel", role: .cancel) {}
                    }
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Edit") { showingEdit = true }
            }
        }
        .sheet(isPresented: $showingEdit) {
            AddEditCardView(deckId: deckId, card: card)
        }
    }

    private func cardView(_ card: Card) -> some View {
        // Mirrors the medium widget's typography.
        VStack(spacing: 8) {
            Text(card.phrase)
                .font(.custom("AvenirNext-HeavyItalic", size: 28))
                .textCase(.uppercase)
            Text(card.translation)
                .font(.custom("AvenirNext-Italic", size: 19))
            if let sample = card.sample {
                Text(sample)
                    .font(.custom("AvenirNext-Italic", size: 14))
            }
        }
        .multilineTextAlignment(.center)
        .foregroundStyle(cardText)
        .frame(maxWidth: .infinity, minHeight: 130)
        .padding(22)
        .background(cardBackground, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
    }

    private func delete() {
        guard var updated = deck else { return }
        updated.cards.removeAll { $0.id == cardId }
        store.updateDeck(updated)
        if WidgetSettings.selectedDeckId == deckId {
            WidgetSettings.startNewRotation()
            WidgetCenter.shared.reloadAllTimelines()
        }
        // Removing the card closes this screen through onChange above.
    }
}
