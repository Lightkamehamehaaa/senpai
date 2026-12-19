import Foundation

/// JLPT levels the app teaches, easiest first.
enum Level: String, Codable, CaseIterable, Identifiable, Sendable {
    case n5, n4, n3, n2

    var id: String { rawValue }
    var name: String { rawValue.uppercased() }
    /// 0 for N5 up to 3 for N2.
    var rank: Int { Self.allCases.firstIndex(of: self) ?? 0 }

    var title: String {
        switch self {
        case .n5: "Beginner"
        case .n4: "Elementary"
        case .n3: "Intermediate"
        case .n2: "Upper intermediate"
        }
    }
}

/// One example sentence with its kana reading and English meaning.
struct Example: Codable, Hashable, Sendable {
    let jp: String
    let kana: String
    let en: String
    /// Name of a picture in the asset catalog, if this example has one.
    var image: String?
}

/// A vocabulary flashcard.
struct VocabItem: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let level: Level
    let word: String
    let kana: String
    let romaji: String
    let meaning: String
    let example: Example
    var image: String?
    /// The course unit this word belongs to, such as "Lesson 3 · Shopping". Starter words have none.
    var unit: String?
}

enum DrillKind: String, Codable, Sendable {
    /// Fill the blank (`___`) in `prompt` with one of `options`.
    case fill
    /// Pick the correct Japanese sentence for `english` from `options`.
    case choose
    /// Put `tiles` in order; `tiles` is the correct order, `alternatives` are other accepted orders.
    case order
}

/// One grammar exercise.
struct Drill: Codable, Hashable, Sendable {
    let type: DrillKind
    let english: String
    var prompt: String?
    var answer: String?
    var options: [String]?
    var tiles: [String]?
    var alternatives: [[String]]?

    /// The full correct sentence, for feedback.
    var solution: String {
        switch type {
        case .fill: (prompt ?? "").replacingOccurrences(of: "___", with: answer ?? "")
        case .choose: answer ?? ""
        case .order: (tiles ?? []).joined() + "。"
        }
    }
}

/// A grammar point: pattern, meaning, how to form it, examples, common mistakes and exercises.
struct GrammarPoint: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let level: Level
    /// The course unit that teaches this point, such as "Lesson 26". Starter points have none.
    var unit: String?
    let pattern: String
    let meaning: String
    let image: String
    let formation: [String]
    let examples: [Example]
    let mistakes: [String]
    let drills: [Drill]
}

// MARK: Kana

enum KanaScript: String, Codable, CaseIterable, Identifiable, Sendable {
    case hiragana, katakana

    var id: String { rawValue }
    var title: String { self == .hiragana ? "Hiragana" : "Katakana" }
    var japaneseName: String { self == .hiragana ? "ひらがな" : "カタカナ" }
}

/// One kana lesson, such as the vowels or the K row. Both scripts share the same groups.
struct KanaGroup: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let name: String
}

/// A single hiragana or katakana with an everyday example word.
struct KanaItem: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let script: KanaScript
    let group: String
    let kana: String
    let romaji: String
    /// Rare sounds have no example word.
    var example: String?
    var exampleRomaji: String?
    var exampleMeaning: String?
    /// How to tell it apart from a kana that looks similar.
    var tip: String?
    var image: String?
}

struct KanaFile: Codable, Sendable {
    let groups: [KanaGroup]
    let items: [KanaItem]
}

// MARK: Kanji

/// One day of a kanji course. N3 weeks 1 to 6 have six themed days and sometimes a seventh day of extra kanji,
/// and N3 weeks 7 to 11 have up to six themed days; N2 weeks have six themed days of five kanji.
struct KanjiUnit: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let level: Level
    let week: Int
    let day: Int
    let name: String
    let weekName: String
    /// N5 and N4 kanji come in numbered lessons, grouped into parts by `week`.
    var lesson: Int?

    var isExtra: Bool { lesson == nil && day == 7 }
    var title: String {
        if let lesson { return "Lesson \(lesson) · \(name)" }
        return isExtra ? "Extra kanji" : "Day \(day) · \(name)"
    }
    var fullTitle: String { lesson != nil ? "Part \(week) · \(title)" : "Week \(week) · \(title)" }
    /// "Lesson 3", "Extra" or "Day 2", for small labels.
    var shortTitle: String {
        if let lesson { return "Lesson \(lesson)" }
        return isExtra ? "Extra" : "Day \(day)"
    }
}

/// An everyday word that uses a kanji.
struct KanjiWord: Codable, Hashable, Sendable {
    let word: String
    let kana: String
    let meaning: String
}

/// A kanji with its readings, meaning and two example words.
struct KanjiItem: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let kanji: String
    let unit: String
    /// On readings in katakana, separated by 、. Empty when the kanji has none in common use.
    let onyomi: String
    /// Kun readings in hiragana, okurigana in brackets. Empty when the kanji has none in common use.
    let kunyomi: String
    let meaning: String
    let words: [KanjiWord]
    /// Each on'yomi and kun'yomi on its own, usually with a word that uses it.
    var readings: [KanjiReading] = []

    var onReadings: [KanjiReading] { readings.filter { $0.type == .on } }
    var kunReadings: [KanjiReading] { readings.filter { $0.type == .kun } }
}

