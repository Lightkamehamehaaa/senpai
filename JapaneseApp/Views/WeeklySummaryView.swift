import SwiftUI

/// What one week added, what needs work and what to do next. Worked out on this device.
struct WeeklySummaryView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @AppStorage(WeeklyReminder.storageKey) private var reminderOn = false
    @State private var start: String
    @State private var reminderDenied = false
    @State private var openGrammar: GrammarPoint?

    init(start: String) { _start = State(initialValue: start) }

    var body: some View {
        let w = model.weekSummary(start)
        let current = model.weekKey()
        List {
            Section {
                HStack {
                    StatTile(value: w.daysStudied, label: "Days of 7")
                    StatTile(value: w.answers, label: "Answers")
                    StatTile(value: w.remembered ?? 0, label: w.remembered == nil ? "No reviews" : "% remembered")
                    StatTile(value: w.stamps, label: "Stamps")
                }
                HStack {
                    Button("Previous week") { start = shifted(-7) }
                    Spacer()
                    if start != current { Button("Next week") { start = shifted(7) } }
                }
                .buttonStyle(.borderless)
            } header: {
                Text(range(start) + (start == current ? " · so far" : ""))
            }
            Section("What you learned") {
                learnedRow("Words", w.learned.words)
                learnedRow("Kana", w.learned.kana)
                learnedRow("Kanji", w.learned.kanji)
                learnedRow("Grammar points", w.learned.grammar)
                learnedRow("Reading passages", w.learned.readings)
            }
            Section("Needs work") {
                let weak = model.weakest
                if weak.isEmpty {
                    Text("Nothing missed lately. Nice.").foregroundStyle(.secondary)
                } else {
                    ForEach(weak, id: \.self) { MissedRow(id: $0) }
                }
            }
            Section("Next steps") {
                ForEach(Array(model.nextSteps(w).enumerated()), id: \.offset) { i, step in
                    VStack(alignment: .leading, spacing: 6) {
                        Text("\(i + 1). \(step.text)")
                        Button(label(step.action)) { go(step.action) }
                            .secondaryGlassButton()
                            .controlSize(.small)
                    }
                    .padding(.vertical, 2)
                }
            }
            Section {
                Toggle("Weekly reminder", isOn: Binding(get: { reminderOn }, set: { on in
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
            } footer: {
                Text(reminderDenied
                     ? "Notifications are off for this app. You can turn them on in the Settings app, under Notifications."
                     : "A notification on Sunday evening opens this summary. It is set on this device, and the summary is worked out here from your own progress. Nothing is sent anywhere.")
            }
        }
        .artListBackground(.settings)
        .navigationTitle(LabelLanguage(rawValue: labels)?.title("今週のまとめ", "Your week") ?? "Your week")
        .onAppear { model.markWeekSeen(start) }
        .navigationDestination(item: $openGrammar) { GrammarLessonView(point: $0) }
    }

    private func learnedRow(_ name: String, _ n: Int) -> some View {
        HStack {
            Text(name)
            Spacer()
            Text(n > 0 ? "+\(n)" : "0").bold().foregroundStyle(n > 0 ? Color.green : Color.secondary)
        }
    }

    private func shifted(_ days: Int) -> String {
        guard let d = model.parseDay(start), let n = model.engine.calendar.date(byAdding: .day, value: days, to: d) else { return start }
        return model.engine.dayKey(n)
    }

    private func range(_ key: String) -> String {
        guard let d = model.parseDay(key), let end = model.engine.calendar.date(byAdding: .day, value: 6, to: d) else { return key }
        let f = Date.FormatStyle().day().month(.abbreviated)
        return "\(d.formatted(f)) to \(end.formatted(f))"
    }

    private func label(_ action: NextStep.Action) -> String {
        switch action {
        case .review: "Open Review"
        case .settings: "Change new cards a day"
        case .home: "Go to Home"
        case .kana: "Open Kana"
        case .grammar: "Open the grammar point"
        case .kanji: "Open Kanji"
        case .quiz: "Take a quiz"
        }
    }

    private func go(_ action: NextStep.Action) {
        if case let .grammar(id) = action { openGrammar = model.content.grammarPoint(id); return }
        if case .settings = action, model.showSettings { dismiss(); return }
        // The summary can sit in a sheet (from Settings or the reminder); close it before moving on.
        let inSheet = model.showSettings || WeeklyReminder.Inbox.shared.openSummary
        model.showSettings = false
        WeeklyReminder.Inbox.shared.openSummary = false
        dismiss()
        Task { @MainActor in
            if inSheet { try? await Task.sleep(for: .milliseconds(450)) }
            switch action {
            case .review: model.tab = .home; model.showReview = true
            case .settings: model.showSettings = true
            case .home: model.tab = .home
            case .kana: UserDefaults.standard.set(KanaScript.hiragana.rawValue, forKey: "kanaScript"); model.tab = .kana
            case .kanji: UserDefaults.standard.set(KanjiSection.tag, forKey: "kanaScript"); model.tab = .kana
            case let .quiz(level): model.session = .quiz(level: level)
            case .grammar: break
            }
        }
    }
}
