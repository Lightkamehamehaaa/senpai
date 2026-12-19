#if canImport(UIKit)
import UIKit

/// Builds A4 kana practice sheets as a PDF: per row, a model box with stroke numbers, grey copies
/// to trace and empty boxes with guide lines. The layout is this app's own; the stroke shapes come
/// from KanjiVG and keep its credit on every page.
struct KanaSheetPDF {
    /// A4 in points.
    static let page = CGRect(x: 0, y: 0, width: 595.28, height: 841.89)
    static let margin: CGFloat = 40
    static let columns = 10
    static let credit = "Stroke order from KanjiVG (kanjivg.tagaini.net) by Ulrich Apel, CC BY-SA 3.0 · Sheet layout made for this app"

    let title: String
    let items: [KanaItem]
    let strokes: [String: StrokeData]
    /// Grey copies to trace after the model box: 0, 2 or 4.
    var traceCopies = 2

    var box: CGFloat { (Self.page.width - 2 * Self.margin - 14) / CGFloat(Self.columns) }
    var rowsPerPage: Int { Int((Self.page.height - 2 * Self.margin - 62) / (box + 9)) }
    var pageCount: Int { max(1, Int((Double(items.count) / Double(max(rowsPerPage, 1))).rounded(.up))) }

    func data() -> Data {
        let renderer = UIGraphicsPDFRenderer(bounds: Self.page, format: {
            let f = UIGraphicsPDFRendererFormat()
            f.documentInfo = [kCGPDFContextTitle as String: title, kCGPDFContextCreator as String: "Senpai"]
            return f
        }())
        return renderer.pdfData { ctx in
            for p in 0..<pageCount {
                ctx.beginPage()
                drawPage(p, in: ctx.cgContext)
            }
        }
    }

    /// One page as an image, for the preview on screen.
    func image(page p: Int, width: CGFloat) -> UIImage {
        let scale = width / Self.page.width
        let size = CGSize(width: width, height: Self.page.height * scale)
        return UIGraphicsImageRenderer(size: size).image { ctx in
            UIColor.white.setFill()
            ctx.fill(CGRect(origin: .zero, size: size))
            ctx.cgContext.scaleBy(x: scale, y: scale)
            drawPage(p, in: ctx.cgContext)
        }
    }

