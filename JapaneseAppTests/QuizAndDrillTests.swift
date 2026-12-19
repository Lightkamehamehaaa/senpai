import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class QuizAndDrillTests: XCTestCase {
    let content = Fixtures.content

    func testQuizHasTenQuestionsWithFourDistinctOptions() {
        for level in Level.allCases {
            let items = content.vocab(for: level)
            for seed in 1...20 {
                var rng = SeededRandom(seed: UInt64(seed))
                let quiz = QuizBuilder().build(from: items, seen: [], using: &rng)
                XCTAssertEqual(quiz.count, min(10, items.count))
                XCTAssertEqual(Set(quiz.map(\.item.id)).count, quiz.count, "no repeated words")
                for q in quiz {
                    XCTAssertEqual(q.options.count, 4)
                    XCTAssertTrue(q.options.contains(q.item))
                    XCTAssertEqual(Set(q.options.map { q.label(for: $0) }).count, 4, "distinct option text")
                    if q.kind == .picture {
                        XCTAssertNotNil(q.item.image)
                        XCTAssertEqual(q.options.filter { $0.image == q.item.image }.count, 1, "one option matches the picture")
                    }
                }
            }
        }
    }

    func testQuizUsesEveryKindAndSeenWordsFirst() {
        let items = content.vocab(for: .n5)
        var kinds = Set<QuestionKind>()
        for seed in 1...10 {
            var rng = SeededRandom(seed: UInt64(seed))
            let seen: Set<String> = ["n5-20", "n5-21", "n5-22"]
            let quiz = QuizBuilder().build(from: items, seen: seen, using: &rng)
            XCTAssertEqual(Set(quiz.prefix(3).map(\.item.id)), seen)
            kinds.formUnion(quiz.map(\.kind))
        }
        XCTAssertEqual(kinds, Set(QuestionKind.allCases))
    }

    func testDrillChecking() throws {
        let point = try XCTUnwrap(content.grammar.first { p in p.drills.contains { $0.alternatives != nil } })
        let fill = try XCTUnwrap(point.drills.first { $0.type == .fill })
        XCTAssertTrue(DrillChecker.isCorrect(fill, choice: fill.answer!))
        let wrong = try XCTUnwrap(fill.options?.first { $0 != fill.answer })
        XCTAssertFalse(DrillChecker.isCorrect(fill, choice: wrong))

        let order = try XCTUnwrap(point.drills.first { $0.type == .order })
        XCTAssertTrue(DrillChecker.isCorrect(order, order: order.tiles!))
        XCTAssertTrue(DrillChecker.isCorrect(order, order: order.alternatives![0]))
        XCTAssertFalse(DrillChecker.isCorrect(order, order: order.tiles!.reversed()))
        XCTAssertFalse(DrillChecker.isCorrect(order, choice: order.tiles!.joined()), "order drills aren't answered by choice")
        XCTAssertTrue(order.solution.hasSuffix("。"))
        XCTAssertFalse(fill.solution.contains("___"))
    }

    func testShuffledTilesNeverStartSolved() {
        for point in content.grammar {
            for drill in point.drills where drill.type == .order {
                var rng = SeededRandom(seed: 7)
                for _ in 0..<20 {
                    let order = DrillChecker.shuffledTiles(for: drill, using: &rng)
                    XCTAssertEqual(order.sorted(), Array(drill.tiles!.indices))
                    XCTAssertNotEqual(order, Array(drill.tiles!.indices))
                }
            }
        }
    }
}
