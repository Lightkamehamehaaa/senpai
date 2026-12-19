import SwiftUI

extension CardColor {
    var color: Color { Color(red: red, green: green, blue: blue) }
}

/// A soft wave pattern (seigaiha) drawn faintly over a card colour.
struct WavePattern: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let r: CGFloat = 22
        var row = 0
        var y = rect.minY
        while y < rect.maxY + r {
            var x = rect.minX + (row % 2 == 0 ? 0 : r)
            while x < rect.maxX + r {
                for k in stride(from: r, to: 4, by: -7) {
                    p.addArc(center: CGPoint(x: x, y: y), radius: k, startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
                }
                x += r * 2
            }
            y += r * 0.55
            row += 1
        }
        return p
    }
}

/// The bold block at the top of a word or kanji card: a big word on a solid colour,
/// with its level and reading, and the meaning underneath.
struct ColorBand<Inner: View>: View {
    let id: String
    @ViewBuilder var content: Inner

    var body: some View {
        let c = CardColor.of(id)
        VStack(spacing: 6) { content }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .padding(.horizontal, 14)
            .background {
                ZStack {
                    c.color
                    WavePattern().stroke(.white.opacity(0.09), lineWidth: 1.2)
                }
                .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            }
    }
}

/// A small pill such as "N5 語彙" or "N4 漢字" in the corner of a card.
struct SealLabel: View {
    let text: String
    var onColor = true

    var body: some View {
        Text(text)
            .font(.caption.bold())
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .foregroundStyle(onColor ? Color.white : Color.primary)
            .background(onColor ? Color.white.opacity(0.18) : Color.secondary.opacity(0.12), in: Capsule())
    }
}

/// On'yomi and kun'yomi on separate, labelled rows, each with a word that uses the reading.
struct KanjiReadingRows: View {
    let item: KanjiItem
    var onColor = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            row(kind: "On'yomi", japanese: "音読み", readings: item.onReadings, fallback: item.onyomi)
            row(kind: "Kun'yomi", japanese: "訓読み", readings: item.kunReadings, fallback: item.kunyomi)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func row(kind: String, japanese: String, readings: [KanjiReading], fallback: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 6) {
                Text(kind).font(.subheadline.bold())
                Text(japanese).font(.caption).foregroundStyle(onColor ? Color.white.opacity(0.8) : Color.secondary)
            }
            if readings.isEmpty {
                Text(fallback.isEmpty ? "None in common use" : fallback)
                    .font(.body)
                    .foregroundStyle(onColor ? Color.white.opacity(0.85) : Color.secondary)
            }
            ForEach(readings, id: \.reading) { r in
                HStack(alignment: .firstTextBaseline, spacing: 10) {
                    Text(r.reading).font(.title3.weight(.semibold))
                    if let ex = r.example {
                        Text("\(ex.word)（\(ex.kana)）\(ex.meaning)")
                            .font(.subheadline)
                            .foregroundStyle(onColor ? Color.white.opacity(0.85) : Color.secondary)
                        SpeakButton(text: ex.kana, size: .caption)
                    }
                }
            }
        }
        .accessibilityElement(children: .combine)
    }
}

/// A small speaker button that reads Japanese aloud. Hidden when spoken Japanese is off.
struct SpeakButton: View {
    @AppStorage(FeedbackSettings.speechKey) private var speechOn = true
    let text: String
    var size: Font = .body

    var body: some View {
        if speechOn {
            Button { Feedback.shared.speak(text) } label: {
                Image(systemName: "speaker.wave.2.fill").font(size)
            }
            .buttonStyle(.borderless)
            .accessibilityLabel("Listen")
            .accessibilityHint("Reads the Japanese aloud")
        }
    }
}

/// The one-time sheet that explains Again, Hard, Good and Easy. The ? beside the buttons opens it again.
struct RateHintView: View {
    var done: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("What the four buttons mean").font(.title3.bold())
            ForEach(Rating.allCases, id: \.self) { rating in
                HStack(spacing: 12) {
                    Text(rating.label)
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .frame(width: 64)
                        .padding(.vertical, 6)
                        .background(RateHintView.color(rating), in: RoundedRectangle(cornerRadius: 8))
                    Text(rating.meaning).font(.body)
                }
            }
            Text(Rating.hintNote).font(.subheadline).foregroundStyle(.secondary)
            Button("Got it", action: done)
                .primaryGlassButton()
                .frame(maxWidth: .infinity)
        }
        .padding(24)
    }

    static func color(_ rating: Rating) -> Color {
        switch rating {
        case .again: Color(red: 0.75, green: 0.22, blue: 0.17)
        case .hard: Color(red: 0.60, green: 0.42, blue: 0.09)
        case .good: Color(red: 0.16, green: 0.49, blue: 0.38)
        case .easy: Color(red: 0.18, green: 0.36, blue: 0.54)
        }
    }
}
