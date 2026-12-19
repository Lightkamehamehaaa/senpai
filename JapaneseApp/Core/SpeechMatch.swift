import Foundation

/// Compares what the learner said (as the speech recogniser wrote it) with the sentence they were asked to say.
/// Both sides are turned into plain rōmaji first, so kanji, kana and punctuation choices don't matter.
enum SpeechMatch {
    enum Verdict: Equatable, Sendable {
        case great, close, again

        var title: String {
            switch self {
            case .great: "Sounds great!"
            case .close: "Close!"
            case .again: "Let's try that again"
            }
        }
    }

    static func verdict(_ score: Double) -> Verdict {
        if score >= 0.85 { return .great }
        if score >= 0.6 { return .close }
        return .again
    }

    /// 0...1: how close `heard` is to the target, given the target's kana reading.
    static func score(targetText: String, targetKana: String, heard: String) -> Double {
        let heardLetters = letters(heard)
        if !heardLetters.isEmpty, heardLetters == letters(targetText) { return 1 }
        let a = normalize(romaji(fromKana: targetKana))
        let b = normalize(romaji(fromText: heard))
        guard !a.isEmpty, !b.isEmpty else { return 0 }
        return similarity(a, b)
    }

    /// The option closest to what was heard, if any is close enough to count.
    static func bestMatch(heard: String, options: [(text: String, kana: String)], threshold: Double = 0.6) -> (index: Int, score: Double)? {
        let scored = options.enumerated().map { ($0.offset, score(targetText: $0.element.text, targetKana: $0.element.kana, heard: heard)) }
        guard let best = scored.max(by: { $0.1 < $1.1 }), best.1 >= threshold else { return nil }
        return best
    }

    // MARK: Helpers

    /// The text with punctuation and spaces removed, for an exact match check.
    static func letters(_ text: String) -> String {
        String(text.unicodeScalars.filter { CharacterSet.letters.contains($0) || CharacterSet.decimalDigits.contains($0) }.map(Character.init))
    }

    /// Lower-case a to z only, with long-vowel marks folded away.
    static func normalize(_ romaji: String) -> String {
        let folded = romaji.folding(options: [.diacriticInsensitive, .caseInsensitive, .widthInsensitive], locale: Locale(identifier: "en"))
        var text = String(folded.lowercased().filter { ("a"..."z").contains($0) })
        // Long vowels and を are written several ways; fold them so only real differences count.
        text = text.replacingOccurrences(of: "ou", with: "o").replacingOccurrences(of: "wo", with: "o")
        for vowel in ["a", "i", "u", "e", "o"] {
            while text.contains(vowel + vowel) { text = text.replacingOccurrences(of: vowel + vowel, with: vowel) }
        }
        return text
    }

    /// Rōmaji for kana (hiragana or katakana).
    static func romaji(fromKana kana: String) -> String {
        let hira = kana.applyingTransform(.hiraganaToKatakana, reverse: true) ?? kana
        return hira.applyingTransform(.latinToHiragana, reverse: true) ?? hira
    }

    /// Rōmaji for any Japanese text, kanji included, using the system's Japanese word splitter.
    static func romaji(fromText text: String) -> String {
        #if canImport(Darwin)
        let cf = text as CFString
        let tokenizer = CFStringTokenizerCreate(nil, cf, CFRangeMake(0, CFStringGetLength(cf)),
                                                kCFStringTokenizerUnitWord, Locale(identifier: "ja_JP") as CFLocale)
        var out = ""
        var token = CFStringTokenizerAdvanceToNextToken(tokenizer)
        while token != [] {
            if let latin = CFStringTokenizerCopyCurrentTokenAttribute(tokenizer, kCFStringTokenizerAttributeLatinTranscription) as? String {
                out += latin
            }
            token = CFStringTokenizerAdvanceToNextToken(tokenizer)
        }
        if !out.isEmpty { return out }
        #endif
        return romaji(fromKana: text)
    }

    /// 1 minus the edit distance over the longer length.
    static func similarity(_ a: String, _ b: String) -> Double {
        let x = Array(a), y = Array(b)
        if x.isEmpty && y.isEmpty { return 1 }
        var previous = Array(0...y.count)
        for i in 1...max(x.count, 1) where !x.isEmpty {
            var current = [i] + Array(repeating: 0, count: y.count)
            for j in 1...max(y.count, 1) where !y.isEmpty {
                current[j] = min(previous[j] + 1, current[j - 1] + 1,
                                 previous[j - 1] + (x[i - 1] == y[j - 1] ? 0 : 1))
            }
            previous = current
        }
        let distance = previous[y.count]
        return max(0, 1 - Double(distance) / Double(max(x.count, y.count)))
    }
}

/// Picks short example sentences at a level for speaking practice.
enum SpeakingDeck {
    static func sentences(from vocab: [VocabItem], level: Level, count: Int = 10, maxLength: Int = 16) -> [Example] {
        var seen = Set<String>()
        let pool = vocab.filter { $0.level == level }
            .map(\.example)
            .filter { !$0.jp.isEmpty && !$0.kana.isEmpty && $0.jp.count <= maxLength }
            .filter { seen.insert($0.jp).inserted }
        return Array(pool.shuffled().prefix(count))
    }
}
