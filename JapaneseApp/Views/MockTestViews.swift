import SwiftUI

/// Mock tests with original questions, laid out like the exam: numbered もんだい with
/// instructions in Japanese, timed sections, and a score per section at the end.
struct MockListSection: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        Section {
            Text("Original practice questions in the exam's layout. Listening is not included. Scores are a guide, not an official result.")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        ForEach(Level.allCases) { level in
            let tests = model.content.mockTests.filter { $0.level == level }
            if !tests.isEmpty {
                Section(level.name) {
                    ForEach(tests) { test in
                        Button { model.session = .mock(test: test.id) } label: { row(test) }
                            .buttonStyle(.springy)
                    }
                }
            }
        }
    }

    private func row(_ test: MockTest) -> some View {
        HStack(spacing: 12) {
            LevelBadge(level: test.level, size: 34)
            VStack(alignment: .leading, spacing: 2) {
                Text(test.title).font(.headline)
                Text("\(test.questionCount) questions · \(test.sections.reduce(0) { $0 + $1.minutes }) minutes")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            if let score = model.state.mock[test.id] {
                Text("Best \(score.best)/\(score.total)").font(.footnote.bold())
            }
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .contentShape(Rectangle())
    }
}

/// Taking one mock test, a question at a time, then the score for each section.
struct MockTestSessionView: View {
    @Environment(AppModel.self) private var model
    let testID: String

    private struct Item: Hashable {
        let part: MockPart
        let question: MockQuestion
        let number: Int
    }

    @State private var answers: [Int: Int] = [:]
    @State private var index = 0
    @State private var finished = false
    @State private var showPassage = true

    private var test: MockTest? { model.content.mockTest(testID) }

    private var items: [Item] {
        guard let test else { return [] }
        var out: [Item] = []
        for part in test.parts {
            for q in part.questions { out.append(Item(part: part, question: q, number: out.count + 1)) }
        }
        return out
    }

    var body: some View {
        if let test {
            if finished { results(test) } else { taking(test) }
        }
    }

    // MARK: Taking the test

    private func taking(_ test: MockTest) -> some View {
        let all = items
        return VStack(spacing: 12) {
            HStack {
                Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                    .accessibilityLabel("Close")
                QuizBuddy(mood: .thinking)
                ProgressView(value: Double(answers.count), total: Double(max(all.count, 1)))
                Text("\(index + 1)/\(all.count)").monospacedDigit().foregroundStyle(.secondary)
                ReadingHelpButton()
            }
            if index < all.count {
                let item = all[index]
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        partHeader(item.part, test: test)
                        if item.part.kind == .reading || item.part.kind == .cloze, !item.part.passages.isEmpty {
                            passageBlock(item)
                        }
                        questionBlock(item)
                    }
                }
                navigation(count: all.count)
            }
        }
        .padding()
        .artBackground(.lesson)
    }

    private func partHeader(_ part: MockPart, test: MockTest) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(test.sections.first { $0.id == part.section }?.title ?? "") · もんだい\(part.number)")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            Text(part.instructions).font(.headline)
            Text(part.english).font(.footnote).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
    }

    private func passageBlock(_ item: Item) -> some View {
        let passages = item.question.passage.map { i in item.part.passages.indices.contains(i) ? [item.part.passages[i]] : [] }
            ?? item.part.passages
        return DisclosureGroup(isExpanded: $showPassage) {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(Array(passages.enumerated()), id: \.offset) { _, p in
                    if !p.title.isEmpty { Text(p.title).font(.subheadline.bold()) }
                    ReadingTextView(paragraphs: p.paragraphs, notice: p.notice)
                }
            }
            .padding(.top, 6)
        } label: {
            Text("Text").font(.headline)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
    }

    @ViewBuilder
    private func questionBlock(_ item: Item) -> some View {
        let q = item.question
        VStack(alignment: .leading, spacing: 10) {
            Text("\(item.number)").font(.caption.bold()).foregroundStyle(.secondary)
            if q.promptHelp {
                RubyText(text: q.promptText, size: 19)
            } else {
                q.prompt.reduce(Text("")) { line, piece in
                    line + Text(piece.text).underline(piece.underlined).bold(piece.underlined)
                }
                .font(.system(size: 19))
            }
            ForEach(Array(q.options.enumerated()), id: \.offset) { number, option in
                Button {
                    answers[item.number] = number
                    Feedback.shared.play(.flip)
                } label: {
                    HStack(alignment: .top, spacing: 10) {
                        Text("\(number + 1)").font(.subheadline.bold()).foregroundStyle(.secondary)
                        RubyText(text: option, allowHelp: q.optionHelp)
                        Spacer(minLength: 0)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(answers[item.number] == number ? Color.accentColor.opacity(0.22) : Color.secondary.opacity(0.08),
                                in: RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.springy)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    private func navigation(count: Int) -> some View {
        HStack {
            Button("Back") { index = max(0, index - 1) }
                .secondaryGlassButton()
                .disabled(index == 0)
            Spacer()
            if index + 1 < count {
                Button("Next") { index += 1 }
                    .primaryGlassButton()
                    .keyboardShortcut(.defaultAction)
            } else {
                Button("Finish the test") { finish() }
                    .primaryGlassButton()
                    .keyboardShortcut(.defaultAction)
            }
        }
    }

    // MARK: Results

    /// Right answers and questions for each section: vocabulary, grammar and reading.
    private var sectionScores: [(id: String, title: String, right: Int, total: Int)] {
        // Part ids start with m (vocabulary), g (grammar) or r (reading), as in the web demo.
        let groups: [(String, String)] = [("m", "Vocabulary 文字・語彙"), ("g", "Grammar 文法"), ("r", "Reading 読解")]
        return groups.compactMap { id, title in
            let these = items.filter { $0.part.id.hasPrefix(id) }
            guard !these.isEmpty else { return nil }
            return (id, title, these.filter { answers[$0.number] == $0.question.answer }.count, these.count)
        }
    }

    private func finish() {
        let right = items.filter { answers[$0.number] == $0.question.answer }.count
        var sections: [String: [Int]] = [:]
        for s in sectionScores { sections[s.id] = [s.right, s.total] }
        model.saveScore(mock: testID, right: right, total: items.count, sections: sections)
        finished = true
        Feedback.shared.play(.celebrate)
    }

    private func results(_ test: MockTest) -> some View {
        let all = items
        let right = all.filter { answers[$0.number] == $0.question.answer }.count
        let wrong = all.filter { answers[$0.number] != $0.question.answer }
        return ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                DeerCelebration(percent: all.isEmpty ? 0 : right * 100 / all.count)
                    .frame(maxWidth: .infinity)
                Text("\(right) of \(all.count) on \(test.title)").font(.title2.bold())
                ForEach(Array(sectionScores.enumerated()), id: \.offset) { _, s in
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(s.title).font(.subheadline.bold())
                            Spacer()
                            Text("\(s.right)/\(s.total)").monospacedDigit()
                        }
                        ProgressView(value: Double(s.right), total: Double(max(s.total, 1)))
                            .tint(Double(s.right) / Double(max(s.total, 1)) >= 0.6 ? .green : .orange)
                    }
                }
                Text("A guide: about 60% in every section is a good sign you are ready for this part of the exam.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                if !wrong.isEmpty {
                    Text("To look at again").font(.headline)
                    ForEach(wrong, id: \.number) { item in
                        VStack(alignment: .leading, spacing: 3) {
                            Text("\(item.number). \(item.question.promptText)").font(.subheadline)
                            Text("Answer: \(item.question.options[item.question.answer])").font(.subheadline.bold())
                            Text(item.question.explanation).font(.footnote).foregroundStyle(.secondary)
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 12))
                    }
                }
                HStack {
                    Button("Take it again") {
                        answers = [:]
                        index = 0
                        finished = false
                    }
                    .secondaryGlassButton()
                    Spacer()
                    Button("Done") { model.session = nil }
                        .primaryGlassButton()
                }
            }
            .padding()
        }
        .artBackground(.lesson)
    }
}
