import SwiftUI

struct GrammarListView: View {
    /// Redraws the title when the heading language changes.
    @AppStorage(LabelLanguage.storageKey) private var labelsTick = LabelLanguage.both.rawValue
    @Environment(AppModel.self) private var model
    @AppStorage("grammarLevel") private var grammarLevel = Level.n5.rawValue

    private var level: Level { Level(rawValue: grammarLevel) ?? .n5 }

    var body: some View {
        let stats = model.grammarStats(level)
        List {
            Section {
                Picker("Level", selection: $grammarLevel) {
                    ForEach(Level.allCases) { Text($0.name).tag($0.rawValue) }
                }
                .pickerStyle(.segmented)
                ProgressLine(learned: stats.learned, total: stats.total, due: stats.due)
            }
            ForEach(Content.groupedByUnit(model.content.grammar(for: level), unit: \.unit, starter: "Starter points"), id: \.name) { group in
            Section(group.name) {
                ForEach(group.items) { point in
                    NavigationLink(value: point) {
                        HStack(spacing: 12) {
                            ArtView(name: point.image, cornerRadius: 10).frame(width: 64)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(point.pattern).font(.headline)
                                Text(point.meaning).font(.footnote).foregroundStyle(.secondary).lineLimit(2)
                            }
                            Spacer()
                            ProgressTag(progress: model.progress(point.id), isDue: model.isDue(point.id))
                        }
                    }
                }
            }
            }
        }
        .artListBackground(.grammar)
        .navigationTitle(LabelLanguage.current.title("文法", "Grammar"))
    }
}
