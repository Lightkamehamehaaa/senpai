import Foundation

// Scheduler: FSRS-4.5, written for this app from the published formulas of the
// open-spaced-repetition project (MIT licence). No code was copied from Anki or any other app.
// Each card keeps a stability (days until recall drops to 90%), a difficulty (1 to 10), a state,
// its lapses and when it is due. New and forgotten cards go through short learning steps first.

enum CardState: String, Codable, Hashable, Sendable {
    case new, learning, review
}

/// The four answers, as in most spaced-repetition apps.
enum Rating: Int, CaseIterable, Codable, Sendable {
    case again = 1, hard, good, easy

    var label: String {
        switch self {
        case .again: "Again"
        case .hard: "Hard"
        case .good: "Good"
        case .easy: "Easy"
        }
    }

    /// One plain line on what pressing this button says about the card, for the first-time hint.
    var meaning: String {
        switch self {
        case .again: "You forgot it, so it comes back in a few minutes."
        case .hard: "You got it, but it took effort."
        case .good: "You knew it."
        case .easy: "It came to you instantly."
        }
    }

    /// The closing line of the hint on the four buttons.
    static let hintNote = "The time under each button is when you'll see that card again. The gaps grow each time you get a card right."
}

/// Progress on one card (a word, a word's reverse card, a kana, a kanji or a grammar point).
struct CardProgress: Codable, Hashable, Sendable {
    var due: Date
    var right: Int = 0
    var wrong: Int = 0
    var stability: Double = 0
    var difficulty: Double = 5
    var state: CardState = .learning
    /// Index into the learning steps while the card is in learning.
    var step: Int = 0
    var lapses: Int = 0
    var reps: Int = 0
    /// When the card was last reviewed after graduating.
    var last: Date?
    /// True while a forgotten review card goes through its relearning step.
    var wasReview: Bool = false
    /// Forgotten six times or more: shown as "Tricky".
    var leech: Bool = false
    /// Paused by the learner until they resume it.
    var suspended: Bool = false
    /// Skipped until tomorrow: the day key it was skipped on.
    var buriedDay: String?

    init(due: Date) { self.due = due }

    /// Five steps for the progress dots and colours, worked out from the state and stability.
    var box: Int {
        switch state {
        case .new: 0
        case .learning: 1
        case .review: stability >= 21 ? 5 : stability >= 14 ? 4 : stability >= 7 ? 3 : 2
        }
    }

    var isMature: Bool { state == .review && stability >= 21 }

    enum CodingKeys: String, CodingKey {
        case due, right, wrong, stability, difficulty, state, step, lapses, reps, last, wasReview, leech, suspended, buriedDay
    }
    private enum LegacyKeys: String, CodingKey { case box }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        due = try c.decode(Date.self, forKey: .due)
        right = try c.decodeIfPresent(Int.self, forKey: .right) ?? 0
        wrong = try c.decodeIfPresent(Int.self, forKey: .wrong) ?? 0
        if let s = try c.decodeIfPresent(Double.self, forKey: .stability) {
            stability = s
            difficulty = try c.decodeIfPresent(Double.self, forKey: .difficulty) ?? 5
            state = try c.decodeIfPresent(CardState.self, forKey: .state) ?? .review
            step = try c.decodeIfPresent(Int.self, forKey: .step) ?? 0
            lapses = try c.decodeIfPresent(Int.self, forKey: .lapses) ?? 0
            reps = try c.decodeIfPresent(Int.self, forKey: .reps) ?? 0
            last = try c.decodeIfPresent(Date.self, forKey: .last)
            wasReview = try c.decodeIfPresent(Bool.self, forKey: .wasReview) ?? false
            leech = try c.decodeIfPresent(Bool.self, forKey: .leech) ?? false
            suspended = try c.decodeIfPresent(Bool.self, forKey: .suspended) ?? false
            buriedDay = try c.decodeIfPresent(String.self, forKey: .buriedDay)
        } else {
            // A record saved by the older five-step scheduler: carry it across.
            let legacy = try decoder.container(keyedBy: LegacyKeys.self)
            let oldBox = min(5, max(0, try legacy.decodeIfPresent(Int.self, forKey: .box) ?? 0))
            let days = [0, 1, 3, 7, 14, 30][oldBox]
            stability = days > 0 ? Double(days) : 0.5
            difficulty = 5
            state = oldBox > 0 ? .review : .learning
            lapses = wrong
            reps = right + wrong
            last = due.addingTimeInterval(-Double(days) * 86_400)
        }
    }

    func encode(to encoder: Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(due, forKey: .due)
        try c.encode(right, forKey: .right)
        try c.encode(wrong, forKey: .wrong)
        try c.encode(stability, forKey: .stability)
        try c.encode(difficulty, forKey: .difficulty)
        try c.encode(state, forKey: .state)
        try c.encode(step, forKey: .step)
        try c.encode(lapses, forKey: .lapses)
        try c.encode(reps, forKey: .reps)
        try c.encodeIfPresent(last, forKey: .last)
        try c.encode(wasReview, forKey: .wasReview)
        try c.encode(leech, forKey: .leech)
        try c.encode(suspended, forKey: .suspended)
        try c.encodeIfPresent(buriedDay, forKey: .buriedDay)
    }
}

