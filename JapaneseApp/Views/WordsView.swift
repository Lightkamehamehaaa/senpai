import SwiftUI

/// Every word from N5 to N2, by level and topic, with search and filters.
struct WordsView: View {
    @Environment(AppModel.self) private var model
    @AppStorage("sessionSize") private var sessionSize = 10
    @AppStorage("wordsLevel") private var levelName = Level.n5.rawValue
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @State private var query = ""
    @State private var filter = WordFilter.all
    @State private var open: VocabItem?

    enum WordFilter: String, CaseIterable, Identifiable {
        case all = "All", new = "New", due = "Due", learning = "Learning", mastered = "Mastered"
        var id: String { rawValue }
    }

    private var level: Level { Level(rawValue: levelName) ?? .n5 }

    private func state(_ item: VocabItem) -> WordFilter {
        let id = model.cardIDs(item)[0]
        guard let p = model.progress(id), p.state != .new else { return .new }
        if model.isDue(id) { return .due }
        return p.box >= 4 ? .mastered : .learning
    }

    private func matches(_ item: VocabItem, _ q: String) -> Bool {
        if q.isEmpty { return true }
        let letters = q.filter(\.isLetter)
        return item.word.contains(q) || item.kana.contains(q) || item.meaning.lowercased().contains(q)
            || (!letters.isEmpty && item.romaji.lowercased().filter(\.isLetter).contains(letters))
    }

    private var shown: [VocabItem] {
        let q = query.trimmingCharacters(in: .whitespaces).lowercased()
        let pool = q.isEmpty ? model.content.vocab(for: level) : model.content.vocab
        return pool.filter { matches($0, q) && (filter == .all || state($0) == filter) }
    }

    var body: some View {
        let stats = model.wordStats(level)
        let words = shown
        List {
            Section {
                Picker("Level", selection: $levelName) {
                    ForEach(Level.allCases) { Text($0.name).tag($0.rawValue) }
                }
                .pickerStyle(.segmented)
                HStack {
                    StatTile(value: stats.new, label: "New")
                    StatTile(value: stats.due, label: "Due", color: .red)
                    StatTile(value: stats.learned - stats.mastered, label: "Learning")
                    StatTile(value: stats.mastered, label: "Mastered", color: .green)
                }
                Button("Study \(level.name) words") { model.startLesson(level, size: sessionSize) }
                Button("Quiz") { model.session = .quiz(level: level) }
                Picker("Show", selection: $filter) {
                    ForEach(WordFilter.allCases) { Text($0.rawValue).tag($0) }
                }
            } footer: {
                Text("\(words.count) \(words.count == 1 ? "word" : "words")\(query.isEmpty ? "" : " found")")
            }
            if words.isEmpty {
                Text(query.isEmpty ? "No words here with this filter." : "No words match that search.")
                    .foregroundStyle(.secondary)
            }
            ForEach(Content.groupedByUnit(words, unit: { query.isEmpty ? $0.unit : Optional("\($0.level.name) · \($0.unit ?? "Starter words")") }, starter: "Starter words"), id: \.name) { group in
                Section {
                    ForEach(group.items) { item in
                        Button { open = item } label: { row(item) }
                            .buttonStyle(.springy)
                    }
                } header: {
                    HStack {
                        Text(group.name)
                        Spacer()
                        if query.isEmpty, let unit = group.items.first?.unit {
                            Button("Learn") { learn(unit: unit) }
                                .font(.caption.bold())
                                .accessibilityLabel("Learn \(group.name)")
                        }
                    }
                }
            }
        }
        .searchable(text: $query, prompt: "English, kana, kanji or rōmaji")
        .artListBackground(.review)
        .navigationTitle(LabelLanguage(rawValue: labels)?.title("語彙", "Words") ?? "Words")
        .sheet(item: $open) { item in
            WordDetailSheet(item: item)
                .presentationDetents([.medium, .large])
        }
    }

    private func row(_ item: VocabItem) -> some View {
        HStack(spacing: 12) {
            Text(item.word).font(.title3).frame(minWidth: 64, alignment: .leading)
            VStack(alignment: .leading) {
                Text(item.kana)
                Text(item.meaning).font(.footnote).foregroundStyle(.secondary).lineLimit(2)
            }
            Spacer()
            let s = state(item)
            Text(s.rawValue)
                .font(.caption.weight(.semibold))
                .foregroundStyle(s == .due ? Color.red : s == .mastered ? .green : s == .learning ? .accentColor : .secondary)
        }
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }

    /// New and due cards from one topic, or practice when the topic has none.
    private func learn(unit: String) {
        let items = model.content.vocab(for: level).filter { $0.unit == unit }
        let ids = items.flatMap { model.cardIDs($0) }
        let queue = model.engine.lessonQueue(ids, state: model.state, now: model.now, size: sessionSize, limits: model.limits, chosenGroup: true)
        model.session = queue.isEmpty
            ? .flashcards(ids: Array(ids.shuffled().prefix(sessionSize)), mode: .practice, level: level)
            : .flashcards(ids: queue, mode: .learn, level: level)
    }
}

/// A word's card: reading, meaning, an example and a button to practise it.
struct WordDetailSheet: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    let item: VocabItem

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(alignment: .firstTextBaseline) {
                        Text(item.word).font(.system(size: 44, weight: .semibold))
                        SpeakButton(text: item.kana, size: .title2)
                    }
                    Text("\(item.kana) · \(item.romaji)").font(.title3).foregroundStyle(.secondary)
                    Text(item.meaning).font(.title3.bold())
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.example.jp).font(.body)
                        Text(item.example.kana).font(.footnote).foregroundStyle(.secondary)
                        Text(item.example.en).font(.footnote)
                    }
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                    Text("\(item.level.name) · \(item.unit ?? "Starter words")").font(.caption).foregroundStyle(.secondary)
                    Button {
                        dismiss()
                        // Start the practice once this sheet has gone, so the full-screen lesson isn't
                        // presented while a sheet is still closing.
                        let ids = model.cardIDs(item), level = item.level
                        Task { @MainActor in
                            try? await Task.sleep(for: .milliseconds(450))
                            model.session = .flashcards(ids: ids, mode: .practice, level: level)
                        }
                    } label: {
                        Text("Practise this word").frame(maxWidth: .infinity).padding(.vertical, 6)
                    }
                    .primaryGlassButton()
                }
                .padding()
            }
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Close") { dismiss() } } }
        }
    }
}
