import Foundation

/// How much kanji to show. Kanji above the learner's level are written in kana instead,
/// so a beginner can read every sentence. Works alongside the furigana and rōmaji button.
enum KanjiLevelSetting: String, CaseIterable, Identifiable, Sendable {
    case kana, n5, n4, n3, n2, all

    static let storageKey = "kanjiShownLevel"
    static let example = "見て！窓から富士山が見えるよ。"

    var id: String { rawValue }

    var label: String {
        switch self {
        case .kana: "かな"
        case .all: "All"
        default: rawValue.uppercased()
        }
    }

    /// 0 shows no kanji, 1 to 4 show kanji up to N5 to N2, 9 shows every kanji.
    var limit: Int {
        switch self {
        case .kana: 0
        case .n5: 1
        case .n4: 2
        case .n3: 3
        case .n2: 4
        case .all: 9
        }
    }
}

/// Decides which kanji are above the learner's level.
struct KanjiLevelFilter: Sendable {
    /// The easiest level that teaches each kanji.
    let firstLevel: [Character: Level]
    let setting: KanjiLevelSetting

    var isActive: Bool { setting != .all }

    static func isKanji(_ ch: Character) -> Bool {
        ch.unicodeScalars.contains { (0x3400...0x9FFF).contains($0.value) || $0.value == 0x3005 || $0.value == 0x3006 }
    }

    /// Kanji the app doesn't teach at any level count as above N2.
    func rank(of ch: Character) -> Int { firstLevel[ch].map { $0.rank + 1 } ?? 5 }

    /// True when any kanji in `text` is above the chosen level.
    func tooHard(_ text: String) -> Bool {
        guard isActive else { return false }
        return text.contains { Self.isKanji($0) && $0 != "々" && rank(of: $0) > setting.limit }
    }

    /// The text with every word that has a kanji above the level written in kana.
    func apply(_ segments: [RubySegment]) -> String {
        segments.map { segment in
            guard let parts = segment.parts else { return segment.plain ?? "" }
            return parts.map { part in
                if let reading = part.reading, tooHard(part.text) { return reading }
                return part.text
            }.joined()
        }.joined()
    }
}

/// Where a word sits in a sentence, so it can be shown in colour: the whole word,
/// or its stem when the sentence uses a conjugated form (食べる → 食べました).
enum WordHighlight {
    static func range(of word: String, in sentence: String) -> Range<String.Index>? {
        guard !word.isEmpty else { return nil }
        if let r = sentence.range(of: word) { return r }
        let chars = Array(word)
        let hasKanji = chars.contains(where: KanjiLevelFilter.isKanji)
        var length = chars.count - 1
        while length >= 1 {
            let stem = String(chars[0..<length])
            if hasKanji ? !stem.contains(where: KanjiLevelFilter.isKanji) : length < max(2, chars.count - 2) { break }
            if let r = sentence.range(of: stem) { return r }
            length -= 1
        }
        return nil
    }
}