/// Something answered wrongly, kept until it is answered right.
struct MissRecord: Codable, Hashable, Sendable {
    var count: Int
    var last: Date
}

/// New cards and reviews started today, for the daily limits.
struct DayCount: Codable, Equatable, Sendable {
    var day: String
    var new: Int = 0
    var reviews: Int = 0

    init(day: String, new: Int = 0, reviews: Int = 0) {
        self.day = day; self.new = new; self.reviews = reviews
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        day = try c.decode(String.self, forKey: .day)
        new = try c.decodeIfPresent(Int.self, forKey: .new) ?? 0
        reviews = try c.decodeIfPresent(Int.self, forKey: .reviews) ?? 0
    }
}

/// One day of answers, for the stats screen.
struct ReviewDay: Codable, Equatable, Sendable {
    /// Young review cards answered and remembered.
    var young = [0, 0]
    /// Mature review cards (stability 21 days or more) answered and remembered.
    var mature = [0, 0]
    var learning = 0
    var new = 0

    init() {}

    /// Missing fields, or a pair saved with the wrong length, read as zeros instead of failing the whole file.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        young = Self.pair(try c.decodeIfPresent([Int].self, forKey: .young))
        mature = Self.pair(try c.decodeIfPresent([Int].self, forKey: .mature))
        learning = try c.decodeIfPresent(Int.self, forKey: .learning) ?? 0
        new = try c.decodeIfPresent(Int.self, forKey: .new) ?? 0
    }

    static func pair(_ values: [Int]?) -> [Int] {
        let v = values ?? []
        return [v.count > 0 ? v[0] : 0, v.count > 1 ? v[1] : 0]
    }
}

/// Best and last score on a mock test or a reading set.
struct ScoreRecord: Codable, Equatable, Sendable {
    var best: Int
    var total: Int
    var last: Int
    var date: Date
    /// Score per section id, as right answers out of questions.
    var sections: [String: [Int]] = [:]

    init(best: Int, total: Int, last: Int, date: Date, sections: [String: [Int]] = [:]) {
        self.best = best; self.total = total; self.last = last; self.date = date; self.sections = sections
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        best = try c.decodeIfPresent(Int.self, forKey: .best) ?? 0
        total = try c.decodeIfPresent(Int.self, forKey: .total) ?? 0
        last = try c.decodeIfPresent(Int.self, forKey: .last) ?? 0
        date = try c.decodeIfPresent(Date.self, forKey: .date) ?? .distantPast
        sections = try c.decodeIfPresent([String: [Int]].self, forKey: .sections) ?? [:]
    }
}

