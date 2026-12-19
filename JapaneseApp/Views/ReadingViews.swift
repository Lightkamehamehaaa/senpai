import SwiftUI

/// N3 reading practice, laid out like a reading course: basic skills first, then short, mid-length
/// and long texts and finding information. Every passage and question is written for this app.
struct ReadingListSection: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        Section {
            Text("N3 reading: start with the skills, then work up to longer texts. Each text has a tip and a few questions.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        ForEach(model.content.reading.parts) { part in
            Section {
                ForEach(model.content.passages(part: part.id)) { passage in
                    Button { model.session = .reading(passage: passage.id) } label: { row(passage) }
                        .buttonStyle(.springy)
                }
            } header: {
                Text("\(part.title) · \(part.japanese)")
            } footer: {
                Text(part.summary)
            }
        }
    }

    private func row(_ passage: ReadingPassage) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(passage.kind.label).font(.caption).foregroundStyle(.secondary)
                Text(passage.title).font(.headline)
                Text(passage.japanese).font(.footnote).foregroundStyle(.secondary)
            }
            Spacer()
            if let score = model.state.reading[passage.id] {
                Text("\(score.best)/\(score.total)")
                    .font(.footnote.bold())
                    .foregroundStyle(score.best == score.total ? .green : .secondary)
            } else {
                Text("\(passage.questions.count) Q").font(.footnote).foregroundStyle(.secondary)
            }
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .contentShape(Rectangle())
    }
}

/// One reading text and its questions.
struct ReadingSessionView: View {
    @Environment(AppModel.self) private var model
    let passageID: String

    @State private var index = 0
    @State private var picked: Int?
    @State private var score = 0
    @State private var result: SessionResult?
    @State private var showText = true

    private var passage: ReadingPassage? { model.content.passage(passageID) }

    var body: some View {
        if let result {
            ResultView(result: result) { model.session = nil }
                .artBackground(.lesson)
        } else if let passage {
            VStack(spacing: 12) {
                header(passage)
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        DisclosureGroup(isExpanded: $showText) {
                            ReadingTextView(paragraphs: passage.paragraphs, chart: passage.chart)
                                .padding(.top, 6)
                        } label: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("\(passage.kind.label) · \(passage.title)").font(.headline)
                                Text(passage.japanese).font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                        .padding(14)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))

                        DisclosureGroup("Tip") {
                            Text(passage.tip).font(.subheadline).frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(14)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))

                        if index < passage.questions.count { question(passage.questions[index], total: passage.questions.count) }
                    }
                }
            }
            .padding()
            .artBackground(.lesson)
        }
    }

    private func header(_ passage: ReadingPassage) -> some View {
        HStack {
            Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                .accessibilityLabel("Close")
            QuizBuddy(mood: picked.map { p -> QuizBuddy.Mood in index < passage.questions.count && p == passage.questions[index].answer ? .right : .wrong } ?? .thinking)
            ProgressView(value: Double(index + (picked == nil ? 0 : 1)), total: Double(max(passage.questions.count, 1)))
            ReadingHelpButton()
        }
    }

    @ViewBuilder
    private func question(_ q: ReadingQuestion, total: Int) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Question \(index + 1) of \(total)").font(.caption.bold()).foregroundStyle(.secondary)
            RubyText(text: q.prompt, size: 19, weight: .semibold)
            ForEach(Array(q.options.enumerated()), id: \.offset) { number, option in
                Button { choose(number, in: q) } label: {
                    HStack(alignment: .top, spacing: 10) {
                        Text("\(number + 1)").font(.subheadline.bold()).foregroundStyle(.secondary)
                        RubyText(text: option)
                        Spacer(minLength: 0)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(fill(number, q), in: RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.springy)
                .disabled(picked != nil)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
            if let picked {
                let right = picked == q.answer
                VStack(alignment: .leading, spacing: 8) {
                    Text(right ? "Correct" : "Not quite").font(.headline).foregroundStyle(right ? .green : .red)
                    Text(q.explanation).font(.subheadline)
                    Button(action: next) {
                        Text("Continue").frame(maxWidth: .infinity).padding(.vertical, 6)
                    }
                    .primaryGlassButton()
                    .tint(right ? .green : .red)
                    .keyboardShortcut(.defaultAction)
                }
                .padding(12)
                .background((right ? Color.green : Color.red).opacity(0.12), in: RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    private func fill(_ option: Int, _ q: ReadingQuestion) -> Color {
        guard let picked else { return Color.secondary.opacity(0.08) }
        if option == q.answer { return Color.green.opacity(0.2) }
        if option == picked { return Color.red.opacity(0.2) }
        return Color.secondary.opacity(0.05)
    }

    private func choose(_ option: Int, in q: ReadingQuestion) {
        guard picked == nil else { return }
        picked = option
        let right = option == q.answer
        if right { score += 1 }
        Feedback.shared.play(right ? .correct : .wrong)
    }

    private func next() {
        picked = nil
        index += 1
        guard let passage, index >= passage.questions.count else { return }
        model.saveScore(reading: passage.id, right: score, total: passage.questions.count)
        result = SessionResult(kind: .reading, good: score, total: passage.questions.count, missed: [])
    }
}

/// Paragraphs of Japanese, one sentence at a time so reading help can add furigana, with an optional bar chart.
struct ReadingTextView: View {
    let paragraphs: [[String]]
    var chart: ReadingChart?
    var notice = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(Array(paragraphs.enumerated()), id: \.offset) { _, sentences in
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(Array(sentences.enumerated()), id: \.offset) { _, sentence in
                        RubyText(text: sentence, size: 18)
                    }
                }
            }
            if let chart { ChartView(chart: chart) }
        }
        .padding(notice ? 12 : 0)
        .overlay { if notice { RoundedRectangle(cornerRadius: 10).stroke(Color.secondary.opacity(0.4)) } }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

/// A simple bar chart for "finding information" texts.
struct ChartView: View {
    let chart: ReadingChart

    var body: some View {
        let top = max(chart.rows.map(\.value).max() ?? 1, 1)
        VStack(alignment: .leading, spacing: 6) {
            Text(chart.title).font(.subheadline.bold())
            ForEach(chart.rows, id: \.label) { row in
                HStack(spacing: 8) {
                    Text(row.label).font(.footnote).frame(width: 96, alignment: .leading)
                    GeometryReader { geo in
                        Capsule().fill(Color.accentColor.opacity(0.7))
                            .frame(width: max(4, geo.size.width * row.value / top))
                    }
                    .frame(height: 12)
                    Text("\(Int(row.value))\(chart.unit)").font(.footnote.monospacedDigit()).frame(width: 44, alignment: .trailing)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(row.label), \(Int(row.value))\(chart.unit)")
            }
        }
        .padding(12)
        .background(Color.secondary.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
    }
}
