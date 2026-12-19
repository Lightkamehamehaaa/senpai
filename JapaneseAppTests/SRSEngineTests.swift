import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// The FSRS scheduler: four answers, learning steps, daily limits, pausing, directions and stats.
final class SRSEngineTests: XCTestCase {
    let engine = SRSEngine(calendar: TestClock.calendar)
    let now = TestClock.start

    private func minutes(_ n: Double, from date: Date) -> Date { date.addingTimeInterval(n * 60) }

    func testNewCardButtonsShowWhenItComesBack() {
        let state = StudyState()
        XCTAssertEqual(Rating.allCases.map { engine.preview("n5-01", $0, in: state, now: now).intervalText },
                       ["<1m", "<6m", "<10m", "14d"])
        XCTAssertEqual(Rating.allCases.map(\.label), ["Again", "Hard", "Good", "Easy"])
    }

    func testLearningStepsThenGraduation() {
        var state = StudyState()
        let first = engine.rate("n5-01", .good, in: &state, now: now)
        XCTAssertEqual(first.minutes, 10)
        XCTAssertEqual(state.cards["n5-01"]?.state, .learning)
        XCTAssertEqual(state.cards["n5-01"]?.step, 1)
        XCTAssertEqual(state.today?.new, 1, "counts toward today's new cards")

        let later = minutes(10, from: now)
        XCTAssertTrue(engine.isDue("n5-01", in: state, now: later))
        let second = engine.rate("n5-01", .good, in: &state, now: later)
        XCTAssertEqual(second.days, 4, "graduates to about four days")
        XCTAssertEqual(state.cards["n5-01"]?.state, .review)
        XCTAssertEqual(state.cards["n5-01"]?.due, TestClock.days(4, from: later))
        XCTAssertFalse(engine.isDue("n5-01", in: state, now: TestClock.days(3)))
    }

    func testEasyOnANewCardSkipsTheSteps() {
        var state = StudyState()
        let p = engine.rate("n5-02", .easy, in: &state, now: now)
        XCTAssertEqual(p.days, 14)
        XCTAssertEqual(state.cards["n5-02"]?.state, .review)
    }

    func testReviewIntervalsGrowAndStayInOrder() {
        var state = StudyState()
        engine.rate("n5-01", .good, in: &state, now: now)
        engine.rate("n5-01", .good, in: &state, now: minutes(10, from: now))
        let due = TestClock.days(4)
        let days = [Rating.hard, .good, .easy].compactMap { engine.preview("n5-01", $0, in: state, now: due).days }
        XCTAssertEqual(days.count, 3)
        XCTAssertLessThan(days[0], days[1])
        XCTAssertLessThan(days[1], days[2])
        XCTAssertGreaterThan(days[1], 4, "a remembered card is spaced further out")
        let again = engine.preview("n5-01", .again, in: state, now: due)
        XCTAssertEqual(again.minutes, 10, "a forgotten card relearns after ten minutes")
        XCTAssertTrue(again.lapse)
    }

    func testForgettingSixTimesFlagsATrickyCard() {
        var state = StudyState()
        var t = now
        engine.rate("n4-01", .easy, in: &state, now: t)
        for lapse in 1...6 {
            t = state.cards["n4-01"]!.due
            engine.rate("n4-01", .again, in: &state, now: t)
            XCTAssertEqual(state.cards["n4-01"]?.lapses, lapse)
            XCTAssertNotNil(state.missed["n4-01"])
            t = state.cards["n4-01"]!.due
            engine.rate("n4-01", .good, in: &state, now: t)
            XCTAssertEqual(state.cards["n4-01"]?.state, .review)
            XCTAssertNil(state.missed["n4-01"], "remembered again, so off the review list")
        }
        XCTAssertTrue(state.cards["n4-01"]!.leech)
    }

