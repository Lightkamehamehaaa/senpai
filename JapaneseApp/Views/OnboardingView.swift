import SwiftUI

/// The welcome tour: five short pages shown once to new learners, and again from Settings.
struct OnboardingView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @AppStorage("lastLevel") private var lastLevel = Level.n5.rawValue
    @AppStorage("grammarLevel") private var grammarLevel = Level.n5.rawValue
    @AppStorage("wordsLevel") private var wordsLevel = Level.n5.rawValue
    @AppStorage("dailyGoal") private var dailyGoal = 10
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @State private var page = 0
    private let pages = 5

    var body: some View {
        VStack(spacing: 16) {
            TabView(selection: $page) {
                welcome.tag(0)
                levelPage.tag(1)
                cardsPage.tag(2)
                goalPage.tag(3)
                mapPage.tag(4)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
            HStack(spacing: 12) {
                Button(page == 0 ? "Skip" : "Back") {
                    if page == 0 { finish() } else { withAnimation { page -= 1 } }
                }
                .secondaryGlassButton()
                .frame(maxWidth: .infinity)
                Button(page == pages - 1 ? "Start learning" : page == 0 ? "Start the tour" : "Next") {
                    if page == pages - 1 { finish() } else { withAnimation { page += 1 } }
                }
                .primaryGlassButton()
                .frame(maxWidth: .infinity)
            }
            .controlSize(.large)
            .padding(.horizontal)
            .padding(.bottom, 8)
        }
        .background(Color(.systemBackground))
        .interactiveDismissDisabled()
    }

    private func finish() {
        model.finishOnboarding()
        dismiss()
    }

    private func pageBody<C: View>(@ViewBuilder _ content: () -> C) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) { content() }
                .padding(24)
                .frame(maxWidth: 560, alignment: .leading)
                .frame(maxWidth: .infinity)
        }
    }

    private var welcome: some View {
        pageBody {
            Image("deer-hello").resizable().scaledToFit().frame(height: 150).frame(maxWidth: .infinity)
                .accessibilityHidden(true)
            Text(LabelLanguage(rawValue: labels)?.title("ようこそ", "Welcome") ?? "Welcome").font(.largeTitle.bold())
            Text("Learn Japanese words, kana, kanji and grammar from N5 to N2, a few minutes a day.")
                .font(.title3).foregroundStyle(.secondary)
            Text("This tour takes under a minute.").font(.footnote).foregroundStyle(.secondary)
        }
    }

    private var levelPage: some View {
        pageBody {
            Text("Where would you like to start?").font(.title.bold())
            Text("Pick a level. You can switch any time.").foregroundStyle(.secondary)
            ForEach(Level.allCases) { level in
                Button {
                    lastLevel = level.rawValue
                    grammarLevel = level.rawValue
                    wordsLevel = level.rawValue
                } label: {
                    HStack(spacing: 12) {
                        LevelBadge(level: level, size: 44)
                        VStack(alignment: .leading) {
                            Text(level.title).font(.headline)
                            Text("\(model.content.vocab(for: level).count) words · \(model.content.grammar(for: level).count) grammar points")
                                .font(.footnote).foregroundStyle(.secondary)
                        }
                        Spacer()
                        if lastLevel == level.rawValue { Image(systemName: "checkmark.circle.fill").foregroundStyle(Color.accentColor) }
                    }
                    .padding(12)
                    .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(lastLevel == level.rawValue ? .isSelected : [])
            }
            Text("New to Japanese? Start at N5 with the kana.").font(.footnote).foregroundStyle(.secondary)
        }
    }

    private var cardsPage: some View {
        pageBody {
            Text("How cards work").font(.title.bold())
            Label("Look at the card and try to remember it.", systemImage: "1.circle.fill")
            Label("Tap to flip it and check.", systemImage: "2.circle.fill")
            Label("Say how well you knew it. Each card comes back just before you'd forget it.", systemImage: "3.circle.fill")
            HStack(spacing: 6) {
                ForEach(Rating.allCases, id: \.self) { rating in
                    Text(rating.label)
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity, minHeight: 40)
                        .background(Color.secondary.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                }
            }
            .accessibilityHidden(true)
            Text("Not sure which to press? Good is right most of the time.").font(.footnote).foregroundStyle(.secondary)
        }
    }

    private var goalPage: some View {
        pageBody {
            Text("Your daily goal").font(.title.bold())
            Text("How many cards a day suits you?").foregroundStyle(.secondary)
            Picker("Daily goal", selection: $dailyGoal) {
                ForEach([5, 10, 20], id: \.self) { Text("\($0)").tag($0) }
            }
            .pickerStyle(.segmented)
            Text("5 is a quick start, 10 takes about five minutes, 20 builds faster.").font(.footnote).foregroundStyle(.secondary)
            Text("Button language").font(.title2.bold()).padding(.top, 8)
            Picker("Button language", selection: $labels) {
                ForEach(LabelLanguage.allCases) { Text($0.label).tag($0.rawValue) }
            }
            .pickerStyle(.segmented)
            Text("日本語 + English shows titles and section buttons like 文法 with English beside them. English shows English only.")
                .font(.footnote).foregroundStyle(.secondary)
        }
    }

    private var mapPage: some View {
        pageBody {
            Text("Find your way").font(.title.bold())
            mapRow("house.fill", "Home", "Today's cards, Review, and Read for stories and mock tests")
            mapRow("character.book.closed.ja", "Words", "Every word by level and topic")
            mapRow("character.ja", "Kana·Kanji", "Kana, kanji and printable practice sheets")
            mapRow("book.fill", "Grammar", "Patterns, one at a time, with practice")
            mapRow("magnifyingglass", "Search", "Look up any word, kanji, grammar point or kana")
            Text("Settings is the gear at the top right, where you can replay this tour.")
                .font(.footnote).foregroundStyle(.secondary)
        }
    }

    private func mapRow(_ icon: String, _ name: String, _ text: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon).font(.title3).foregroundStyle(Color.accentColor).frame(width: 30)
            VStack(alignment: .leading) {
                Text(name).font(.headline)
                Text(text).font(.subheadline).foregroundStyle(.secondary)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
