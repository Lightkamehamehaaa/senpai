import SwiftUI

/// The one switch for reading help, shared by every lesson screen and Settings.
/// When it is on, Japanese text shows furigana over the kanji and rōmaji under each word.
enum ReadingHelp {
    static let storageKey = "readingHelp"
}

/// The button on every lesson screen that turns furigana and rōmaji on and off.
struct ReadingHelpButton: View {
    @AppStorage(ReadingHelp.storageKey) private var on = false

    var body: some View {
        Button {
            on.toggle()
        } label: {
            HStack(spacing: 6) {
                Text("ふりがな").font(.footnote.bold())
                Text("rōmaji").font(.caption)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .foregroundStyle(on ? Color.white : Color.accentColor)
            .background(on ? Color.accentColor : Color.accentColor.opacity(0.12), in: Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Reading help")
        .accessibilityValue(on ? "On" : "Off")
        .accessibilityHint("Shows furigana and rōmaji on Japanese text")
    }
}

extension Color {
    /// The colour of a word picked out in its example sentence.
    static let wordHighlight = Color(red: 0.71, green: 0.29, blue: 0.16)
}

/// Japanese text that shows furigana and rōmaji when reading help is on.
/// Kanji above the learner's kanji level are written in kana, and `highlight` picks out a word in colour.
/// Text without reading data, or with help off, is shown as it is.
struct RubyText: View {
    @Environment(AppModel.self) private var model
    @AppStorage(ReadingHelp.storageKey) private var helpOn = false
    @AppStorage(KanjiLevelSetting.storageKey) private var kanjiLevel = KanjiLevelSetting.all.rawValue

    let text: String
    var size: CGFloat = 17
    var weight: Font.Weight = .regular
    /// Set false where the reading is the answer, such as a "How do you read this?" question.
    var allowHelp = true
    /// A word to show in colour, such as the word a card teaches inside its example sentence.
    var highlight: String? = nil
    /// Set true on a coloured card, so the word, its furigana and its rōmaji are drawn in white.
    var onColor = false
    /// Keep the text on one line, for a card word that FitRubyWord sizes to fit.
    var singleLine = false

    /// Follows the system text size (Dynamic Type), up to twice the base size.
    /// Single-line card words keep their size, because FitRubyWord already fits them to the card.
    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1
    private var fontSize: CGFloat { singleLine ? size : size * min(max(textScale, 1), 2) }

    private var filter: KanjiLevelFilter {
        KanjiLevelFilter(firstLevel: model.kanjiFirstLevel,
                         setting: allowHelp ? KanjiLevelSetting(rawValue: kanjiLevel) ?? .all : .all)
    }

    private var highlightRange: Range<Int>? {
        guard let highlight, let r = WordHighlight.range(of: highlight, in: text) else { return nil }
        let a = text.distance(from: text.startIndex, to: r.lowerBound)
        return a..<(a + text.distance(from: r.lowerBound, to: r.upperBound))
    }

    var body: some View {
        let segments = model.content.ruby[text]
        if helpOn, allowHelp, let segments {
            Group {
                if singleLine {
                    HStack(alignment: .bottom, spacing: fontSize * 0.3) { pieceViews(segments) }
                        .fixedSize()
                } else {
                    FlowLayout(spacing: fontSize * 0.3) { pieceViews(segments) }
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(text)
        } else {
            runs(segments).reduce(Text("")) { line, run in
                line + Text(run.text)
                    .font(.system(size: fontSize, weight: run.lit ? .bold : weight))
                    .foregroundColor(onColor ? .white : (run.lit ? .wordHighlight : nil))
            }
            .lineLimit(singleLine ? 1 : nil)
            .fixedSize(horizontal: singleLine, vertical: false)
            .accessibilityLabel(text)
        }
    }

    @ViewBuilder
    private func pieceViews(_ segments: [RubySegment]) -> some View {
        ForEach(Array(pieces(segments).enumerated()), id: \.offset) { _, piece in
            switch piece {
            case let .plain(word, lit):
                Text(word)
                    .font(.system(size: fontSize, weight: lit ? .bold : weight))
                    .foregroundStyle(onColor ? Color.white : (lit ? Color.wordHighlight : Color.primary))
                    .padding(.top, fontSize * 0.45)
            case let .word(parts, romaji):
                RubyWord(parts: parts, romaji: romaji, size: fontSize, weight: weight, onColor: onColor)
            }
        }
    }

    /// The text as runs of plain and highlighted pieces, with hard kanji in kana.
    private func runs(_ segments: [RubySegment]?) -> [(text: String, lit: Bool)] {
        let hl = highlightRange
        guard let segments, filter.isActive || hl != nil else {
            guard let hl else { return [(text, false)] }
            let chars = Array(text)
            return [(String(chars[..<hl.lowerBound]), false), (String(chars[hl]), true), (String(chars[hl.upperBound...]), false)]
        }
        var out: [(text: String, lit: Bool)] = []
        var pos = 0
        func add(_ shown: String, length: Int) {
            let lit = hl.map { pos < $0.upperBound && pos + length > $0.lowerBound } ?? false
            pos += length
            if let last = out.last, last.lit == lit { out[out.count - 1].text += shown } else { out.append((shown, lit)) }
        }
        for segment in segments {
            if let parts = segment.parts {
                for part in parts {
                    let shown = part.reading != nil && filter.tooHard(part.text) ? part.reading! : part.text
                    add(shown, length: part.text.count)
                }
            } else {
                add(segment.plain ?? "", length: (segment.plain ?? "").count)
            }
        }
        return out
    }

    private enum Piece {
        case plain(String, Bool)
        case word([RubyPart], String)
    }

    /// Splits plain English into words so the flow layout can wrap it. Hard kanji lose their
    /// furigana and show the reading instead; a highlighted word is marked on its parts.
    private func pieces(_ segments: [RubySegment]) -> [Piece] {
        let hl = highlightRange
        var pos = 0
        return segments.flatMap { segment -> [Piece] in
            if let parts = segment.parts {
                let shown = parts.map { part -> RubyPart in
                    let start = pos
                    pos += part.text.count
                    var out = part
                    if let reading = part.reading, filter.tooHard(part.text) { out = RubyPart(text: reading, reading: nil) }
                    out.lit = hl.map { start < $0.upperBound && pos > $0.lowerBound } ?? false
                    return out
                }
                return [.word(shown, segment.romaji ?? "")]
            }
            let plain = segment.plain ?? ""
            let start = pos
            pos += plain.count
            let lit = hl.map { start < $0.upperBound && pos > $0.lowerBound } ?? false
            return plain.split(separator: " ", omittingEmptySubsequences: true).map { .plain(String($0), lit) }
        }
    }
}

/// A card word on one line: the largest size that fits the width, furigana and rōmaji included.
struct FitRubyWord: View {
    let text: String
    var largest: CGFloat = 72
    var onColor = false

    var body: some View {
        ViewThatFits(in: .horizontal) {
            RubyText(text: text, size: largest, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.84, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.7, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.58, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.48, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.4, weight: .medium, onColor: onColor, singleLine: true)
            RubyText(text: text, size: largest * 0.33, weight: .medium, onColor: onColor)
        }
    }
}

private struct RubyWord: View {
    let parts: [RubyPart]
    let romaji: String
    let size: CGFloat
    let weight: Font.Weight
    var onColor = false

    var body: some View {
        VStack(spacing: 1) {
            HStack(alignment: .bottom, spacing: 0) {
                ForEach(Array(parts.enumerated()), id: \.offset) { _, part in
                    VStack(spacing: 0) {
                        Text(part.reading ?? " ")
                            .font(.system(size: max(size * 0.42, 9)))
                            .foregroundStyle(onColor ? Color.white.opacity(0.9) : Color.accentColor)
                            .opacity(part.reading == nil ? 0 : 1)
                            .fixedSize()
                        Text(part.text)
                            .font(.system(size: size, weight: part.lit ? .bold : weight))
                            .foregroundStyle(onColor ? Color.white : (part.lit ? Color.wordHighlight : Color.primary))
                            .fixedSize()
                    }
                }
            }
            Text(romaji)
                .font(.system(size: max(size * 0.45, 10)))
                .foregroundStyle(onColor ? AnyShapeStyle(Color.white.opacity(0.9)) : AnyShapeStyle(.secondary))
                .fixedSize()
        }
    }
}
