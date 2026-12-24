import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// N3 reading, the N5 mock test, the kanji-level setting, word highlights, typed answers,
/// card colours and the sound effects.
final class FeatureTests: XCTestCase {
    let content = Fixtures.content

    // MARK: Reading

    func testReadingSectionFollowsItsFourParts() {
        let reading = content.reading
        XCTAssertEqual(reading.parts.map(\.id), ["r1", "r2", "r3", "r4"])
        XCTAssertEqual(reading.passages.count, 36)
        XCTAssertEqual(Set(reading.passages.map(\.id)).count, 36, "passage ids are unique")
        for part in reading.parts {
            XCTAssertFalse(content.passages(part: part.id).isEmpty, "\(part.id) has passages")
        }
        for p in reading.passages {
            XCTAssertFalse(p.paragraphs.flatMap { $0 }.isEmpty, "\(p.id) has text")
            XCTAssertFalse(p.questions.isEmpty, "\(p.id) has questions")
            for q in p.questions {
                XCTAssertGreaterThanOrEqual(q.options.count, 3)
                XCTAssertTrue(q.options.indices.contains(q.answer), "\(p.id) answer in range")
                XCTAssertEqual(Set(q.options).count, q.options.count, "\(p.id) options differ")
                XCTAssertFalse(q.explanation.isEmpty)
            }
        }
        let charts = reading.passages.compactMap(\.chart)
        XCTAssertFalse(charts.isEmpty, "the finding-information texts include a chart")
        XCTAssertTrue(charts.allSatisfy { !$0.rows.isEmpty })
        XCTAssertNotNil(content.passage(reading.passages[0].id))
    }

    // MARK: Mock test

    func testN5MockTestIsLaidOutLikeTheExam() throws {
        let test = try XCTUnwrap(content.mockTest("n5-mock-1"))
        XCTAssertEqual(test.level, .n5)
        XCTAssertEqual(test.questionCount, 43)
        XCTAssertEqual(test.sections.map(\.id), ["moji", "bunpo"])
        XCTAssertEqual(test.sections.map(\.minutes), [20, 40])
        let sectionIDs = Set(test.sections.map(\.id))
        for part in test.parts {
            XCTAssertTrue(sectionIDs.contains(part.section), "\(part.id) belongs to a section")
            XCTAssertTrue(["m", "g", "r"].contains(String(part.id.prefix(1))), "\(part.id) scores under vocabulary, grammar or reading")
            XCTAssertFalse(part.questions.isEmpty)
            if part.kind == .reading || part.kind == .cloze { XCTAssertFalse(part.passages.isEmpty, "\(part.id) has its text") }
            for q in part.questions {
                XCTAssertEqual(q.options.count, 4, "\(part.id) has four choices")
                XCTAssertTrue(q.options.indices.contains(q.answer))
                XCTAssertFalse(q.promptText.isEmpty)
                if let p = q.passage { XCTAssertTrue(part.passages.indices.contains(p)) }
            }
        }
        let answers = test.parts.flatMap(\.questions).map(\.answer)
        XCTAssertGreaterThan(Set(answers).count, 2, "right answers are spread across the choices")
    }

    // MARK: Kanji level

    private func exampleSegments() throws -> [RubySegment] {
        try XCTUnwrap(content.ruby[KanjiLevelSetting.example])
    }

    func testKanjiAboveTheLevelAreShownInKana() throws {
        let segments = try exampleSegments()
        let levels = content.kanjiFirstLevel
        XCTAssertEqual(levels["見"], .n5)
        XCTAssertEqual(levels["窓"], .n3)
        XCTAssertEqual(levels["士"], .n2)
        func shown(_ s: KanjiLevelSetting) -> String { KanjiLevelFilter(firstLevel: levels, setting: s).apply(segments) }
        XCTAssertEqual(shown(.kana), "みて！まどからふじさんがみえるよ。")
        XCTAssertEqual(shown(.n5), "見て！まどからふじさんが見えるよ。")
        XCTAssertEqual(shown(.n3), "見て！窓からふじさんが見えるよ。")
        XCTAssertEqual(shown(.n2), KanjiLevelSetting.example)
        XCTAssertEqual(shown(.all), KanjiLevelSetting.example)
        XCTAssertFalse(KanjiLevelFilter(firstLevel: levels, setting: .all).isActive)
        XCTAssertTrue(KanjiLevelFilter(firstLevel: [:], setting: .n2).tooHard("鬱"), "kanji the app doesn't teach count as above N2")
    }

    // MARK: Word highlight

