import SwiftUI

/// Which original Japanese-art background a screen uses (seigaiha waves, asanoha, sakura, plum,
/// bamboo, moon and susuki grass). Each picture is pale in the middle so text stays easy to read.
enum BackgroundArt: String {
    case home, lesson, grammar, kana, review, settings, cardFront, cardBack

    var imageName: String { "bg-" + rawValue }

    /// Full screens get the sky tint and the drifting season layer; the small card faces don't.
    var isScreen: Bool { self != .cardFront && self != .cardBack }
}

/// A full-screen art background that changes through the day and the year:
/// a sky tint for dawn, day, dusk and night, and a light layer of drifting petals, fireflies,
/// maple leaves or snow for the season. Dimmed in dark mode. The drifting layer stays still
/// when Reduce Motion or Low Power Mode is on, or when Moving backgrounds is off in Settings.
struct ArtBackground: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage(Ambience.motionKey) private var moving = true
    @AppStorage(Ambience.hemisphereKey) private var hemisphere = Ambience.Hemisphere.japan.rawValue
    let art: BackgroundArt

    var body: some View {
        TimelineView(.everyMinute) { context in
            let now = Ambience.now(context.date, hemisphere: Ambience.Hemisphere(rawValue: hemisphere) ?? .japan)
            ZStack {
                Image(art.imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
                    .clipped()
                if art.isScreen { SkyTint(timeOfDay: now.timeOfDay) }
                Color.black.opacity(colorScheme == .dark ? 0.62 : 0)
                if art.isScreen && moving && !reduceMotion && !ProcessInfo.processInfo.isLowPowerModeEnabled {
                    SeasonDrift(season: now.season)
                }
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// A soft wash of colour across the top and bottom of the screen, clear in the middle where text sits.
struct SkyTint: View {
    let timeOfDay: Ambience.TimeOfDay

    var body: some View {
        LinearGradient(stops: stops, startPoint: .top, endPoint: .bottom)
            .animation(.easeInOut(duration: 2), value: timeOfDay)
    }

    private var stops: [Gradient.Stop] {
        switch timeOfDay {
        case .dawn:
            return [.init(color: Color(red: 1, green: 0.78, blue: 0.6).opacity(0.3), location: 0),
                    .init(color: .clear, location: 0.5),
                    .init(color: Color(red: 1, green: 0.85, blue: 0.75).opacity(0.12), location: 1)]
        case .day:
            return [.init(color: Color(red: 0.62, green: 0.8, blue: 1).opacity(0.14), location: 0),
                    .init(color: .clear, location: 0.45),
                    .init(color: .clear, location: 1)]
        case .dusk:
            return [.init(color: Color(red: 1, green: 0.55, blue: 0.45).opacity(0.3), location: 0),
                    .init(color: .clear, location: 0.5),
                    .init(color: Color(red: 0.45, green: 0.3, blue: 0.6).opacity(0.16), location: 1)]
        case .night:
            return [.init(color: Color(red: 0.12, green: 0.15, blue: 0.36).opacity(0.42), location: 0),
                    .init(color: Color(red: 0.12, green: 0.15, blue: 0.36).opacity(0.12), location: 0.5),
                    .init(color: Color(red: 0.12, green: 0.15, blue: 0.36).opacity(0.32), location: 1)]
        }
    }
}

/// A few pieces drifting slowly across the background, drawn with Canvas so it stays light.
struct SeasonDrift: View {
    let season: Ambience.Season
    private static let pieces: [Piece] = (0..<14).map { Piece(seed: $0) }

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30)) { context in
            let t = context.date.timeIntervalSinceReferenceDate
            Canvas { gc, size in
                for p in Self.pieces { draw(p, at: t, in: size, gc: &gc) }
            }
        }
    }

    private func draw(_ p: Piece, at t: Double, in size: CGSize, gc: inout GraphicsContext) {
        let width = Double(size.width), height = Double(size.height)
        let span = height + 60
        let rising = season == .summer        // fireflies float up; everything else falls
        let travel = (t * p.speed + p.phase * span).truncatingRemainder(dividingBy: span)
        let y: Double = rising ? height + 30 - travel : travel - 30
        let x: Double = p.x * width + sin(t * p.sway + p.phase * 6) * 22
        var g = gc
        g.translateBy(x: CGFloat(x), y: CGFloat(y))
        g.rotate(by: .degrees(t * p.spin + p.phase * 360))
        let s = CGFloat(p.size)
        switch season {
        case .spring:
            g.opacity = 0.7
            g.fill(Self.petal.applying(CGAffineTransform(scaleX: s, y: s)), with: .color(Color(red: 0.98, green: 0.72, blue: 0.8)))
        case .summer:
            let glow = 0.35 + 0.35 * (sin(t * 2 + p.phase * 9) + 1) / 2
            g.opacity = glow
            g.fill(Path(ellipseIn: CGRect(x: -s * 3, y: -s * 3, width: s * 6, height: s * 6)),
                   with: .color(Color(red: 1, green: 0.95, blue: 0.55).opacity(0.35)))
            g.fill(Path(ellipseIn: CGRect(x: -s, y: -s, width: s * 2, height: s * 2)),
                   with: .color(Color(red: 1, green: 0.93, blue: 0.4)))
        case .autumn:
            g.opacity = 0.65
            let leaf = Self.mapleLeaf.applying(CGAffineTransform(scaleX: s, y: s))
            g.fill(leaf, with: .color(p.seed % 2 == 0 ? Color(red: 0.86, green: 0.33, blue: 0.2) : Color(red: 0.93, green: 0.6, blue: 0.2)))
        case .winter:
            g.opacity = 0.85
            let r = s * 1.6
            g.fill(Path(ellipseIn: CGRect(x: -r, y: -r, width: r * 2, height: r * 2)), with: .color(.white))
            g.stroke(Path(ellipseIn: CGRect(x: -r, y: -r, width: r * 2, height: r * 2)), with: .color(.gray.opacity(0.25)), lineWidth: 0.5)
        }
    }

    /// One drifting piece, with its own place, speed and sway, the same every launch.
    struct Piece {
        let seed: Int, x: Double, speed: Double, sway: Double, spin: Double, phase: Double, size: Double
        init(seed: Int) {
            func r(_ k: Int) -> Double {
                let v = sin(Double(seed * 97 + k * 13) * 12.9898) * 43758.5453
                return v - v.rounded(.down)
            }
            self.seed = seed
            x = r(1); phase = r(2)
            speed = 14 + r(3) * 18
            sway = 0.3 + r(4) * 0.5
            spin = (r(5) - 0.5) * 50
            size = 1.4 + r(6) * 1.2
        }
    }

    /// A sakura petal with the little notch at its tip, about 10 points long at size 1.
    private static let petal: Path = {
        var p = Path()
        p.move(to: .zero)
        p.addCurve(to: CGPoint(x: 0, y: -10), control1: CGPoint(x: -4, y: -3), control2: CGPoint(x: -4, y: -8.5))
        p.addLine(to: CGPoint(x: 1.2, y: -8.6))
        p.addLine(to: CGPoint(x: 2.3, y: -10))
        p.addCurve(to: .zero, control1: CGPoint(x: 5.5, y: -7.5), control2: CGPoint(x: 4.5, y: -3))
        p.closeSubpath()
        return p
    }()

    /// A maple leaf with five pointed lobes and a short stem, about 10 points across at size 1.
    private static let mapleLeaf: Path = {
        var p = Path()
        let pts: [(Double, Double)] = [(0, -5), (1, -2.6), (2.8, -3.4), (2.3, -1.2), (4.6, -1.4), (3.4, 0.4), (4.4, 1.2), (1.6, 1.6), (1.8, 3), (0.3, 2.2), (0.2, 5), (-0.2, 5), (-0.3, 2.2), (-1.8, 3), (-1.6, 1.6), (-4.4, 1.2), (-3.4, 0.4), (-4.6, -1.4), (-2.3, -1.2), (-2.8, -3.4), (-1, -2.6)]
        for (i, pt) in pts.enumerated() {
            let c = CGPoint(x: pt.0, y: pt.1)
            if i == 0 { p.move(to: c) } else { p.addLine(to: c) }
        }
        p.closeSubpath()
        return p
    }()
}

extension View {
    /// Puts an art background behind a scroll view or stack.
    func artBackground(_ art: BackgroundArt) -> some View {
        modifier(ReadableWidth()).background { ArtBackground(art: art) }
    }

    /// Lists and forms draw their own grey background; hide it so the art shows.
    func artListBackground(_ art: BackgroundArt) -> some View {
        scrollContentBackground(.hidden).modifier(ReadableWidth()).background { ArtBackground(art: art) }
    }
}

/// On a wide iPad screen or window, keeps scrolling content to a comfortable reading width in the
/// middle instead of stretching cards from edge to edge. On iPhone it changes nothing.
private struct ReadableWidth: ViewModifier {
    @State private var width: CGFloat = 0
    private let maxContent: CGFloat = 760

    func body(content: Self.Content) -> some View {
        content
            .onGeometryChange(for: CGFloat.self) { proxy in proxy.size.width } action: { width = $0 }
            .contentMargins(.horizontal, max((width - maxContent) / 2, 0), for: .scrollContent)
    }
}

extension Color {
    /// Card and panel fill: mostly opaque so kanji stay crisp over the art.
    static var card: Color { Color(.secondarySystemGroupedBackground).opacity(0.92) }
}
