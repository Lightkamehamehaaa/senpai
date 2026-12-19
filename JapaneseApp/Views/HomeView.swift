import SwiftUI

struct HomeView: View {
    @Environment(AppModel.self) private var model
    @AppStorage("dailyGoal") private var dailyGoal = 10
    @AppStorage("sessionSize") private var sessionSize = 10
    @AppStorage("lastLevel") private var lastLevel = Level.n5.rawValue
    @AppStorage("grammarLevel") private var grammarLevel = Level.n5.rawValue
    @AppStorage(KanjiSection.levelKey) private var kanjiLevelName = Level.n5.rawValue
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var ringFill: CGFloat = 0

    private var level: Level { Level(rawValue: lastLevel) ?? .n5 }
    private var gLevel: Level { Level(rawValue: grammarLevel) ?? .n5 }

    var body: some View {
        @Bindable var model = model
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let error = model.loadError {
                    Text(error).foregroundStyle(.red)
                }
                RestNoteBanner()
                LastWeekCard()
                todayCard
                StudyGridCard()
                reviewCard
                dueBar
                continueButton
                TodayGoalsCard()
                WordOfTheDayCard()
                kanaCallout
                kanjiCallout
                if let point = model.nextGrammar(gLevel) {
                    NavigationLink(value: point) { GrammarCallout(point: point) }
                        .buttonStyle(.springy)
                }
                if let story = model.nextStory {
                    NavigationLink(value: story) { StoryCallout(story: story) }
                        .buttonStyle(.springy)
                }
                NavigationLink {
                    ReadView()
                } label: {
                    ReadCallout()
                }
                .buttonStyle(.springy)
                NavigationLink {
                    DeerChatHubView(level: gLevel)
                } label: {
                    DeerChatCallout()
                }
                .buttonStyle(.springy)
                NavigationLink {
                    SpeakingPracticeView(level: level)
                } label: {
                    SpeakingCallout()
                }
                .buttonStyle(.springy)
                Text("Levels").font(.title3.bold()).padding(.top, 4)
                ForEach(Level.allCases) { level in
                    NavigationLink(value: level) { LevelRow(level: level) }
                        .buttonStyle(.springy)
                }
            }
            .padding()
        }
        .artBackground(.home)
        .navigationTitle("Senpai")
        .onAppear { model.refreshEngagement() }
        .navigationDestination(isPresented: $model.showReview) { ReviewView() }
    }

    /// Review lives on Home: the words and questions you missed, waiting to be practised.
    private var reviewCard: some View {
        let missed = model.state.missed.count
        return Button { model.showReview = true } label: {
            HStack(spacing: 12) {
                Image(systemName: "arrow.counterclockwise.circle.fill")
                    .font(.title)
                    .foregroundStyle(missed > 0 ? Color.orange : Color.secondary)
                VStack(alignment: .leading, spacing: 2) {
                    Text("Review").font(.headline)
                    Text(missed == 0 ? "Nothing missed. Items you get wrong wait here."
                                     : "\(missed) missed \(missed == 1 ? "item" : "items") to practise")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
                if missed > 0 {
                    Text("\(missed)")
                        .font(.footnote.bold())
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(Color.orange.opacity(0.2), in: Capsule())
                }
                Image(systemName: "chevron.right").foregroundStyle(.tertiary)
            }
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
            .contentShape(Rectangle())
        }
        .buttonStyle(.springy)
        .accessibilityLabel(missed == 0 ? "Review, nothing missed" : "Review, \(missed) missed items")
    }

    private func fillRing() {
        let target = min(1, CGFloat(model.answeredToday) / CGFloat(max(dailyGoal, 1)))
        if reduceMotion { ringFill = target; return }
        withAnimation(.spring(response: 0.9, dampingFraction: 0.8)) { ringFill = target }
    }

    private var todayCard: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle().stroke(Color.secondary.opacity(0.2), lineWidth: 8)
                Circle()
                    .trim(from: 0, to: ringFill)
                    .stroke(Color.green, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text("\(model.answeredToday)/\(dailyGoal)").font(.footnote.bold())
            }
            .frame(width: 64, height: 64)
            .accessibilityLabel("\(model.answeredToday) of \(dailyGoal) answers today")
            .onAppear { fillRing() }
            .onChange(of: model.answeredToday) { _, _ in fillRing() }
            .onChange(of: dailyGoal) { _, _ in fillRing() }
            VStack(alignment: .leading, spacing: 4) {
                Label("\(model.streak)-day streak", systemImage: "flame.fill")
                    .font(.headline)
                    .foregroundStyle(.orange)
                Text(model.answeredToday >= dailyGoal ? "Daily goal reached" : "Daily goal: \(dailyGoal) answers")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    /// Cards due now, new cards left today, and a link to the stats.
    private var dueBar: some View {
        HStack(spacing: 12) {
            Label("\(model.dueNow) due", systemImage: "clock.arrow.circlepath")
                .font(.subheadline.bold())
                .foregroundStyle(model.dueNow > 0 ? Color.red : Color.secondary)
            Text("\(model.newLeftToday) new left today")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
            NavigationLink {
                StatsView()
            } label: {
                Label("Stats", systemImage: "chart.bar.xaxis").font(.subheadline.bold())
            }
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }

    private var kanaCallout: some View {
        let script: KanaScript = model.kanaStats(.hiragana).new > 0 || model.kanaStats(.hiragana).due > 0 ? .hiragana : .katakana
        let stats = model.kanaStats(script)
        return Button {
            model.tab = .kana
        } label: {
            HStack(spacing: 12) {
                Text(script == .hiragana ? "あ" : "ア")
                    .font(.system(size: 30, weight: .bold))
                    .frame(width: 52, height: 52)
                    .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(script.japaneseName) \(script.title)").font(.headline)
                    Text("\(stats.learned) of \(stats.total) learned" + (stats.due > 0 ? " · \(stats.due) due" : ""))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.tertiary)
            }
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
            .contentShape(Rectangle())
        }
        .buttonStyle(.springy)
    }

    private var kanjiCallout: some View {
        let kLevel = Level(rawValue: kanjiLevelName) ?? .n5
        let stats = model.kanjiStats(level: kLevel)
        let next = model.nextKanjiUnit(level: kLevel)
        return Button {
            UserDefaults.standard.set(KanjiSection.tag, forKey: "kanaScript")
            model.tab = .kana
        } label: {
            HStack(spacing: 12) {
                Text("漢")
                    .font(.system(size: 30, weight: .bold))
                    .frame(width: 52, height: 52)
                    .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text("漢字 \(kLevel.name) kanji").font(.headline)
                    Text("\(stats.learned) of \(stats.total) learned" + (next.map { " · next: \($0.fullTitle)" } ?? ""))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.tertiary)
            }
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
            .contentShape(Rectangle())
        }
        .buttonStyle(.springy)
    }

    private var continueButton: some View {
        let stats = model.wordStats(level)
        let queued = model.lessonQueue(level, size: sessionSize).count
        return Button {
            model.startLesson(level, size: sessionSize)
        } label: {
            VStack(spacing: 2) {
                Text(queued > 0 ? "Continue \(level.name)" : "Practise \(level.name)").font(.headline)
                Text(queued > 0 ? "\(min(stats.due, sessionSize)) due · \(queued - min(stats.due, sessionSize)) new" : "All caught up. Extra practice won't change your steps.")
                    .font(.footnote)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
        .primaryGlassButton()
    }
}

private struct LevelRow: View {
    @Environment(AppModel.self) private var model
    let level: Level

    var body: some View {
        let words = model.wordStats(level)
        let grammar = model.grammarStats(level)
        HStack(spacing: 14) {
            LevelBadge(level: level)
            VStack(alignment: .leading, spacing: 4) {
                Text(level.title).font(.headline)
                HStack(spacing: 4) {
                    Text("\(words.learned)/\(words.total) words · \(grammar.learned)/\(grammar.total) grammar")
                    if words.due + grammar.due > 0 {
                        Text("· \(words.due + grammar.due) due").foregroundStyle(.red).bold()
                    }
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
                LevelBar(stats: words)
            }
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
        .contentShape(Rectangle())
    }
}

/// A card that suggests the next grammar point.
struct GrammarCallout: View {
    @Environment(AppModel.self) private var model
    let point: GrammarPoint

    var body: some View {
        HStack(spacing: 12) {
            ArtView(name: point.image, cornerRadius: 10).frame(width: 64)
            VStack(alignment: .leading, spacing: 2) {
                Text("\(point.level.name) grammar · \(model.progress(point.id) == nil ? "next new point" : "due for practice")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(point.pattern).font(.headline)
                Text(point.meaning).font(.footnote).foregroundStyle(.secondary).lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
        .contentShape(Rectangle())
    }
}

/// Stories, reading practice and mock tests, reached from Home now that Read has no tab of its own.
struct ReadCallout: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "text.book.closed.fill")
                .font(.system(size: 36))
                .foregroundStyle(Color.accentColor)
                .frame(width: 56, height: 56)
            VStack(alignment: .leading, spacing: 3) {
                Text("Read").font(.headline)
                Text("Stories, reading practice and mock tests").font(.footnote).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        .contentShape(Rectangle())
    }
}
