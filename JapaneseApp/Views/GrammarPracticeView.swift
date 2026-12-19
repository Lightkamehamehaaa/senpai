import SwiftUI

/// Exercises for one or more grammar points: fill the blank, choose the sentence, put words in order.
/// A point moves up a step only if every one of its exercises was right first time.
struct GrammarPracticeView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(ReadingHelp.storageKey) private var helpOn = false
    let pointIDs: [String]
    let mode: StudyMode

    private struct Item: Identifiable {
        let id: Int
        let point: GrammarPoint
        let drill: Drill
        let options: [String]
        let tileOrder: [Int]
    }

    @State private var items: [Item] = []
    @State private var index = 0
    @State private var choice: String?
    @State private var built: [Int] = []
    @State private var checked = false
    @State private var correct = false
    @State private var score = 0
    @State private var allRight: [String: Bool] = [:]
    @State private var result: SessionResult?

    var body: some View {
        if let result {
            ResultView(result: result) { model.session = nil }
                .artBackground(.lesson)
        } else {
            VStack(spacing: 14) {
                header
                if index < items.count {
                    exercise(items[index])
                }
            }
            .padding()
            .artBackground(.lesson)
            .onAppear(perform: prepare)
        }
    }

    private func prepare() {
        guard items.isEmpty else { return }
        var rng = SystemRandomNumberGenerator()
        var list: [Item] = []
        for id in pointIDs {
            guard let point = model.content.grammarPoint(id) else { continue }
            for drill in point.drills {
                list.append(Item(id: list.count, point: point, drill: drill,
                                 options: (drill.options ?? []).shuffled(using: &rng),
                                 tileOrder: DrillChecker.shuffledTiles(for: drill, using: &rng)))
            }
        }
        items = list
    }

    private var header: some View {
        HStack {
            Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                .accessibilityLabel("Close")
            QuizBuddy(mood: checked ? (correct ? .right : .wrong) : .thinking)
            ProgressView(value: Double(index + (checked ? 1 : 0)), total: Double(max(items.count, 1)))
            Text("\(min(index + 1, max(items.count, 1)))/\(max(items.count, 1))")
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func exercise(_ item: Item) -> some View {
        let drill = item.drill
        HStack {
            Text(item.point.pattern)
                .font(.subheadline.bold())
                .padding(.horizontal, 10)
                .padding(.vertical, 3)
                .background(Color.accentColor.opacity(0.12), in: Capsule())
                .foregroundStyle(Color.accentColor)
            Spacer()
            ReadingHelpButton()
        }

        switch drill.type {
        case .fill:
            Text("Fill in the blank").foregroundStyle(.secondary)
            if helpOn, !checked, model.content.ruby[drill.prompt ?? ""] != nil {
                RubyText(text: drill.prompt ?? "", size: 22)
            } else {
                filledPrompt(drill).font(.title2).multilineTextAlignment(.center)
            }
            Text(drill.english).foregroundStyle(.secondary).multilineTextAlignment(.center)
            options(item)
        case .choose:
            Text("Choose the correct sentence").foregroundStyle(.secondary)
            Text(drill.english).font(.title3.bold()).multilineTextAlignment(.center)
            options(item)
        case .order:
            Text("Put the words in order").foregroundStyle(.secondary)
            Text(drill.english).foregroundStyle(.secondary).multilineTextAlignment(.center)
            orderBoard(item)
        }

        Spacer(minLength: 0)

        if checked {
            VStack(alignment: .leading, spacing: 8) {
                Text(correct ? "Correct" : "Not quite").font(.headline).foregroundStyle(correct ? .green : .red)
                RubyText(text: drill.solution)
                if !correct {
                    let chosen = drill.type == .order ? built.map { (drill.tiles ?? [])[$0] }.joined() : (choice ?? "")
                    MistakeHelp(builtIn: MistakeExplainer.builtIn(for: item.point, drill: drill, chosen: chosen),
                                mistake: MistakeExplainer.mistake(for: item.point, drill: drill, chosen: chosen))
                        .id(item.id)
                }
                Button(action: next) {
                    Text("Continue").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
                .tint(correct ? .green : .red)
                .keyboardShortcut(.defaultAction)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background((correct ? Color.green : Color.red).opacity(0.12), in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private func filledPrompt(_ drill: Drill) -> Text {
        let parts = (drill.prompt ?? "").components(separatedBy: "___")
        let before = parts.first ?? ""
        let after = parts.dropFirst().joined(separator: "___")
        let color: Color = checked ? (correct ? .green : .red) : .accentColor
        let blank = Text(checked ? (choice ?? "") : "＿＿").foregroundStyle(color).underline()
        return Text("\(before)\(blank)\(after)")
    }

    private func options(_ item: Item) -> some View {
        VStack(spacing: 10) {
            ForEach(Array(item.options.enumerated()), id: \.offset) { number, option in
                Button { pick(option, item: item) } label: {
                    HStack(spacing: 12) {
                        Text("\(number + 1)")
                            .font(.footnote)
                            .frame(width: 26, height: 26)
                            .background(Color.secondary.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))
                        if helpOn {
                            RubyText(text: option, size: item.drill.type == .choose ? 17 : 20)
                        } else {
                            Text(option).font(item.drill.type == .choose ? .body : .title3)
                                .multilineTextAlignment(.leading)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .frame(minHeight: 56)
                    .background(optionColor(option, item: item), in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.springy)
                .disabled(checked)
                .keyboardShortcut(KeyEquivalent(Character("\(number + 1)")), modifiers: [])
            }
        }
    }

    private func optionColor(_ option: String, item: Item) -> Color {
        guard checked else { return Color.card }
        if option == item.drill.answer { return Color.green.opacity(0.18) }
        if option == choice { return Color.red.opacity(0.18) }
        return Color.card.opacity(0.5)
    }

    private func orderBoard(_ item: Item) -> some View {
        let tiles = item.drill.tiles ?? []
        return VStack(spacing: 14) {
            FlowLayout {
                if built.isEmpty {
                    Text("Tap the words below").foregroundStyle(.secondary)
                }
                ForEach(Array(built.enumerated()), id: \.offset) { position, tile in
                    TileButton(text: tiles[tile], selected: true) {
                        if !checked { built.remove(at: position) }
                    }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 64, alignment: .leading)
            .padding(10)
            .background(boardColor, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(style: StrokeStyle(lineWidth: 2, dash: checked ? [] : [6])).foregroundStyle(boardBorder))

            FlowLayout {
                ForEach(item.tileOrder, id: \.self) { tile in
                    TileButton(text: tiles[tile], selected: false) {
                        if !checked { built.append(tile) }
                    }
                    .opacity(built.contains(tile) ? 0.25 : 1)
                    .disabled(built.contains(tile) || checked)
                }
            }

            if !checked {
                Button("Check") { checkOrder(item) }
                    .primaryGlassButton()
                    .disabled(built.count != tiles.count)
                    .keyboardShortcut(.defaultAction)
            }
        }
    }

    private var boardColor: Color {
        guard checked else { return Color.card }
        return (correct ? Color.green : Color.red).opacity(0.12)
    }

    private var boardBorder: Color {
        guard checked else { return Color.secondary.opacity(0.3) }
        return correct ? .green : .red
    }

    private func pick(_ option: String, item: Item) {
        guard !checked else { return }
        choice = option
        record(DrillChecker.isCorrect(item.drill, choice: option), item: item)
    }

    private func checkOrder(_ item: Item) {
        guard !checked else { return }
        let tiles = item.drill.tiles ?? []
        record(DrillChecker.isCorrect(item.drill, order: built.map { tiles[$0] }), item: item)
    }

    private func record(_ right: Bool, item: Item) {
        checked = true
        correct = right
        if right { score += 1 }
        Feedback.shared.play(right ? .correct : .wrong)
        allRight[item.point.id] = (allRight[item.point.id] ?? true) && right
    }

    private func next() {
        checked = false
        correct = false
        choice = nil
        built = []
        index += 1
        if index >= items.count { finish() }
    }

    private func finish() {
        for id in pointIDs where allRight[id] != nil {
            model.grade(id, correct: allRight[id] ?? false, mode: mode == .practice ? .practice : .quiz)
        }
        let missed = pointIDs.filter { allRight[$0] == false }
        result = SessionResult(kind: .grammar, good: score, total: items.count, missed: missed)
    }
}

private struct TileButton: View {
    let text: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            RubyText(text: text, size: 20)
                .font(.title3)
                .padding(.horizontal, 13)
                .padding(.vertical, 8)
                .background(selected ? Color.accentColor.opacity(0.15) : Color.card,
                            in: RoundedRectangle(cornerRadius: 12))
                .shadow(color: .black.opacity(0.08), radius: 0, x: 0, y: 2)
        }
        .buttonStyle(.springy)
    }
}