    func testDailyNewLimitAndChosenGroups() {
        var state = StudyState()
        let ids = (1...30).map { "w\($0)" }
        let limits = StudyLimits(newPerDay: 10, reviewsPerDay: 100)
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: now, size: 20, limits: limits).count, 10)
        for id in ids.prefix(10) { engine.rate(id, .easy, in: &state, now: now) }
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: now, size: 20, limits: limits), [],
                       "today's new cards are used up")
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: now, size: 30, limits: limits, chosenGroup: true).count, 20,
                       "a group the learner picks shows all its new cards")
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: TestClock.days(1), size: 20, limits: limits).count, 10,
                       "a new day brings new cards")
    }

    func testLearningAndDueCardsComeFirst() {
        var state = StudyState()
        let ids = ["a", "b", "c", "d"]
        engine.rate("c", .easy, in: &state, now: TestClock.days(-20))
        engine.rate("b", .again, in: &state, now: minutes(-5, from: now))
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: now, size: 4), ["b", "c", "a", "d"])
    }

    func testPauseAndSkipUntilTomorrow() {
        var state = StudyState()
        let ids = ["a", "b", "c"]
        engine.setSuspended("a", true, in: &state, now: now)
        engine.bury("b", in: &state, now: now)
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: now, size: 5), ["c"])
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: TestClock.days(1), size: 5), ["b", "c"], "skipped cards come back tomorrow")
        engine.setSuspended("a", false, in: &state, now: now)
        XCTAssertEqual(engine.lessonQueue(ids, state: state, now: TestClock.days(1), size: 5), ["a", "b", "c"])
    }

    func testBothDirectionsShowOneCardPerWordAndSpaceSiblings() {
        var state = StudyState()
        XCTAssertEqual(SRSEngine.baseID("n5-01~r"), "n5-01")
        XCTAssertTrue(SRSEngine.isReverse("n5-01~r"))
        XCTAssertEqual(SRSEngine.sibling(of: "n5-01"), "n5-01~r")
        XCTAssertEqual(engine.lessonQueue(["a", "a~r", "b", "b~r"], state: state, now: now, size: 4), ["a", "b"])
        engine.rate("a", .easy, in: &state, now: TestClock.days(-30))
        engine.rate("a~r", .easy, in: &state, now: TestClock.days(-30))
        engine.rate("a", .good, in: &state, now: now)
        XCTAssertEqual(state.cards["a~r"]?.buriedDay, engine.dayKey(now), "the other direction waits until tomorrow")
        XCTAssertFalse(engine.isDue("a~r", in: state, now: now))
        XCTAssertTrue(engine.isDue("a~r", in: state, now: TestClock.days(1)))
    }

    func testQuizAnswersAndPractice() {
        var state = StudyState()
        engine.grade("g-n5-01", correct: true, mode: .quiz, in: &state, now: now)
        XCTAssertEqual(state.cards["g-n5-01"]?.state, .review, "a right quiz answer graduates a new item")
        let due = state.cards["g-n5-01"]!.due
        engine.grade("g-n5-01", correct: true, mode: .quiz, in: &state, now: now)
        XCTAssertEqual(state.cards["g-n5-01"]?.due, due, "not due yet, so the schedule stays")
        engine.grade("n5-09", correct: true, mode: .practice, in: &state, now: now)
        XCTAssertNil(state.cards["n5-09"], "practice on a new card doesn't start it")
        engine.grade("g-n5-01", correct: false, mode: .practice, in: &state, now: now)
        XCTAssertEqual(state.cards["g-n5-01"]?.state, .learning, "a miss always counts")
        XCTAssertEqual(state.missed["g-n5-01"]?.count, 1)
        engine.grade("g-n5-01", correct: true, mode: .quiz, in: &state, now: minutes(10, from: now))
        XCTAssertEqual(state.cards["g-n5-01"]?.state, .review)
        XCTAssertNil(state.missed["g-n5-01"])
    }

    func testStatsAndSummary() {
        var state = StudyState()
        let ids = ["a", "b", "c", "d"]
        engine.rate("a", .easy, in: &state, now: now)
        engine.rate("b", .easy, in: &state, now: TestClock.days(-100))
        engine.rate("c", .again, in: &state, now: now)
        let s = engine.stats(ids, state: state, now: now)
        XCTAssertEqual(s, LevelStats(total: 4, new: 1, due: 1, learned: 3, mastered: 0))
        XCTAssertFalse(engine.isDue("d", in: state, now: now), "new cards aren't due")
        XCTAssertTrue(engine.isDue("c", in: state, now: minutes(1, from: now)), "a forgotten card comes back after a minute")

        engine.rate("b", .good, in: &state, now: now)
        let summary = engine.summary(state, allIDs: 10, now: now)
        XCTAssertEqual(summary.reviewedToday, 1)
        XCTAssertEqual(summary.newToday, 2)
        XCTAssertEqual(summary.heatmap.count, 119)
        XCTAssertEqual(summary.forecast.count, 7)
        XCTAssertEqual(summary.counts.new, 7)
        XCTAssertEqual(summary.retention.young, [1, 1])
        XCTAssertEqual(StudyStatsSummary.percent(summary.retention.all), "100%")
        XCTAssertEqual(StudyStatsSummary.percent([0, 0]), "–")
    }

    func testIntervalText() {
        func text(_ d: Int) -> String { RatingPreview(days: d, stability: 1, difficulty: 5, state: .review, step: 0).intervalText }
        XCTAssertEqual(text(4), "4d")
        XCTAssertEqual(text(45), "1.5mo")
        XCTAssertEqual(text(60), "2mo")
        XCTAssertEqual(text(400), "1.1y")
        XCTAssertEqual(RatingPreview(minutes: 10, stability: 1, difficulty: 5, state: .learning, step: 0).intervalText, "<10m")
    }

    func testOlderProgressIsCarriedAcross() throws {
        let json = #"{"cards":{"n5-01":{"box":3,"due":"2026-12-20T00:00:00Z","right":3,"wrong":1},"n5-02":{"box":0,"due":"2026-12-17T00:00:00Z","right":0,"wrong":2}},"log":{"2026-12-16":4},"missed":{}}"#
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let state = try decoder.decode(StudyState.self, from: Data(json.utf8))
        let card = try XCTUnwrap(state.cards["n5-01"])
        XCTAssertEqual(card.state, .review)
        XCTAssertEqual(card.stability, 7)
        XCTAssertEqual(card.box, 3)
        XCTAssertEqual(card.lapses, 1)
        XCTAssertEqual(state.cards["n5-02"]?.state, .learning)
        XCTAssertEqual(state.log["2026-12-16"], 4)
        XCTAssertTrue(state.reviews.isEmpty)

        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let again = try decoder.decode(StudyState.self, from: encoder.encode(state))
        XCTAssertEqual(again, state, "the new format saves and loads")
    }

    func testStreak() {
        var state = StudyState()
        XCTAssertEqual(engine.streak(state, now: now), 0)
        for d in [-3, -2, -1] { engine.rate("x\(d)", .easy, in: &state, now: TestClock.days(d)) }
        XCTAssertEqual(engine.streak(state, now: now), 3, "today not studied yet still keeps yesterday's streak")
        engine.rate("y", .easy, in: &state, now: now)
        XCTAssertEqual(engine.streak(state, now: now), 4)
        XCTAssertEqual(engine.streak(state, now: TestClock.days(2)), 0, "a missed day ends the streak")
        XCTAssertEqual(engine.answeredToday(state, now: now), 1)
        XCTAssertEqual(engine.dayKey(now), "2026-12-17")
    }
}
