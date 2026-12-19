import SwiftUI

/// One grammar point: picture, pattern, meaning, how to form it, examples and common mistakes.
struct GrammarLessonView: View {
    /// Redraws the title when the heading language changes.
    @AppStorage(LabelLanguage.storageKey) private var labelsTick = LabelLanguage.both.rawValue
    @Environment(AppModel.self) private var model
    let point: GrammarPoint

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                ArtView(name: point.image, cornerRadius: 20)
                HStack {
                    Text(stepText).font(.footnote).foregroundStyle(.secondary)
                    Spacer()
                    ReadingHelpButton()
                }
                Text(point.pattern).font(.largeTitle.bold())
                Text(point.meaning).font(.title3).foregroundStyle(.secondary)

                SectionTitle("How to form it")
                card {
                    ForEach(point.formation, id: \.self) { line in
                        Label { RubyText(text: line) } icon: { Image(systemName: "circle.fill") }
                            .labelStyle(BulletLabelStyle())
                    }
                }

                SectionTitle("Examples")
                ForEach(point.examples, id: \.jp) { example in
                    HStack(alignment: .top, spacing: 12) {
                        if example.image != nil {
                            ArtView(name: example.image, cornerRadius: 10).frame(width: 76)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            RubyText(text: example.jp, size: 20)
                            Text(example.en).font(.subheadline).foregroundStyle(.secondary)
                        }
                        Spacer(minLength: 0)
                    }
                    .padding(12)
                    .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                }

                SectionTitle("Common mistakes")
                card {
                    ForEach(point.mistakes, id: \.self) { line in
                        HStack(alignment: .firstTextBaseline, spacing: 8) {
                            Image(systemName: "xmark").font(.caption.bold()).foregroundStyle(.red)
                            RubyText(text: line)
                        }
                    }
                }

                Button {
                    model.startGrammar(point)
                } label: {
                    Text("Practise · \(point.drills.count) exercises").frame(maxWidth: .infinity).padding(.vertical, 8)
                }
                .primaryGlassButton()
                .padding(.top, 8)
            }
            .padding()
        }
        .artBackground(.grammar)
        .navigationTitle(LabelLanguage.current == .english ? "Grammar" : "文法")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var stepText: String {
        guard let progress = model.progress(point.id) else { return "\(point.level.name) grammar · new" }
        return "\(point.level.name) grammar · step \(progress.box) of \(SRSEngine.maxBox)"
    }

    private func card<Inner: View>(@ViewBuilder _ content: () -> Inner) -> some View {
        VStack(alignment: .leading, spacing: 10) { content() }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
    }
}

private struct SectionTitle: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View { Text(text).font(.headline).padding(.top, 6) }
}

private struct BulletLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            configuration.icon.font(.system(size: 6)).foregroundStyle(Color.accentColor)
            configuration.title
        }
    }
}
