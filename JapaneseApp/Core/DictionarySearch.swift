import Foundation

/// Searches every word, kanji, grammar point and kana in the app. English, kana, kanji and rōmaji all work.
/// Results come best match first: an exact match, then a whole word, then a word that starts the same way.
struct DictionarySearch {
    struct Results {
        var words: [VocabItem] = []
        var kanji: [KanjiItem] = []
        var grammar: [GrammarPoint] = []
        var kana: [KanaItem] = []
        var count: Int { words.count + kanji.count + grammar.count + kana.count }
    }

    let content: Content
    private let romajiTable: [(String, String)]

    init(content: Content) {
        self.content = content
        romajiTable = content.kana(.hiragana)
            .map { ($0.romaji.lowercased(), $0.kana) }
            .sorted { $0.0.count > $1.0.count }
    }

    static func isJapanese(_ s: String) -> Bool {
        s.unicodeScalars.contains { (0x3040...0x30FF).contains($0.value) || (0x3400...0x9FFF).contains($0.value) || $0.value == 0x301C || $0.value == 0xFF5E }
    }

    static func hira(_ s: String) -> String { TypedAnswer.toHiragana(s) }

    /// Rōmaji to hiragana, or an empty string when the letters don't spell kana.
    func romajiToHiragana(_ text: String) -> String {
        let q = Array(text.lowercased().replacingOccurrences(of: "’", with: "'").filter { ($0.isASCII && $0.isLetter) || $0 == "'" })
        var out = ""
        var i = 0
        while i < q.count {
            let c = q[i]
            let next: Character? = i + 1 < q.count ? q[i + 1] : nil
            // An apostrophe after n, as in kon'ya, marks ん.
            if c == "'" { i += 1; continue }
            if c == "n", next == "'" { out += "ん"; i += 2; continue }
            if c == "n", let next, next == "n" || !"aiueoy".contains(next) {
                // "nn" is ん, but in "konnichiwa" the second n starts に.
                let third: Character? = i + 2 < q.count ? q[i + 2] : nil
                let doubled = next == "n" && !(third.map { "aiueoy".contains($0) } ?? false)
                out += "ん"; i += doubled ? 2 : 1; continue
            }
            if let next, c == next, !"aiueon".contains(c) { out += "っ"; i += 1; continue }
            let rest = String(q[i...])
            if let hit = romajiTable.first(where: { rest.hasPrefix($0.0) }) {
                out += hit.1; i += hit.0.count; continue
            }
            if c == "n" { out += "ん"; i += 1; continue }
            return ""
        }
        return out
    }

    /// 0 when a meaning matches exactly, 1 for a whole word, 3 for part of a word, nil for no match.
    static func englishRank(_ meaning: String, _ query: String) -> Int? {
        let lower = meaning.lowercased()
        let strip: (String) -> String = { s in
            for p in ["to ", "a ", "an ", "the "] where s.hasPrefix(p) { return String(s.dropFirst(p.count)) }
            return s
        }
        let q = strip(query)
        guard !q.isEmpty else { return nil }
        let parts = lower.split(whereSeparator: { ";,/".contains($0) }).map { strip($0.trimmingCharacters(in: .whitespaces)) }
        if parts.contains(q) { return 0 }
        var start = lower.startIndex
        while let r = lower.range(of: q, range: start..<lower.endIndex) {
            let before = r.lowerBound == lower.startIndex ? nil : lower[lower.index(before: r.lowerBound)]
            let after = r.upperBound == lower.endIndex ? nil : lower[r.upperBound]
            let edge: (Character?) -> Bool = { c in c.map { !($0.isASCII && $0.isLetter) } ?? true }
            if edge(before) && edge(after) { return 1 }
            start = lower.index(after: r.lowerBound)
        }
        return q.count >= 3 && lower.contains(q) ? 3 : nil
    }

    private static func cleanReading(_ s: String) -> String {
        String(hira(s).filter { !"()（）.-・ー".contains($0) })
    }

    func search(_ text: String) -> Results? {
        let q = text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return nil }
        let ja = Self.isJapanese(q)
        let h = ja ? Self.hira(q) : romajiToHiragana(q)
        var words: [(Int, VocabItem)] = []
        var kanji: [(Int, KanjiItem)] = []
        var grammar: [(Int, GrammarPoint)] = []
        var kana: [(Int, KanaItem)] = []

        for v in content.vocab {
            let k = Self.hira(v.kana)
            var s: Int?
            if ja {
                if v.word == q || v.kana == q || k == h { s = 0 }
                else if v.word.hasPrefix(q) || k.hasPrefix(h) { s = 1 }
                else if v.word.contains(q) || k.contains(h) { s = 2 }
            } else {
                s = Self.englishRank(v.meaning, q)
                let r = v.romaji.lowercased().filter { $0.isASCII && $0.isLetter }
                let qr = q.filter { $0.isASCII && $0.isLetter }
                if !qr.isEmpty, r == qr { s = 0 }
                else if qr.count >= 2, r.hasPrefix(qr) { s = min(s ?? 2, 2) }
                else if !h.isEmpty, k == h { s = 0 }
            }
            if let s { words.append((s, v)) }
        }
        for item in content.kanji {
            let readings = (item.onyomi + "、" + item.kunyomi).split(separator: "、").map { Self.cleanReading(String($0)) }
            var s: Int?
            if ja {
                if q.contains(item.kanji) { s = 0 }
                else if !h.isEmpty, readings.contains(h) { s = 1 }
                else if h.count >= 2, readings.contains(where: { $0.hasPrefix(h) }) { s = 2 }
            } else {
                s = Self.englishRank(item.meaning, q)
                if !h.isEmpty, readings.contains(h) { s = min(s ?? 1, 1) }
            }
            if let s { kanji.append((s, item)) }
        }
        for point in content.grammar {
            var s: Int?
            let pattern = Self.hira(point.pattern)
            if ja {
                if point.pattern.contains(q) || pattern.contains(h) { s = 0 }
            } else {
                s = Self.englishRank(point.meaning, q)
                let pieces = pattern.split(whereSeparator: { "・〜()（） /／".contains($0) }).map(String.init)
                if h.count >= 2, pieces.contains(where: { $0 == h || ($0.hasPrefix(h) && h.count >= 3) }) { s = min(s ?? 1, 1) }
            }
            if let s { grammar.append((s, point)) }
        }
        for item in content.kana where ja ? item.kana == q : item.romaji.lowercased() == q {
            kana.append((0, item))
        }
        func sorted<T>(_ a: [(Int, T)]) -> [T] { a.enumerated().sorted { ($0.element.0, $0.offset) < ($1.element.0, $1.offset) }.map(\.element.1) }
        return Results(words: sorted(words), kanji: sorted(kanji), grammar: sorted(grammar), kana: sorted(kana))
    }
}
