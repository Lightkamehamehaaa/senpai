import SwiftUI

/// Search: look up any word, kanji, grammar point or kana in the app, in English, kana, kanji or rōmaji.
struct DictionaryView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @State private var query = ""
    @State private var filter: Filter = .all
    @State private var openWord: VocabItem?
    @State private var strokesFor: KanjiItem?
    @State private var kanaFor: KanaItem?

    enum Filter: String, CaseIterable, Identifiable {
        case all = "All", words = "Words", kanji = "Kanji", grammar = "Grammar", kana = "Kana"
        var id: String { rawValue }
    }

    private static let examples = ["eat", "school", "たべる", "水", "kara", "〜たい", "ka"]

    var body: some View {
        let search = DictionarySearch(content: model.content)
        let results = search.search(query)
        List {
            Section {
                Picker("Show", selection: $filter) {
                    ForEach(Filter.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)
            }
            if let results {
                Section {
                    Text(results.count == 0 ? "Nothing found. Try another spelling, or search in English."
                                            : "\(results.count) \(results.count == 1 ? "result" : "results")")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .accessibilityAddTraits(.updatesFrequently)
                }
                group(.words, "Words", results.words) { item in
                    Button { openWord = item } label: {
                        row(big: item.word, title: item.kana, detail: "\(item.level.name) · \(item.meaning)")
                    }
                }
                group(.kanji, "Kanji", results.kanji) { item in
                    Button { strokesFor = item } label: {
                        row(big: item.kanji, title: item.meaning, detail: "\(item.onyomi) · \(item.kunyomi)")
                    }
                }
                group(.grammar, "Grammar", results.grammar) { point in
                    NavigationLink(value: point) {
                        row(big: nil, title: point.pattern, detail: "\(point.level.name) · \(point.meaning)")
                    }
                }
                group(.kana, "Kana", results.kana) { item in
                    Button { kanaFor = item } label: {
                        row(big: item.kana, title: item.romaji, detail: item.script == .hiragana ? "Hiragana" : "Katakana")
                    }
                }
            } else {
                Section("Try one of these") {
                    ForEach(Self.examples, id: \.self) { example in
                        Button(example) { query = example }
                    }
                }
            }
        }
        .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "English, kana, kanji or rōmaji")
        .autocorrectionDisabled()
        .textInputAutocapitalization(.never)
        .artListBackground(.review)
        .navigationTitle(LabelLanguage(rawValue: labels)?.title("辞書", "Search") ?? "Search")
        .sheet(item: $openWord) { WordDetailSheet(item: $0).presentationDetents([.medium, .large]) }
        .sheet(item: $strokesFor) { item in
            StrokeOrderView(text: item.kanji, caption: KanjiSection.caption(for: item), kanji: item)
                .presentationDetents([.large])
        }
        .sheet(item: $kanaFor) { item in
            StrokeOrderView(text: item.kana, caption: item.romaji)
                .presentationDetents([.large])
        }
    }

    /// One group of results: six in All, up to 30 when the group is picked on its own.
    @ViewBuilder
    private func group<Item: Identifiable, Row: View>(_ kind: Filter, _ title: String, _ items: [Item],
                                                      @ViewBuilder row: @escaping (Item) -> Row) -> some View {
        if (filter == .all || filter == kind) && !items.isEmpty {
            let limit = filter == .all ? 6 : 30
            Section {
                ForEach(Array(items.prefix(limit))) { row($0) }
                if items.count > limit {
                    if filter == .all {
                        Button("See all \(items.count)") { filter = kind }
                    } else {
                        Text("Showing \(limit) of \(items.count). Add more letters to narrow it down.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
            } header: {
                Text("\(title) · \(items.count)")
            }
        }
    }

    private func row(big: String?, title: String, detail: String) -> some View {
        HStack(spacing: 12) {
            if let big { Text(big).font(.title2).frame(minWidth: 56, alignment: .leading) }
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(detail).font(.footnote).foregroundStyle(.secondary).lineLimit(2)
            }
            Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
    }
}
