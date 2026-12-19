import SwiftUI

/// Today's three goals on Home, with the way into the stamp book.
struct TodayGoalsCard: View {
    @Environment(AppModel.self) private var model
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue

    var body: some View {
        let goals = model.goalsToday
        let done = goals.filter(\.done).count
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(LabelLanguage(rawValue: labels)?.title("今日の目標", "Today's goals") ?? "Today's goals").font(.headline)
                Spacer()
                Text(done == goals.count ? "All three done" : "\(done) of \(goals.count) done")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            ForEach(goals) { goal in
                HStack(spacing: 10) {
                    Image(systemName: goal.done ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(goal.done ? Color.green : Color.secondary)
                    Text(goal.title).foregroundStyle(goal.done ? .secondary : .primary)
                    Spacer()
                    Text("\(min(goal.value, goal.target))/\(goal.target)").font(.footnote.monospacedDigit()).foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .combine)
                .accessibilityValue(goal.done ? "Done" : "\(min(goal.value, goal.target)) of \(goal.target)")
            }
            Divider()
            NavigationLink { StampBookView() } label: {
                HStack {
                    Text(LabelLanguage(rawValue: labels)?.title("スタンプ帳", "Stamp book") ?? "Stamp book").font(.subheadline.weight(.semibold))
                    Spacer()
                    let bank = model.engagement.restBank
                    Text("\(bank > 0 ? "\(bank) rest \(bank == 1 ? "day" : "days") saved · " : "")Best streak \(model.bestStreak)")
                        .font(.footnote).foregroundStyle(.secondary)
                    Image(systemName: "chevron.right").font(.footnote).foregroundStyle(.tertiary)
                }
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
        .overlay {
            if done == goals.count { ConfettiOnce(key: "goals-" + model.todayKey) }
        }
    }
}

/// Plays the sakura confetti once per key, such as once a day when all three goals are done.
struct ConfettiOnce: View {
    let key: String
    @AppStorage("lastConfetti") private var last = ""
    @State private var show = false

    var body: some View {
        Group {
            if show { ConfettiView().allowsHitTesting(false) }
        }
        .onAppear {
            if last != key { last = key; show = true }
        }
    }
}

/// Shown on Home the day a saved rest day kept the streak.
struct RestNoteBanner: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        if let note = model.engagement.restNote, note.day == model.todayKey {
            Label("You missed \(note.count == 1 ? "a day" : "\(note.count) days"), so \(note.count == 1 ? "a saved rest day" : "saved rest days") kept your streak going.",
                  systemImage: "moon.zzz.fill")
                .font(.subheadline)
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.green.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
        }
    }
}

/// One word a day from the current level.
struct WordOfTheDayCard: View {
    @Environment(AppModel.self) private var model
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @State private var open: VocabItem?

    var body: some View {
        if let item = model.wordOfTheDay(model.studyLevel) {
            Button { open = item } label: {
                HStack(spacing: 12) {
                    Text(item.word)
                        .font(.title3.weight(.semibold))
                        .minimumScaleFactor(0.5)
                        .lineLimit(1)
                        .frame(width: 64, height: 58)
                        .background(Color.orange.opacity(0.14), in: RoundedRectangle(cornerRadius: 14))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("\(LabelLanguage(rawValue: labels)?.title("今日の言葉", "Word of the day") ?? "Word of the day") · \(item.level.name)")
                            .font(.caption).foregroundStyle(.secondary)
                        Text(item.kana).font(.headline)
                        Text(item.meaning).font(.footnote).foregroundStyle(.secondary).lineLimit(1)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(.tertiary)
                }
                .padding(12)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .sheet(item: $open) { WordDetailSheet(item: $0).presentationDetents([.medium, .large]) }
        }
    }
}

/// Offers last week's summary on Home until it is opened.
struct LastWeekCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        if let start = model.unseenLastWeek {
            let w = model.weekSummary(start)
            NavigationLink { WeeklySummaryView(start: start) } label: {
                HStack(spacing: 12) {
                    Text("週").font(.title2)
                        .frame(width: 58, height: 58)
                        .background(Color.green.opacity(0.14), in: RoundedRectangle(cornerRadius: 14))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Last week's summary").font(.caption).foregroundStyle(.secondary)
                        Text("\(w.daysStudied) \(w.daysStudied == 1 ? "day" : "days") studied · \(w.learned.words + w.learned.kana + w.learned.kanji) new cards")
                            .font(.headline)
                        Text("See what to work on next").font(.footnote).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(.tertiary)
                }
                .padding(12)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
            }
            .buttonStyle(.plain)
        }
    }
}

/// A round or square seal with one character, drawn for this app.
struct HankoSeal: View {
    let character: String
    var earned = true
    var square = false

    var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            let color = earned ? Color.stampRed : Color.secondary.opacity(0.35)
            ZStack {
                if square {
                    RoundedRectangle(cornerRadius: side * 0.12).stroke(color, lineWidth: side * 0.06)
                    RoundedRectangle(cornerRadius: side * 0.08).inset(by: side * 0.1).stroke(color, lineWidth: side * 0.02)
                } else {
                    Circle().stroke(color, lineWidth: side * 0.06)
                    Circle().inset(by: side * 0.1).stroke(color, lineWidth: side * 0.02)
                }
                Text(character)
                    .font(.system(size: side * 0.4, weight: .heavy, design: .serif))
                    .foregroundStyle(color)
            }
            .rotationEffect(.degrees(-8))
            .frame(width: side, height: side)
        }
        .aspectRatio(1, contentMode: .fit)
        .accessibilityHidden(true)
    }
}

