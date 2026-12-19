import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// Streaks with rest days, goals, stamps and the weekly summary.
final class EngagementTests: XCTestCase {
    private let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "UTC")!
        return c
    }()
    private lazy var formatter: DateFormatter = {
        let f = DateFormatter()
        f.calendar = calendar
        f.timeZone = calendar.timeZone
        f.locale = Locale(identifier: "en_US_POSIX")
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()
    private func key(_ d: Date) -> String { formatter.string(from: d) }
    private func day(_ s: String) -> Date { formatter.date(from: s)! }

    func testStreakCountsStudyDaysAndBridgesRestDays() {
        let log = ["2026-12-14": 5, "2026-12-15": 3, "2026-12-17": 8]
        let now = day("2026-12-17")
        XCTAssertEqual(EngagementRules.streak(log: log, rest: [], now: now, calendar: calendar, key: key), 1)
        XCTAssertEqual(EngagementRules.streak(log: log, rest: ["2026-12-16"], now: now, calendar: calendar, key: key), 3)
        // Nothing yet today: the streak still runs from yesterday.
        XCTAssertEqual(EngagementRules.streak(log: log, rest: ["2026-12-16"], now: day("2026-12-18"), calendar: calendar, key: key), 3)
    }

    func testApplyRestCoversAGapOnlyWithEnoughSavedDays() {
        let log = ["2026-12-15": 4]
        var e = EngagementState()
        e.restBank = 1
        // Two missed days but only one saved: nothing is used.
        XCTAssertEqual(EngagementRules.applyRest(&e, log: log, now: day("2026-12-18"), calendar: calendar, key: key), 0)
        XCTAssertEqual(e.restBank, 1)
        // One missed day: it is covered and noted.
        XCTAssertEqual(EngagementRules.applyRest(&e, log: log, now: day("2026-12-17"), calendar: calendar, key: key), 1)
        XCTAssertEqual(e.restBank, 0)
        XCTAssertTrue(e.restDays.contains("2026-12-16"))
        XCTAssertEqual(e.restNote, RestNote(day: "2026-12-17", count: 1))
    }

    func testAfterAnswerStampsAndEarnsARestDayEverySevenDays() {
        var e = EngagementState()
        EngagementRules.afterAnswer(&e, answeredToday: 4, dailyGoal: 10, streak: 6, today: "d6")
        XCTAssertTrue(e.stamps.isEmpty)
        XCTAssertEqual(e.restBank, 0)
        EngagementRules.afterAnswer(&e, answeredToday: 10, dailyGoal: 10, streak: 7, today: "d7")
        XCTAssertTrue(e.stamps.contains("d7"))
        XCTAssertEqual(e.restBank, 1)
        // A second answer the same day earns nothing more.
        EngagementRules.afterAnswer(&e, answeredToday: 11, dailyGoal: 10, streak: 7, today: "d7")
        XCTAssertEqual(e.restBank, 1)
        EngagementRules.afterAnswer(&e, answeredToday: 1, dailyGoal: 10, streak: 14, today: "d14")
        EngagementRules.afterAnswer(&e, answeredToday: 1, dailyGoal: 10, streak: 21, today: "d21")
        XCTAssertEqual(e.restBank, EngagementRules.maxRestDays)
        XCTAssertEqual(e.bestStreak, 21)
    }

    func testGoalsAreStableForADayAndDistinct() {
        let a = EngagementRules.goals(day: "2026-12-18", level: .n5, dailyGoal: 10, answered: 3, newToday: 0, reviewsToday: 0, activity: DayActivity())
        let b = EngagementRules.goals(day: "2026-12-18", level: .n5, dailyGoal: 10, answered: 3, newToday: 0, reviewsToday: 0, activity: DayActivity())
        XCTAssertEqual(a, b)
        XCTAssertEqual(a.count, 3)
        XCTAssertEqual(a[0].id, "goal")
        XCTAssertEqual(Set(a.map(\.id)).count, 3)
        XCTAssertFalse(a.contains { $0.id == "reading" }, "Reading goals are for N3 and N2")
    }

    func testWeekStartsOnMonday() {
        XCTAssertEqual(EngagementRules.weekStart(day("2026-12-18"), calendar: calendar, key: key), "2026-12-14")
        XCTAssertEqual(EngagementRules.weekStart(day("2026-12-14"), calendar: calendar, key: key), "2026-12-14")
        XCTAssertEqual(EngagementRules.weekStart(day("2026-12-20"), calendar: calendar, key: key), "2026-12-14")
    }

    func testSummaryCountsDaysRetentionAndWhatWasLearned() {
        var e = EngagementState()
        e.weekStart["2026-12-14"] = LearnedCounts(words: 10, kana: 46, kanji: 0, grammar: 2, readings: 0)
        e.stamps = ["2026-12-15"]
        var r = ReviewDay()
        r.young = [8, 6]
        r.mature = [2, 2]
        let w = EngagementRules.summary(start: "2026-12-14", log: ["2026-12-15": 12, "2026-12-16": 4, "2026-12-22": 9],
                                        reviews: ["2026-12-15": r], e: e,
                                        current: LearnedCounts(words: 25, kana: 46, kanji: 3, grammar: 3, readings: 0),
                                        calendar: calendar, key: key, parse: { self.formatter.date(from: $0) })
        XCTAssertEqual(w.daysStudied, 2)
        XCTAssertEqual(w.answers, 16)
        XCTAssertEqual(w.remembered, 80)
        XCTAssertEqual(w.stamps, 1)
        XCTAssertEqual(w.learned, LearnedCounts(words: 15, kana: 0, kanji: 3, grammar: 1, readings: 0))
    }

    func testNextStepsPutReviewFirstAndCapAtThree() {
        let w = WeekSummary(start: "2026-12-14", daysStudied: 2, answers: 20, remembered: 60, stamps: 0, learned: LearnedCounts())
        let steps = EngagementRules.nextSteps(w, missed: 9, level: .n5, hiraganaLeft: 10, nextGrammar: nil, kanjiDayName: nil)
        XCTAssertEqual(steps.count, 3)
        XCTAssertEqual(steps.first?.action, .review)
        XCTAssertEqual(steps[1].action, .settings)
        let strong = WeekSummary(start: "2026-12-14", daysStudied: 6, answers: 200, remembered: 92, stamps: 5,
                                 learned: LearnedCounts(words: 30, kana: 0, kanji: 10, grammar: 3, readings: 1))
        XCTAssertEqual(EngagementRules.nextSteps(strong, missed: 0, level: .n4, hiraganaLeft: 0, nextGrammar: nil, kanjiDayName: nil).map(\.action), [.quiz(.n4)])
    }

    func testOldSavedProgressDecodesWithEmptyEngagement() throws {
        let old = Data("{}".utf8)
        let e = try JSONDecoder().decode(EngagementState.self, from: old)
        XCTAssertEqual(e, EngagementState())
        XCTAssertFalse(e.onboarded)
    }

    func testLabelLanguageTitles() {
        XCTAssertEqual(LabelLanguage.both.title("文法", "Grammar"), "文法 Grammar")
        XCTAssertEqual(LabelLanguage.english.title("文法", "Grammar"), "Grammar")
    }
}
