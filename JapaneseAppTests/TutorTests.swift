import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// Mistake explanations, guided chats and the AI fallback.
final class TutorTests: XCTestCase {
    let content = Fixtures.content

    func testEveryPhoneGetsATutor() {
        // Whatever the phone, the app always has an answer: AI when ready, built-in otherwise.
        let a = TutorAvailability.current()
        XCTAssertFalse(a.note.isEmpty)
        XCTAssertEqual(a.usesAI, a == .ready)
    }

    func testBuiltInVocabTipNamesBothWords() throws {
        let water = try XCTUnwrap(content.vocabItem("n5-01") ?? content.vocab.first { $0.word == "水" })
        let mountain = try XCTUnwrap(content.vocab.first { $0.word == "山" })
        let q = QuizQuestion(item: water, kind: .meaning, options: [water, mountain])
        let tip = MistakeExplainer.builtIn(for: q, picked: mountain)
        XCTAssertTrue(tip.contains("山") && tip.contains("水") && tip.contains("water") && tip.contains("mountain"))
        let m = MistakeExplainer.mistake(for: q, picked: mountain)
        XCTAssertTrue(m.right.contains("水") && m.chosen.contains("山"))
    }

    func testKanaHints() {
        XCTAssertNotNil(KanaHint.compare("がっこう", "がこう"), "small tsu")
        XCTAssertNotNil(KanaHint.compare("おばあさん", "おばさん"), "long vowel")
        XCTAssertNotNil(KanaHint.compare("かぎ", "かき"), "dakuten")
        XCTAssertNil(KanaHint.compare("かさ", "さか"))
        XCTAssertTrue(KanaHint.isDakutenPair("は", "ぱ"))
        XCTAssertFalse(KanaHint.isDakutenPair("か", "さ"))
    }

    func testBuiltInGrammarTipShowsTheNaturalSentence() throws {
        let point = try XCTUnwrap(content.grammar.first)
        let drill = try XCTUnwrap(point.drills.first)
        let tip = MistakeExplainer.builtIn(for: point, drill: drill, chosen: "を")
        XCTAssertTrue(tip.contains(point.pattern))
        XCTAssertTrue(tip.contains(drill.solution))
    }

    func testDeerRepliesAreParsed() throws {
        let m = try XCTUnwrap(DeerChatPrompt.parse("JP: いいね！何食べたの？\nEN: Nice! What did you eat?\nFIX: \nWHY: \nIDEAS: ラーメン | すし | まだです"))
        XCTAssertEqual(m.japanese, "いいね！何食べたの？")
        XCTAssertEqual(m.english, "Nice! What did you eat?")
        XCTAssertTrue(m.correction.isEmpty)
        XCTAssertEqual(m.ideas, ["ラーメン", "すし", "まだです"])
        XCTAssertEqual(DeerChatPrompt.parse("こんにちは！")?.japanese, "こんにちは！")
        XCTAssertNil(DeerChatPrompt.parse("  "))
    }

    func testGuidedChatsHaveOneNaturalReplyPerTurn() {
        XCTAssertGreaterThanOrEqual(content.chats.count, 6)
        for chat in content.chats {
            XCTAssertFalse(chat.turns.isEmpty, chat.id)
            for turn in chat.turns {
                XCTAssertEqual(turn.replies.map(\.score).sorted(), [0, 1, 2], chat.id)
                XCTAssertFalse(turn.deer.en.isEmpty)
                for r in turn.replies { XCTAssertFalse(r.why.isEmpty) }
            }
            XCTAssertNotNil(content.ruby[chat.turns[0].deer.jp], "\(chat.id) has reading help")
        }
    }
}