/// Everything the learner has done. Saved as JSON by `ProgressStore`.
struct StudyState: Codable, Equatable, Sendable {
    var cards: [String: CardProgress] = [:]
    /// Answers given per day, keyed "yyyy-MM-dd" in the learner's calendar.
    var log: [String: Int] = [:]
    var missed: [String: MissRecord] = [:]
    var today: DayCount?
    var reviews: [String: ReviewDay] = [:]
    var mock: [String: ScoreRecord] = [:]
    var reading: [String: ScoreRecord] = [:]
    /// Best scores on the story questions.
    var stories: [String: ScoreRecord] = [:]
    /// Goals, rest days, stamps and weekly snapshots.
    var engagement = EngagementState()

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        cards = try c.decodeIfPresent([String: CardProgress].self, forKey: .cards) ?? [:]
        log = try c.decodeIfPresent([String: Int].self, forKey: .log) ?? [:]
        missed = try c.decodeIfPresent([String: MissRecord].self, forKey: .missed) ?? [:]
        today = try c.decodeIfPresent(DayCount.self, forKey: .today)
        reviews = try c.decodeIfPresent([String: ReviewDay].self, forKey: .reviews) ?? [:]
        mock = try c.decodeIfPresent([String: ScoreRecord].self, forKey: .mock) ?? [:]
        reading = try c.decodeIfPresent([String: ScoreRecord].self, forKey: .reading) ?? [:]
        stories = try c.decodeIfPresent([String: ScoreRecord].self, forKey: .stories) ?? [:]
        engagement = try c.decodeIfPresent(EngagementState.self, forKey: .engagement) ?? EngagementState()
    }
}

enum StudyMode: Sendable {
    /// A normal lesson: the four answers schedule the card.
    case learn
    /// Extra practice: right answers count, but the schedule doesn't move.
    case practice
    /// A quiz: a right answer counts as Good for cards that are new, learning or due.
    case quiz
    /// The review list: same as a quiz.
    case review
}

struct LevelStats: Equatable, Sendable {
    var total = 0, new = 0, due = 0, learned = 0, mastered = 0
}

/// Daily limits, as set in Settings.
struct StudyLimits: Equatable, Sendable {
    var newPerDay: Int
    var reviewsPerDay: Int
    static let unlimited = StudyLimits(newPerDay: .max, reviewsPerDay: .max)
}

/// What an answer would do, without saving it.
struct RatingPreview: Equatable, Sendable {
    /// Set while the card stays in learning: minutes until it comes back.
    var minutes: Int?
    /// Set once the card is in review: days until it comes back.
    var days: Int?
    var stability: Double
    var difficulty: Double
    var state: CardState
    var step: Int
    var lapse = false

    /// "<1m", "<10m", "4d", "1.5mo" or "2y", shown under each answer button.
    var intervalText: String {
        if let m = minutes { return m < 60 ? "<\(m)m" : "\(Int((Double(m) / 60).rounded()))h" }
        let d = days ?? 1
        if d < 30 { return "\(d)d" }
        func one(_ x: Double) -> String {
            let r = (x * 10).rounded() / 10
            return r == r.rounded() ? String(Int(r)) : String(r)
        }
        return d < 365 ? "\(one(Double(d) / 30))mo" : "\(one(Double(d) / 365))y"
    }
}

/// Today's numbers and the history behind the stats screen.
struct StudyStatsSummary: Equatable, Sendable {
    var reviewedToday = 0, learnedToday = 0, newToday = 0
    var counts = (new: 0, learning: 0, young: 0, mature: 0, paused: 0, tricky: 0)
    /// Right answers out of review answers over the last 30 days.
    var retention = (all: [0, 0], young: [0, 0], mature: [0, 0])
    /// Cards due today, then on each of the next six days.
    var forecast: [Int] = []
    /// Answers per day for the last 17 weeks, oldest first.
    var heatmap: [(day: String, count: Int)] = []
    var daysStudied30 = 0

    static func == (a: Self, b: Self) -> Bool {
        a.reviewedToday == b.reviewedToday && a.learnedToday == b.learnedToday && a.newToday == b.newToday
            && a.forecast == b.forecast && a.heatmap.map(\.count) == b.heatmap.map(\.count)
    }

