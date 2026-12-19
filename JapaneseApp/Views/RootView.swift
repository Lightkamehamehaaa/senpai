import SwiftUI

struct RootView: View {
    @Environment(AppModel.self) private var model
    @State private var showTour = false
    @State private var showIntro = false
    @AppStorage("introSeen") private var introSeen = false
    @State private var inbox = WeeklyReminder.Inbox.shared

    var body: some View {
        @Bindable var model = model
        @Bindable var inbox = inbox
        // Tab, with the sidebar-adaptable style, gives a tab bar on iPhone and a sidebar you can
        // show or hide on iPad, including in the resizable windows of iPadOS 26 and later.
        TabView(selection: $model.tab) {
            Tab("Home", systemImage: "house.fill", value: AppTab.home) {
                NavigationStack { HomeView().appDestinations().settingsGear() }
            }
            Tab("Words", systemImage: "character.book.closed.ja", value: AppTab.words) {
                NavigationStack { WordsView().appDestinations().settingsGear() }
            }
            Tab("Kana·Kanji", systemImage: "character.ja", value: AppTab.kana) {
                NavigationStack { KanaView().settingsGear() }
            }
            Tab("Grammar", systemImage: "book.fill", value: AppTab.grammar) {
                NavigationStack { GrammarListView().appDestinations().settingsGear() }
            }
            // Four tabs plus search: iPhone fits five, and Search sits apart as its own round button.
            // Read is reached from a card on Home.
            Tab(value: AppTab.search, role: .search) {
                NavigationStack { DictionaryView().appDestinations().settingsGear() }
            }
        }
        .tabViewStyle(.sidebarAdaptable)
        .tabBarShrinksOnScroll()
        .sheet(isPresented: $model.showSettings) {
            NavigationStack { SettingsView(asSheet: true).appDestinations() }
        }
        .sheet(isPresented: $inbox.openSummary) {
            NavigationStack {
                // The reminder comes on Sunday evening, the last day of the current week.
                WeeklySummaryView(start: model.weekKey())
                    .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Done") { inbox.openSummary = false } } }
            }
        }
        // First launch: the intro, then the tour for new learners.
        .fullScreenCover(isPresented: $showIntro, onDismiss: {
            introSeen = true
            if model.needsOnboarding { showTour = true }
        }) { IntroView() }
        .fullScreenCover(isPresented: $showTour) { OnboardingView() }
        .onAppear {
            // New learners see the intro once, then the tour. Settings can replay either.
            if model.needsOnboarding { if introSeen { showTour = true } else { showIntro = true } }
        }
        .fullScreenCover(item: $model.session) { session in
            switch session {
            case let .flashcards(ids, mode, _):
                FlashcardSessionView(ids: ids, mode: mode)
            case let .quiz(level):
                QuizView(level: level)
            case let .grammar(ids, mode):
                GrammarPracticeView(pointIDs: ids, mode: mode)
            case let .kanaQuiz(script, group):
                KanaQuizView(script: script, group: group)
            case let .kanjiQuiz(unit):
                KanjiQuizView(unit: unit)
            case let .reading(passage):
                ReadingSessionView(passageID: passage)
            case let .mock(test):
                MockTestSessionView(testID: test)
            case let .story(id):
                StorySessionView(storyID: id)
            }
        }
    }
}

extension View {
    /// Pushes shared by every tab's navigation stack.
    func appDestinations() -> some View {
        navigationDestination(for: Level.self) { LevelView(level: $0) }
            .navigationDestination(for: GrammarPoint.self) { GrammarLessonView(point: $0) }
            .navigationDestination(for: Story.self) { StoryReaderView(story: $0) }
    }

    /// The gear at the top of each tab that opens Settings.
    func settingsGear() -> some View { modifier(SettingsGear()) }
}

private struct SettingsGear: ViewModifier {
    @Environment(AppModel.self) private var model

    func body(content: Self.Content) -> some View {
        content.toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { model.showSettings = true } label: { Image(systemName: "gearshape") }
                    .accessibilityLabel("Settings")
            }
        }
    }
}
