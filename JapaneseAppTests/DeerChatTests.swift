import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// Free chat with the deer: the prompt, corrections and repeat checks.
/// These use the cases from a real test chat on an iPhone (19 December 2026).
final class DeerChatTests: XCTestCase {
    let deerLines = ["良いですね！どこにある大きな神社ですか？", "良いですね！どんな神社ですか？"]

    // MARK: Corrections

    func testRealMistakeKeepsItsCorrection() {
        let raw = DeerReply(japanese: "東京なら浅草の浅草寺がおすすめです。どんなところが好きですか？",
                            correction: "東京で見るところを勧めてください。",
                            why: "Use ところ for places to see, and 勧めて for recommend.")
        let r = DeerChatPrompt.tidy(raw, learner: "東京で見ること進めください", earlierDeer: deerLines)
        XCTAssertEqual(r.correction, "東京で見るところを勧めてください。")
        XCTAssertFalse(r.why.isEmpty)
    }

    func testDeerCantCorrectItsOwnLine() {
        // The bug: the hint offered the deer's own question with and without "!".
        let raw = DeerReply(japanese: "良いですね！どんな神社ですか？", correction: "どんな神社ですか！", why: "")
        let r = DeerChatPrompt.tidy(raw, learner: "神社です", earlierDeer: deerLines)
        XCTAssertTrue(r.correction.isEmpty)
        XCTAssertTrue(r.why.isEmpty)
    }

    func testDidYouSayHintsAreDropped() {
        let raw = DeerReply(japanese: "東京ですか！", correction: "Did you say \"東京ですか！\" or \"東京ですか\"?", why: "")
        XCTAssertTrue(DeerChatPrompt.tidy(raw, learner: "東京です", earlierDeer: []).correction.isEmpty)
    }

    func testNoCorrectionWhenItOnlyChangesPunctuation() {
        let raw = DeerReply(japanese: "そうなんだ。", correction: "京都の中です。", why: "Add a full stop.")
        XCTAssertTrue(DeerChatPrompt.tidy(raw, learner: "京都の中です", earlierDeer: []).correction.isEmpty)
    }

    func testNoCorrectionOnTheOpeningLine() {
        let raw = DeerReply(japanese: "こんにちは！", correction: "こんにちは。", why: "x")
        XCTAssertTrue(DeerChatPrompt.tidy(raw, learner: "", earlierDeer: []).correction.isEmpty)
    }

    func testUnrelatedCorrectionIsDropped() {
        let raw = DeerReply(japanese: "いいね。", correction: "明日は雨が降るでしょう。", why: "")
        XCTAssertTrue(DeerChatPrompt.tidy(raw, learner: "すしが好き", earlierDeer: []).correction.isEmpty)
    }

    func testEmptyMarkersMeanNoCorrection() {
        for empty in ["none", "なし", "\"\"", "-"] {
            XCTAssertEqual(DeerChatPrompt.cleanFix(empty), "", empty)
        }
        XCTAssertEqual(DeerChatPrompt.cleanFix("「東京に行きたいです」"), "東京に行きたいです")
    }

    // MARK: Repeats

    func testRepeatsAreSpotted() {
        XCTAssertTrue(DeerChatPrompt.isRepeat("良いですね！どんな神社ですか？", of: deerLines))
        XCTAssertTrue(DeerChatPrompt.isRepeat("良いですね。どんな神社ですか", of: deerLines), "punctuation doesn't hide a repeat")
        XCTAssertFalse(DeerChatPrompt.isRepeat("東京なら明治神宮がおすすめです。", of: deerLines))
        XCTAssertFalse(DeerChatPrompt.isRepeat("", of: deerLines))
    }

    // MARK: Prompt

    func testPromptCarriesTheChatAndTheNewMessage() {
        let history = [DeerMessage(speaker: .deer, japanese: deerLines[1]),
                       DeerMessage(speaker: .learner, japanese: "神社です")]
        let p = DeerChatPrompt.turnPrompt(history: history, learner: "東京で見ること進めください")
        XCTAssertTrue(p.contains("Senpai: 良いですね！どんな神社ですか？"))
        XCTAssertTrue(p.contains("Learner: 神社です"))
        XCTAssertTrue(p.contains("Learner's latest message: 東京で見ること進めください"))
        XCTAssertTrue(p.contains("don't repeat"))
        XCTAssertFalse(p.contains("Start the chat"))
        XCTAssertTrue(DeerChatPrompt.turnPrompt(history: history, learner: "x", retryNote: DeerChatPrompt.retryNote).contains("repeated"))
    }

    func testOpeningPromptAndHistoryLimit() {
        XCTAssertTrue(DeerChatPrompt.turnPrompt(history: [], learner: "").contains("Start the chat"))
        let long = (0..<30).map { DeerMessage(speaker: $0 % 2 == 0 ? .deer : .learner, japanese: "line\($0)") }
        let p = DeerChatPrompt.turnPrompt(history: long, learner: "hi")
        XCTAssertFalse(p.contains(": line0\n"), "old messages drop off")
        XCTAssertTrue(p.contains("Learner: line29"))
    }

    func testInstructionsAskToAnswerRequestsAndMatchTheLevel() {
        let i = DeerChatPrompt.instructions(level: .n3, topic: "travel in Japan", textFormat: false)
        XCTAssertTrue(i.contains("JLPT N3"))
        XCTAssertTrue(i.contains("recommendations"))
        XCTAssertTrue(i.contains(Level.n3.chatStyle))
        XCTAssertTrue(i.contains("Never correct your own lines"))
        XCTAssertFalse(i.contains("IDEAS:"))
        XCTAssertTrue(DeerChatPrompt.instructions(level: .n5, topic: "x", textFormat: true).contains("IDEAS:"))
        XCTAssertNotEqual(Level.n5.chatStyle, Level.n2.chatStyle)
    }

    // MARK: Ideas

    func testIdeasAreTidied() {
        let raw = DeerReply(japanese: "何が好き？", ideas: ["「すしが好き」", "すしが好き", "", "ラーメンかな", "何が好き？", "まだわからない"])
        XCTAssertEqual(DeerChatPrompt.tidy(raw, learner: "", earlierDeer: []).ideas, ["すしが好き", "ラーメンかな", "まだわからない"])
    }
}
