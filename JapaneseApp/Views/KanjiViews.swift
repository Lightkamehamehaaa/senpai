import SwiftUI

/// The N5 to N2 kanji inside the Kana tab: numbered lessons for N5 and N4, themed weeks for N3 and N2,
/// one lesson and one quiz per group, and a grid where any kanji opens its readings, words and stroke order.
struct KanjiSection: View {
    static let tag = "kanji"
    static let levelKey = "kanjiLevel"

    @Environment(AppModel.self) private var model
    @AppStorage(KanjiSection.levelKey) private var levelName = Level.n5.rawValue
    private var level: Level { Level(rawValue: levelName) ?? .n5 }
    @State private var strokesFor: KanjiItem?
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 5)

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            let stats = model.kanjiStats(level: level)
            StartPanel {
            Picker("Kanji level", selection: $levelName) {
                ForEach(model.content.kanjiLevels) { Text($0.name).tag($0.rawValue) }
            }
            .pickerStyle(.segmented)

            Text(Self.intro(level, count: model.content.kanji(level: level).count))
                .font(.subheadline)

            ProgressLine(learned: stats.learned, total: stats.total, due: stats.due)

            if let next = model.nextKanjiUnit(level: level) {
                Button {
                    model.startKanjiLesson(unit: next.id)
                } label: {
                    VStack(spacing: 2) {
                        Text("Learn \(next.fullTitle)").font(.headline)
                        Text(model.content.kanji(unit: next.id).map(\.kanji).joined(separator: " "))
                            .font(.footnote)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
                .primaryGlassButton()
            }
            }

            Text("Tap any kanji to see its on'yomi and kun'yomi, everyday words and its stroke order.")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)

            ForEach(Content.groupedByUnit(model.content.kanjiUnits(level: level), unit: { "\($0.lesson != nil ? "Part" : "Week") \($0.week) · \($0.weekName)" }, starter: ""), id: \.name) { week in
                Text(week.name).font(.title3.bold()).padding(.top, 6)
                ForEach(week.items) { unit in unitCard(unit) }
            }
        }
        .sheet(item: $strokesFor) { item in
            StrokeOrderView(text: item.kanji, caption: Self.caption(for: item), kanji: item)
                .presentationDetents([.large])
        }
    }

    private func unitCard(_ unit: KanjiUnit) -> some View {
        let stats = model.kanjiStats(unit: unit.id)
        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(unit.title).font(.headline)
                    Text("\(stats.learned)/\(stats.total) learned" + (stats.due > 0 ? " · \(stats.due) due" : ""))
                        .font(.caption)
                        .foregroundStyle(stats.due > 0 ? .red : .secondary)
                }
                Spacer()
                Button("Learn") { model.startKanjiLesson(unit: unit.id) }
                    .primaryGlassButton()
                Button("Quiz") { model.startKanjiQuiz(unit: unit.id) }
                    .secondaryGlassButton()
            }
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(model.content.kanji(unit: unit.id)) { item in
                    Button { strokesFor = item } label: {
                        VStack(spacing: 0) {
                            Text(item.kanji).font(.system(size: 26))
                            Text(item.meaning.components(separatedBy: ";").first ?? item.meaning)
                                .font(.system(size: 10))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 2)
                        }
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(cellColor(item), in: RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.springy)
                    .accessibilityLabel("\(item.kanji), \(item.meaning)")
                    .accessibilityHint("Shows readings and stroke order")
                }
            }
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    private func cellColor(_ item: KanjiItem) -> Color {
        guard let progress = model.progress(item.id) else { return Color.secondary.opacity(0.08) }
        if model.isDue(item.id) { return Color.red.opacity(0.12) }
        return Color.green.opacity(0.08 + 0.05 * Double(progress.box))
    }

    static func intro(_ level: Level, count: Int) -> String {
        switch level {
        case .n5: "The \(count) N5 kanji in short numbered lessons"
        case .n4: "The \(count) N4 kanji in short numbered lessons"
        case .n3: "The \(count) N3 kanji, a few each day in themed weeks"
        case .n2: "The \(count) N2 kanji, five a day in themed weeks"
        }
    }

    /// Meaning, readings and words, shown in quiz feedback.
    static func caption(for item: KanjiItem) -> String {
        var lines = ["\(item.kanji) · \(item.meaning)"]
        let readings = [item.onyomi.isEmpty ? nil : "On'yomi \(item.onyomi)", item.kunyomi.isEmpty ? nil : "Kun'yomi \(item.kunyomi)"]
            .compactMap { $0 }
        if !readings.isEmpty { lines.append(readings.joined(separator: " · ")) }
        lines += item.words.map { "\($0.word) (\($0.kana)) \($0.meaning)" }
        return lines.joined(separator: "\n")
    }
}

