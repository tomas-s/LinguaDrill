import Foundation

extension String {
    func lowercasingFirstLetter() -> String {
        guard let first = first else { return self }
        return first.lowercased() + dropFirst()
    }

    /// Whether two phrases name the same word: ignores case and leading/trailing
    /// spaces, but not diacritics. An empty phrase never matches.
    func matchesPhrase(_ other: String) -> Bool {
        let lhs = trimmingCharacters(in: .whitespaces)
        let rhs = other.trimmingCharacters(in: .whitespaces)
        guard !lhs.isEmpty else { return false }
        return lhs.compare(rhs, options: .caseInsensitive) == .orderedSame
    }
}

struct Card: Codable, Identifiable, Equatable {
    var id: UUID
    var phrase: String
    var translation: String

    init(id: UUID = UUID(), phrase: String, translation: String) {
        self.id = id
        self.phrase = phrase.lowercasingFirstLetter()
        self.translation = translation.lowercasingFirstLetter()
    }
}
