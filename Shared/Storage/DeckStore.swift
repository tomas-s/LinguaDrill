import Foundation
import Combine

final class DeckStore: ObservableObject {
    @Published var decks: [Deck] = []

    private var fileURL: URL {
        let container = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: WidgetSettings.appGroupIdentifier)
            ?? FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return container.appendingPathComponent("decks.json")
    }

    init() {
        load()
    }

    func load() {
        guard
            let data = try? Data(contentsOf: fileURL),
            let decoded = try? JSONDecoder().decode([Deck].self, from: data)
        else {
            decks = []
            return
        }
        decks = decoded
    }

    func save() {
        guard let data = try? JSONEncoder().encode(decks) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }

    func addDeck(_ deck: Deck) {
        decks.append(deck)
        save()
    }

    func deleteDeck(at offsets: IndexSet) {
        offsets.sorted(by: >).forEach { decks.remove(at: $0) }
        save()
    }

    func deleteDeck(id: UUID) {
        decks.removeAll { $0.id == id }
        save()
    }

    func updateDeck(_ deck: Deck) {
        guard let index = decks.firstIndex(where: { $0.id == deck.id }) else { return }
        decks[index] = deck
        save()
    }

    /// Decks that already have a card with this phrase, in list order, each once.
    /// A card whose id is `excluding` does not count, so a card being edited
    /// never matches itself.
    func decksContaining(phrase: String, excluding cardId: UUID? = nil) -> [Deck] {
        decks.filter { deck in
            deck.cards.contains { $0.id != cardId && $0.phrase.matchesPhrase(phrase) }
        }
    }
}
