import Foundation

// Goals for the day, rest days that keep a streak, stamps and the weekly summary.
// Everything here is worked out on the device from the learner's own progress. Nothing is sent anywhere.

/// What the learner finished on one day, beyond single answers.
struct DayActivity: Codable, Equatable, Sendable {
    var lessons = 0
    var quizzes = 0
    var grammar = 0
    var readings = 0
}

/// How much has been learned so far, kept at the start of each week to show what the week added.
struct LearnedCounts: Codable, Equatable, Sendable {
    var words = 0
    var kana = 0
    var kanji = 0
    var grammar = 0
    var readings = 0

    static func - (a: LearnedCounts, b: LearnedCounts) -> LearnedCounts {
        LearnedCounts(words: a.words - b.words, kana: a.kana - b.kana, kanji: a.kanji - b.kanji,
                      grammar: a.grammar - b.grammar, readings: a.readings - b.readings)
    }
}

/// Shown on Home the day a saved rest day kept the streak going.
struct RestNote: Codable, Equatable, Sendable {
    var day: String
    var count: Int
}

struct EngagementState: Codable, Equatable, Sendable {
    /// Days a saved rest day covered.
    var restDays: Set<String> = []
    /// Rest days saved for later, at most `EngagementRules.maxRestDays`.
    var restBank = 0
    /// Days a 7-day run saved a rest day, so one day never saves two.
    var restEarned: Set<String> = []
    /// Days the daily goal was reached.
    var stamps: Set<String> = []
    /// Days all three of today's goals were done.
    var allGoalsDone: Set<String> = []
    var activity: [String: DayActivity] = [:]
    /// Learned counts on the first day the app was used in each week, keyed by the Monday.
    var weekStart: [String: LearnedCounts] = [:]
    var bestStreak = 0
    /// The last weekly summary opened, so Home stops offering it.
    var seenWeek: String?
    var restNote: RestNote?
    var onboarded = false

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        restDays = try c.decodeIfPresent(Set<String>.self, forKey: .restDays) ?? []
        restBank = try c.decodeIfPresent(Int.self, forKey: .restBank) ?? 0
        restEarned = try c.decodeIfPresent(Set<String>.self, forKey: .restEarned) ?? []
        stamps = try c.decodeIfPresent(Set<String>.self, forKey: .stamps) ?? []
        allGoalsDone = try c.decodeIfPresent(Set<String>.self, forKey: .allGoalsDone) ?? []
        activity = try c.decodeIfPresent([String: DayActivity].self, forKey: .activity) ?? [:]
        weekStart = try c.decodeIfPresent([String: LearnedCounts].self, forKey: .weekStart) ?? [:]
        bestStreak = try c.decodeIfPresent(Int.self, forKey: .bestStreak) ?? 0
        seenWeek = try c.decodeIfPresent(String.self, forKey: .seenWeek)
        restNote = try c.decodeIfPresent(RestNote.self, forKey: .restNote)
        onboarded = try c.decodeIfPresent(Bool.self, forKey: .onboarded) ?? false
    }
}

/// One of today's three goals.
struct DailyGoal: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let target: Int
    let value: Int
    var done: Bool { value >= target }
}

/// Numbers for one week's summary.
struct WeekSummary: Equatable, Sendable {
    let start: String
    let daysStudied: Int
    let answers: Int
    /// Share of reviews remembered, 0 to 100, or nil with no reviews.
    let remembered: Int?
    let stamps: Int
    let learned: LearnedCounts
}

/// A suggestion for the coming week.
struct NextStep: Equatable, Sendable {
    enum Action: Equatable, Sendable { case review, settings, home, kana, grammar(String), kanji, quiz(Level) }
    let text: String
    let action: Action
}

enum EngagementRules {
    static let maxRestDays = 2
    static let restEvery = 7