/// Streak, rest days, a five-week stamp calendar and milestone seals.
struct StampBookView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue

    private struct Milestone: Identifiable {
        let id: String
        let seal: String
        let title: String
        let target: Int
        let value: Int
        var square = false
    }

    private var milestones: [Milestone] {
        let c = model.learnedCounts
        let best = model.bestStreak
        let hira = model.content.kana(.hiragana).filter { model.progress($0.id) != nil }.count
        let kata = model.content.kana(.katakana).filter { model.progress($0.id) != nil }.count
        return [
            Milestone(id: "s3", seal: "三", title: "3-day streak", target: 3, value: best),
            Milestone(id: "s7", seal: "七", title: "7-day streak", target: 7, value: best),
            Milestone(id: "s30", seal: "月", title: "30-day streak", target: 30, value: best),
            Milestone(id: "s100", seal: "百", title: "100-day streak", target: 100, value: best),
            Milestone(id: "w50", seal: "語", title: "50 words learned", target: 50, value: c.words, square: true),
            Milestone(id: "w250", seal: "話", title: "250 words learned", target: 250, value: c.words, square: true),
            Milestone(id: "wall", seal: "極", title: "Every word learned", target: model.content.vocab.count, value: c.words, square: true),
            Milestone(id: "hira", seal: "あ", title: "All hiragana learned", target: model.content.kana(.hiragana).count, value: hira),
            Milestone(id: "kata", seal: "ア", title: "All katakana learned", target: model.content.kana(.katakana).count, value: kata),
            Milestone(id: "k100", seal: "字", title: "100 kanji learned", target: 100, value: c.kanji, square: true),
            Milestone(id: "k500", seal: "漢", title: "500 kanji learned", target: 500, value: c.kanji, square: true),
            Milestone(id: "g20", seal: "文", title: "20 grammar points practised", target: 20, value: c.grammar),
            Milestone(id: "r5", seal: "読", title: "5 passages read", target: 5, value: c.readings),
        ]
    }

    private var days: [Date] {
        let cal = model.engine.calendar
        let today = cal.startOfDay(for: model.now)
        return (0..<35).reversed().compactMap { cal.date(byAdding: .day, value: -$0, to: today) }
    }

    var body: some View {
        let e = model.engagement
        let cal = model.engine.calendar
        let cols = Array(repeating: GridItem(.flexible(), spacing: 4), count: 7)
        let lead = ((days.first.map { cal.component(.weekday, from: $0) } ?? 1) - 1)
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    StatTile(value: model.streak, label: "Streak")
                    StatTile(value: model.bestStreak, label: "Best")
                    StatTile(value: e.restBank, label: "Rest days")
                    StatTile(value: e.stamps.count, label: "Stamps")
                }
                Text("Last five weeks").font(.headline)
                LazyVGrid(columns: cols, spacing: 4) {
                    ForEach(Array(["S", "M", "T", "W", "T", "F", "S"].enumerated()), id: \.offset) { Text($0.element).font(.caption2.bold()).foregroundStyle(.secondary) }
                    ForEach(0..<lead, id: \.self) { _ in Color.clear.frame(height: 1) }
                    ForEach(days, id: \.self) { day in
                        let key = model.engine.dayKey(day)
                        ZStack {
                            if e.stamps.contains(key) {
                                HankoSeal(character: "印").padding(2)
                            } else if e.restDays.contains(key) {
                                Text("休").font(.subheadline.bold()).foregroundStyle(.blue)
                            } else {
                                Text("\(cal.component(.day, from: day))")
                                    .font(.caption)
                                    .foregroundStyle((model.state.log[key] ?? 0) > 0 ? .primary : .secondary)
                            }
                        }
                        .frame(maxWidth: .infinity, minHeight: 40)
                        .background((model.state.log[key] ?? 0) > 0 && !e.stamps.contains(key) ? Color.secondary.opacity(0.12) : .clear,
                                    in: RoundedRectangle(cornerRadius: 8))
                        .overlay {
                            if key == model.todayKey { RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1.5) }
                        }
                    }
                }
                .padding(10)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(days.filter { e.stamps.contains(model.engine.dayKey($0)) }.count) stamps in the last five weeks")
                Text("Red stamp: goal reached. Grey: studied. 休: a rest day kept your streak. Every 7 days in a row saves a rest day, up to 2. A saved rest day covers a day you miss.")
                    .font(.footnote).foregroundStyle(.secondary)
                Text("Milestones").font(.headline)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                    ForEach(milestones) { m in
                        let on = m.value >= m.target
                        VStack(spacing: 4) {
                            HankoSeal(character: m.seal, earned: on, square: m.square).frame(width: 52, height: 52)
                            Text(m.title).font(.caption.bold()).multilineTextAlignment(.center)
                            if !on {
                                ProgressView(value: Double(min(m.value, m.target)), total: Double(m.target))
                                    .tint(Color(red: 0.82, green: 0.22, blue: 0.16))
                                    .frame(maxWidth: 80)
                            }
                            Text(on ? "Earned" : "\(min(m.value, m.target)) of \(m.target)")
                                .font(.caption2.weight(on ? .bold : .regular))
                                .foregroundStyle(on ? Color(red: 0.82, green: 0.22, blue: 0.16) : .secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(8)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                        .accessibilityElement(children: .combine)
                    }
                }
            }
            .padding()
        }
        .artBackground(.home)
        .navigationTitle(LabelLanguage(rawValue: labels)?.title("スタンプ帳", "Stamp book") ?? "Stamp book")
    }
}
