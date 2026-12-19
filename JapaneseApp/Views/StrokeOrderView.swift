import SwiftUI

extension Path {
    /// Draws parsed SVG commands, scaled from `box` (a square in SVG units) into `rect`.
    init(commands: [PathCommand], box: Double, in rect: CGRect) {
        self.init()
        let scale = min(rect.width, rect.height) / box
        func p(_ point: PathPoint) -> CGPoint {
            CGPoint(x: rect.minX + point.x * scale, y: rect.minY + point.y * scale)
        }
        for command in commands {
            switch command {
            case let .move(to): move(to: p(to))
            case let .line(to): addLine(to: p(to))
            case let .quad(c, to): addQuadCurve(to: p(to), control: p(c))
            case let .curve(c1, c2, to): addCurve(to: p(to), control1: p(c1), control2: p(c2))
            case .close: closeSubpath()
            }
        }
    }
}

/// The strokes of one character, drawn up to `drawn` (2.5 means two whole strokes and half of the third).
struct StrokesShape: Shape {
    let strokes: [[PathCommand]]
    var drawn: Double

    var animatableData: Double {
        get { drawn }
        set { drawn = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        for (index, commands) in strokes.enumerated() {
            let stroke = Path(commands: commands, box: StrokeData.boxSize, in: rect)
            let amount = min(max(drawn - Double(index), 0), 1)
            if amount >= 1 {
                path.addPath(stroke)
            } else if amount > 0 {
                path.addPath(stroke.trimmedPath(from: 0, to: amount))
            }
        }
        return path
    }
}

/// Animated stroke order for each kanji (or kana) in a word, with step controls.
struct StrokeOrderView: View {
    /// Redraws the title when the heading language changes.
    @AppStorage(LabelLanguage.storageKey) private var labelsTick = LabelLanguage.both.rawValue
    @Environment(AppModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    let text: String
    /// Shown above the drawing, such as the word's reading and meaning.
    var caption: String?
    /// For a kanji, its meaning and labelled readings are shown above the drawing instead of the caption.
    var kanji: KanjiItem? = nil

    @State private var selected = 0
    @State private var drawn = 0.0

    private var characters: [String] { model.content.strokeCharacters(in: text) }

    var body: some View {
        NavigationStack {
            ScrollView {
            VStack(spacing: 16) {
                if let kanji {
                    kanjiHead(kanji)
                } else if let caption {
                    Text(caption).font(.subheadline).foregroundStyle(.secondary).multilineTextAlignment(.center)
                }
                if characters.count > 1 {
                    Picker("Character", selection: $selected) {
                        ForEach(Array(characters.enumerated()), id: \.offset) { index, character in
                            Text(character).tag(index)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                if let character = characters[safe: selected], let data = model.content.strokes[character] {
                    board(character: character, data: data)
                    controls(count: data.paths.count)
                } else {
                    ContentUnavailableView("No stroke order for this word", systemImage: "pencil.slash")
                }
                Spacer(minLength: 0)
                Text("Stroke order data: KanjiVG (kanjivg.tagaini.net) by Ulrich Apel, CC BY-SA 3.0")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            }
            .navigationTitle(LabelLanguage.current.title("書き順", "Stroke order"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } }
            }
            .onAppear(perform: play)
            .onChange(of: selected) { play() }
        }
    }

    /// The kanji on its card colour, with level, strokes and meaning, then each reading on its own row.
    private func kanjiHead(_ item: KanjiItem) -> some View {
        VStack(spacing: 10) {
            ColorBand(id: item.id) {
                HStack(spacing: 14) {
                    Text(item.kanji).font(.system(size: 56, weight: .medium))
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.meaning).font(.headline)
                        let strokes = model.content.strokes[item.kanji]?.paths.count ?? 0
                        Text([model.content.kanjiLevel(of: item).name, strokes > 0 ? "\(strokes) strokes" : nil,
                              model.content.kanjiUnit(item.unit)?.shortTitle].compactMap { $0 }.joined(separator: " · "))
                            .font(.caption)
                            .opacity(0.85)
                    }
                    Spacer(minLength: 0)
                }
            }
            KanjiReadingRows(item: item)
                .padding(12)
                .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private func board(character: String, data: StrokeData) -> some View {
        let strokes = data.paths.map(SVGPath.parse)
        let count = Double(strokes.count)
        return GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            ZStack(alignment: .topLeading) {
                // Practice-sheet guides
                Path { p in
                    p.move(to: CGPoint(x: side / 2, y: 0)); p.addLine(to: CGPoint(x: side / 2, y: side))
                    p.move(to: CGPoint(x: 0, y: side / 2)); p.addLine(to: CGPoint(x: side, y: side / 2))
                }
                .stroke(Color.red.opacity(0.25), style: StrokeStyle(lineWidth: 1, dash: [5, 5]))
                // The whole character, faint, to trace over
                StrokesShape(strokes: strokes, drawn: count)
                    .stroke(Color.secondary.opacity(0.18), style: StrokeStyle(lineWidth: side * 0.035, lineCap: .round, lineJoin: .round))
                // Strokes drawn so far
                StrokesShape(strokes: strokes, drawn: drawn)
                    .stroke(Color.primary, style: StrokeStyle(lineWidth: side * 0.035, lineCap: .round, lineJoin: .round))
                // Stroke numbers appear as each stroke starts
                ForEach(Array(data.numbers.enumerated()), id: \.offset) { index, position in
                    if position.count == 2, drawn > Double(index) {
                        Text("\(index + 1)")
                            .font(.system(size: max(side * 0.05, 10), weight: .bold))
                            .foregroundStyle(Double(index) < drawn - 1 ? Color.secondary : Color.red)
                            .position(x: position[0] * side / StrokeData.boxSize,
                                      y: position[1] * side / StrokeData.boxSize - side * 0.015)
                    }
                }
            }
            .frame(width: side, height: side)
            .frame(maxWidth: .infinity)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 20))
            .accessibilityElement()
            .accessibilityLabel("\(character), \(strokes.count) strokes")
        }
        .aspectRatio(1, contentMode: .fit)
        .frame(maxWidth: 360)
    }

    private func controls(count: Int) -> some View {
        HStack(spacing: 12) {
            Button {
                drawn = max(0, ceil(drawn) - 1)
            } label: {
                Image(systemName: "chevron.left").frame(width: 28, height: 28)
            }
            .accessibilityLabel("Previous stroke")
            .disabled(drawn <= 0)

            Button(action: play) {
                Label("Play again", systemImage: "play.fill").padding(.horizontal, 8)
            }
            .primaryGlassButton()

            Button {
                drawn = min(Double(count), floor(drawn) + 1)
            } label: {
                Image(systemName: "chevron.right").frame(width: 28, height: 28)
            }
            .accessibilityLabel("Next stroke")
            .disabled(drawn >= Double(count))

            Text("\(Int(ceil(drawn)))/\(count)")
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
        .secondaryGlassButton()
    }

    private func play() {
        guard let character = characters[safe: selected], let data = model.content.strokes[character] else { return }
        let count = Double(data.paths.count)
        if reduceMotion {
            drawn = count
            return
        }
        var reset = Transaction()
        reset.disablesAnimations = true
        withTransaction(reset) { drawn = 0 }
        withAnimation(.linear(duration: 0.55 * count).delay(0.2)) { drawn = count }
    }
}

extension Array {
    subscript(safe index: Int) -> Element? { indices.contains(index) ? self[index] : nil }
}