    static func percent(_ pair: [Int]) -> String {
        pair[0] == 0 ? "–" : "\(Int((Double(pair[1]) / Double(pair[0]) * 100).rounded()))%"
    }
}

struct SRSEngine: Sendable {
    /// FSRS-4.5 default weights.
    static let w: [Double] = [0.4872, 1.4003, 3.7145, 13.8206, 5.1618, 1.2298, 0.8975, 0.031, 1.6474,
                              0.1367, 1.0461, 2.1072, 0.0793, 0.3246, 1.587, 0.2272, 2.8755]
    static let decay = -0.5
    static let factor = 19.0 / 81.0
    static let desiredRetention = 0.9
    static let maxInterval = 3650
    /// Learning steps in minutes for new cards, and the relearning step for forgotten ones.
    static let steps = [1, 10]
    static let relearnSteps = [10]
    /// Lapses before a card is flagged as tricky.
    static let leechLapses = 6
    static let maxBox = 5
    /// The reverse card of a word (English to Japanese) has this after the word's id.
    static let reverseSuffix = "~r"

    var calendar: Calendar = .current

    // MARK: FSRS formulas

    private func clampD(_ d: Double) -> Double { min(10, max(1, d)) }
    func retrievability(elapsedDays t: Double, stability s: Double) -> Double {
        pow(1 + Self.factor * t / max(s, 0.01), Self.decay)
    }
    func interval(for s: Double) -> Int {
        let raw = s / Self.factor * (pow(Self.desiredRetention, 1 / Self.decay) - 1)
        return min(Self.maxInterval, max(1, Int(raw.rounded())))
    }
    private func initialDifficulty(_ g: Rating) -> Double { clampD(Self.w[4] - Double(g.rawValue - 3) * Self.w[5]) }
    private func nextDifficulty(_ d: Double, _ g: Rating) -> Double {
        clampD(Self.w[7] * initialDifficulty(.good) + (1 - Self.w[7]) * (d - Self.w[6] * Double(g.rawValue - 3)))
    }
    private func stabilityAfterRecall(_ d: Double, _ s: Double, _ r: Double, _ g: Rating) -> Double {
        let hard = g == .hard ? Self.w[15] : 1, easy = g == .easy ? Self.w[16] : 1
        return s * (exp(Self.w[8]) * (11 - d) * pow(s, -Self.w[9]) * (exp(Self.w[10] * (1 - r)) - 1) * hard * easy + 1)
    }
    private func stabilityAfterLapse(_ d: Double, _ s: Double, _ r: Double) -> Double {
        min(s, Self.w[11] * pow(d, -Self.w[12]) * (pow(s + 1, Self.w[13]) - 1) * exp(Self.w[14] * (1 - r)))
    }

    // MARK: Answers

