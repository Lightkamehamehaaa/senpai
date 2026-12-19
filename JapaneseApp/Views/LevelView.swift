import SwiftUI

struct LevelView: View {
    @Environment(AppModel.self) private var model
    @AppStorage("sessionSize") private var sessionSize = 10
    @AppStorage("lastLevel") private var lastLevel = Level.n5.rawValue
    @AppStorage("grammarLevel") private var grammarLevel = Level.n5.rawValue
    let level: Level
    @State private var strokesFor: VocabItem?

    var body: some View {
        let stats = model.wordStats(level)
        let queued = model.lessonQueue(level, size: sessionSize).count
        List {
            Section {
                HStack(spacing: 14) {
                    LevelBadge(level: level, size: 64)
                    VStack(alignment: .leading) {
                        Text(level.title).font(.title2.bold())
                        Text("\(stats.total) words · \(model.content.grammar(for: level).count) grammar points")
                            .foregroundStyle(.secondary)
                    }
                }
                HStack {
                    StatTile(value: stats.new, label: "New")
                    StatTile(value: stats.due, label: "Due", color: .red)
                    StatTile(value: stats.learned - stats.mastered, label: "Learning")
                    StatTile(value: stats.mastered, label: "Mastered", color: .green)
                }
            }
            Section {
                Button(queued > 0 ? "Start lesson · \(queued) cards" : "Practise · nothing due") {
                    lastLevel = level.rawValue
                    model.startLesson(level, size: sessionSize)
                }
                Button("Quiz · \(min(10, stats.total)) questions") {
                    lastLevel = level.rawValue
                    model.session = .quiz(level: level)
                }
                Button("Grammar · \(model.content.grammar(for: level).count) points") {
                    grammarLevel = level.rawValue
                    model.tab = .grammar
                }
            }
            ForEach(Content.groupedByUnit(model.content.vocab(for: level), unit: \.unit, starter: "Starter words"), id: \.name) { group in
            Section(group.name) {
                ForEach(group.items) { item in
                    Button { strokesFor = item } label: {
                        HStack(spacing: 12) {
                            Text(item.word).font(.title2).frame(minWidth: 72, alignment: .leading)
                            VStack(alignment: .leading) {
                                Text(item.kana)
                                Text(item.meaning).font(.footnote).foregroundStyle(.secondary)
                            }
                            Spacer()
                            ProgressTag(progress: model.progress(model.cardIDs(item)[0]), isDue: model.isDue(model.cardIDs(item)[0]))
                            Text("書")
                                .font(.caption.bold())
                                .frame(width: 24, height: 24)
                                .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 6))
                                .foregroundStyle(Color.accentColor)
                        }
                    }
                    .buttonStyle(.springy)
                    .accessibilityHint("Shows stroke order")
                    .swipeActions {
                        let id = model.cardIDs(item)[0]
                        if model.progress(id)?.suspended == true {
                            Button("Resume") { model.resume(id) }.tint(.green)
                        } else {
                            Button("Pause") { model.pause(id) }.tint(.gray)
                        }
                    }
                }
            }
            }
        }
        .artListBackground(.home)
        .navigationTitle(level.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $strokesFor) { item in
            StrokeOrderView(text: item.word, caption: "\(item.word) · \(item.kana) · \(item.meaning)")
        }
    }
}

struct StatTile: View {
    let value: Int
    let label: String
    var color: Color = .primary

    var body: some View {
        VStack {
            Text("\(value)").font(.title2.bold()).foregroundStyle(color)
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}
