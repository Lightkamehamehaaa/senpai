import SwiftUI

struct SettingsView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(ReadingHelp.storageKey) private var readingHelp = false
    @AppStorage("dailyGoal") private var dailyGoal = 10
    @AppStorage("sessionSize") private var sessionSize = 10
    @AppStorage(KanjiLevelSetting.storageKey) private var kanjiLevel = KanjiLevelSetting.all.rawValue
    @AppStorage(AppModel.Keys.newPerDay) private var newPerDay = 10
    @AppStorage(AppModel.Keys.reviewsPerDay) private var reviewsPerDay = 100
    @AppStorage(AppModel.Keys.direction) private var direction = AppModel.CardDirection.japaneseToEnglish.rawValue
    @AppStorage(AppModel.Keys.typed) private var typedAnswers = false
    @AppStorage(FeedbackSettings.hapticsKey) private var haptics = true
    @AppStorage(FeedbackSettings.soundKey) private var sounds = true
    @AppStorage(FeedbackSettings.speechKey) private var speech = true
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @AppStorage(WeeklyReminder.storageKey) private var reminderOn = false
    @State private var reminderDenied = false
    @State private var confirmReset = false
    @State private var showTour = false
    @State private var showIntro = false
    @AppStorage(IntroMusic.storageKey) private var introMusic = true
    @AppStorage(Ambience.motionKey) private var movingBackgrounds = true
    @AppStorage(Ambience.hemisphereKey) private var hemisphere = Ambience.Hemisphere.japan.rawValue
    @Environment(\.dismiss) private var dismiss
    /// True when Settings opens as a sheet from a tab's gear, so it gets a Done button.
    var asSheet = false

    var body: some View {
        @Bindable var model = model
        Form {
            Section {
                Picker("Button language", selection: $labels) {
                    ForEach(LabelLanguage.allCases) { Text($0.label).tag($0.rawValue) }
                }
                .pickerStyle(.segmented)
                Button("Replay the welcome tour") { showTour = true }
                NavigationLink("Your week") { WeeklySummaryView(start: model.weekKey()) }
                NavigationLink("Stamp book") { StampBookView() }
                Toggle("Weekly summary reminder", isOn: Binding(get: { reminderOn }, set: { on in
                    if on {
                        Task {
                            let ok = await WeeklyReminder.enable()
                            reminderOn = ok
                            reminderDenied = !ok
                        }
                    } else {
                        WeeklyReminder.disable()
                        reminderOn = false
                    }
                }))
            } header: {
                Text("App")
            } footer: {
                Text(reminderDenied
                     ? "Notifications are off for this app. You can turn them on in the Settings app, under Notifications."
                     : "Button language: English swaps the Japanese titles and section buttons, such as 文法, for English ones. The Sunday evening reminder is set on this device and opens your weekly summary.")
            }
            Section {
                Button("Play the intro") { showIntro = true }
                Toggle("Intro music", isOn: $introMusic)
                Toggle("Moving backgrounds", isOn: $movingBackgrounds)
                Picker("Seasons follow", selection: $hemisphere) {
                    ForEach(Ambience.Hemisphere.allCases) { Text($0.label).tag($0.rawValue) }
                }
            } header: {
                Text("Look and sound")
            } footer: {
                Text("Backgrounds change with the time of day and the season: petals in spring, fireflies in summer, maple leaves in autumn and snow in winter. They stay still when Reduce Motion is on.")
            }
            Section {
                Toggle("Reading help (furigana and rōmaji)", isOn: $readingHelp)
            } header: {
                Text("Reading help")
            } footer: {
                Text("The same switch as the ふりがな button on every lesson.")
            }
            Section {
                Picker("Show kanji up to", selection: $kanjiLevel) {
                    ForEach(KanjiLevelSetting.allCases) { Text($0.label).tag($0.rawValue) }
                }
                .pickerStyle(.segmented)
                RubyText(text: KanjiLevelSetting.example, size: 20)
            } header: {
                Text("Kanji level")
            } footer: {
                Text("Kanji above this level are written in kana, so every sentence stays readable. Reading-help questions that test a kanji always show it.")
            }
            Section {
                Picker("New cards a day", selection: $newPerDay) {
                    ForEach([5, 10, 20, 30], id: \.self) { Text("\($0)").tag($0) }
                }
                Picker("Reviews a day", selection: $reviewsPerDay) {
                    ForEach([50, 100, 200], id: \.self) { Text("\($0)").tag($0) }
                }
                Picker("Word cards", selection: $direction) {
                    ForEach(AppModel.CardDirection.allCases) { Text($0.label).tag($0.rawValue) }
                }
                Toggle("Type the answer on English-to-Japanese cards", isOn: $typedAnswers)
                NavigationLink("Stats") { StatsView() }
            } header: {
                Text("Reviews")
            } footer: {
                Text("Answer Again, Hard, Good or Easy; each button shows when the card comes back. Picking a kana group or a kanji lesson yourself always shows all its new cards.")
            }
            Section {
                Toggle("Haptics", isOn: $haptics)
                Toggle("Sound effects", isOn: $sounds)
                Toggle("Spoken Japanese", isOn: $speech)
            } header: {
                Text("Feedback")
            } footer: {
                Text("Haptics work on iPhone. Sound effects follow the silent switch. Spoken Japanese uses your device's Japanese voice.")
            }
            LocalModelSection()
            Section("Cards") {
                Picker("Cards per lesson", selection: $sessionSize) {
                    ForEach([5, 10, 15, 20], id: \.self) { Text("\($0)").tag($0) }
                }
            }
            Section("Daily goal") {
                Stepper("\(dailyGoal) answers a day", value: $dailyGoal, in: 5...100, step: 5)
            }
            Section {
                Button("Reset all progress", role: .destructive) { confirmReset = true }
            } footer: {
                Text("Progress is saved on this device.")
            }
            Section("Credits") {
                Text("Stroke order data: KanjiVG, copyright Ulrich Apel, CC BY-SA 3.0. Everything else in the lessons is original to this app.")
                    .font(.footnote)
                NavigationLink("Credits and licences") { LicencesView() }
            }
            Section {
                NavigationLink("Privacy policy") { PrivacyPolicyView() }
            } header: {
                Text("Privacy")
            } footer: {
                Text("No data is collected. Progress, settings and your voice stay on this device.")
            }
            #if DEBUG
            Section {
                Stepper("Clock: +\(model.clockOffsetDays) days", value: $model.clockOffsetDays, in: 0...60)
            } header: {
                Text("Testing")
            } footer: {
                Text("Debug builds only. Move the clock forward to watch cards come due.")
            }
            #endif
        }
        .artListBackground(.settings)
        .navigationTitle("Settings")
        .toolbar {
            if asSheet {
                ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } }
            }
        }
        .fullScreenCover(isPresented: $showTour) { OnboardingView() }
        .fullScreenCover(isPresented: $showIntro) { IntroView() }
        .confirmationDialog("Reset all progress?", isPresented: $confirmReset, titleVisibility: .visible) {
            Button("Reset progress", role: .destructive) { model.reset() }
        } message: {
            Text("This clears your streak, card steps and review list.")
        }
    }
}