    /// What each answer would do to a card, without saving anything.
    func preview(_ id: String, _ g: Rating, in state: StudyState, now: Date) -> RatingPreview {
        guard let c = state.cards[id], c.state != .new else {
            let s = Self.w[g.rawValue - 1], d = initialDifficulty(g)
            switch g {
            case .easy: return RatingPreview(days: interval(for: s), stability: s, difficulty: d, state: .review, step: 0)
            case .again: return RatingPreview(minutes: Self.steps[0], stability: s, difficulty: d, state: .learning, step: 0)
            case .hard:
                return RatingPreview(minutes: Int((Double(Self.steps[0] + Self.steps[1]) / 2).rounded()),
                                     stability: s, difficulty: d, state: .learning, step: 0)
            case .good: return RatingPreview(minutes: Self.steps[1], stability: s, difficulty: d, state: .learning, step: 1)
            }
        }
        if c.state == .learning {
            let steps = c.lapses > 0 && c.wasReview ? Self.relearnSteps : Self.steps
            let d = nextDifficulty(c.difficulty, g), s = c.stability
            switch g {
            case .again: return RatingPreview(minutes: steps[0], stability: s, difficulty: d, state: .learning, step: 0)
            case .hard:
                let m = c.step < steps.count ? steps[c.step] : steps[0]
                return RatingPreview(minutes: m, stability: s, difficulty: d, state: .learning, step: c.step)
            case .good where c.step + 1 < steps.count:
                return RatingPreview(minutes: steps[c.step + 1], stability: s, difficulty: d, state: .learning, step: c.step + 1)
            default:
                let days = g == .easy ? max(interval(for: s) + 1, interval(for: s * 1.3)) : interval(for: s)
                return RatingPreview(days: days, stability: s, difficulty: d, state: .review, step: 0)
            }
        }
        let elapsed = max(0, now.timeIntervalSince(c.last ?? now) / 86_400)
        let r = retrievability(elapsedDays: elapsed, stability: c.stability)
        let d = nextDifficulty(c.difficulty, g)
        if g == .again {
            return RatingPreview(minutes: Self.relearnSteps[0], stability: stabilityAfterLapse(c.difficulty, c.stability, r),
                                 difficulty: d, state: .learning, step: 0, lapse: true)
        }
        let sH = stabilityAfterRecall(c.difficulty, c.stability, r, .hard)
        let sG = stabilityAfterRecall(c.difficulty, c.stability, r, .good)
        let sE = stabilityAfterRecall(c.difficulty, c.stability, r, .easy)
        var iH = interval(for: sH), iG = interval(for: sG), iE = interval(for: sE)
        iH = min(iH, iG); iG = max(iG, iH + 1); iE = max(iE, iG + 1)
        switch g {
        case .hard: return RatingPreview(days: iH, stability: sH, difficulty: d, state: .review, step: 0)
        case .good: return RatingPreview(days: iG, stability: sG, difficulty: d, state: .review, step: 0)
        default: return RatingPreview(days: iE, stability: sE, difficulty: d, state: .review, step: 0)
        }
    }

    /// Records one of the four answers and returns what it did.
    @discardableResult
    func rate(_ id: String, _ g: Rating, in state: inout StudyState, now: Date) -> RatingPreview {
        let was = state.cards[id].flatMap { $0.state == .new ? nil : $0 }
        let p = preview(id, g, in: state, now: now)
        var day = dayCount(state, now: now)
        if was == nil { day.new += 1 } else if was?.state == .review { day.reviews += 1 }
        state.today = day
        logReview(was, g, in: &state, now: now)

        var c = was ?? CardProgress(due: now)
        if was == nil, let old = state.cards[id] { c.suspended = old.suspended }
        c.stability = p.stability
        c.difficulty = p.difficulty
        c.state = p.state
        c.step = p.step
        c.reps += 1
        if p.lapse { c.lapses += 1; c.wasReview = true }
        if p.state == .review {
            c.last = now
            c.due = calendar.date(byAdding: .day, value: p.days ?? 1, to: now) ?? now
            c.wasReview = false
        } else {
            c.due = now.addingTimeInterval(Double(p.minutes ?? 1) * 60)
        }
        if g == .again { c.wrong += 1 } else { c.right += 1 }
        if g == .again {
            state.missed[id] = MissRecord(count: (state.missed[id]?.count ?? 0) + 1, last: now)
        } else if p.state == .review {
            state.missed[id] = nil
        }
        if c.lapses >= Self.leechLapses { c.leech = true }
        state.cards[id] = c

        // Space out siblings: the other direction of the same word waits until tomorrow.
        let sib = Self.sibling(of: id)
        if state.cards[sib]?.state == .review { state.cards[sib]?.buriedDay = dayKey(now) }
        tick(&state, now: now)
        return p
    }

    func know(_ id: String, in state: inout StudyState, now: Date) { rate(id, .good, in: &state, now: now) }
    func miss(_ id: String, in state: inout StudyState, now: Date) { rate(id, .again, in: &state, now: now) }

