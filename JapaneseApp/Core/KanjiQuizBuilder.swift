import Foundation

struct KanjiQuestion: Hashable, Identifiable, Sendable {
    enum Kind: String, Sendable {
        /// Show the kanji, pick its meaning.
        case meaningForKanji
        /// Show the meaning, pick the kanji.
        case kanjiForMeaning
    }

    let item: KanjiItem
    let kind: Kind
    /// Four options with four different kanji and four different meanings, so only one can be right.
    let options: [KanjiItem]

    var id: String { "\(kind.rawValue)-\(item.id)" }

    var prompt: String { kind == .meaningForKanji ? item.kanji : item.meaning }

    func label(for option: KanjiItem) -> String {
        kind == .meaningForKanji ? option.meaning : option.kanji
    }

    func isCorrect(_ option: KanjiItem) -> Bool { option.id == item.id }
}

/// Builds a quiz for one day of kanji. Wrong options come from the same day first, then the same week, then any day.
struct KanjiQuizBuilder {
    var count = 10

    func build<R: RandomNumberGenerator>(unit: [KanjiItem], week: [KanjiItem], all: [KanjiItem], using rng: inout R) -> [KanjiQuestion] {
        guard !unit.isEmpty else { return [] }
        let picked = Array(unit.shuffled(using: &rng).prefix(count))
        return picked.enumerated().map { index, item in
            let kind: KanjiQuestion.Kind = index.isMultiple(of: 2) ? .meaningForKanji : .kanjiForMeaning
            var chosen = [item]
            var seen: Set<String> = [item.kanji, item.meaning]
            for other in unit.shuffled(using: &rng) + week.shuffled(using: &rng) + all.shuffled(using: &rng) where chosen.count < 4 {
                guard !seen.contains(other.kanji), !seen.contains(other.meaning) else { continue }
                seen.insert(other.kanji)
                seen.insert(other.meaning)
                chosen.append(other)
            }
            return KanjiQuestion(item: item, kind: kind, options: chosen.shuffled(using: &rng))
        }
    }

    func build(unit: [KanjiItem], week: [KanjiItem], all: [KanjiItem]) -> [KanjiQuestion] {
        var rng = SystemRandomNumberGenerator()
        return build(unit: unit, week: week, all: all, using: &rng)
    }
}
