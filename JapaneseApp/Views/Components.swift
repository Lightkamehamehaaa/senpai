import SwiftUI

/// One of the app's original pictures from the asset catalog, kept at 4:3.
struct ArtView: View {
    let name: String?
    var cornerRadius: CGFloat = 16

    var body: some View {
        if let name {
            Image(name)
                .resizable()
                .aspectRatio(4 / 3, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .accessibilityHidden(true)
        }
    }
}

/// A coloured JLPT badge.
struct LevelBadge: View {
    let level: Level
    var size: CGFloat = 48

    var body: some View {
        Text(level.name)
            .font(.system(size: size * 0.36, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(level.color, in: RoundedRectangle(cornerRadius: size * 0.27, style: .continuous))
    }
}

extension Level {
    var color: Color {
        switch self {
        case .n5: Color(red: 0.90, green: 0.25, blue: 0.18)
        case .n4: Color(red: 0.88, green: 0.54, blue: 0.12)
        case .n3: Color(red: 0.17, green: 0.60, blue: 0.42)
        case .n2: Color(red: 0.23, green: 0.33, blue: 0.77)
        }
    }
}

/// Five dots showing a card's step.
struct StepDots: View {
    let box: Int

    var body: some View {
        HStack(spacing: 3) {
            ForEach(1...SRSEngine.maxBox, id: \.self) { step in
                Circle()
                    .fill(step <= box ? Color.green : Color.secondary.opacity(0.25))
                    .frame(width: 7, height: 7)
            }
        }
        .accessibilityElement()
        .accessibilityLabel("Step \(box) of \(SRSEngine.maxBox)")
    }
}

/// "New", "Due" or step dots for a word or grammar point.
struct ProgressTag: View {
    let progress: CardProgress?
    let isDue: Bool

    var body: some View {
        if let progress, progress.suspended {
            Text("Paused").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
        } else if let progress, progress.state != .new {
            if progress.leech {
                Text("Tricky").font(.caption.weight(.semibold)).foregroundStyle(.orange)
            } else if isDue {
                Text("Due").font(.caption.weight(.semibold)).foregroundStyle(.red)
            } else {
                StepDots(box: progress.box)
            }
        } else {
            Text("New")
                .font(.caption)
                .padding(.horizontal, 8)
                .padding(.vertical, 2)
                .background(Color.accentColor.opacity(0.12), in: Capsule())
                .foregroundStyle(Color.accentColor)
        }
    }
}

/// Progress bar for a level: learned in light green, mastered in green.
struct LevelBar: View {
    let stats: LevelStats

    var body: some View {
        GeometryReader { geo in
            let total = max(stats.total, 1)
            ZStack(alignment: .leading) {
                Capsule().fill(Color.secondary.opacity(0.2))
                Capsule().fill(Color.green.opacity(0.4))
                    .frame(width: geo.size.width * CGFloat(stats.learned) / CGFloat(total))
                Capsule().fill(Color.green)
                    .frame(width: geo.size.width * CGFloat(stats.mastered) / CGFloat(total))
            }
        }
        .frame(height: 6)
        .accessibilityHidden(true)
    }
}

/// Lays out views left to right and wraps onto new rows, like words in a sentence.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, width: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > 0, x + size.width > maxWidth {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            width = max(width, x - spacing)
        }
        return CGSize(width: width, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > bounds.minX, x + size.width > bounds.maxX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

/// The screen shown when a lesson, quiz or grammar practice ends.
struct ResultView: View {
    @Environment(AppModel.self) private var model
    let result: SessionResult
    let onDone: () -> Void
    @State private var recorded = false

    private var headline: String {
        switch result.kind {
        case .lesson: "\(result.good) of \(result.total) known first time"
        case .quiz: "\(result.good) of \(result.total) correct"
        case .grammar: "\(result.good) of \(result.total) exercises correct"
        case .reading, .story: "\(result.good) of \(result.total) questions correct"
        case .mock: "\(result.good) of \(result.total) on the mock test"
        }
    }

    private var percent: Int { result.total > 0 ? result.good * 100 / result.total : 0 }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Group {
                    if result.kind == .quiz || result.kind == .reading || result.kind == .mock || result.kind == .story {
                        // The deer cheers at the end of every quiz.
                        DeerCelebration(percent: percent)
                    } else {
                        LessonCompleteBanner()
                    }
                }
                .padding(.top, 24)
                Text(headline).font(.title2.bold()).multilineTextAlignment(.center)
                Text("Today: \(model.answeredToday) answers · \(model.streak)-day streak")
                    .foregroundStyle(.secondary)
                if result.missed.isEmpty {
                    Text("Nothing to review from this round.").foregroundStyle(.green).bold()
                } else {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Added to Review").font(.headline)
                        ForEach(result.missed, id: \.self) { id in
                            MissedRow(id: id)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Button(action: onDone) {
                    Text("Done").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
                .padding(.top, 8)
            }
            .padding()
            .background(Color.card, in: RoundedRectangle(cornerRadius: 24))
            .padding()
        }
        .overlay {
            // Every finished lesson and grammar practice ends with sakura confetti.
            if result.kind == .lesson || result.kind == .grammar { ConfettiView() }
        }
        .onAppear {
            Feedback.shared.play(.celebrate)
            // Count the finished session once toward today's goals, even if the view appears again.
            if !recorded { recorded = true; model.recordFinished(result.kind) }
        }
    }
}

/// A word or grammar point in a list of missed items.
struct MissedRow: View {
    @Environment(AppModel.self) private var model
    let id: String

    var body: some View {
        HStack(spacing: 12) {
            if let item = model.content.vocabItem(id) {
                Text(item.word).font(.title2).frame(minWidth: 72, alignment: .leading)
                VStack(alignment: .leading) {
                    Text(item.kana)
                    Text(item.meaning).font(.footnote).foregroundStyle(.secondary)
                }
            } else if let kanji = model.content.kanjiItem(id) {
                Text(kanji.kanji).font(.title2).frame(minWidth: 72, alignment: .leading)
                VStack(alignment: .leading) {
                    Text(kanji.meaning)
                    Text("\(model.content.kanjiLevel(of: kanji).name) kanji · \(model.content.kanjiUnit(kanji.unit)?.fullTitle ?? "")")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            } else if let kana = model.content.kanaItem(id) {
                Text(kana.kana).font(.title2).frame(minWidth: 72, alignment: .leading)
                VStack(alignment: .leading) {
                    Text(kana.romaji)
                    Text("\(kana.script.title) · \(model.content.kanaGroup(kana.group)?.name ?? "")")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            } else if let point = model.content.grammarPoint(id) {
                ArtView(name: point.image, cornerRadius: 8).frame(width: 52)
                VStack(alignment: .leading) {
                    Text(point.pattern).font(.headline)
                    Text(point.meaning).font(.footnote).foregroundStyle(.secondary)
                }
            }
            Spacer()
            if model.missCount(id) > 0 {
                Text("\(model.missCount(id))×").font(.caption).foregroundStyle(.red)
            }
        }
        .padding(.vertical, 4)
    }
}


/// Tabs with the Japanese name on top and a small English line under it, so three tabs fit on one row.
struct SectionTabs: View {
    struct Tab: Identifiable {
        let id: String
        let japanese: String
        let english: String
    }
    let tabs: [Tab]
    @Binding var selection: String
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue

    var body: some View {
        HStack(spacing: 4) {
            ForEach(tabs) { tab in
                let on = tab.id == selection
                Button { selection = tab.id } label: {
                    VStack(spacing: 1) {
                        if labels == LabelLanguage.english.rawValue {
                            Text(tab.english).font(.subheadline.weight(.semibold))
                        } else {
                            Text(tab.japanese).font(.subheadline.weight(.semibold))
                            Text(tab.english).font(.caption2).foregroundStyle(on ? .primary : .secondary)
                        }
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .background(on ? Color.card : .clear, in: RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
                .accessibilityLabel("\(tab.english), \(tab.japanese)")
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .padding(4)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14))
    }
}

/// "12 of 46 learned" with a thin bar under it.
struct ProgressLine: View {
    let learned: Int
    let total: Int
    var due: Int = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("\(learned) of \(total) learned" + (due > 0 ? " · \(due) due" : ""))
                .font(.footnote)
                .foregroundStyle(.secondary)
            ProgressView(value: Double(learned), total: Double(max(total, 1)))
                .tint(.accentColor)
        }
    }
}

/// The card at the top of a section: progress, then the main button, with even spacing.
struct StartPanel<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) { content }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
    }
}
