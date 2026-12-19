import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class KanaTests: XCTestCase {
    let content = Fixtures.content

    func testBothScriptsAreComplete() {
        XCTAssertEqual(content.kana(.hiragana).count, 104)
        XCTAssertEqual(content.kana(.katakana).count, 104)
        XCTAssertEqual(content.kanaGroups.count, 20)
        XCTAssertEqual(Set(content.kana.map(\.id)).count, content.kana.count, "ids are unique")
        for group in content.kanaGroups {
            XCTAssertEqual(content.kana(.hiragana, group: group.id).count,
                           content.kana(.katakana, group: group.id).count, group.id)
        }
        XCTAssertEqual(content.kanaItem("h-vowels-1")?.kana, "あ")
        XCTAssertEqual(content.kanaItem("k-vowels-1")?.kana, "ア")
        XCTAssertTrue(Content.isKana("h-k-1"))
        XCTAssertFalse(Content.isKana("n5-01"))
        XCTAssertFalse(Content.isKana("g-n5-01"))
    }

    func testEveryKanaHasRomajiAndExamplesAreWhole() {
        for item in content.kana {
            XCTAssertFalse(item.romaji.isEmpty, item.id)
            XCTAssertEqual(item.id.hasPrefix("h-"), item.script == .hiragana, item.id)
            if let example = item.example {
                XCTAssertTrue(example.contains(item.kana) || example.contains(item.kana.prefix(1)), "\(item.id) example uses its kana")
                XCTAssertFalse(item.exampleRomaji?.isEmpty ?? true, item.id)
                XCTAssertFalse(item.exampleMeaning?.isEmpty ?? true, item.id)
            }
        }
    }

    func testKanaQuizOptionsHaveOneRightSound() {
        var rng = SeededRandom(seed: 7)
        for script in KanaScript.allCases {
            let pool = content.kana(script)
            for group in content.kanaGroups {
                let items = content.kana(script, group: group.id)
                let quiz = KanaQuizBuilder().build(group: items, script: pool, using: &rng)
                XCTAssertGreaterThanOrEqual(quiz.count, min(10, max(items.count, 5)), group.id)
                for question in quiz {
                    XCTAssertEqual(question.options.count, 4, question.id)
                    XCTAssertEqual(Set(question.options.map(\.romaji)).count, 4, "\(question.id) sounds differ")
                    XCTAssertEqual(question.options.filter(question.isCorrect).count, 1, question.id)
                    XCTAssertTrue(question.options.allSatisfy { $0.script == script }, question.id)
                }
            }
        }
    }

    func testKanaPicturesExist() throws {
        let names = Set(content.kana.compactMap(\.image))
        XCTAssertFalse(names.isEmpty)
        let assets = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("JapaneseApp/Assets.xcassets/Art")
        guard FileManager.default.fileExists(atPath: assets.path) else {
            throw XCTSkip("Source folder not available on this device")
        }
        for name in names {
            XCTAssertTrue(FileManager.default.fileExists(atPath: assets.appendingPathComponent("\(name).imageset").path), name)
        }
    }
}