    func testTargetWordIsFoundEvenWhenConjugated() throws {
        let sentence = "朝ご飯を食べました。"
        let r = try XCTUnwrap(WordHighlight.range(of: "食べる", in: sentence))
        XCTAssertEqual(String(sentence[r]), "食べ")
        let whole = try XCTUnwrap(WordHighlight.range(of: "朝ご飯", in: sentence))
        XCTAssertEqual(String(sentence[whole]), "朝ご飯")
        XCTAssertNil(WordHighlight.range(of: "飲む", in: sentence))
        let item = try XCTUnwrap(content.vocabItem("n5-07"))
        XCTAssertNotNil(WordHighlight.range(of: item.word, in: item.example.jp))
    }

    func testEveryExampleHighlightsItsWord() {
        let missing = content.vocab.filter { WordHighlight.range(of: $0.word, in: $0.example.jp) == nil }
        XCTAssertLessThanOrEqual(missing.count, content.vocab.count / 20,
                                 "most examples show their word in colour: \(missing.prefix(5).map(\.word))")
    }

    // MARK: Typed answers

    func testTypedAnswersAcceptKanaKanjiAndRomaji() throws {
        let item = try XCTUnwrap(content.vocabItem("n5-07"))
        XCTAssertEqual(item.word, "食べる")
        for typed in ["食べる", "たべる", "タベル", "taberu", " Taberu ", "たべる。"] {
            XCTAssertTrue(TypedAnswer.isCorrect(typed, for: item), typed)
        }
        for typed in ["", "のむ", "nomu", "食べ"] {
            XCTAssertFalse(TypedAnswer.isCorrect(typed, for: item), typed)
        }
        XCTAssertEqual(TypedAnswer.toHiragana("カタカナ"), "かたかな")
        XCTAssertEqual(TypedAnswer.normalizeRomaji("Tōkyō"), TypedAnswer.normalizeRomaji("toukyou"))
    }

    // MARK: Card colours

    func testCardColoursAreReadableAndMatchTheDemo() {
        for c in CardColor.palette {
            XCTAssertGreaterThanOrEqual(c.contrastWithWhite, 4.5, "\(c.romaji) keeps white text readable")
        }
        XCTAssertEqual(CardColor.of("n5-01").romaji, "ai")
        XCTAssertEqual(CardColor.of("kj-001").romaji, "wakatake")
        XCTAssertEqual(CardColor.of("n3-100").romaji, "ai")
        XCTAssertEqual(CardColor.of("n5-01~r"), CardColor.of("n5-01"), "both directions share a colour")
    }

    // MARK: Kanji readings

    func testEveryKanjiHasLabelledReadings() {
        for item in content.kanji {
            XCTAssertFalse(item.readings.isEmpty, "\(item.kanji) has readings")
            XCTAssertEqual(item.onReadings.count + item.kunReadings.count, item.readings.count)
        }
    }

    // MARK: Sound effects

    func testSoundEffectsAreMadeInCodeAndDontClip() {
        // The same notes the app plays: the correct bell, the celebration chime and the wrong-answer clack.
        let bell = SoundEffects.bell(notes: [1318.5], length: 0.9, rate: 22_050)
        let chime = SoundEffects.bell(notes: [1046.5, 1318.5, 1568.0], length: 1.4, rate: 22_050)
        let clack = SoundEffects.clack(pitch: 520, length: 0.12, level: 0.55, rate: 22_050)
        for samples in [bell, chime, clack] {
            XCTAssertFalse(samples.isEmpty)
            XCTAssertTrue(samples.allSatisfy(\.isFinite))
            let peak = samples.map { abs($0) }.max() ?? 0
            XCTAssertGreaterThan(peak, 0.05, "loud enough to hear")
            XCTAssertLessThan(peak, 1, "never clips")
        }
        XCTAssertEqual(clack.count, Int(0.12 * 22_050))
        let loud = SoundEffects.clack(pitch: 420, length: 0.12, level: 3, rate: 22_050)
        XCTAssertLessThan(loud.map { abs($0) }.max() ?? 0, 1, "even a loud setting is held under full scale")
    }

    // MARK: Review button hint

    func testRateHintExplainsEveryButton() {
        XCTAssertEqual(Rating.allCases.count, 4)
        for r in Rating.allCases { XCTAssertFalse(r.meaning.isEmpty, r.label) }
        XCTAssertTrue(Rating.hintNote.contains("gaps grow"))
        #if !canImport(JapaneseCore)
        XCTAssertEqual(AppModel.Keys.seenRateHint, "seenRateHint")
        #endif
    }
}
