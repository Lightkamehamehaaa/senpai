import SwiftUI

/// Hiragana, katakana and the N3 and N2 kanji: one lesson and one quiz per group, and a chart where any character opens its stroke order.
struct KanaView: View {
    @Environment(AppModel.self) private var model
    @AppStorage("kanaScript") private var scriptName = KanaScript.hiragana.rawValue
    @State private var strokesFor: KanaItem?
    @AppStorage(LabelLanguage.storageKey) private var labelName = LabelLanguage.both.rawValue
    private var labelLanguage: LabelLanguage { LabelLanguage(rawValue: labelName) ?? .both }

    private var script: KanaScript { KanaScript(rawValue: scriptName) ?? .hiragana }
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 5)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SectionTabs(tabs: KanaScript.allCases.map { SectionTabs.Tab(id: $0.rawValue, japanese: $0.japaneseName, english: $0.title) }
                            + [SectionTabs.Tab(id: KanjiSection.tag, japanese: "漢字", english: "Kanji")],
                            selection: $scriptName)

                if scriptName == KanjiSection.tag {
                    KanjiSection()
                } else {

                let stats = model.kanaStats(script)
                StartPanel {
                ProgressLine(learned: stats.learned, total: stats.total, due: stats.due)

                if let next = model.nextKanaGroup(script) {
                    Button {
                        model.startKanaLesson(script, group: next.id)
                    } label: {
                        VStack(spacing: 2) {
                            Text("Learn \(script.title): \(next.name)").font(.headline)
                            Text(model.content.kana(script, group: next.id).map(\.kana).joined(separator: " "))
                                .font(.footnote)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                    }
                    .primaryGlassButton()
                }
                }

                Text("Tap any kana to see how it is written.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 4)

                NavigationLink {
                    KanaSheetView(script: script)
                } label: {
                    Label("Practice sheets: print, save as PDF or write on iPad", systemImage: "printer")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(12)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)

                ForEach(model.content.kanaGroups) { group in
                    let items = model.content.kana(script, group: group.id)
                    if !items.isEmpty { groupCard(group, items: items) }
                }
                }
            }
            .padding()
        }
        .artBackground(.kana)
        .navigationTitle(scriptName == KanjiSection.tag ? labelLanguage.title("漢字", "Kanji") : labelLanguage.title("かな", "Kana"))
        .sheet(item: $strokesFor) { item in
            StrokeOrderView(text: item.kana, caption: caption(for: item))
                .presentationDetents([.large])
        }
    }

    private func groupCard(_ group: KanaGroup, items: [KanaItem]) -> some View {
        let stats = model.kanaStats(script, group: group.id)
        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(group.name).font(.headline)
                    Text("\(stats.learned)/\(stats.total) learned" + (stats.due > 0 ? " · \(stats.due) due" : ""))
                        .font(.caption)
                        .foregroundStyle(stats.due > 0 ? .red : .secondary)
                }
                Spacer()
                Button("Learn") { model.startKanaLesson(script, group: group.id) }
                    .primaryGlassButton()
                Button("Quiz") { model.startKanaQuiz(script, group: group.id) }
                    .secondaryGlassButton()
            }
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(items) { item in
                    Button { strokesFor = item } label: {
                        VStack(spacing: 0) {
                            Text(item.kana).font(.system(size: 26))
                            Text(item.romaji).font(.caption2).foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(cellColor(item), in: RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("\(item.kana), \(item.romaji)")
                    .accessibilityHint("Shows stroke order")
                }
            }
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    private func cellColor(_ item: KanaItem) -> Color {
        guard let progress = model.progress(item.id) else { return Color.secondary.opacity(0.08) }
        if model.isDue(item.id) { return Color.red.opacity(0.12) }
        return Color.green.opacity(0.08 + 0.05 * Double(progress.box))
    }

    private func caption(for item: KanaItem) -> String {
        var parts = ["\(item.kana) · \(item.romaji)"]
        if let example = item.example, let meaning = item.exampleMeaning {
            parts.append("\(example) (\(item.exampleRomaji ?? "")) \(meaning)")
        }
        return parts.joined(separator: "\n")
    }
}

/// A kana quiz for one group: read the kana, or find the kana for a sound.
struct KanaQuizView: View {
    @Environment(AppModel.self) private var model
    let script: KanaScript
    let group: String

    @State private var questions: [KanaQuestion] = []
    @State private var index = 0
    @State private var picked: KanaItem?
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
                    questions = KanaQuizBuilder().build(group: model.content.kana(script, group: group),
                                                        script: model.content.kana(script))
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
    private func question(_ q: KanaQuestion) -> some View {
        Text("\(script.title) · \(model.content.kanaGroup(group)?.name ?? "")")
            .font(.subheadline.bold())
            .foregroundStyle(.secondary)
        VStack(spacing: 8) {
            Text(q.kind == .romajiForKana ? "How do you read this?" : "Which kana is this sound?")
                .foregroundStyle(.secondary)
            Text(q.prompt).font(.system(size: q.kind == .romajiForKana ? 84 : 56, weight: .medium))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 20))

        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
            ForEach(Array(q.options.enumerated()), id: \.element.id) { number, option in
                Button { choose(option, in: q) } label: {
                    Text(q.label(for: option))
                        .font(.system(size: q.kind == .romajiForKana ? 24 : 34))
                        .frame(maxWidth: .infinity, minHeight: 64)
                        .background(fill(option, in: q), in: RoundedRectangle(cornerRadius: 14))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(border(option, in: q), lineWidth: 2))
                }
                .buttonStyle(.plain)
                .disabled(picked != nil)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
        }

        Spacer(minLength: 0)

        if let picked {
            let right = q.isCorrect(picked)
            VStack(alignment: .leading, spacing: 8) {
                Text(right ? "Correct" : "Not quite").font(.headline).foregroundStyle(right ? .green : .red)
                Text("\(q.item.kana) is read \(q.item.romaji)" + (q.item.example.map { ", as in \($0) (\(q.item.exampleMeaning ?? ""))" } ?? ""))
                if let tip = q.item.tip { Text(tip).font(.footnote).foregroundStyle(.secondary) }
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

    private func fill(_ option: KanaItem, in q: KanaQuestion) -> Color {
        guard let picked else { return Color.card }
        if q.isCorrect(option) { return Color.green.opacity(0.18) }
        if option.id == picked.id { return Color.red.opacity(0.18) }
        return Color.card.opacity(0.5)
    }

    private func border(_ option: KanaItem, in q: KanaQuestion) -> Color {
        guard let picked else { return .clear }
        if q.isCorrect(option) { return .green }
        if option.id == picked.id { return .red }
        return .clear
    }

    private func choose(_ option: KanaItem, in q: KanaQuestion) {
        guard picked == nil else { return }
        picked = option
        let right = q.isCorrect(option)
        if right { score += 1 } else { wrong.append(q.item.id) }
        model.grade(q.item.id, correct: right, mode: .quiz)
        Feedback.shared.play(right ? .correct : .wrong)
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
