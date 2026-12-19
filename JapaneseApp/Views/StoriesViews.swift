import SwiftUI

/// The Read tab: illustrated stories, N3 reading practice and the mock test, one section at a time.
struct ReadView: View {
    /// Redraws the title when the heading language changes.
    @AppStorage(LabelLanguage.storageKey) private var labelsTick = LabelLanguage.both.rawValue
    @AppStorage("readSection") private var section = "stories"

    var body: some View {
        List {
            Section {
                SectionTabs(tabs: [SectionTabs.Tab(id: "stories", japanese: "物語", english: "Stories"),
                                   SectionTabs.Tab(id: "reading", japanese: "読解", english: "Reading"),
                                   SectionTabs.Tab(id: "mock", japanese: "模試", english: "Mock test")],
                            selection: $section)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            }
            switch section {
            case "reading": ReadingListSection()
            case "mock": MockListSection()
            default: StoryListSection()
            }
        }
        .artListBackground(.grammar)
        .navigationTitle(title)
    }

    private var title: String {
        switch section {
        case "reading": LabelLanguage.current.title("読解", "Reading")
        case "mock": LabelLanguage.current.title("模試", "Mock test")
        default: LabelLanguage.current.title("物語", "Stories")
        }
    }
}

/// Short original stories with a picture for each paragraph, grouped by level.
struct StoryListSection: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        let read = model.content.stories.filter { model.state.stories[$0.id] != nil }.count
        Section {
            Text("Short stories with a picture for each part. Read, then answer a few questions. \(read) of \(model.content.stories.count) read.")
                .font(.footnote)
                .foregroundStyle(.secondary)
            if let next = model.nextStory {
                NavigationLink(value: next) { StoryRow(story: next, big: true) }
            }
        }
        ForEach(Level.allCases) { level in
            let stories = model.content.stories.filter { $0.jlpt == level }
            if !stories.isEmpty {
                Section(level.name) {
                    ForEach(stories) { story in
                        NavigationLink(value: story) { StoryRow(story: story) }
                    }
                }
            }
        }
    }
}

struct StoryRow: View {
    @Environment(AppModel.self) private var model
    let story: Story
    var big = false

    var body: some View {
        HStack(spacing: 12) {
            ArtView(name: story.paragraphs.first?.art, cornerRadius: 10).frame(width: big ? 104 : 64)
            VStack(alignment: .leading, spacing: 2) {
                if big { Text("Read next").font(.caption.bold()).foregroundStyle(Color.accentColor) }
                Text(story.title).font(.headline)
                Text(story.japanese).font(.footnote).foregroundStyle(.secondary)
                if big { Text(story.summary).font(.footnote).foregroundStyle(.secondary).lineLimit(2) }
            }
            Spacer(minLength: 0)
            if let score = model.state.stories[story.id] {
                Text("\(score.best)/\(score.total)")
                    .font(.footnote.bold())
                    .foregroundStyle(score.best == score.total ? .green : .secondary)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

/// One story: each picture, its Japanese sentences and a hidden English version, then the questions.
struct StoryReaderView: View {
    @Environment(AppModel.self) private var model
    let story: Story

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(story.jlpt.name) · \(story.japanese)").font(.subheadline).foregroundStyle(.secondary)
                    Text(story.summary).font(.subheadline)
                }
                ForEach(Array(story.paragraphs.enumerated()), id: \.offset) { _, paragraph in
                    StoryParagraphView(paragraph: paragraph)
                }
                Button { model.session = .story(id: story.id) } label: {
                    Text("Answer \(story.questions.count) questions").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
            }
            .padding()
            .frame(maxWidth: 720)
            .frame(maxWidth: .infinity)
        }
        .artBackground(.grammar)
        .navigationTitle(story.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .topBarTrailing) { ReadingHelpButton() } }
    }
}

struct StoryParagraphView: View {
    let paragraph: StoryParagraph
    var showPicture = true

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if showPicture { ArtView(name: paragraph.art) }
            VStack(alignment: .leading, spacing: 4) {
                ForEach(Array(paragraph.sentences.enumerated()), id: \.offset) { _, sentence in
                    RubyText(text: sentence, size: 19)
                }
            }
            DisclosureGroup("Show English") {
                Text(paragraph.english).font(.subheadline).frame(maxWidth: .infinity, alignment: .leading)
            }
            .font(.footnote)
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }
}

/// The questions after a story. The story stays one tap away above them.
struct StorySessionView: View {
    @Environment(AppModel.self) private var model
    let storyID: String

    @State private var index = 0
    @State private var picked: Int?
    @State private var score = 0
    @State private var missed: [Int] = []
    @State private var result: SessionResult?
    @State private var showStory = false

    private var story: Story? { model.content.story(storyID) }

    var body: some View {
        if let result {
            ResultView(result: result) { model.session = nil }
                .artBackground(.lesson)
        } else if let story {
            VStack(spacing: 12) {
                HStack {
                    Button { model.session = nil } label: { Image(systemName: "xmark").font(.title3) }
                        .accessibilityLabel("Close")
                    QuizBuddy(mood: picked.map { p -> QuizBuddy.Mood in index < story.questions.count && p == story.questions[index].answer ? .right : .wrong } ?? .thinking)
                    ProgressView(value: Double(index + (picked == nil ? 0 : 1)), total: Double(max(story.questions.count, 1)))
                    ReadingHelpButton()
                }
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        DisclosureGroup(isExpanded: $showStory) {
                            VStack(spacing: 10) {
                                ForEach(Array(story.paragraphs.enumerated()), id: \.offset) { _, p in
                                    StoryParagraphView(paragraph: p, showPicture: false)
                                }
                            }
                            .padding(.top, 6)
                        } label: {
                            Text("\(story.title) · \(story.japanese)").font(.headline)
                        }
                        .padding(14)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
                        if index < story.questions.count { question(story.questions[index], total: story.questions.count) }
                    }
                    .frame(maxWidth: 720)
                    .frame(maxWidth: .infinity)
                }
            }
            .padding()
            .artBackground(.lesson)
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
                .buttonStyle(.plain)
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
        if right { score += 1 } else { missed.append(index) }
        Feedback.shared.play(right ? .correct : .wrong)
    }

    private func next() {
        picked = nil
        index += 1
        guard let story, index >= story.questions.count else { return }
        model.saveScore(story: story.id, right: score, total: story.questions.count)
        result = SessionResult(kind: .story, good: score, total: story.questions.count, missed: [])
    }
}

/// The Home card that leads to the next story.
struct StoryCallout: View {
    let story: Story

    var body: some View {
        HStack(spacing: 12) {
            ArtView(name: story.paragraphs.first?.art, cornerRadius: 12).frame(width: 96)
            VStack(alignment: .leading, spacing: 3) {
                Text("Story to read").font(.caption.bold()).foregroundStyle(.secondary)
                Text(story.title).font(.headline)
                Text("\(story.jlpt.name) · \(story.japanese)").font(.footnote).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        .contentShape(Rectangle())
    }
}