/// One reading of a kanji. On'yomi come from Chinese and are written in katakana;
/// kun'yomi are the native Japanese readings, written in hiragana with okurigana in brackets.
struct KanjiReading: Codable, Hashable, Sendable {
    enum Kind: String, Codable, Sendable { case on, kun }
    let type: Kind
    let reading: String
    var example: KanjiWord?

    var label: String { type == .on ? "On'yomi" : "Kun'yomi" }
}

struct KanjiFile: Codable, Sendable {
    let units: [KanjiUnit]
    let items: [KanjiItem]
}

// MARK: Reading help

/// A piece of a word: kanji with their reading, or kana that need none.
struct RubyPart: Codable, Hashable, Sendable {
    let text: String
    var reading: String?
    /// Set on screen when the part belongs to a highlighted word. Not stored in the JSON.
    var lit = false

    init(text: String, reading: String? = nil) {
        self.text = text
        self.reading = reading
    }

    enum CodingKeys: String, CodingKey { case text, reading }
}

/// One word with furigana and rōmaji, or plain text (English, punctuation) when `plain` is set.
struct RubySegment: Codable, Hashable, Sendable {
    var plain: String?
    var parts: [RubyPart]?
    var romaji: String?

    var text: String { plain ?? (parts ?? []).map(\.text).joined() }
}

// MARK: Stroke order

/// Stroke order for one character from KanjiVG: an SVG path per stroke in a 109 × 109 box,
/// in the order the strokes are written, and where each stroke number goes.
struct StrokeData: Codable, Hashable, Sendable {
    let paths: [String]
    let numbers: [[Double]]

    static let boxSize = 109.0
}

struct StrokeFile: Codable, Sendable {
    let source: String
    let characters: [String: StrokeData]
}

// MARK: Reading practice (N3), structured like a reading course: skills, then short, mid and long texts

struct ReadingPart: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let title: String
    let japanese: String
    let summary: String
}

struct ReadingQuestion: Codable, Hashable, Sendable {
    let prompt: String
    let options: [String]
    let answer: Int
    let explanation: String
}

struct ReadingChart: Codable, Hashable, Sendable {
    struct Row: Codable, Hashable, Sendable {
        let label: String
        let value: Double
    }
    let title: String
    let unit: String
    let rows: [Row]
}

struct ReadingPassage: Codable, Hashable, Identifiable, Sendable {
    enum Kind: String, Codable, Sendable {
        case skill, text, notice, short, mid, long, info

        var label: String {
            switch self {
            case .skill: "Skill"
            case .text: "Text"
            case .notice: "Notice"
            case .short: "Short text"
            case .mid: "Mid-length text"
            case .long: "Long text"
            case .info: "Finding information"
            }
        }
    }
    let id: String
    let part: String
    let kind: Kind
    let title: String
    let japanese: String
    let tip: String
    /// Paragraphs, each a list of sentences.
    let paragraphs: [[String]]
    let questions: [ReadingQuestion]
    var chart: ReadingChart?
}

// MARK: Illustrated stories, N5 to N2

/// One picture and the sentences that go with it.
struct StoryParagraph: Codable, Hashable, Sendable {
    /// Name of the picture in the Art folder of the asset catalog.
    let art: String
    let sentences: [String]
    let english: String
}

/// A short original story with a picture for each paragraph, then a few questions.
struct Story: Codable, Hashable, Identifiable, Sendable {
    let id: String
    /// "N5" to "N2".
    let level: String
    let title: String
    let japanese: String
    let summary: String
    let paragraphs: [StoryParagraph]
    let questions: [ReadingQuestion]

    var jlpt: Level { Level(rawValue: level.lowercased()) ?? .n5 }
}

struct StoryFile: Codable, Sendable {
    let stories: [Story]
}

struct ReadingFile: Codable, Sendable {
    let parts: [ReadingPart]
    let passages: [ReadingPassage]
}

// MARK: Mock tests: original questions laid out like the exam papers

struct MockSection: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let title: String
    let japanese: String
    let minutes: Int
}

struct MockPromptPiece: Codable, Hashable, Sendable {
    let text: String
    let underlined: Bool
}

struct MockQuestion: Codable, Hashable, Sendable {
    let prompt: [MockPromptPiece]
    let options: [String]
    let answer: Int
    let explanation: String
    /// Whether the reading-help button may add furigana to the question and the options.
    let promptHelp: Bool
    let optionHelp: Bool
    /// Which passage of the part the question is about.
    var passage: Int?

    var promptText: String { prompt.map(\.text).joined() }
}

struct MockPassage: Codable, Hashable, Sendable {
    let title: String
    let notice: Bool
    let paragraphs: [[String]]
}

struct MockPart: Codable, Hashable, Identifiable, Sendable {
    enum Kind: String, Codable, Sendable { case choice, star, cloze, reading }
    let id: String
    let section: String
    let number: Int
    let kind: Kind
    let instructions: String
    let english: String
    let passages: [MockPassage]
    let questions: [MockQuestion]
}

struct MockTest: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let level: Level
    let title: String
    let sections: [MockSection]
    let parts: [MockPart]

    var questionCount: Int { parts.reduce(0) { $0 + $1.questions.count } }
}

struct MockFile: Codable, Sendable {
    let tests: [MockTest]
}
