import Foundation

struct KanaQuestion: Hashable, Identifiable, Sendable {
    enum Kind: String, Sendable {
        /// Show the kana, pick its rōmaji.
        case romajiForKana
        /// Show the rōmaji, pick the kana.
        case kanaForRomaji
    }

    let item: KanaItem
    let kind: Kind
    /// Four options with four different rōmaji, so only one can be right.
    let options: [KanaItem]

    var id: String { "\(kind.rawValue)-\(item.id)" }

    var prompt: String { kind == .romajiForKana ? item.kana : item.romaji }

    func label(for option: KanaItem) -> String {
        kind == .romajiForKana ? option.romaji : option.kana
    }

    func isCorrect(_ option: KanaItem) -> Bool {
        // Compare sounds, not ids: ぢ and じ are both "ji".
        option.romaji == item.romaji
    }
}

/// Builds a quiz for one kana group. Wrong options come from the same group first, then the rest of the script.
struct KanaQuizBuilder {
    var count = 10

    func build<R: RandomNumberGenerator>(group: [KanaItem], script pool: [KanaItem], using rng: inout R) -> [KanaQuestion] {
        guard !group.isEmpty else { return [] }
        var picked: [KanaItem] = []
        // Small groups repeat so every quiz has a decent length.
        while picked.count < min(count, max(group.count, 5)) {
            picked += group.shuffled(using: &rng)
        }
        picked = Array(picked.prefix(min(count, max(group.count, 5))))

        return picked.enumerated().map { (index, item) -> KanaQuestion in
            let kind: KanaQuestion.Kind = index.isMultiple(of: 2) ? .romajiForKana : .kanaForRomaji
            return KanaQuestion(item: item, kind: kind,
                                options: options(for: item, group: group, pool: pool, using: &rng))
        }
    }

    func build(group: [KanaItem], script pool: [KanaItem]) -> [KanaQuestion] {
        var rng = SystemRandomNumberGenerator()
        return build(group: group, script: pool, using: &rng)
    }

    private func options<R: RandomNumberGenerator>(for item: KanaItem, group: [KanaItem], pool: [KanaItem], using rng: inout R) -> [KanaItem] {
        var chosen = [item]
        var sounds: Set<String> = [item.romaji]
        let candidates = group.shuffled(using: &rng) + pool.shuffled(using: &rng)
        for other in candidates where chosen.count < 4 && other.script == item.script {
            if sounds.insert(other.romaji).inserted { chosen.append(other) }
        }
        return chosen.shuffled(using: &rng)
    }
}
