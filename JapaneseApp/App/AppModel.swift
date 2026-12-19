import SwiftUI
import Observation

enum AppTab: Hashable {
    case home, words, kana, grammar, read, search
}

/// A full-screen study session.
enum Session: Identifiable {
    case flashcards(ids: [String], mode: StudyMode, level: Level?)
    case quiz(level: Level)
    case grammar(ids: [String], mode: StudyMode)
    case kanaQuiz(script: KanaScript, group: String)
    case kanjiQuiz(unit: String)
    case reading(passage: String)
    case mock(test: String)
    case story(id: String)

    var id: String {
        switch self {
        case let .flashcards(ids, _, _): "cards-" + ids.joined(separator: ",")
        case let .quiz(level): "quiz-" + level.rawValue
        case let .grammar(ids, _): "grammar-" + ids.joined(separator: ",")
        case let .kanaQuiz(script, group): "kana-quiz-\(script.rawValue)-\(group)"
        case let .kanjiQuiz(unit): "kanji-quiz-\(unit)"
        case let .reading(passage): "reading-\(passage)"
        case let .mock(test): "mock-\(test)"
        case let .story(id): "story-\(id)"
        }
    }
}

/// What a finished session shows on its result screen.
struct SessionResult {
    enum Kind { case lesson, quiz, grammar, reading, mock, story }
    let kind: Kind
    let good: Int
    let total: Int
    let missed: [String]
}

@MainActor
@Observable
final class AppModel {
    let content: Content
    private(set) var state: StudyState
    private(set) var loadError: String?
    var tab: AppTab = .home
    /// Opens Review on top of Home.
    var showReview = false
    /// Settings opens as a sheet from the gear on each tab.
    var showSettings = false
    var session: Session?
    /// Days added to the clock. Only changed from the debug section in Settings, to watch cards come due.
    var clockOffsetDays = 0

    let engine = SRSEngine()
    /// The easiest level that teaches each kanji, for the kanji-level setting.
    let kanjiFirstLevel: [Character: Level]
    private let store: ProgressStore

    init(store: ProgressStore = ProgressStore()) {
        self.store = store
        do {
            content = try Content.load()
        } catch {
            content = Content(vocab: [], grammar: [])
            loadError = "Lesson content could not be loaded (\(error))."
        }
        state = store.load()
        kanjiFirstLevel = content.kanjiFirstLevel
        refreshEngagement()
    }

    var now: Date { Calendar.current.date(byAdding: .day, value: clockOffsetDays, to: .now) ?? .now }

    // MARK: Progress

    func grade(_ id: String, correct: Bool, mode: StudyMode) {
        engine.grade(id, correct: correct, mode: mode, in: &state, now: now)
        afterAnswer()
        save()
    }

    /// Again, Hard, Good or Easy on a flashcard.
    @discardableResult
    func rate(_ id: String, _ rating: Rating) -> RatingPreview {
        let p = engine.rate(id, rating, in: &state, now: now)
        afterAnswer()
        save()
        return p
    }

    func preview(_ id: String, _ rating: Rating) -> RatingPreview { engine.preview(id, rating, in: state, now: now) }

    func practiceRight(_ id: String) {
        engine.practiceRight(id, in: &state, now: now)
        afterAnswer()
        save()
    }

    func pause(_ id: String) { engine.setSuspended(id, true, in: &state, now: now); save() }
    func resume(_ id: String) { engine.setSuspended(id, false, in: &state, now: now); save() }
    func skipUntilTomorrow(_ id: String) { engine.bury(id, in: &state, now: now); save() }

    // MARK: Settings that shape the queues

    enum Keys {
        static let newPerDay = "newPerDay"
        static let reviewsPerDay = "reviewsPerDay"
        static let direction = "cardDirection"
        static let typed = "typedAnswers"
        static let seenRateHint = "seenRateHint"
    }

    /// Which way word cards go: Japanese to English, English to Japanese, or both.
    enum CardDirection: String, CaseIterable, Identifiable {
        case japaneseToEnglish = "je", englishToJapanese = "ej", both
        var id: String { rawValue }
        var label: String {
            switch self {
            case .japaneseToEnglish: "日→英"
            case .englishToJapanese: "英→日"
            case .both: "Both"
            }
        }
    }

    var limits: StudyLimits {
        let d = UserDefaults.standard
        return StudyLimits(newPerDay: d.object(forKey: Keys.newPerDay) as? Int ?? 10,
                           reviewsPerDay: d.object(forKey: Keys.reviewsPerDay) as? Int ?? 100)
    }

