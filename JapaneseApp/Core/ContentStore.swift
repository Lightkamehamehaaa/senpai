import Foundation

extension Bundle {
    /// The bundle that holds vocab.json and grammar.json.
    static var content: Bundle {
        #if SWIFT_PACKAGE
        return .module
        #else
        return .main
        #endif
    }
}

enum ContentError: Error, Equatable {
    case missingFile(String)
}

/// All lesson content, loaded once from the bundled JSON files.
struct Content: Sendable {
    let vocab: [VocabItem]
    let grammar: [GrammarPoint]
    let kana: [KanaItem]
    let kanaGroups: [KanaGroup]
    /// Furigana and rōmaji for every Japanese line in the lessons, keyed by the exact text.
    let ruby: [String: [RubySegment]]
    /// Stroke order by character (KanjiVG, CC BY-SA 3.0).
    let strokes: [String: StrokeData]
    /// N3 then N2 kanji in Senpai's order, and the days they are grouped into.
    let kanji: [KanjiItem]
    let kanjiUnits: [KanjiUnit]
    /// N3 reading practice.
    let reading: ReadingFile
    /// Mock tests with original questions.
    let mockTests: [MockTest]
    /// Illustrated stories, N5 to N2.
    let stories: [Story]
    /// Guided chats with the study deer, the version every phone gets.
    let chats: [GuidedChat]

    private let vocabByID: [String: VocabItem]
    private let grammarByID: [String: GrammarPoint]
    private let kanaByID: [String: KanaItem]
    private let kanjiByID: [String: KanjiItem]
    private let kanjiUnitByID: [String: KanjiUnit]

    init(vocab: [VocabItem], grammar: [GrammarPoint], kana: [KanaItem] = [], kanaGroups: [KanaGroup] = [],
         ruby: [String: [RubySegment]] = [:], strokes: [String: StrokeData] = [:],
         kanji: [KanjiItem] = [], kanjiUnits: [KanjiUnit] = [],
         reading: ReadingFile = ReadingFile(parts: [], passages: []), mockTests: [MockTest] = [],
         stories: [Story] = [], chats: [GuidedChat] = []) {
        self.stories = stories
        self.chats = chats
        self.reading = reading
        self.mockTests = mockTests
        self.vocab = vocab
        self.grammar = grammar
        self.kana = kana
        self.kanaGroups = kanaGroups
        self.ruby = ruby
        self.strokes = strokes
        self.kanji = kanji
        self.kanjiUnits = kanjiUnits
        kanjiByID = Dictionary(uniqueKeysWithValues: kanji.map { ($0.id, $0) })
        kanjiUnitByID = Dictionary(uniqueKeysWithValues: kanjiUnits.map { ($0.id, $0) })
        vocabByID = Dictionary(uniqueKeysWithValues: vocab.map { ($0.id, $0) })
        grammarByID = Dictionary(uniqueKeysWithValues: grammar.map { ($0.id, $0) })
        kanaByID = Dictionary(uniqueKeysWithValues: kana.map { ($0.id, $0) })
    }

    static func load(from bundle: Bundle = .content) throws -> Content {
        func decode<T: Decodable>(_ name: String, as type: T.Type) throws -> T {
            guard let url = bundle.url(forResource: name, withExtension: "json") else {
                throw ContentError.missingFile("\(name).json")
            }
            return try JSONDecoder().decode(T.self, from: Data(contentsOf: url))
        }
        let kana = try decode("kana", as: KanaFile.self)
        let kanji = try decode("kanji", as: KanjiFile.self)
        return Content(vocab: try decode("vocab", as: [VocabItem].self),
                       grammar: try decode("grammar", as: [GrammarPoint].self),
                       kana: kana.items,
                       kanaGroups: kana.groups,
                       ruby: try decode("ruby", as: [String: [RubySegment]].self),
                       strokes: try decode("strokes", as: StrokeFile.self).characters,
                       kanji: kanji.items,
                       kanjiUnits: kanji.units,
                       reading: try decode("reading", as: ReadingFile.self),
                       mockTests: try decode("mock", as: MockFile.self).tests,
                       stories: try decode("stories", as: StoryFile.self).stories,
                       chats: try decode("chats", as: GuidedChatFile.self).chats)
    }

