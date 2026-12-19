import SwiftUI

/// Ten multiple-choice questions mixing meaning, word, reading and picture questions.
struct QuizView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(ReadingHelp.storageKey) private var helpOn = false
    let level: Level

    @State private var questions: [QuizQuestion] = []
    @State private var index = 0
    @State private var picked: VocabItem?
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
                if index < questions.count {
                    question(questions[index])
                }
            }
            .padding()
            .artBackground(.lesson)
            .onAppear {
                if questions.isEmpty {
                    let items = model.content.vocab(for: level)
                    let seen = Set(items.map(\.id).filter { model.progress($0) != nil })
                    questions = QuizBuilder().build(from: items, seen: seen)
                }
            }
        }
    }

    private var header: some View {
        HStack {
            Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                .accessibilityLabel("Close")
            QuizBuddy(mood: picked.map { p -> QuizBuddy.Mood in index < questions.count && p.id == questions[index].item.id ? .right : .wrong } ?? .thinking)
            ProgressView(value: Double(index + (picked == nil ? 0 : 1)), total: Double(max(questions.count, 1)))
            Text("\(min(index + 1, max(questions.count, 1)))/\(max(questions.count, 1))")
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func question(_ q: QuizQuestion) -> some View {
        HStack {
            Text("\(level.name) quiz").font(.subheadline.bold()).foregroundStyle(.secondary)
            Spacer()
            ReadingHelpButton()
        }
        VStack(spacing: 12) {
            switch q.kind {
            case .meaning:
                Text("What does this mean?").foregroundStyle(.secondary)
                RubyText(text: q.item.word, size: 56, weight: .medium)
            case .word:
                Text("Which word means…").foregroundStyle(.secondary)
                Text(q.item.meaning).font(.title.bold()).multilineTextAlignment(.center)
                ArtView(name: q.item.image, cornerRadius: 12).frame(width: 120)
            case .reading:
                Text("How do you read this?").foregroundStyle(.secondary)
                RubyText(text: q.item.word, size: 56, weight: .medium, allowHelp: false)
                if helpOn {
                    Text("Reading help is hidden here, since the reading is the answer.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            case .picture:
                Text("Which word matches the picture?").foregroundStyle(.secondary)
                ArtView(name: q.item.image, cornerRadius: 18)
                    .frame(maxWidth: 260)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Picture of: \(q.item.meaning)")
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 20))

        VStack(spacing: 10) {
            ForEach(Array(q.options.enumerated()), id: \.element.id) { number, option in
                Button { choose(option, in: q) } label: {
                    HStack(spacing: 12) {
                        Text("\(number + 1)")
                            .font(.footnote)
                            .frame(width: 26, height: 26)
                            .background(Color.secondary.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))
                        if q.kind == .word || q.kind == .picture {
                            RubyText(text: option.word, size: 20)
                        } else {
                            Text(q.label(for: option)).font(.title3)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .frame(minHeight: 56)
                    .background(background(for: option, in: q), in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(border(for: option, in: q), lineWidth: 2))
                }
                .buttonStyle(.springy)
                .disabled(picked != nil)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
        }

        Spacer(minLength: 0)

        if let picked {
            let right = picked.id == q.item.id
            VStack(alignment: .leading, spacing: 8) {
                Text(right ? "Correct" : "Not quite").font(.headline).foregroundStyle(right ? .green : .red)
                Text("\(q.item.word) · \(q.item.kana) · \(q.item.meaning)")
                if !right {
                    MistakeHelp(builtIn: MistakeExplainer.builtIn(for: q, picked: picked),
                                mistake: MistakeExplainer.mistake(for: q, picked: picked))
                        .id(q.id)
                }
                Button(action: next) {
                    Text("Continue").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
                .tint(right ? .green : .red)
                .keyboardShortcut(.defaultAction)
            }
            .padding()
            .background((right ? Color.green : Color.red).opacity(0.14), in: RoundedRectangle(cornerRadius: 18))
            .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private func background(for option: VocabItem, in q: QuizQuestion) -> Color {
        guard picked != nil else { return Color.card }
        if option.id == q.item.id { return Color.green.opacity(0.15) }
        if option.id == picked?.id { return Color.red.opacity(0.15) }
        return Color.card.opacity(0.5)
    }

    private func border(for option: VocabItem, in q: QuizQuestion) -> Color {
        guard picked != nil else { return .clear }
        if option.id == q.item.id { return .green }
        if option.id == picked?.id { return .red }
        return .clear
    }

    private func choose(_ option: VocabItem, in q: QuizQuestion) {
        guard picked == nil else { return }
        picked = option
        let right = option.id == q.item.id
        if right { score += 1 } else { wrong.append(q.item.id) }
        model.grade(q.item.id, correct: right, mode: .quiz)
        Feedback.shared.play(right ? .correct : .wrong)
        Feedback.shared.speak(q.item.word)
    }

    private func next() {
        picked = nil
        index += 1
        if index >= questions.count {
            result = SessionResult(kind: .quiz, good: score, total: questions.count, missed: wrong)
        }
    }
}
