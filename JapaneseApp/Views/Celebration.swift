import SwiftUI

// Original celebration art for this app: the Senpai study deer, a hanko-style stamp,
// and confetti of sakura petals, gold leaf, chiyogami paper and tiny paper cranes.

/// What the deer says after a quiz, by score.
struct Cheer {
    let japanese: String
    let romaji: String
    let english: String

    static func forScore(_ percent: Int) -> Cheer {
        if percent >= 80 { return Cheer(japanese: "やったね！", romaji: "yatta ne", english: "You did it!") }
        if percent >= 50 { return Cheer(japanese: "いい感じ！", romaji: "ii kanji", english: "Nice going!") }
        return Cheer(japanese: "ドンマイ！次いこう", romaji: "donmai! tsugi ikō", english: "No worries, on to the next one")
    }
}

/// The deer hops in and celebrates by score: arms up at 80% or more, a happy wave at 50%,
/// and an encouraging look below that. The stamp reads 合格 (passed) at 80% or more, 練習 (practice) below.
struct DeerCelebration: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let percent: Int

    @State private var shown = false
    @State private var bounce = false
    @State private var stamped = false
    @State private var twinkle = false

    private var cheer: Cheer { .forScore(percent) }
    private var passed: Bool { percent >= 80 }
    private var pose: String { percent >= 80 ? "deer-cheer" : percent >= 50 ? "deer-happy" : "deer-oops" }

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                sparkles
                Image(pose).resizable().scaledToFit()
                    .frame(width: 180, height: 180)
                    .scaleEffect(shown ? 1 : 0.6)
                    .opacity(shown ? 1 : 0)
                    .offset(y: bounce ? (passed ? -14 : -6) : 0)
                StampView(word: passed ? "合格" : "練習")
                    .frame(width: 74, height: 74)
                    .rotationEffect(.degrees(-14))
                    .scaleEffect(stamped ? 1 : 2.4)
                    .opacity(stamped ? 1 : 0)
                    .offset(x: 92, y: 40)
            }
            .frame(height: 196)
            Text(cheer.japanese).font(.system(size: 30, weight: .bold))
            Text("\(cheer.romaji) · \(cheer.english)").foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(cheer.english) \(passed ? "Passed" : "Keep practising")")
        .onAppear(perform: start)
    }

    private var sparkles: some View {
        ForEach(0..<5, id: \.self) { i in
            let angle = Double(i) / 5 * 2 * .pi - .pi / 2
            Image(systemName: i.isMultiple(of: 2) ? "sparkle" : "star.fill")
                .font(.system(size: i.isMultiple(of: 2) ? 18 : 11))
                .foregroundStyle(i.isMultiple(of: 2) ? Color.yellow : Color.blue)
                .offset(x: cos(angle) * 112, y: sin(angle) * 86)
                .scaleEffect(twinkle ? 1 : 0.3)
                .opacity(twinkle ? 1 : 0.2)
                .animation(reduceMotion ? nil : .easeInOut(duration: 0.7).repeatForever().delay(Double(i) * 0.15), value: twinkle)
        }
    }

    private func start() {
        guard !reduceMotion else {
            shown = true
            stamped = true
            twinkle = true
            return
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) { shown = true }
        withAnimation(.easeInOut(duration: passed ? 0.4 : 0.9).repeatForever(autoreverses: true).delay(0.6)) { bounce = true }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.5).delay(0.9)) { stamped = true }
        twinkle = true
    }
}

/// The small study deer beside each question: it thinks and blinks while you choose,
/// nods at a right answer and shakes its head at a wrong one. Still when Reduce Motion is on.
struct QuizBuddy: View {
    enum Mood: Equatable { case thinking, right, wrong }
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let mood: Mood

    @State private var blink = false
    @State private var nod = 0.0
    @State private var shake = 0.0

