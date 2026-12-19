import SwiftUI

/// A lesson of flip cards for words, kana or kanji, answered Again, Hard, Good or Easy.
/// Each button shows when the card would come back. Cards still in their learning steps
/// come back later in the same lesson.
struct FlashcardSessionView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage(ReadingHelp.storageKey) private var helpOn = false
    @AppStorage(AppModel.Keys.typed) private var typedOn = false
    @AppStorage(AppModel.Keys.seenRateHint) private var seenRateHint = false
    @State private var showRateHint = false
    let ids: [String]
    let mode: StudyMode

    @State private var queue: [String] = []
    @State private var index = 0
    @State private var flipped = false
    @State private var firstTry: [String: Bool] = [:]
    @State private var result: SessionResult?
    @State private var showStrokes = false
    @State private var typed = ""
    @State private var typedResult: Bool?
    @FocusState private var typing: Bool

    var body: some View {
        if let result {
            ResultView(result: result) { model.session = nil }
                .artBackground(.lesson)
        } else {
            VStack(spacing: 14) {
                header
                if let id = currentID {
                    chipsRow(id)
                    card(id)
                    answerButtons(id)
                }
            }
            .padding()
            .artBackground(.lesson)
            .onAppear { if queue.isEmpty { queue = ids } }
            .sheet(isPresented: $showStrokes) {
                if let id = currentID { strokeSheet(id) }
            }
        }
    }

    private var currentID: String? { index < queue.count ? queue[index] : nil }

    private var header: some View {
        HStack {
            Button { model.session = nil } label: {
                Image(systemName: "xmark").font(.title3)
            }
            .accessibilityLabel("Close")
            ProgressView(value: Double(index), total: Double(max(queue.count, 1)))
            Text("\(min(index + 1, max(queue.count, 1)))/\(max(queue.count, 1))")
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
    }

    private func chipsRow(_ id: String) -> some View {
        HStack(spacing: 8) {
            Text(modeLabel(id))
                .font(.subheadline.bold())
                .foregroundStyle(.secondary)
            if model.progress(id)?.leech == true {
                Text("Tricky")
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.orange.opacity(0.18), in: Capsule())
                    .accessibilityHint("You have forgotten this card six times or more")
            }
            Spacer()
            if !model.content.strokeCharacters(in: strokeText(id)).isEmpty {
                Button { showStrokes = true } label: {
                    Label("書き順", systemImage: "pencil.line")
                        .font(.footnote.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.accentColor.opacity(0.12), in: Capsule())
                }
                .buttonStyle(.plain)
                .foregroundStyle(Color.accentColor)
                .accessibilityLabel("Stroke order")
            }
            ReadingHelpButton()
            Menu {
                Button("Skip until tomorrow", systemImage: "moon.zzz") { skip(id, pause: false) }
                Button("Pause this card", systemImage: "pause.circle") { skip(id, pause: true) }
            } label: {
                Image(systemName: "ellipsis.circle").font(.title3)
            }
            .accessibilityLabel("More for this card")
        }
    }

    private func modeLabel(_ id: String) -> String {
        let base = mode == .practice ? "Practice" : mode == .review ? "Review" : "Lesson"
        return SRSEngine.isReverse(id) ? base + " · English to Japanese" : base
    }

    private func strokeText(_ id: String) -> String {
        model.content.vocabItem(id)?.word ?? model.content.kanaItem(id)?.kana ?? model.content.kanjiItem(id)?.kanji ?? ""
    }

    @ViewBuilder
    private func strokeSheet(_ id: String) -> some View {
        if let item = model.content.vocabItem(id) {
            StrokeOrderView(text: item.word, caption: "\(item.word) · \(item.kana) · \(item.meaning)")
        } else if let kana = model.content.kanaItem(id) {
            StrokeOrderView(text: kana.kana, caption: "\(kana.kana) · \(kana.romaji)")
        } else if let kanji = model.content.kanjiItem(id) {
            StrokeOrderView(text: kanji.kanji, caption: KanjiSection.caption(for: kanji), kanji: kanji)
        }
    }

    private func card(_ id: String) -> some View {
        ZStack {
            front(id)
                .opacity(flipped ? 0 : 1)
            back(id)
                .opacity(flipped ? 1 : 0)
                .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0))
        }
        .rotation3DEffect(.degrees(flipped ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        .animation(.spring(duration: 0.45), value: flipped)
        .onTapGesture { flip() }
        .accessibilityAddTraits(.isButton)
        .accessibilityHint(flipped ? "Shows the front again" : "Shows the answer")
    }

    private func flip() {
        typing = false
        flipped.toggle()
        Feedback.shared.play(.flip)
        if flipped && !seenRateHint { showRateHint = true }
        if flipped, let id = currentID, !SRSEngine.isReverse(id), let item = model.content.vocabItem(id) {
            Feedback.shared.speak(item.word)
        }
    }

    // MARK: Fronts

    @ViewBuilder
    private func front(_ id: String) -> some View {
        if let item = model.content.vocabItem(id) {
            if SRSEngine.isReverse(id) { reverseFront(id, item) } else { colorFront(id) {
                FitRubyWord(text: item.word, largest: 72, onColor: true)
            } corner: {
                SealLabel(text: "\(item.level.name) 語彙")
            } footer: {
                EmptyView()
            } }
        } else if let kanji = model.content.kanjiItem(id) {
            colorFront(id) {
                Text(kanji.kanji).font(.system(size: 128, weight: .medium))
            } corner: {
                SealLabel(text: "\(model.content.kanjiLevel(of: kanji).name) 漢字")
            } footer: {
                Text(kanjiFacts(kanji)).font(.footnote).foregroundStyle(.white.opacity(0.85))
            }
        } else if let kana = model.content.kanaItem(id) {
            VStack(spacing: 6) {
                Spacer()
                Text(kana.kana).font(.system(size: 110, weight: .medium)).lineLimit(1).minimumScaleFactor(0.4)
                if helpOn { Text(kana.romaji).font(.title).foregroundStyle(.secondary) }
                Spacer()
                Text("Tap to flip").font(.footnote).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .background { cardArt(.cardFront) }
            .overlay(alignment: .topLeading) { SealLabel(text: kana.script.japaneseName, onColor: false).padding(14) }
        }
    }

    /// One big word or kanji on a bold colour, with a small label in the corner.
    private func colorFront<Big: View, Corner: View, Footer: View>(
        _ id: String, @ViewBuilder big: () -> Big, @ViewBuilder corner: () -> Corner, @ViewBuilder footer: () -> Footer
    ) -> some View {
        let c = CardColor.of(id)
        return VStack(spacing: 6) {
            Spacer()
            big()
            Spacer()
            footer()
            Text("Tap to flip").font(.footnote).foregroundStyle(.white.opacity(0.8))
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background {
            ZStack {
                c.color
                WavePattern().stroke(.white.opacity(0.08), lineWidth: 1.2)
            }
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
        .overlay(alignment: .topLeading) { corner().padding(14) }
    }

    private func reverseFront(_ id: String, _ item: VocabItem) -> some View {
        VStack(spacing: 12) {
            Spacer()
            ArtView(name: item.image, cornerRadius: 14).frame(width: 130)
            Text(item.meaning).font(.largeTitle.bold()).multilineTextAlignment(.center)
            Text("How do you say this in Japanese?").font(.subheadline).foregroundStyle(.secondary)
            if typedOn {
                HStack {
                    TextField("Type it in kana, kanji or rōmaji", text: $typed)
                        .textFieldStyle(.roundedBorder)
                        .autocorrectionDisabled()
                        #if os(iOS)
                        .textInputAutocapitalization(.never)
                        #endif
                        .focused($typing)
                        .onSubmit { checkTyped(item) }
                    Button("Check") { checkTyped(item) }
                        .primaryGlassButton()
                        .disabled(typed.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            Spacer()
            Text(typedOn ? "Or tap the card to see the answer" : "Tap to flip").font(.footnote).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background { cardArt(.cardFront) }
        .overlay(alignment: .topLeading) { SealLabel(text: "\(item.level.name) 英→日", onColor: false).padding(14) }
    }

    private func checkTyped(_ item: VocabItem) {
        typedResult = TypedAnswer.isCorrect(typed, for: item)
        flipped = true
        if !seenRateHint { showRateHint = true }
        typing = false
        Feedback.shared.play(typedResult == true ? .correct : .wrong)
        Feedback.shared.speak(item.word)
    }

    private func kanjiFacts(_ kanji: KanjiItem) -> String {
        let strokes = model.content.strokes[kanji.kanji]?.paths.count ?? 0
        let unit = model.content.kanjiUnit(kanji.unit)?.shortTitle ?? ""
        return [strokes > 0 ? "\(strokes) strokes" : nil, unit.isEmpty ? nil : unit].compactMap { $0 }.joined(separator: " · ")
    }

    // MARK: Backs

    @ViewBuilder
    private func back(_ id: String) -> some View {
        ScrollView {
            if let item = model.content.vocabItem(id) {
                vocabBack(id, item)
            } else if let kana = model.content.kanaItem(id) {
                kanaBack(kana)
            } else if let kanji = model.content.kanjiItem(id) {
                kanjiBack(kanji)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { cardArt(.cardBack) }
    }

    private func vocabBack(_ id: String, _ item: VocabItem) -> some View {
        VStack(spacing: 12) {
            if let typedResult {
                Label(typedResult ? "Right: \(typed)" : "You typed \(typed)", systemImage: typedResult ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.subheadline.bold())
                    .foregroundStyle(typedResult ? .green : .red)
            }
            ColorBand(id: id) {
                HStack(alignment: .top) {
                    VStack(spacing: 6) {
                        FitRubyWord(text: item.word, largest: 44, onColor: true)
                        HStack(spacing: 8) {
                            if !helpOn { Text(item.kana).font(.title3) }
                            SpeakButton(text: item.word, size: .title3)
                        }
                        .tint(.white)
                        Text(item.meaning).font(.title3.bold()).multilineTextAlignment(.center)
                        let c = CardColor.of(id)
                        Text("\(item.level.name) · \(c.kanji) \(c.romaji)").font(.caption).opacity(0.8)
                    }
                    .frame(maxWidth: .infinity)
                    if item.image != nil {
                        ArtView(name: item.image, cornerRadius: 10).frame(width: 70)
                    }
                }
            }
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("Example").font(.caption.bold()).foregroundStyle(.secondary)
                    Spacer()
                    SpeakButton(text: item.example.jp, size: .subheadline)
                }
                RubyText(text: item.example.jp, size: 19, highlight: item.word)
                Text(item.example.en).font(.subheadline).foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
        }
        .padding()
    }

    private func kanaBack(_ kana: KanaItem) -> some View {
        VStack(spacing: 10) {
            HStack {
                Text(kana.kana).font(.system(size: 64, weight: .medium))
                SpeakButton(text: kana.kana, size: .title2)
            }
            Text(kana.romaji).font(.title.bold()).foregroundStyle(Color.accentColor)
            if let example = kana.example {
                Divider()
                ArtView(name: kana.image, cornerRadius: 14).frame(width: 130)
                HStack {
                    RubyText(text: example, size: 30)
                    SpeakButton(text: example)
                }
                if !helpOn, let romaji = kana.exampleRomaji { Text(romaji).foregroundStyle(.secondary) }
                if let meaning = kana.exampleMeaning { Text(meaning).font(.title3.bold()) }
            }
            if let tip = kana.tip {
                Text(tip)
                    .font(.subheadline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding()
    }

    private func kanjiBack(_ kanji: KanjiItem) -> some View {
        VStack(spacing: 12) {
            ColorBand(id: kanji.id) {
                Text(kanji.kanji).font(.system(size: 72, weight: .medium))
                Text(kanji.meaning).font(.title3.bold()).multilineTextAlignment(.center)
                Text("\(model.content.kanjiLevel(of: kanji).name) · \(kanjiFacts(kanji))").font(.caption).opacity(0.85)
            }
            KanjiReadingRows(item: kanji)
                .padding(12)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
            VStack(alignment: .leading, spacing: 8) {
                Text("Words").font(.caption.bold()).foregroundStyle(.secondary)
                ForEach(kanji.words, id: \.word) { word in
                    HStack {
                        VStack(alignment: .leading, spacing: 1) {
                            Text(word.word).font(.title3)
                            Text("\(word.kana) · \(word.meaning)").font(.subheadline).foregroundStyle(.secondary)
                        }
                        Spacer()
                        SpeakButton(text: word.kana)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
        }
        .padding()
    }

    private func cardArt(_ art: BackgroundArt) -> some View {
        ZStack {
            Color.card
            // Fainter in dark mode, so light text never sits on the pale art.
            ArtBackground(art: art).opacity(colorScheme == .dark ? 0.45 : 0.9)
        }
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    // MARK: Answers

    private func answerButtons(_ id: String) -> some View {
        VStack(alignment: .trailing, spacing: 6) {
            Button { showRateHint = true } label: {
                Label("What the buttons mean", systemImage: "questionmark.circle").font(.footnote.weight(.semibold))
            }
            .buttonStyle(.plain)
            .foregroundStyle(.secondary)
            .accessibilityLabel("What the four buttons mean")
            ratingButtons(id)
        }
        .sheet(isPresented: $showRateHint, onDismiss: { seenRateHint = true }) {
            RateHintView { showRateHint = false }
                .presentationDetents([.medium])
        }
    }

    private func ratingButtons(_ id: String) -> some View {
        HStack(spacing: 8) {
            ForEach(Rating.allCases, id: \.self) { rating in
                Button { answer(rating) } label: {
                    VStack(spacing: 2) {
                        Text(rating.label).font(.subheadline.bold()).lineLimit(1).minimumScaleFactor(0.75)
                        Text(model.preview(id, rating).intervalText).font(.caption2).monospacedDigit().lineLimit(1)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                }
                .tint(buttonColor(rating))
                .overlay {
                    if suggested(rating) {
                        RoundedRectangle(cornerRadius: 8).stroke(Color.primary, lineWidth: 2)
                    }
                }
                .keyboardShortcut(KeyEquivalent(Character("\(rating.rawValue)")), modifiers: [])
                .accessibilityHint("Comes back in \(model.preview(id, rating).intervalText)")
            }
        }
        .primaryGlassButton()
        .disabled(!flipped)
    }

    private func buttonColor(_ rating: Rating) -> Color {
        switch rating {
        case .again: Color(red: 0.75, green: 0.22, blue: 0.17)
        case .hard: Color(red: 0.60, green: 0.42, blue: 0.09)
        case .good: Color(red: 0.16, green: 0.49, blue: 0.38)
        case .easy: Color(red: 0.18, green: 0.36, blue: 0.54)
        }
    }

    /// After a typed answer, the button that matches it gets an outline.
    private func suggested(_ rating: Rating) -> Bool {
        guard let typedResult else { return false }
        return typedResult ? rating == .good : rating == .again
    }

    private func answer(_ rating: Rating) {
        guard index < queue.count else { return }   // a fast double tap after the last card
        let id = queue[index]
        let ok = rating != .again
        Feedback.shared.play(ok ? .correct : .wrong)
        if firstTry[id] == nil { firstTry[id] = ok }
        switch mode {
        case .practice, .review:
            if !ok {
                model.grade(id, correct: false, mode: mode)
                queue.insert(id, at: min(index + 4, queue.count))
            } else if mode == .review {
                model.grade(id, correct: true, mode: .quiz)
            } else {
                model.practiceRight(id)
            }
        case .learn, .quiz:
            let p = model.rate(id, rating)
            if p.minutes != nil {
                // Still in its learning steps: it comes back later in this lesson.
                let gap = rating == .again ? 3 : rating == .hard ? 5 : 8
                queue.insert(id, at: min(index + 1 + gap, queue.count))
            }
        }
        next()
    }

    private func skip(_ id: String, pause: Bool) {
        if pause { model.pause(id) } else { model.skipUntilTomorrow(id) }
        var rest = Array(queue[(index + 1)...])
        rest.removeAll { $0 == id }
        queue = Array(queue[..<index]) + rest
        index -= 1
        next()
    }

    private func next() {
        flipped = false
        typed = ""
        typedResult = nil
        index += 1
        if index >= queue.count {
            let seen = ids.filter { firstTry[$0] != nil }
            let missed = seen.filter { firstTry[$0] == false }
            result = SessionResult(kind: .lesson, good: seen.count - missed.count, total: max(seen.count, 1), missed: missed)
        }
    }
}