    var direction: CardDirection {
        CardDirection(rawValue: UserDefaults.standard.string(forKey: Keys.direction) ?? "") ?? .japaneseToEnglish
    }

    /// The card ids for a word in the chosen direction.
    func cardIDs(_ item: VocabItem) -> [String] {
        switch direction {
        case .japaneseToEnglish: [item.id]
        case .englishToJapanese: [item.id + SRSEngine.reverseSuffix]
        case .both: [item.id, item.id + SRSEngine.reverseSuffix]
        }
    }

    /// Cards due now everywhere, and new cards left for today.
    var dueNow: Int { state.cards.keys.filter { isDue($0) }.count }
    var newLeftToday: Int {
        let n = engine.left(limits, state: state, now: now).new
        return n == .max ? 0 : n
    }

    var statsSummary: StudyStatsSummary {
        engine.summary(state, allIDs: content.vocab.count + content.kana.count + content.kanji.count + content.grammar.count, now: now)
    }

    // MARK: Reading and mock tests

    func saveScore(reading id: String, right: Int, total: Int) {
        state.reading[id] = score(state.reading[id], right: right, total: total, sections: [:])
        save()
    }

    func saveScore(story id: String, right: Int, total: Int) {
        state.stories[id] = score(state.stories[id], right: right, total: total, sections: [:])
        save()
    }

    /// The first story not read yet.
    var nextStory: Story? { content.stories.first { state.stories[$0.id] == nil } }

    func saveScore(mock id: String, right: Int, total: Int, sections: [String: [Int]]) {
        state.mock[id] = score(state.mock[id], right: right, total: total, sections: sections)
        save()
    }

    private func score(_ old: ScoreRecord?, right: Int, total: Int, sections: [String: [Int]]) -> ScoreRecord {
        ScoreRecord(best: max(old?.best ?? 0, right), total: total, last: right, date: now, sections: sections)
    }

    func progress(_ id: String) -> CardProgress? { state.cards[id] }
    func isDue(_ id: String) -> Bool { engine.isDue(id, in: state, now: now) }

    func wordStats(_ level: Level) -> LevelStats {
        engine.stats(content.vocab(for: level).map { cardIDs($0)[0] }, state: state, now: now)
    }

    func grammarStats(_ level: Level) -> LevelStats {
        engine.stats(content.grammar(for: level).map(\.id), state: state, now: now)
    }

    func lessonQueue(_ level: Level, size: Int) -> [String] {
        engine.lessonQueue(content.vocab(for: level).flatMap { cardIDs($0) }, state: state, now: now, size: size, limits: limits)
    }

    /// The first grammar point that is due, otherwise the first new one.
    func nextGrammar(_ level: Level) -> GrammarPoint? {
        let points = content.grammar(for: level)
        return points.first { isDue($0.id) } ?? points.first { engine.isNew($0.id, in: state) }
    }

    // MARK: Kana

    func kanaStats(_ script: KanaScript, group: String? = nil) -> LevelStats {
        let items = group.map { content.kana(script, group: $0) } ?? content.kana(script)
        return engine.stats(items.map(\.id), state: state, now: now)
    }

    /// The first group with kana due, otherwise the first with new kana.
    func nextKanaGroup(_ script: KanaScript) -> KanaGroup? {
        let groups = content.kanaGroups.filter { !content.kana(script, group: $0.id).isEmpty }
        return groups.first { kanaStats(script, group: $0.id).due > 0 }
            ?? groups.first { kanaStats(script, group: $0.id).new > 0 }
    }

    func startKanaLesson(_ script: KanaScript, group: String) {
        let ids = content.kana(script, group: group).map(\.id)
        let queue = engine.lessonQueue(ids, state: state, now: now, size: ids.count, limits: limits, chosenGroup: true)
        session = queue.isEmpty
            ? .flashcards(ids: ids, mode: .practice, level: nil)
            : .flashcards(ids: queue, mode: .learn, level: nil)
    }

    func startKanaQuiz(_ script: KanaScript, group: String) {
        session = .kanaQuiz(script: script, group: group)
    }

    // MARK: Kanji

    func kanjiStats(unit: String? = nil, level: Level = .n3) -> LevelStats {
        let items = unit.map { content.kanji(unit: $0) } ?? content.kanji(level: level)
        return engine.stats(items.map(\.id), state: state, now: now)
    }

