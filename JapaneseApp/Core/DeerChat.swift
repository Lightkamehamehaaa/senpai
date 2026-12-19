import Foundation
#if canImport(FoundationModels)
import FoundationModels
#endif

// MARK: - Free chat with the deer (on-device AI: Apple Intelligence or the free download)
//
// Each turn sends the model the rules, a short copy of the chat so far and the learner's newest
// message, so the deer always answers what was just said and can see what it already asked.
// The model's answer is checked before it's shown: a correction that isn't really about the
// learner's own sentence is dropped, and a reply that repeats an earlier line is asked for again.

/// One message in a free chat.
struct DeerMessage: Identifiable, Hashable, Sendable {
    enum Speaker: Sendable { case deer, learner }
    let id = UUID()
    let speaker: Speaker
    let japanese: String
    var english: String = ""
    /// On a learner message: the natural way to say it, when it had a real mistake.
    var correction: String = ""
    /// On a learner message: a short English reason for the correction.
    var why: String = ""
    /// On a deer message: short replies the learner could send next.
    var ideas: [String] = []
}

/// The deer's next turn, as the model wrote it.
struct DeerReply: Equatable, Sendable {
    var japanese: String
    var english: String = ""
    var correction: String = ""
    var why: String = ""
    var ideas: [String] = []
}

extension Level {
    /// How the deer should talk at this level.
    var chatStyle: String {
        switch self {
        case .n5: "Use very short sentences in polite です and ます form, the most basic words and only simple kanji."
        case .n4: "Use short sentences, mostly polite form, everyday words and common kanji."
        case .n3: "Talk like a friendly young person: natural casual or polite Japanese, everyday vocabulary and common kanji."
        case .n2: "Talk naturally, as with a Japanese friend, with richer vocabulary and some idioms, still clear."
        }
    }
}

enum DeerChatPrompt {
    /// How many earlier messages go into each prompt.
    static let historyLimit = 10

    static func instructions(level: Level, topic: String, textFormat: Bool) -> String {
        var text = """
        You are Senpai, a friendly young deer and a Japanese conversation partner for an English speaker learning Japanese at JLPT \(level.name) level.
        Topic: \(topic).
        \(level.chatStyle)
        Rules for each reply:
        - Respond to the learner's latest message. If it asks a question or asks for recommendations, advice or help, answer it first with one or two concrete points, then ask one short follow-up question.
        - Never repeat a question or sentence you already said in this chat. Move the conversation forward.
        - Keep it to one to three short sentences.
        - Write correct, natural Japanese. Check adjective and verb forms, for example 大きな神社, not 大な神社.
        - Don't open every reply with praise. Use いいですね only when it fits.
        - Correction: only about the learner's latest message. If it has a grammar, word or spelling mistake, or sounds unnatural, give the natural version of the learner's own sentence and a short English reason. If it's fine, leave both empty. Never correct your own lines.
        - Ideas: three short replies the learner could send next, in Japanese at their level.
        - Stay friendly and on Japanese practice. If asked about something unsafe or unrelated, gently steer back.
        """
        if textFormat {
            text += """

            Reply in exactly this format, one item per line:
            JP: your reply in Japanese
            EN: an English translation of your reply
            FIX: the natural version of the learner's latest message, or nothing
            WHY: a short English reason for FIX, or nothing
            IDEAS: three short learner replies separated by |
            """
        }
        return text
    }

    /// The prompt for one turn. `learner` is empty for the deer's opening line.
    static func turnPrompt(history: [DeerMessage], learner: String, retryNote: String? = nil) -> String {
        var lines: [String] = []
        let recent = history.suffix(historyLimit)
        if recent.isEmpty {
            lines.append("This is the start of the chat.")
        } else {
            lines.append("Chat so far:")
            for m in recent {
                lines.append("\(m.speaker == .deer ? "Senpai" : "Learner"): \(m.japanese)")
            }
        }
        let asked = history.filter { $0.speaker == .deer }.map(\.japanese).suffix(6)
        if !asked.isEmpty {
            lines.append("Lines you already said (don't repeat them): " + asked.joined(separator: " / "))
        }
        if learner.isEmpty {
            lines.append("Start the chat: greet the learner and ask one easy first question about the topic. Leave the correction empty.")
        } else {
            lines.append("Learner's latest message: \(learner)")
            lines.append("Write Senpai's next reply.")
        }
        if let retryNote { lines.append(retryNote) }
        return lines.joined(separator: "\n")
    }