    private func drawPage(_ p: Int, in cg: CGContext) {
        let m = Self.margin
        (title as NSString).draw(at: CGPoint(x: m, y: m - 6), withAttributes: [.font: UIFont.boldSystemFont(ofSize: 20), .foregroundColor: UIColor.black])
        let name = "Name ______________________   Date ____________" as NSString
        let nameAttrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 10), .foregroundColor: UIColor.darkGray]
        let nw = name.size(withAttributes: nameAttrs).width
        name.draw(at: CGPoint(x: Self.page.width - m - nw, y: m), withAttributes: nameAttrs)

        let rows = items.dropFirst(p * rowsPerPage).prefix(rowsPerPage)
        for (i, item) in rows.enumerated() {
            let y = m + 44 + CGFloat(i) * (box + 9)
            (item.romaji as NSString).draw(at: CGPoint(x: m, y: y - 11), withAttributes: [.font: UIFont.systemFont(ofSize: 8), .foregroundColor: UIColor.gray])
            // Two-kana sounds such as ぎょ get one box per kana, so each cell is two boxes wide and the
            // small kana keeps its own size and place from its stroke data.
            let chars = item.kana.map(String.init)
            let n = max(chars.count, 1)
            let cells = Self.columns / n
            let trace = n > 1 ? (traceCopies + n - 1) / n : traceCopies
            for c in 0..<cells {
                let x = m + 14 + CGFloat(c * n) * box
                for (j, ch) in chars.enumerated() {
                    let r = CGRect(x: x + CGFloat(j) * box, y: y, width: box, height: box)
                    drawBox(r, in: cg)
                    if c == 0 { drawCharacter(ch, in: r, cg: cg, model: true) }
                    else if c <= trace { drawCharacter(ch, in: r, cg: cg, model: false) }
                }
                if n > 1 {
                    cg.saveGState()
                    cg.setStrokeColor(UIColor(white: 0.43, alpha: 1).cgColor)
                    cg.setLineWidth(1.4)
                    cg.stroke(CGRect(x: x, y: y, width: CGFloat(n) * box, height: box))
                    cg.restoreGState()
                }
            }
        }
        let foot = "Page \(p + 1) · \(Self.credit)" as NSString
        let footAttrs: [NSAttributedString.Key: Any] = [.font: UIFont.systemFont(ofSize: 7), .foregroundColor: UIColor.gray]
        let fw = foot.size(withAttributes: footAttrs).width
        foot.draw(at: CGPoint(x: (Self.page.width - fw) / 2, y: Self.page.height - 26), withAttributes: footAttrs)
    }

    private func drawBox(_ r: CGRect, in cg: CGContext) {
        cg.saveGState()
        cg.setStrokeColor(UIColor(white: 0.6, alpha: 1).cgColor)
        cg.setLineWidth(0.8)
        cg.stroke(r)
        cg.setStrokeColor(UIColor(white: 0.85, alpha: 1).cgColor)
        cg.setLineWidth(0.6)
        cg.setLineDash(phase: 0, lengths: [3, 3])
        cg.move(to: CGPoint(x: r.midX, y: r.minY)); cg.addLine(to: CGPoint(x: r.midX, y: r.maxY))
        cg.move(to: CGPoint(x: r.minX, y: r.midY)); cg.addLine(to: CGPoint(x: r.maxX, y: r.midY))
        cg.strokePath()
        cg.restoreGState()
    }

    private func drawCharacter(_ kana: String, in r: CGRect, cg: CGContext, model: Bool) {
        let color = model ? UIColor(white: 0.13, alpha: 1) : UIColor(white: 0.79, alpha: 1)
        guard let data = strokes[kana] else {
            let font = UIFont.systemFont(ofSize: r.height * 0.75)
            let s = kana as NSString
            let size = s.size(withAttributes: [.font: font])
            s.draw(at: CGPoint(x: r.midX - size.width / 2, y: r.midY - size.height / 2), withAttributes: [.font: font, .foregroundColor: color])
            return
        }
        let scale = r.width / StrokeData.boxSize
        cg.saveGState()
        cg.setStrokeColor(color.cgColor)
        cg.setLineWidth(3.1 * scale)
        cg.setLineCap(.round)
        cg.setLineJoin(.round)
        for d in data.paths {
            let path = CGMutablePath()
            func pt(_ p: PathPoint) -> CGPoint { CGPoint(x: r.minX + p.x * scale, y: r.minY + p.y * scale) }
            for command in SVGPath.parse(d) {
                switch command {
                case let .move(to): path.move(to: pt(to))
                case let .line(to): path.addLine(to: pt(to))
                case let .quad(c, to): path.addQuadCurve(to: pt(to), control: pt(c))
                case let .curve(c1, c2, to): path.addCurve(to: pt(to), control1: pt(c1), control2: pt(c2))
                case .close: path.closeSubpath()
                }
            }
            cg.addPath(path)
            cg.strokePath()
        }
        cg.restoreGState()
        if model {
            // KanjiVG gives each number's baseline; UIKit draws from the top, so lift it by the font's ascender.
            let font = UIFont.systemFont(ofSize: 11 * scale)
            let attrs: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: UIColor(red: 0.82, green: 0.23, blue: 0.16, alpha: 1)]
            for (i, n) in data.numbers.enumerated() where n.count == 2 {
                ("\(i + 1)" as NSString).draw(at: CGPoint(x: r.minX + n[0] * scale, y: r.minY + n[1] * scale - font.ascender), withAttributes: attrs)
            }
        }
    }
}
#endif