    func vocab(for level: Level) -> [VocabItem] { vocab.filter { $0.level == level } }
    func grammar(for level: Level) -> [GrammarPoint] { grammar.filter { $0.level == level } }
    /// A word by its id; the reverse card of a word (English to Japanese) finds the same word.
    func vocabItem(_ id: String) -> VocabItem? { vocabByID[SRSEngine.baseID(id)] }
    func grammarPoint(_ id: String) -> GrammarPoint? { grammarByID[id] }

    func kanaItem(_ id: String) -> KanaItem? { kanaByID[id] }
    func kana(_ script: KanaScript) -> [KanaItem] { kana.filter { $0.script == script } }
    func kana(_ script: KanaScript, group: String) -> [KanaItem] {
        kana.filter { $0.script == script && $0.group == group }
    }
    func kanaGroup(_ id: String) -> KanaGroup? { kanaGroups.first { $0.id == id } }

    func kanjiItem(_ id: String) -> KanjiItem? { kanjiByID[id] }
    func kanjiUnit(_ id: String) -> KanjiUnit? { kanjiUnitByID[id] }
    func kanji(unit: String) -> [KanjiItem] { kanji.filter { $0.unit == unit } }
    func kanji(week: Int, level: Level) -> [KanjiItem] {
        kanji.filter { kanjiUnitByID[$0.unit].map { $0.week == week && $0.level == level } ?? false }
    }
    func kanji(level: Level) -> [KanjiItem] { kanji.filter { kanjiUnitByID[$0.unit]?.level == level } }
    func kanjiUnits(level: Level) -> [KanjiUnit] { kanjiUnits.filter { $0.level == level } }
    /// Kanji levels that have a course, easiest first.
    var kanjiLevels: [Level] { Level.allCases.filter { level in kanjiUnits.contains { $0.level == level } } }
    func kanjiLevel(of item: KanjiItem) -> Level { kanjiUnitByID[item.unit]?.level ?? .n3 }

    func passages(part: String) -> [ReadingPassage] { reading.passages.filter { $0.part == part } }
    func passage(_ id: String) -> ReadingPassage? { reading.passages.first { $0.id == id } }
    func story(_ id: String) -> Story? { stories.first { $0.id == id } }
    func mockTest(_ id: String) -> MockTest? { mockTests.first { $0.id == id } }

    /// The easiest level whose kanji course teaches this character, for the kanji-level setting.
    var kanjiFirstLevel: [Character: Level] {
        var out: [Character: Level] = [:]
        for item in kanji {
            guard let ch = item.kanji.first, let level = kanjiUnitByID[item.unit]?.level else { continue }
            if let old = out[ch], old.rank <= level.rank { continue }
            out[ch] = level
        }
        return out
    }

    /// Items split into runs that share a unit name, keeping their order. Items with no unit are named `starter`.
    static func groupedByUnit<T>(_ items: [T], unit: (T) -> String?, starter: String) -> [(name: String, items: [T])] {
        var groups: [(name: String, items: [T])] = []
        for item in items {
            let name = unit(item) ?? starter
            if groups.last?.name == name { groups[groups.count - 1].items.append(item) } else { groups.append((name, [item])) }
        }
        return groups
    }

    /// Characters in `text` that have stroke order data: the kanji if there are any, otherwise every character.
    func strokeCharacters(in text: String) -> [String] {
        let known = text.map(String.init).filter { strokes[$0] != nil }
        let kanji = known.filter { Self.isKanji($0) }
        var seen = Set<String>()
        return (kanji.isEmpty ? known : kanji).filter { seen.insert($0).inserted }
    }

    static func isKanji(_ character: String) -> Bool {
        character.unicodeScalars.contains { (0x4E00...0x9FFF).contains($0.value) || $0.value == 0x3005 }
    }

    /// Grammar ids start with "g-"; everything else is a word.
    static func isGrammar(_ id: String) -> Bool { id.hasPrefix("g-") }
    /// Hiragana ids start with "h-", katakana with "k-".
    static func isKana(_ id: String) -> Bool { id.hasPrefix("h-") || id.hasPrefix("k-") }
    /// Kanji ids start with "kj-".
    static func isKanji(id: String) -> Bool { id.hasPrefix("kj-") }
}