    /// Days in a row with answers, ending today or yesterday. Rest days bridge a gap but don't add to the count.
    static func streak(log: [String: Int], rest: Set<String>, now: Date, calendar: Calendar, key: (Date) -> String) -> Int {
        var day = calendar.startOfDay(for: now)
        if (log[key(day)] ?? 0) == 0 { day = calendar.date(byAdding: .day, value: -1, to: day)! }
        var count = 0
        while (log[key(day)] ?? 0) > 0 || rest.contains(key(day)) {
            if (log[key(day)] ?? 0) > 0 { count += 1 }
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        return count
    }

    /// Covers missed days just before today with saved rest days, when there are enough of them
    /// and the day before the gap was a study day. Returns how many were used.
    @discardableResult
    static func applyRest(_ e: inout EngagementState, log: [String: Int], now: Date, calendar: Calendar, key: (Date) -> String) -> Int {
        let restDays = e.restDays
        let studied: (String) -> Bool = { (log[$0] ?? 0) > 0 || restDays.contains($0) }
        var day = calendar.date(byAdding: .day, value: -1, to: calendar.startOfDay(for: now))!
        var gap: [String] = []
        for _ in 0..<3 {
            let k = key(day)
            if studied(k) { break }
            gap.append(k)
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        guard !gap.isEmpty, studied(key(day)), gap.count <= e.restBank else { return 0 }
        e.restDays.formUnion(gap)
        e.restBank -= gap.count
        e.restNote = RestNote(day: key(now), count: gap.count)
        return gap.count
    }

    /// After an answer: stamps the day, saves a rest day every 7 days in a row and keeps the best streak.
    static func afterAnswer(_ e: inout EngagementState, answeredToday: Int, dailyGoal: Int, streak: Int, today: String) {
        if answeredToday >= dailyGoal { e.stamps.insert(today) }
        if streak > 0, streak % restEvery == 0, answeredToday > 0, !e.restEarned.contains(today) {
            e.restEarned.insert(today)
            e.restBank = min(maxRestDays, e.restBank + 1)
        }
        e.bestStreak = max(e.bestStreak, streak)
    }

    /// The goal of the day, then two more picked by the date so they change each day.
    static func goals(day: String, level: Level, dailyGoal: Int, answered: Int, newToday: Int,
                      reviewsToday: Int, activity: DayActivity) -> [DailyGoal] {
        var pool: [DailyGoal] = [
            DailyGoal(id: "new", title: "Learn 5 new cards", target: 5, value: newToday),
            DailyGoal(id: "reviews", title: "Review 20 cards", target: 20, value: reviewsToday),
            DailyGoal(id: "grammar", title: "Finish a grammar practice", target: 1, value: activity.grammar),
            DailyGoal(id: "quiz", title: "Finish a quiz", target: 1, value: activity.quizzes),
            DailyGoal(id: "lessons", title: "Finish 2 lessons", target: 2, value: activity.lessons),
        ]
        if level == .n3 || level == .n2 {
            pool.append(DailyGoal(id: "reading", title: "Read one passage", target: 1, value: activity.readings))
        }
        let h = hash(day)
        let a = pool[Int(h % UInt32(pool.count))]
        var b = pool[Int((h >> 5) % UInt32(pool.count))]
        if b.id == a.id { b = pool[(pool.firstIndex(of: a)! + 1) % pool.count] }
        return [DailyGoal(id: "goal", title: "Reach your goal of \(dailyGoal) cards", target: dailyGoal, value: answered), a, b]
    }

    /// The Monday of the week holding `date`, as a day key.
    static func weekStart(_ date: Date, calendar: Calendar, key: (Date) -> String) -> String {
        let day = calendar.startOfDay(for: date)
        let weekday = calendar.component(.weekday, from: day) // 1 is Sunday
        let back = (weekday + 5) % 7
        return key(calendar.date(byAdding: .day, value: -back, to: day)!)
    }

    static func summary(start: String, log: [String: Int], reviews: [String: ReviewDay], e: EngagementState,
                        current: LearnedCounts, calendar: Calendar, key: (Date) -> String, parse: (String) -> Date?) -> WeekSummary {
        let first = parse(start) ?? .now
        let days = (0..<7).map { key(calendar.date(byAdding: .day, value: $0, to: first)!) }
        let next = key(calendar.date(byAdding: .day, value: 7, to: first)!)
        let before = e.weekStart[start] ?? current
        let after = e.weekStart[next] ?? current
        var answered = 0, remembered = 0
        for d in days {
            if let r = reviews[d] {
                answered += r.young[0] + r.mature[0]
                remembered += r.young[1] + r.mature[1]
            }
        }
        return WeekSummary(start: start,
                           daysStudied: days.filter { (log[$0] ?? 0) > 0 }.count,
                           answers: days.reduce(0) { $0 + (log[$1] ?? 0) },
                           remembered: answered > 0 ? remembered * 100 / answered : nil,
                           stamps: days.filter { e.stamps.contains($0) }.count,
                           learned: after - before)
    }

    /// Up to three plain suggestions, the most useful first.
    static func nextSteps(_ w: WeekSummary, missed: Int, level: Level, hiraganaLeft: Int,
                          nextGrammar: GrammarPoint?, kanjiDayName: String?) -> [NextStep] {
        var out: [NextStep] = []
        if missed >= 5 {
            out.append(NextStep(text: "Clear your Review list first: \(missed) items wait there, and fixing mistakes early makes them stick.", action: .review))
        }
        if let r = w.remembered, r < 80 {
            out.append(NextStep(text: "You remembered \(r)% of reviews. Try 5 new cards a day until that climbs past 85%.", action: .settings))
        }
        if w.daysStudied < 4 {
            out.append(NextStep(text: "Short daily sessions beat one long one. Even 5 cards a day keeps everything fresh.", action: .home))
        }
        if level == .n5, hiraganaLeft > 0 {
            out.append(NextStep(text: "Finish the hiragana: \(hiraganaLeft) left.", action: .kana))
        }
        if let g = nextGrammar, w.learned.grammar < 2 {
            out.append(NextStep(text: "Add a grammar point this week. Next up: \(g.pattern).", action: .grammar(g.id)))
        }
        if let k = kanjiDayName, w.learned.kanji < 5 {
            out.append(NextStep(text: "Learn a kanji day: \(k).", action: .kanji))
        }
        if out.isEmpty {
            out.append(NextStep(text: "Strong week. Keep the pace and try a \(level.name) quiz to check yourself.", action: .quiz(level)))
        }
        return Array(out.prefix(3))
    }

    /// A small, stable hash of a string (Swift's own hash changes between launches).
    static func hash(_ s: String) -> UInt32 {
        var h: UInt32 = 7
        for u in s.unicodeScalars { h = h &* 31 &+ u.value }
        return h
    }
}