    static let retryNote = "Your last draft repeated something you already said. Write a different reply that responds to the learner's latest message."

    /// Reads the JP / EN / FIX / WHY / IDEAS lines. Text without labels is taken as the Japanese line.
    static func parse(_ text: String) -> DeerReply? {
        var reply = DeerReply(japanese: "")
        for raw in text.components(separatedBy: .newlines) {
            let line = raw.trimmingCharacters(in: .whitespaces)
            func value(_ label: String) -> String? {
                guard line.uppercased().hasPrefix(label) else { return nil }
                return String(line.dropFirst(label.count)).trimmingCharacters(in: .whitespaces)
            }
            if let v = value("JP:") { reply.japanese = v }
            else if let v = value("EN:") { reply.english = v }
            else if let v = value("FIX:") { reply.correction = v }
            else if let v = value("WHY:") { reply.why = v }
            else if let v = value("IDEAS:") { reply.ideas = v.components(separatedBy: "|").map { $0.trimmingCharacters(in: .whitespaces) } }
            else if let v = value("TIP:") { reply.why = v }
            else if reply.japanese.isEmpty && !line.isEmpty { reply.japanese = line }
        }
        guard !reply.japanese.isEmpty else { return nil }
        return reply
    }

    /// Makes a raw model answer safe to show.
    /// - The correction is kept only if it's a real change to the learner's own sentence.
    /// - Ideas are trimmed, de-duplicated and capped at three.
    static func tidy(_ raw: DeerReply, learner: String, earlierDeer: [String]) -> DeerReply {
        var reply = raw
        reply.japanese = reply.japanese.trimmingCharacters(in: .whitespacesAndNewlines)
        reply.english = reply.english.trimmingCharacters(in: .whitespacesAndNewlines)
        let fix = cleanFix(reply.correction)
        if keepsCorrection(fix, learner: learner, deerLines: earlierDeer + [reply.japanese]) {
            reply.correction = fix
            reply.why = reply.why.trimmingCharacters(in: .whitespacesAndNewlines)
        } else {
            reply.correction = ""
            reply.why = ""
        }
        var seen = Set<String>()
        reply.ideas = reply.ideas
            .map { $0.trimmingCharacters(in: CharacterSet(charactersIn: " \"「」-•・")) }
            .filter { !$0.isEmpty && $0.count <= 40 && seen.insert(key($0)).inserted && key($0) != key(reply.japanese) }
        reply.ideas = Array(reply.ideas.prefix(3))
        return reply
    }

    /// Strips quotes and labels the model sometimes adds around a correction.
    static func cleanFix(_ text: String) -> String {
        var t = text.trimmingCharacters(in: .whitespacesAndNewlines)
        for wrapper in ["\"", "「", "」", "“", "”"] { t = t.replacingOccurrences(of: wrapper, with: "") }
        let empties = ["", "none", "nothing", "n/a", "-", "なし", "empty"]
        return empties.contains(t.lowercased()) ? "" : t
    }

    static func keepsCorrection(_ fix: String, learner: String, deerLines: [String]) -> Bool {
        guard !fix.isEmpty, !learner.isEmpty else { return false }
        let f = key(fix), l = key(learner)
        guard !f.isEmpty, f != l else { return false }
        // Must be written in Japanese, not an English question like "Did you say …".
        guard fix.unicodeScalars.contains(where: isJapanese), !fix.lowercased().contains("did you") else { return false }
        // Must not be one of the deer's own lines.
        if deerLines.contains(where: { line in
            let d = key(line)
            return !d.isEmpty && (d == f || d.contains(f) || f.contains(d) || SpeechMatch.similarity(d, f) >= 0.8)
        }) { return false }
        // Must still be about the learner's sentence: share a fair part of it.
        return SpeechMatch.similarity(f, l) >= 0.3
    }

