import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class KanjiTests: XCTestCase {
    let content = Fixtures.content

    func testKanjiCoursesN5ToN2() {
        XCTAssertEqual(content.kanji.count, 1116)
        XCTAssertEqual(content.kanjiLevels, [.n5, .n4, .n3, .n2])
        XCTAssertEqual(content.kanji(level: .n5).count, 105)
        XCTAssertEqual(content.kanji(level: .n4).count, 203)
        XCTAssertEqual(content.kanji(level: .n3).count, 478)
        XCTAssertEqual(content.kanji(level: .n2).count, 330)
        XCTAssertEqual(content.kanjiUnits(level: .n5).count, 12)
        XCTAssertEqual(content.kanjiUnits(level: .n4).count, 20)
        XCTAssertEqual(content.kanjiUnits(level: .n3).count, 68)
        XCTAssertEqual(content.kanjiUnits(level: .n2).count, 66)
        XCTAssertEqual(Set(content.kanji.map(\.id)).count, 1116, "ids are unique")
        for level in Level.allCases {
            let chars = content.kanji(level: level).map(\.kanji)
            XCTAssertEqual(Set(chars).count, chars.count, "\(level.name) kanji don't repeat")
        }
        XCTAssertEqual(Set(content.kanjiUnits(level: .n3).map(\.week)), Set(1...11))
        XCTAssertEqual(Set(content.kanjiUnits(level: .n2).map(\.week)), Set(1...11))
        for unit in content.kanjiUnits(level: .n2) {
            XCTAssertEqual(content.kanji(unit: unit.id).count, 5, unit.id)
        }
        // N5 and N4 come in numbered lessons, in order.
        for level in [Level.n5, .n4] {
            let lessons = content.kanjiUnits(level: level).compactMap(\.lesson)
            XCTAssertEqual(lessons, Array(1...content.kanjiUnits(level: level).count), level.name)
            XCTAssertTrue(content.kanjiUnits(level: level).allSatisfy { $0.title.hasPrefix("Lesson ") })
        }
        XCTAssertEqual(content.kanjiUnits(level: .n3).first?.lesson, nil)
        XCTAssertEqual(content.kanji(level: .n2).first.map(content.kanjiLevel(of:)), .n2)
        XCTAssertEqual(content.kanji.first?.kanji, "一")
        XCTAssertEqual(content.kanjiItem("kj-001")?.unit, "k5w1d1")
        XCTAssertTrue(Content.isKanji(id: "kj-001"))
        XCTAssertFalse(Content.isKana("kj-001"))
        XCTAssertFalse(Content.isGrammar("kj-001"))
        for unit in content.kanjiUnits {
            XCTAssertFalse(content.kanji(unit: unit.id).isEmpty, unit.id)
        }
    }

    func testOnAndKunReadingsAreLabelledSeparately() {
        for item in content.kanji {
            XCTAssertFalse(item.readings.isEmpty, item.id)
            for r in item.onReadings {
                XCTAssertTrue(r.reading.unicodeScalars.allSatisfy { (0x30A0...0x30FF).contains($0.value) }, "\(item.id) on'yomi in katakana: \(r.reading)")
            }
            for r in item.kunReadings {
                XCTAssertFalse(r.reading.unicodeScalars.contains { (0x30A1...0x30F6).contains($0.value) }, "\(item.id) kun'yomi in hiragana: \(r.reading)")
            }
            XCTAssertEqual(item.onReadings.isEmpty, item.onyomi.isEmpty, item.id)
            XCTAssertEqual(item.kunReadings.isEmpty, item.kunyomi.isEmpty, item.id)
            for r in item.readings {
                if let ex = r.example { XCTAssertTrue(ex.word.contains(item.kanji), "\(item.id) example uses the kanji") }
            }
        }
        let one = content.kanjiItem("kj-001")!
        XCTAssertEqual(one.onReadings.first?.reading, "イチ")
        XCTAssertEqual(one.onReadings.first?.label, "On'yomi")
        XCTAssertEqual(one.kunReadings.first?.label, "Kun'yomi")
    }

    func testEveryKanjiHasReadingsWordsAndStrokes() {
        for item in content.kanji {
            XCTAssertNotNil(content.kanjiUnit(item.unit), item.id)
            XCTAssertFalse(item.meaning.isEmpty, item.id)
            XCTAssertFalse(item.onyomi.isEmpty && item.kunyomi.isEmpty, "\(item.id) has a reading")
            XCTAssertEqual(item.words.count, 2, item.id)
            XCTAssertTrue(item.words.contains { $0.word.contains(item.kanji) }, "\(item.id) word uses the kanji")
            for word in item.words {
                XCTAssertFalse(word.kana.isEmpty || word.meaning.isEmpty, item.id)
            }
            XCTAssertNotNil(content.strokes[item.kanji], "\(item.kanji) stroke order")
        }
    }

    func testKanjiQuizHasOneRightAnswer() {
        var rng = SeededRandom(seed: 11)
        for unit in content.kanjiUnits {
            let items = content.kanji(unit: unit.id)
            let quiz = KanjiQuizBuilder().build(unit: items, week: content.kanji(week: unit.week, level: unit.level),
                                                all: content.kanji(level: unit.level), using: &rng)
            XCTAssertEqual(quiz.count, min(10, items.count), unit.id)
            for q in quiz {
                XCTAssertEqual(q.options.count, 4, unit.id)
                XCTAssertEqual(q.options.filter(q.isCorrect).count, 1, unit.id)
                XCTAssertEqual(Set(q.options.map(\.kanji)).count, 4)
                XCTAssertEqual(Set(q.options.map(\.meaning)).count, 4)
            }
            XCTAssertTrue(quiz.contains { $0.kind == .meaningForKanji } && quiz.contains { $0.kind == .kanjiForMeaning })
            XCTAssertTrue(quiz.allSatisfy { $0.options.allSatisfy { content.kanjiLevel(of: $0) == unit.level } }, "\(unit.id) options stay in its level")
        }
    }
}