    /// The first day of a level with kanji due, otherwise the first with new kanji.
    func nextKanjiUnit(level: Level = .n3) -> KanjiUnit? {
        let units = content.kanjiUnits(level: level)
        return units.first { kanjiStats(unit: $0.id).due > 0 }
            ?? units.first { kanjiStats(unit: $0.id).new > 0 }
    }

    func startKanjiLesson(unit: String) {
        let ids = content.kanji(unit: unit).map(\.id)
        let queue = engine.lessonQueue(ids, state: state, now: now, size: ids.count, limits: limits, chosenGroup: true)
        session = queue.isEmpty
            ? .flashcards(ids: ids, mode: .practice, level: nil)
            : .flashcards(ids: queue, mode: .learn, level: nil)
    }

    func startKanjiQuiz(unit: String) {
        session = .kanjiQuiz(unit: unit)
    }

    /// Days in a row with answers. A saved rest day can bridge a missed day.
    var streak: Int {
        EngagementRules.streak(log: state.log, rest: state.engagement.restDays, now: now, calendar: engine.calendar, key: engine.dayKey)
    }
    var answeredToday: Int { engine.answeredToday(state, now: now) }

    /// Missed items, most often missed first.
    private var missedIDs: [String] {
        state.missed.sorted { a, b in
            a.value.count != b.value.count ? a.value.count > b.value.count : a.value.last > b.value.last
        }.map(\.key)
    }
    var missedWords: [VocabItem] {
        var seen = Set<String>()
        return missedIDs.compactMap(content.vocabItem).filter { seen.insert($0.id).inserted }
    }
    var missedKana: [KanaItem] { missedIDs.compactMap(content.kanaItem) }
    var missedKanji: [KanjiItem] { missedIDs.compactMap(content.kanjiItem) }
    /// Missed words and kana together, hardest first, for one flashcard review.
    var missedCardIDs: [String] { missedIDs.filter { !Content.isGrammar($0) } }
    var missedGrammar: [GrammarPoint] { missedIDs.compactMap(content.grammarPoint) }

    func missCount(_ id: String) -> Int { state.missed[id]?.count ?? 0 }

    // MARK: Sessions

    func startLesson(_ level: Level, size: Int) {
        let queue = lessonQueue(level, size: size)
        if queue.isEmpty {
            // Nothing due or new: offer extra practice that doesn't move steps.
            let ids = content.vocab(for: level).map(\.id).shuffled().prefix(size)
            session = .flashcards(ids: Array(ids), mode: .practice, level: level)
        } else {
            session = .flashcards(ids: queue, mode: .learn, level: level)
        }
    }

    func startGrammar(_ point: GrammarPoint) {
        let notDue = state.cards[point.id].map { $0.due > now } ?? false
        session = .grammar(ids: [point.id], mode: notDue ? .practice : .quiz)
    }

    func reviewWords() { session = .flashcards(ids: missedCardIDs, mode: .review, level: nil) }
    func reviewGrammar() { session = .grammar(ids: missedGrammar.map(\.id), mode: .quiz) }

    // MARK: Goals, rest days, stamps and the weekly summary (all on this device)

    var engagement: EngagementState { state.engagement }
    var todayKey: String { engine.dayKey(now) }
    private var dailyGoal: Int { UserDefaults.standard.object(forKey: "dailyGoal") as? Int ?? 10 }
    var studyLevel: Level { Level(rawValue: UserDefaults.standard.string(forKey: "lastLevel") ?? "") ?? .n5 }

    /// Uses a saved rest day for a missed day and notes where this week started. Called at launch and when Home shows.
    func refreshEngagement() {
        var e = state.engagement
        EngagementRules.applyRest(&e, log: state.log, now: now, calendar: engine.calendar, key: engine.dayKey)
        let week = EngagementRules.weekStart(now, calendar: engine.calendar, key: engine.dayKey)
        if e.weekStart[week] == nil { e.weekStart[week] = learnedCounts }
        if e != state.engagement { state.engagement = e; save() }
    }

    private func afterAnswer() {
        EngagementRules.afterAnswer(&state.engagement, answeredToday: answeredToday, dailyGoal: dailyGoal, streak: streak, today: todayKey)
        let week = EngagementRules.weekStart(now, calendar: engine.calendar, key: engine.dayKey)
        if state.engagement.weekStart[week] == nil { state.engagement.weekStart[week] = learnedCounts }
        if goalsToday.allSatisfy(\.done) { state.engagement.allGoalsDone.insert(todayKey) }
    }