    var body: some View {
        ZStack {
            switch mood {
            case .thinking:
                Image("deer-think").resizable().scaledToFit()
                Image("deer-thinkblink").resizable().scaledToFit().opacity(blink ? 1 : 0)
            case .right:
                Image("deer-happy").resizable().scaledToFit()
            case .wrong:
                Image("deer-oops").resizable().scaledToFit()
            }
        }
        .frame(width: 44, height: 44)
        .rotationEffect(.degrees(nod), anchor: UnitPoint(x: 0.5, y: 0.85))
        .offset(x: shake)
        .accessibilityHidden(true)
        .onChange(of: mood) { _, m in react(to: m) }
        .task(id: mood) { await blinkLoop() }
    }

    private func react(to m: Mood) {
        guard !reduceMotion else { return }
        switch m {
        case .right:
            withAnimation(.easeInOut(duration: 0.18).repeatCount(4, autoreverses: true)) { nod = -8 }
            withAnimation(.easeInOut(duration: 0.18).delay(0.72)) { nod = 0 }
        case .wrong:
            withAnimation(.easeInOut(duration: 0.08).repeatCount(5, autoreverses: true)) { shake = 5 }
            withAnimation(.easeInOut(duration: 0.08).delay(0.4)) { shake = 0 }
        case .thinking:
            nod = 0
            shake = 0
        }
    }

    private func blinkLoop() async {
        guard mood == .thinking, !reduceMotion else { return }
        while !Task.isCancelled {
            try? await Task.sleep(for: .seconds(3.6))
            if Task.isCancelled { return }
            blink = true
            try? await Task.sleep(for: .milliseconds(160))
            blink = false
        }
    }
}

/// A plain button that gives a small springy squeeze when pressed.
struct SpringyButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .contentShape(Rectangle())
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.95 : 1)
            .animation(reduceMotion ? nil : .spring(response: 0.25, dampingFraction: 0.5), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == SpringyButtonStyle {
    static var springy: SpringyButtonStyle { SpringyButtonStyle() }
}

/// A red hanko-style seal with a word in the middle.
struct StampView: View {
    let word: String

    var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, geo.size.height)
            ZStack {
                Circle().stroke(Color.stampRed, lineWidth: side * 0.06)
                Circle().inset(by: side * 0.1).stroke(Color.stampRed, lineWidth: side * 0.02)
                Text(word)
                    .font(.system(size: side * 0.3, weight: .heavy, design: .serif))
                    .foregroundStyle(Color.stampRed)
            }
            .frame(width: side, height: side)
        }
        .accessibilityHidden(true)
    }
}

/// The banner at the end of a lesson: おめでとう with a medal.
struct LessonCompleteBanner: View {
    @State private var shown = false

    var body: some View {
        VStack(spacing: 6) {
            Text("🏅").font(.system(size: 54)).scaleEffect(shown ? 1 : 0.2)
            Text("おめでとう！").font(.system(size: 32, weight: .bold))
            Text("omedetō · Lesson complete!").foregroundStyle(.secondary)
        }
        .onAppear { withAnimation(.spring(response: 0.5, dampingFraction: 0.55)) { shown = true } }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Congratulations, lesson complete")
    }
}

// MARK: Confetti

/// Japanese-style confetti that falls once over the screen: sakura petals, gold leaf,
/// chiyogami squares and tiny paper cranes. Skipped when Reduce Motion is on.
struct ConfettiView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pieces: [ConfettiPiece] = []
    @State private var start = Date.now

    static let duration = 5.0

    var body: some View {
        if !reduceMotion {
            TimelineView(.animation) { timeline in
                let t = timeline.date.timeIntervalSince(start)
                Canvas { context, size in
                    for piece in pieces { piece.draw(in: &context, size: size, time: t) }
                }
                .opacity(t > Self.duration ? 0 : 1)
            }
            .allowsHitTesting(false)
            .ignoresSafeArea()
            .accessibilityHidden(true)
            .onAppear {
                var rng = SystemRandomNumberGenerator()
                pieces = (0..<46).map { _ in ConfettiPiece.random(using: &rng) }
                start = .now
            }
        }
    }
}

struct ConfettiPiece {
    enum Kind: CaseIterable { case petal, leaf, paper, crane }