    /// True if `japanese` says the same as one of the deer's recent lines.
    static func isRepeat(_ japanese: String, of earlier: [String]) -> Bool {
        let k = key(japanese)
        guard !k.isEmpty else { return false }
        return earlier.suffix(4).contains { key($0) == k || SpeechMatch.similarity(key($0), k) >= 0.85 }
    }

    /// Letters only, so punctuation and spacing don't count as a difference.
    static func key(_ text: String) -> String { SpeechMatch.letters(text) }

    static func isJapanese(_ s: Unicode.Scalar) -> Bool {
        (0x3040...0x30FF).contains(s.value) || (0x4E00...0x9FFF).contains(s.value) || (0x3400...0x4DBF).contains(s.value)
    }
}

#if canImport(FoundationModels)
/// The shape Apple's model fills in, so labels can't get mixed up.
@available(iOS 26.0, macOS 26.0, *)
@Generable
struct DeerTurnOutput {
    @Guide(description: "Senpai's reply in Japanese: one to three short sentences that respond to the learner's latest message")
    var reply: String
    @Guide(description: "An English translation of the reply")
    var english: String
    @Guide(description: "The natural Japanese version of the learner's latest message if it had a mistake or sounded unnatural; otherwise an empty string. Never one of Senpai's own lines.")
    var correction: String
    @Guide(description: "A short English reason for the correction, or an empty string")
    var why: String
    @Guide(description: "Three short Japanese replies the learner could send next")
    var ideas: [String]
}
#endif

/// Free conversation practice with on-device AI, at the learner's level.
@MainActor
final class DeerChatSession {
    let level: Level
    let topic: String

    init(level: Level, topic: String) {
        self.level = level
        self.topic = topic
    }

    /// The deer's next turn, or nil if no on-device model can answer right now.
    /// `history` is the chat before this message; `learner` is empty for the opening line.
    func reply(to learner: String, history: [DeerMessage]) async -> DeerReply? {
        let earlier = history.filter { $0.speaker == .deer }.map(\.japanese)
        var first = await generate(DeerChatPrompt.turnPrompt(history: history, learner: learner))
        if let draft = first, DeerChatPrompt.isRepeat(draft.japanese, of: earlier) {
            let second = await generate(DeerChatPrompt.turnPrompt(history: history, learner: learner,
                                                                    retryNote: DeerChatPrompt.retryNote))
            if let second, !DeerChatPrompt.isRepeat(second.japanese, of: earlier) { first = second }
        }
        guard let raw = first else { return nil }
        return DeerChatPrompt.tidy(raw, learner: learner, earlierDeer: earlier)
    }

    private func generate(_ prompt: String) async -> DeerReply? {
        switch TutorTier.current() {
        case .apple:
            return await generateWithApple(prompt)
        case .downloaded(let choice):
            let text = await LocalModelRunner.shared.answer(
                choice, instructions: DeerChatPrompt.instructions(level: level, topic: topic, textFormat: true),
                prompt: prompt, maxTokens: 260)
            return text.flatMap(DeerChatPrompt.parse)
        case .builtIn:
            return nil
        }
    }

    private func generateWithApple(_ prompt: String) async -> DeerReply? {
        #if canImport(FoundationModels)
        if #available(iOS 26.0, macOS 26.0, *) {
            // A fresh session each turn: the prompt already carries the recent chat,
            // so long chats never run out of room.
            let session = LanguageModelSession(instructions: DeerChatPrompt.instructions(level: level, topic: topic, textFormat: false))
            do {
                let response = try await session.respond(to: prompt, generating: DeerTurnOutput.self,
                                                          options: GenerationOptions(temperature: 0.5))
                let out = response.content
                return DeerReply(japanese: out.reply, english: out.english, correction: out.correction,
                                 why: out.why, ideas: out.ideas)
            } catch {
                return nil
            }
        }
        #endif
        return nil
    }
}