    /// A right or wrong answer from a quiz, a drill or the review list.
    func grade(_ id: String, correct: Bool, mode: StudyMode, in state: inout StudyState, now: Date) {
        guard correct else { return miss(id, in: &state, now: now) }
        let c = state.cards[id].flatMap { $0.state == .new ? nil : $0 }
        if c == nil || c?.state == .learning {
            if mode == .practice && c == nil { return practiceRight(id, in: &state, now: now) }
            // Drills have no steps inside the session, so a right answer graduates the card.
            rate(id, .good, in: &state, now: now)
            if var n = state.cards[id], n.state != .review {
                n.state = .review
                n.last = now
                n.due = calendar.date(byAdding: .day, value: interval(for: n.stability), to: now) ?? now
                n.wasReview = false
                state.cards[id] = n
            }
            state.missed[id] = nil
            return
        }
        if mode == .practice || (mode == .quiz && (c?.due ?? now) > now) {
            return practiceRight(id, in: &state, now: now)
        }
        rate(id, .good, in: &state, now: now)
    }

    func practiceRight(_ id: String, in state: inout StudyState, now: Date) {
        state.cards[id]?.right += 1
        tick(&state, now: now)
    }

    // MARK: Pause and skip

    func setSuspended(_ id: String, _ on: Bool, in state: inout StudyState, now: Date) {
        var c = state.cards[id] ?? { var n = CardProgress(due: now); n.state = .new; return n }()
        c.suspended = on
        state.cards[id] = c
    }

    func bury(_ id: String, in state: inout StudyState, now: Date) {
        var c = state.cards[id] ?? { var n = CardProgress(due: now); n.state = .new; return n }()
        c.buriedDay = dayKey(now)
        state.cards[id] = c
    }

    func isLive(_ id: String, in state: StudyState, now: Date) -> Bool {
        guard let c = state.cards[id] else { return true }
        return !c.suspended && c.buriedDay != dayKey(now)
    }

    // MARK: Queues

    func isNew(_ id: String, in state: StudyState) -> Bool { state.cards[id].map { $0.state == .new } ?? true }

    func isDue(_ id: String, in state: StudyState, now: Date) -> Bool {
        guard let card = state.cards[id], card.state != .new else { return false }
        return card.due <= now && isLive(id, in: state, now: now)
    }

    func dayCount(_ state: StudyState, now: Date) -> DayCount {
        let key = dayKey(now)
        if let d = state.today, d.day == key { return d }
        return DayCount(day: key)
    }

    func left(_ limits: StudyLimits, state: StudyState, now: Date) -> (new: Int, reviews: Int) {
        let d = dayCount(state, now: now)
        let nw = limits.newPerDay == .max ? Int.max : max(0, limits.newPerDay - d.new)
        let rv = limits.reviewsPerDay == .max ? Int.max : max(0, limits.reviewsPerDay - d.reviews)
        return (nw, rv)
    }

    /// Cards for the next session: learning cards, then reviews (oldest first, within the daily
    /// review limit), then new cards (within the daily new limit, unless the learner picked this
    /// group themselves). Only one direction of a word comes up per session.
    func lessonQueue(_ ids: [String], state: StudyState, now: Date, size: Int,
                     limits: StudyLimits = .unlimited, chosenGroup: Bool = false) -> [String] {
        let lim = left(limits, state: state, now: now)
        let due = ids.filter { isDue($0, in: state, now: now) }.sorted { state.cards[$0]!.due < state.cards[$1]!.due }
        let learning = due.filter { state.cards[$0]!.state == .learning }
        let reviews = Array(due.filter { state.cards[$0]!.state == .review }.prefix(lim.reviews))
        let fresh = Array(ids.filter { isNew($0, in: state) && isLive($0, in: state, now: now) }
            .prefix(chosenGroup ? Int.max : lim.new))
        var out: [String] = [], seen = Set<String>()
        for id in learning + reviews + fresh {
            let base = Self.baseID(id)
            if seen.contains(base) { continue }
            seen.insert(base)
            out.append(id)
            if out.count >= size { break }
        }
        return out
    }

