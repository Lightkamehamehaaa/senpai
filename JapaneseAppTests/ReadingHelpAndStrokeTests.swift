import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class ReadingHelpTests: XCTestCase {
    let content = Fixtures.content

    func testEveryLessonLineHasReadingHelp() {
        var lines: [String] = []
        for item in content.vocab { lines += [item.word, item.example.jp] }
        for point in content.grammar {
            lines += point.examples.map(\.jp)
            for drill in point.drills {
                lines += [drill.prompt, drill.answer].compactMap { $0 } + (drill.options ?? []) + (drill.tiles ?? [])
            }
        }
        for item in content.kana { if let example = item.example { lines.append(example) } }
        for line in lines {
            XCTAssertNotNil(content.ruby[line], "no reading help for \(line)")
        }
    }

    func testSegmentsRebuildTheText() {
        for (text, segments) in content.ruby {
            XCTAssertEqual(segments.map(\.text).joined(), text, text)
            for segment in segments where segment.parts != nil {
                XCTAssertFalse(segment.romaji?.isEmpty ?? true, "\(text) word without rōmaji")
            }
        }
    }

    func testKnownReadings() {
        let word = content.ruby["水"]?.first
        XCTAssertEqual(word?.parts?.first?.reading, "みず")
        XCTAssertEqual(word?.romaji, "mizu")
        let sentence = content.ruby["あー、のど渇いた。水ちょうだい。"] ?? []
        XCTAssertEqual(sentence.compactMap(\.romaji).joined(separator: " "), "ā, nodo kawaita. mizu chōdai.")
    }
}

final class StrokeTests: XCTestCase {
    let content = Fixtures.content

    func testStrokeCounts() {
        XCTAssertEqual(content.strokes["学"]?.paths.count, 8)
        XCTAssertEqual(content.strokes["水"]?.paths.count, 4)
        XCTAssertEqual(content.strokes["あ"]?.paths.count, 3)
        for (character, data) in content.strokes {
            XCTAssertEqual(data.paths.count, data.numbers.count, "\(character) numbers")
        }
    }

    func testEveryKanjiAndKanaInTheLessonsHasStrokes() {
        for item in content.vocab {
            for character in item.word.map(String.init) where Content.isKanji(character) {
                XCTAssertNotNil(content.strokes[character], "\(character) in \(item.word)")
            }
        }
        for item in content.kana {
            for character in item.kana.map(String.init) {
                XCTAssertNotNil(content.strokes[character], "\(character) kana")
            }
        }
    }

    func testStrokeCharactersPreferKanji() {
        XCTAssertEqual(content.strokeCharacters(in: "食べる"), ["食"])
        XCTAssertEqual(content.strokeCharacters(in: "学校"), ["学", "校"])
        XCTAssertEqual(content.strokeCharacters(in: "あ"), ["あ"])
    }

    func testEveryStrokeParsesInsideTheBox() {
        for (character, data) in content.strokes {
            for path in data.paths {
                let commands = SVGPath.parse(path)
                XCTAssertGreaterThan(commands.count, 1, "\(character): \(path)")
                guard case .move = commands.first else { return XCTFail("\(character) starts without a move") }
                let box = SVGPath.bounds(commands)
                XCTAssertNotNil(box)
                if let box {
                    XCTAssertGreaterThanOrEqual(box.min.x, -2, character)
                    XCTAssertGreaterThanOrEqual(box.min.y, -2, character)
                    XCTAssertLessThanOrEqual(box.max.x, StrokeData.boxSize + 2, character)
                    XCTAssertLessThanOrEqual(box.max.y, StrokeData.boxSize + 2, character)
                }
            }
        }
    }

    func testParserHandlesRelativeAndSmoothCurves() {
        let commands = SVGPath.parse("M10,20c1,2,3,4,5,6s7-8,9.5-1.5")
        XCTAssertEqual(commands.count, 3)
        XCTAssertEqual(commands[0], .move(PathPoint(x: 10, y: 20)))
        XCTAssertEqual(commands[1], .curve(control1: PathPoint(x: 11, y: 22), control2: PathPoint(x: 13, y: 24), to: PathPoint(x: 15, y: 26)))
        // The smooth curve's first control point mirrors the last one around the current point.
        XCTAssertEqual(commands[2], .curve(control1: PathPoint(x: 17, y: 28), control2: PathPoint(x: 22, y: 18), to: PathPoint(x: 24.5, y: 24.5)))

        let implicitLines = SVGPath.parse("M3 9 19 4 21 15 6 20Z")
        XCTAssertEqual(implicitLines.count, 5)
        XCTAssertEqual(implicitLines[1], .line(PathPoint(x: 19, y: 4)))
        XCTAssertEqual(implicitLines.last, .close)

        XCTAssertEqual(SVGPath.parse("M0 0L.5.5"), [.move(PathPoint(x: 0, y: 0)), .line(PathPoint(x: 0.5, y: 0.5))])
        XCTAssertEqual(SVGPath.parse("M1e1 2E-1h5v-2"), [.move(PathPoint(x: 10, y: 0.2)), .line(PathPoint(x: 15, y: 0.2)), .line(PathPoint(x: 15, y: -1.8))])
    }
}
