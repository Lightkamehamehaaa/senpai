import Foundation
#if canImport(FoundationModels)
import FoundationModels
#endif

// MARK: - Guided chats (every phone)

struct ChatLine: Codable, Hashable, Sendable {
    let jp: String
    let kana: String
    let en: String
}

struct ChatReply: Codable, Hashable, Sendable {
    let jp: String
    let kana: String
    let en: String
    /// 2 natural, 1 understood but off, 0 doesn't fit.
    let score: Int
    let why: String
}

struct ChatTurn: Codable, Hashable, Sendable {
    let deer: ChatLine
    let replies: [ChatReply]
}

/// A short scripted conversation with the study deer. Every phone gets these.
struct GuidedChat: Codable, Hashable, Identifiable, Sendable {
    let id: String
    let level: String
    let title: String
    let japanese: String
    let summary: String
    let turns: [ChatTurn]
    let ending: ChatLine

    var jlpt: Level { Level(rawValue: level.lowercased()) ?? .n5 }
}

struct GuidedChatFile: Codable, Sendable {
    let chats: [GuidedChat]
}

// MARK: - Which tutor this phone gets

/// Senpai checks once whether this phone can run Apple's on-device model.
/// Phones that can get AI explanations and free chat; every other phone gets the built-in versions.
enum TutorAvailability: Equatable, Sendable {
    /// Apple Intelligence is on and the on-device model is ready.
    case ready
    /// The phone supports Apple Intelligence, but it is switched off in Settings.
    case turnedOff
    /// The model is still downloading or getting ready.
    case preparing
    /// This phone can't run Apple Intelligence (roughly before iPhone 15 Pro).
    case notEligible
    /// The phone runs an iOS version older than 26.
    case olderSystem

    var usesAI: Bool { self == .ready }

    /// One line for the learner on what they get and why.
    var note: String {
        switch self {
        case .ready: "On-device AI is on. It runs privately on your iPhone, even offline."
        case .turnedOff: "Turn on Apple Intelligence in Settings to get AI explanations and free chat. Until then you get Senpai's built-in tips."
        case .preparing: "Apple Intelligence is still getting ready on this iPhone. Senpai's built-in tips work in the meantime."
        case .notEligible: "This iPhone can't run Apple Intelligence, so you get Senpai's built-in tips and guided chats."
        case .olderSystem: "Update to iOS 26 or later on a supported iPhone for AI features. You get Senpai's built-in tips and guided chats."
        }
    }

    static func current() -> TutorAvailability {
        #if canImport(FoundationModels)
        if #available(iOS 26.0, macOS 26.0, *) {
            switch SystemLanguageModel.default.availability {
            case .available:
                return .ready
            case .unavailable(.appleIntelligenceNotEnabled):
                return .turnedOff
            case .unavailable(.modelNotReady):
                return .preparing
            case .unavailable:
                return .notEligible
            }
        }
        #endif
        return .olderSystem
    }
}

/// Which brain answers: Apple Intelligence, the free model the learner downloaded, or the built-in tips.
enum TutorTier: Equatable, Sendable {
    case apple
    case downloaded(LocalModelChoice)
    case builtIn

    @MainActor
    static func current() -> TutorTier {
        resolve(availability: .current(), installed: LocalModelStore.shared.installed)
    }

    static func resolve(availability: TutorAvailability, installed: LocalModelChoice?,
                        libraryPresent: Bool = LocalModelRunner.isAvailable) -> TutorTier {
        if availability == .ready { return .apple }
        if let installed, libraryPresent { return .downloaded(installed) }
        return .builtIn
    }

    var usesAI: Bool { self != .builtIn }

    /// Small label shown with an AI answer.
    var badge: String {
        switch self {
        case .apple: "on-device AI"
        case .downloaded: "free on-device AI"
        case .builtIn: ""
        }
    }

    /// One line for the chat screen.
    @MainActor
    func note(availability: TutorAvailability = .current()) -> String {
        switch self {
        case .apple:
            return availability.note
        case .downloaded(let choice):
            return "Free AI (\(choice.title)) is on. It runs privately on your iPhone, even offline."
        case .builtIn:
            if LocalModelPolicy.isOffered(tutor: availability) {
                return "You get Senpai's built-in tips and guided chats. For AI chat, get the free AI in Settings."
            }
            return availability.note
        }
    }
}

// MARK: - Explain my mistake

/// What the learner got wrong, with the facts an explanation may use.
struct Mistake: Sendable {
    enum Kind: Sendable { case meaning, word, reading, grammar }
    let kind: Kind
    /// The prompt as shown, such as the word or the sentence with a blank.
    let question: String
    /// The right answer and what the learner chose, each with its reading and meaning where known.
    let right: String
    let chosen: String
    /// Extra facts from the app's own content (grammar point, notes, the full sentence).
    let facts: [String]
}

enum MistakeExplainer {
    /// The built-in explanation: always available, made only from the app's own content.
    static func builtIn(for vocab: QuizQuestion, picked: VocabItem) -> String {
        let item = vocab.item
        switch vocab.kind {
        case .meaning:
            return "You picked \"\(picked.meaning)\", which is \(picked.word) (\(picked.kana)). \(item.word) (\(item.kana)) means \"\(item.meaning)\"."
        case .word, .picture:
            return "\(picked.word) (\(picked.kana)) means \"\(picked.meaning)\". The word for \"\(item.meaning)\" is \(item.word) (\(item.kana))."
        case .reading:
            var text = "\(picked.kana) is how you read \(picked.word). \(item.word) reads \(item.kana)."
            if let hint = KanaHint.compare(item.kana, picked.kana) { text += " " + hint }
            return text
        }
    }