    /// Counts a finished lesson, quiz, grammar practice or reading for today's goals.
    func recordFinished(_ kind: SessionResult.Kind) {
        var a = state.engagement.activity[todayKey] ?? DayActivity()
        switch kind {
        case .lesson: a.lessons += 1
        case .quiz, .mock: a.quizzes += 1
        case .grammar: a.grammar += 1
        case .reading, .story: a.readings += 1
        }
        state.engagement.activity[todayKey] = a
        if goalsToday.allSatisfy(\.done) { state.engagement.allGoalsDone.insert(todayKey) }
        save()
    }

    var goalsToday: [DailyGoal] {
        let d = state.today?.day == todayKey ? state.today : nil
        return EngagementRules.goals(day: todayKey, level: studyLevel, dailyGoal: dailyGoal, answered: answeredToday,
                                     newToday: d?.new ?? 0, reviewsToday: d?.reviews ?? 0,
                                     activity: state.engagement.activity[todayKey] ?? DayActivity())
    }

    var bestStreak: Int { max(state.engagement.bestStreak, streak) }

    /// The last 12 weeks of study as dots, for the study dot grid.
    var studyGrid: [[StudyDot]] {
        StudyGrid.weeks(log: state.log, rest: state.engagement.restDays, now: now,
                        calendar: engine.calendar, key: engine.dayKey)
    }

    func finishOnboarding() { state.engagement.onboarded = true; save() }
    /// New learners see the welcome tour; anyone with progress already skips it.
    var needsOnboarding: Bool { !state.engagement.onboarded && state.cards.isEmpty }

    var learnedCounts: LearnedCounts {
        let ids = Set(state.cards.keys.map(SRSEngine.baseID))
        return LearnedCounts(words: content.vocab.filter { ids.contains($0.id) }.count,
                             kana: content.kana.filter { ids.contains($0.id) }.count,
                             kanji: content.kanji.filter { ids.contains($0.id) }.count,
                             grammar: content.grammar.filter { ids.contains($0.id) }.count,
                             readings: state.reading.count)
    }

    /// The word of the day for a level, the same all day.
    func wordOfTheDay(_ level: Level) -> VocabItem? {
        let words = content.vocab(for: level)
        guard !words.isEmpty else { return nil }
        return words[Int(EngagementRules.hash(todayKey + level.rawValue) % UInt32(words.count))]
    }

    func weekKey(offset: Int = 0) -> String {
        let d = engine.calendar.date(byAdding: .day, value: 7 * offset, to: now) ?? now
        return EngagementRules.weekStart(d, calendar: engine.calendar, key: engine.dayKey)
    }

    func weekSummary(_ start: String) -> WeekSummary {
        EngagementRules.summary(start: start, log: state.log, reviews: state.reviews, e: state.engagement,
                                current: learnedCounts, calendar: engine.calendar, key: engine.dayKey, parse: parseDay)
    }

    /// Last week's summary, offered on Home until it is opened.
    var unseenLastWeek: String? {
        let last = weekKey(offset: -1)
        return state.engagement.weekStart[last] != nil && state.engagement.seenWeek != last ? last : nil
    }

    func markWeekSeen(_ start: String) {
        guard state.engagement.seenWeek != start, start == weekKey(offset: -1) else { return }
        state.engagement.seenWeek = start
        save()
    }

    func nextSteps(_ w: WeekSummary) -> [NextStep] {
        let level = studyLevel
        let hira = content.kana(.hiragana)
        let unit = nextKanjiUnit(level: content.kanjiLevels.contains(level) ? level : .n3)
        return EngagementRules.nextSteps(w, missed: state.missed.count, level: level,
                                         hiraganaLeft: hira.filter { state.cards[$0.id] == nil }.count,
                                         nextGrammar: nextGrammar(level), kanjiDayName: unit?.title)
    }

    /// Most-missed items for the weekly summary.
    var weakest: [String] { Array(missedIDs.prefix(5)) }

    func parseDay(_ key: String) -> Date? {
        let p = key.split(separator: "-").compactMap { Int($0) }
        guard p.count == 3 else { return nil }
        return engine.calendar.date(from: DateComponents(year: p[0], month: p[1], day: p[2]))
    }

    // MARK: Saving

    func reset() {
        state = StudyState()
        try? store.reset()
    }

    private func save() {
        do { try store.save(state) } catch { print("Could not save progress: \(error)") }
    }
}