    func stats(_ ids: [String], state: StudyState, now: Date) -> LevelStats {
        var s = LevelStats(total: ids.count)
        for id in ids {
            guard let card = state.cards[id], card.state != .new else { s.new += 1; continue }
            if isDue(id, in: state, now: now) { s.due += 1 }
            if card.box >= 1 { s.learned += 1 }
            if card.box >= 4 { s.mastered += 1 }
        }
        return s
    }

    // MARK: Directions

    static func baseID(_ id: String) -> String { id.hasSuffix(reverseSuffix) ? String(id.dropLast(reverseSuffix.count)) : id }
    static func isReverse(_ id: String) -> Bool { id.hasSuffix(reverseSuffix) }
    static func sibling(of id: String) -> String { isReverse(id) ? baseID(id) : id + reverseSuffix }

    // MARK: Stats

    private func logReview(_ c: CardProgress?, _ g: Rating, in state: inout StudyState, now: Date) {
        var day = state.reviews[dayKey(now)] ?? ReviewDay()
        if let c, c.state == .review {
            if c.isMature { day.mature[0] += 1; if g != .again { day.mature[1] += 1 } } else {
                day.young[0] += 1; if g != .again { day.young[1] += 1 }
            }
        } else if c?.state == .learning { day.learning += 1 } else { day.new += 1 }
        state.reviews[dayKey(now)] = day
    }

    func summary(_ state: StudyState, allIDs: Int, now: Date) -> StudyStatsSummary {
        var s = StudyStatsSummary()
        let t = state.reviews[dayKey(now)] ?? ReviewDay()
        s.reviewedToday = t.young[0] + t.mature[0]
        s.learnedToday = t.learning
        s.newToday = t.new
        var seen = 0
        for (_, c) in state.cards where c.state != .new || c.suspended {
            seen += 1
            if c.suspended { s.counts.paused += 1; continue }
            if c.leech { s.counts.tricky += 1 }
            if c.state == .learning { s.counts.learning += 1 } else if c.isMature { s.counts.mature += 1 } else { s.counts.young += 1 }
        }
        s.counts.new = max(0, allIDs - seen)
        let start = calendar.startOfDay(for: now)
        for i in 0..<30 {
            let key = dayKey(calendar.date(byAdding: .day, value: -i, to: start)!)
            if (state.log[key] ?? 0) > 0 { s.daysStudied30 += 1 }
            guard let d = state.reviews[key] else { continue }
            s.retention.young[0] += d.young[0]; s.retention.young[1] += d.young[1]
            s.retention.mature[0] += d.mature[0]; s.retention.mature[1] += d.mature[1]
        }
        s.retention.all = [s.retention.young[0] + s.retention.mature[0], s.retention.young[1] + s.retention.mature[1]]
        let live = state.cards.values.filter { $0.state != .new && !$0.suspended }
        for i in 0..<7 {
            let end = calendar.date(byAdding: .day, value: i, to: now)!
            let begin = calendar.date(byAdding: .day, value: i - 1, to: now)!
            s.forecast.append(live.filter { i == 0 ? $0.due <= now : $0.due > begin && $0.due <= end }.count)
        }
        for i in stride(from: 17 * 7 - 1, through: 0, by: -1) {
            let key = dayKey(calendar.date(byAdding: .day, value: -i, to: start)!)
            s.heatmap.append((key, state.log[key] ?? 0))
        }
        return s
    }

    /// Days in a row with at least one answer, ending today or yesterday.
    func streak(_ state: StudyState, now: Date) -> Int {
        var day = calendar.startOfDay(for: now)
        if (state.log[dayKey(day)] ?? 0) == 0 {
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        var count = 0
        while (state.log[dayKey(day)] ?? 0) > 0 {
            count += 1
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        return count
    }

    func answeredToday(_ state: StudyState, now: Date) -> Int { state.log[dayKey(now)] ?? 0 }

    func dayKey(_ date: Date) -> String {
        let c = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", c.year ?? 0, c.month ?? 0, c.day ?? 0)
    }

    private func tick(_ state: inout StudyState, now: Date) {
        state.log[dayKey(now), default: 0] += 1
    }
}