    static func builtIn(for point: GrammarPoint, drill: Drill, chosen: String) -> String {
        var parts = ["This one practises \(point.pattern): \(point.meaning)."]
        if let note = point.mistakes.first(where: { !chosen.isEmpty && $0.contains(chosen) }) ?? point.mistakes.first {
            parts.append(note)
        }
        parts.append("The natural sentence is \(drill.solution), \"\(drill.english)\".")
        return parts.joined(separator: " ")
    }

    static func mistake(for vocab: QuizQuestion, picked: VocabItem) -> Mistake {
        let item = vocab.item
        let kind: Mistake.Kind = switch vocab.kind {
        case .meaning: .meaning
        case .word, .picture: .word
        case .reading: .reading
        }
        return Mistake(kind: kind, question: vocab.kind == .meaning || vocab.kind == .reading ? item.word : item.meaning,
                       right: "\(item.word) (\(item.kana)) = \(item.meaning)",
                       chosen: "\(picked.word) (\(picked.kana)) = \(picked.meaning)",
                       facts: ["Example: \(item.example.jp) = \(item.example.en)"])
    }

    static func mistake(for point: GrammarPoint, drill: Drill, chosen: String) -> Mistake {
        Mistake(kind: .grammar, question: drill.prompt ?? drill.english,
                right: drill.solution, chosen: chosen,
                facts: ["Grammar point: \(point.pattern) = \(point.meaning)", "English: \(drill.english)"] + point.mistakes.prefix(2).map { "Note: \($0)" })
    }

    static let explainInstructions = """
        You are Senpai, a friendly study deer who tutors English speakers learning Japanese.
        Explain in plain English why the learner's answer is wrong and give one memory tip.
        Use at most three short sentences. Use only the facts given; never invent readings or meanings.
        Write Japanese words in Japanese script exactly as given.
        """

    static func prompt(for mistake: Mistake) -> String {
        """
        Question: \(mistake.question)
        Right answer: \(mistake.right)
        Learner chose: \(mistake.chosen)
        \(mistake.facts.joined(separator: "\n"))
        """
    }

    /// An AI explanation: Apple Intelligence first, then the free downloaded model,
    /// or nil if this phone has neither right now (the view then shows the built-in tip).
    @MainActor
    static func ai(for mistake: Mistake) async -> String? {
        let prompt = prompt(for: mistake)
        #if canImport(FoundationModels)
        if #available(iOS 26.0, macOS 26.0, *), TutorAvailability.current() == .ready {
            let session = LanguageModelSession(instructions: explainInstructions)
            do {
                let response = try await session.respond(to: prompt)
                let text = response.content.trimmingCharacters(in: .whitespacesAndNewlines)
                return text.isEmpty ? nil : text
            } catch {
                // fall through to the downloaded model, if there is one
            }
        }
        #endif
        if case .downloaded(let choice) = TutorTier.current() {
            return await LocalModelRunner.shared.answer(choice, instructions: explainInstructions, prompt: prompt)
        }
        return nil
    }
}

/// Spots the usual reasons two kana readings differ, for the built-in tips.
enum KanaHint {
    static func compare(_ right: String, _ chosen: String) -> String? {
        let r = Array(right), c = Array(chosen)
        if r.filter({ $0 != "っ" }) == c.filter({ $0 != "っ" }) && r.count != c.count {
            return "Listen for the small っ: it adds a short pause."
        }
        let longVowels: Set<Character> = ["あ", "い", "う", "え", "お", "ー"]
        if r.count != c.count, abs(r.count - c.count) == 1 {
            let (long, short) = r.count > c.count ? (r, c) : (c, r)
            for i in long.indices where longVowels.contains(long[i]) {
                var cut = long; cut.remove(at: i)
                if cut == short { return "Watch the long vowel: holding the sound longer changes the word." }
            }
        }
        if r.count == c.count {
            let diffs = zip(r, c).filter { $0 != $1 }
            if diffs.count == 1, let (a, b) = diffs.first, isDakutenPair(a, b) {
                return "Check the dakuten (the small marks): \(a) and \(b) sound different."
            }
        }
        return nil
    }
}

extension KanaHint {
    /// True for pairs like か and が, は and ば or ぱ, in hiragana or katakana.
    static func isDakutenPair(_ a: Character, _ b: Character) -> Bool {
        func hira(_ ch: Character) -> UInt32? {
            guard let v = ch.unicodeScalars.first?.value else { return nil }
            if (0x30A1...0x30F6).contains(v) { return v - 0x60 }
            if (0x3041...0x3096).contains(v) { return v }
            return nil
        }
        guard let x = hira(a), let y = hira(b) else { return false }
        let (lo, hi) = (min(x, y), max(x, y))
        guard let base = UnicodeScalar(lo) else { return false }
        let plain = "かきくけこさしすせそたちつてと"
        let hRow = "はひふへほ"
        if plain.unicodeScalars.contains(base) { return hi - lo == 1 }
        if hRow.unicodeScalars.contains(base) { return hi - lo == 1 || hi - lo == 2 }
        // ば and ぱ
        if let b = UnicodeScalar(lo - 1), hRow.unicodeScalars.contains(b) { return hi - lo == 1 }
        return false
    }
}
