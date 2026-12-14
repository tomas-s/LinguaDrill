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
    /// Optional example sentence, shown on the home screen widgets.
    /// Absent in cards saved before samples existed, which decode as nil.
    var sample: String?

    init(id: UUID = UUID(), phrase: String, translation: String, sample: String? = nil) {
        self.id = id
        self.phrase = phrase.lowercasingFirstLetter()
        self.translation = translation.lowercasingFirstLetter()
        let trimmed = sample?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        self.sample = trimmed.isEmpty ? nil : trimmed
    }
}