    let kind: Kind
    let color: Color
    let x: Double          // 0...1 across the screen
    let delay: Double      // seconds before it starts
    let fall: Double       // seconds to cross the screen
    let sway: Double       // points of side-to-side drift
    let spin: Double       // turns per second
    let size: Double       // points

    static func random<R: RandomNumberGenerator>(using rng: inout R) -> ConfettiPiece {
        let kind = Kind.allCases.randomElement(using: &rng) ?? .petal
        let palette: [Color] = switch kind {
        case .petal: [Color(hex: 0xF7B6C2), Color(hex: 0xF29BB0), Color(hex: 0xFBD3DC)]
        case .leaf: [Color(hex: 0xE8B64A), Color(hex: 0xF2CF6F), Color(hex: 0xD9A13A)]
        case .paper: [Color(hex: 0xE5402F), Color(hex: 0x2C40A0), Color(hex: 0x2C9A6A), Color(hex: 0xE08A1E)]
        case .crane: [Color(hex: 0xE5402F), Color(hex: 0x2C40A0), Color(hex: 0xF7B6C2)]
        }
        return ConfettiPiece(kind: kind,
                             color: palette.randomElement(using: &rng) ?? .pink,
                             x: .random(in: 0...1, using: &rng),
                             delay: .random(in: 0...1.2, using: &rng),
                             fall: .random(in: 2.6...3.8, using: &rng),
                             sway: .random(in: 14...40, using: &rng),
                             spin: .random(in: -0.8...0.8, using: &rng),
                             size: kind == .crane ? .random(in: 20...26, using: &rng) : .random(in: 12...18, using: &rng))
    }

    func draw(in context: inout GraphicsContext, size canvas: CGSize, time: Double) {
        let t = time - delay
        guard t > 0, t < fall else { return }
        let progress = t / fall
        var piece = context
        let left = CGFloat(x) * canvas.width + CGFloat(sin(t * 2.4 + x * 10) * sway)
        let top = CGFloat(-30) + CGFloat(progress) * (canvas.height + 60)
        piece.translateBy(x: left, y: top)
        piece.rotate(by: .degrees(t * spin * 360))
        piece.scaleBy(x: CGFloat(size / 24), y: CGFloat(size / 24))
        piece.translateBy(x: -12, y: -12)
        piece.opacity = progress > 0.85 ? (1 - progress) / 0.15 : 1
        for (path, layer) in Self.shapes[kind] ?? [] {
            let fill: Color = switch layer {
            case .base: color
            case .shade: Color.black.opacity(0.15)
            case .highlight: Color.white.opacity(0.7)
            }
            piece.fill(path, with: .color(fill))
        }
    }

    enum Layer { case base, shade, highlight }

    /// The pieces' outlines in a 24 × 24 box, the same shapes as the web demo.
    static let shapes: [Kind: [(Path, Layer)]] = {
        let box = CGRect(x: 0, y: 0, width: 24, height: 24)
        func svg(_ d: String) -> Path { Path(commands: SVGPath.parse(d), box: 24, in: box) }
        var dots = Path()
        dots.addEllipse(in: CGRect(x: 6.6, y: 6.6, width: 4.8, height: 4.8))
        dots.addEllipse(in: CGRect(x: 13.6, y: 12.6, width: 4.8, height: 4.8))
        return [
            .petal: [(svg("M12 22C4 16 4 7 9 2L12 5 15 2C20 7 20 16 12 22Z"), .base)],
            .leaf: [(svg("M3 9 19 4 21 15 6 20Z"), .base)],
            .paper: [(Path(roundedRect: CGRect(x: 3, y: 3, width: 18, height: 18), cornerRadius: 1.5), .base),
                     (dots, .highlight)],
            .crane: [(svg("M1 13 7 12 5 3 12 12 19 3 17 12 23 10 18 15 12 18 6 15Z"), .base),
                     (svg("M12 12 19 3 17 12 12 18Z"), .shade)]
        ]
    }()
}

extension Color {
    static let stampRed = Color(hex: 0xD9362B)

    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}
