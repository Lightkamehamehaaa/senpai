import Foundation

/// Checks a typed answer on an English-to-Japanese card. Kana, kanji or rōmaji all count;
/// katakana, spaces, punctuation and long-vowel spellings are evened out first.
enum TypedAnswer {
    static func toHiragana(_ s: String) -> String {
        String(String.UnicodeScalarView(s.unicodeScalars.map { u in
            (0x30A1...0x30F6).contains(u.value) ? Unicode.Scalar(u.value - 0x60)! : u
        }))
    }

    static func normalizeJapanese(_ s: String) -> String {
        let drop = Set(" \u{3000}・。、.,!?！？〜~ー-")
        return String(toHiragana(s.precomposedStringWithCompatibilityMapping).filter { !drop.contains($0) })
    }

    static func normalizeRomaji(_ s: String) -> String {
        var t = s.lowercased().decomposedStringWithCanonicalMapping
            .unicodeScalars.filter { $0.isASCII && CharacterSet.lowercaseLetters.contains($0) }
            .map(String.init).joined()
        t = t.replacingOccurrences(of: "ou", with: "o")
        for v in ["a", "e", "i", "o", "u"] {
            while t.contains(v + v) { t = t.replacingOccurrences(of: v + v, with: v) }
        }
        return t.replacingOccurrences(of: "nn", with: "n")
    }

    static func isCorrect(_ typed: String, for item: VocabItem) -> Bool {
        let v = typed.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !v.isEmpty else { return false }
        let j = normalizeJapanese(v)
        if !j.isEmpty, j == normalizeJapanese(item.word) || j == normalizeJapanese(item.kana) { return true }
        let r = normalizeRomaji(v)
        return !r.isEmpty && r == normalizeRomaji(item.romaji)
    }
}