/// A kanji quiz for one day: read the kanji's meaning, or find the kanji for a meaning.
struct KanjiQuizView: View {
    @Environment(AppModel.self) private var model
    let unit: String

    @State private var questions: [KanjiQuestion] = []
    @State private var index = 0
    @State private var picked: KanjiItem?
    @State private var score = 0
    @State private var wrong: [String] = []
    @State private var result: SessionResult?

    var body: some View {
        if let result {
            ResultView(result: result) { model.session = nil }
                .artBackground(.lesson)
        } else {
            VStack(spacing: 16) {
                header
                if index < questions.count { question(questions[index]) }
            }
            .padding()
            .artBackground(.lesson)
            .onAppear {
                if questions.isEmpty {
                    let day = model.content.kanjiUnit(unit)
                    let level = day?.level ?? .n3
                    questions = KanjiQuizBuilder().build(unit: model.content.kanji(unit: unit),
                                                         week: model.content.kanji(week: day?.week ?? 0, level: level),
                                                         all: model.content.kanji(level: level))
                }
            }
        }
    }

    private var header: some View {
        HStack {
            Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                .accessibilityLabel("Close")
            QuizBuddy(mood: picked.map { p -> QuizBuddy.Mood in index < questions.count && questions[index].isCorrect(p) ? .right : .wrong } ?? .thinking)
            ProgressView(value: Double(index + (picked == nil ? 0 : 1)), total: Double(max(questions.count, 1)))
            Text("\(min(index + 1, max(questions.count, 1)))/\(max(questions.count, 1))")
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func question(_ q: KanjiQuestion) -> some View {
        Text("Kanji quiz · \(model.content.kanjiUnit(unit)?.fullTitle ?? "")")
            .font(.subheadline.bold())
            .foregroundStyle(.secondary)
        VStack(spacing: 8) {
            Text(q.kind == .meaningForKanji ? "What does this kanji mean?" : "Which kanji means…")
                .foregroundStyle(.secondary)
            Text(q.prompt)
                .font(.system(size: q.kind == .meaningForKanji ? 92 : 30, weight: .medium))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 20))

        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
            ForEach(Array(q.options.enumerated()), id: \.element.id) { number, option in
                Button { choose(option, in: q) } label: {
                    Text(q.label(for: option))
                        .font(.system(size: q.kind == .meaningForKanji ? 17 : 36))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                        .frame(maxWidth: .infinity, minHeight: 64)
                        .background(fill(option, in: q), in: RoundedRectangle(cornerRadius: 14))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(border(option, in: q), lineWidth: 2))
                }
                .buttonStyle(.springy)
                .disabled(picked != nil)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
        }

        Spacer(minLength: 0)

        if let picked {
            let right = q.isCorrect(picked)
            VStack(alignment: .leading, spacing: 8) {
                Text(right ? "Correct" : "Not quite").font(.headline).foregroundStyle(right ? .green : .red)
                Text("\(q.item.kanji) · \(q.item.meaning)").font(.headline)
                KanjiReadingRows(item: q.item)
                Button(action: next) {
                    Text("Continue").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
                .tint(right ? .green : .red)
                .keyboardShortcut(.defaultAction)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background((right ? Color.green : Color.red).opacity(0.14), in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private func fill(_ option: KanjiItem, in q: KanjiQuestion) -> Color {
        guard let picked else { return Color.card }
        if q.isCorrect(option) { return Color.green.opacity(0.18) }
        if option.id == picked.id { return Color.red.opacity(0.18) }
        return Color.card.opacity(0.5)
    }

    private func border(_ option: KanjiItem, in q: KanjiQuestion) -> Color {
        guard let picked else { return .clear }
        if q.isCorrect(option) { return .green }
        if option.id == picked.id { return .red }
        return .clear
    }

    private func choose(_ option: KanjiItem, in q: KanjiQuestion) {
        guard picked == nil else { return }
        picked = option
        let right = q.isCorrect(option)
        if right { score += 1 } else { wrong.append(q.item.id) }
        Feedback.shared.play(right ? .correct : .wrong)
        model.grade(q.item.id, correct: right, mode: .quiz)
    }

    private func next() {
        picked = nil
        index += 1
        if index >= questions.count {
            var seen = Set<String>()
            let missed = wrong.filter { seen.insert($0).inserted }
            result = SessionResult(kind: .quiz, good: score, total: questions.count, missed: missed)
        }
    }
}
