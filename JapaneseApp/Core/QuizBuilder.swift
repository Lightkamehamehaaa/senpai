import Foundation

enum QuestionKind: String, CaseIterable, Sendable {
    /// Show the Japanese word, pick the English meaning.
    case meaning
    /// Show the English meaning, pick the Japanese word.
    case word
    /// Show the word, pick its kana reading.
    case reading
    /// Show a picture, pick the word it shows.
    case picture
}

struct QuizQuestion: Hashable, Identifiable, Sendable {
    let item: VocabItem
    let kind: QuestionKind
    /// Four distinct options, the right one among them.
    let options: [VocabItem]

    var id: String { "\(kind.rawValue)-\(item.id)" }

    /// The text shown on an option button for this kind of question.
    func label(for option: VocabItem) -> String {
        switch kind {
        case .meaning: option.meaning
        case .word, .picture: option.word
        case .reading: option.kana
        }
    }
}

/// Builds multiple-choice quizzes from one level's words.
struct QuizBuilder {
    var count = 10

    func build<R: RandomNumberGenerator>(from items: [VocabItem], seen: Set<String>, using rng: inout R) -> [QuizQuestion] {
        // Words already studied come first, then new ones.
        let picked = (items.filter { seen.contains($0.id) }.shuffled(using: &rng)
                      + items.filter { !seen.contains($0.id) }.shuffled(using: &rng))
            .prefix(count)
        var kinds: [QuestionKind] = []
        while kinds.count < picked.count { kinds += QuestionKind.allCases.shuffled(using: &rng) }

        return picked.enumerated().map { (index, item) -> QuizQuestion in
            var kind = kinds[index]
            if kind == .picture && item.image == nil {
                kind = [.meaning, .word, .reading][index % 3]
            }
            return QuizQuestion(item: item, kind: kind,
                                options: options(for: item, kind: kind, pool: items, using: &rng))
        }
    }

    func build(from items: [VocabItem], seen: Set<String>) -> [QuizQuestion] {
        var rng = SystemRandomNumberGenerator()
        return build(from: items, seen: seen, using: &rng)
    }

    private func options<R: RandomNumberGenerator>(for item: VocabItem, kind: QuestionKind, pool: [VocabItem], using rng: inout R) -> [VocabItem] {
        func text(_ v: VocabItem) -> String {
            switch kind {
            case .meaning: v.meaning
            case .word, .picture: v.word
            case .reading: v.kana
            }
        }
        var chosen = [item]
        var used: Set<String> = [text(item)]
        for other in pool.shuffled(using: &rng) where chosen.count < 4 && other.id != item.id {
            // Two words drawn with the same picture would make a picture question ambiguous.
            if kind == .picture, other.image == item.image { continue }
            if used.insert(text(other)).inserted { chosen.append(other) }
        }
        return chosen.shuffled(using: &rng)
    }
}
