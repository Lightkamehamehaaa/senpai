import SwiftUI
import PencilKit

/// Kana practice sheets: pick a script, rows and tracing boxes, then print, save a PDF with the share
/// sheet, or write on the page with Apple Pencil or a finger.
struct KanaSheetView: View {
    @Environment(AppModel.self) private var model
    @AppStorage(LabelLanguage.storageKey) private var labels = LabelLanguage.both.rawValue
    @State private var script: KanaScript
    @State private var groups: Set<String> = []
    @State private var trace = 2
    @State private var writing = false
    @State private var page = 0
    @State private var drawings: [Int: PKDrawing] = [:]
    @State private var pdfURL: URL?
    /// Page previews, made once per choice of script, rows and tracing boxes rather than on every redraw.
    @State private var previews: [UIImage] = []

    init(script: KanaScript) { _script = State(initialValue: script) }

    private var sheet: KanaSheetPDF {
        let items = model.content.kana(script).filter { groups.isEmpty || groups.contains($0.group) }
        return KanaSheetPDF(title: "\(script.title) practice", items: items, strokes: model.content.strokes, traceCopies: trace)
    }

    var body: some View {
        let s = sheet
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Picker("Script", selection: $script) {
                    ForEach(KanaScript.allCases) { Text(LabelLanguage(rawValue: labels) == .english ? $0.title : "\($0.japaneseName) \($0.title)").tag($0) }
                }
                .pickerStyle(.segmented)
                Text("Rows").font(.headline)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        chip("All", on: groups.isEmpty) { groups = [] }
                        ForEach(model.content.kanaGroups.filter { !model.content.kana(script, group: $0.id).isEmpty }) { g in
                            chip(g.name, on: groups.contains(g.id)) {
                                if groups.contains(g.id) { groups.remove(g.id) } else { groups.insert(g.id) }
                            }
                        }
                    }
                }
                Picker("Tracing boxes", selection: $trace) {
                    Text("None").tag(0)
                    Text("2 grey").tag(2)
                    Text("4 grey").tag(4)
                }
                .pickerStyle(.segmented)
                HStack {
                    if let pdfURL {
                        ShareLink(item: pdfURL, preview: SharePreview("\(script.title) practice sheets")) {
                            Label("Print or save PDF", systemImage: "square.and.arrow.up")
                                .frame(maxWidth: .infinity)
                        }
                        .primaryGlassButton()
                    }
                    Button { writing.toggle() } label: {
                        Label(writing ? "Stop writing" : "Write on it", systemImage: "pencil.tip")
                            .frame(maxWidth: .infinity)
                    }
                    .secondaryGlassButton()
                }
                .controlSize(.large)
                Text("\(s.items.count) kana on \(s.pageCount) A4 \(s.pageCount == 1 ? "page" : "pages"). Share opens Print and Save to Files.\(writing ? " Write with Apple Pencil or a finger. Your writing stays on screen; the shared PDF is blank for printing." : "")")
                    .font(.footnote).foregroundStyle(.secondary)
                if s.pageCount > 1 {
                    Stepper("Page \(min(page, s.pageCount - 1) + 1) of \(s.pageCount)", value: $page, in: 0...(s.pageCount - 1))
                }
                if let image = previews[safe: page] {
                    PageWithInk(image: image,
                                drawing: Binding(get: { drawings[page] ?? PKDrawing() }, set: { drawings[page] = $0 }),
                                writing: writing)
                        .aspectRatio(KanaSheetPDF.page.width / KanaSheetPDF.page.height, contentMode: .fit)
                        .shadow(radius: 4)
                } else {
                    ProgressView().frame(maxWidth: .infinity, minHeight: 200)
                }
                if writing {
                    Button("Clear this page's ink", role: .destructive) { drawings[page] = PKDrawing() }
                }
            }
            .padding()
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .scrollDisabled(writing)
        .artBackground(.kana)
        .navigationTitle(LabelLanguage(rawValue: labels)?.title("練習シート", "Practice sheets") ?? "Practice sheets")
        .task(id: "\(script.rawValue)-\(groups.sorted())-\(trace)") { makePDF() }
        .onChange(of: script) { groups = []; page = 0; drawings = [:] }
    }

    private func chip(_ title: String, on: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(.subheadline.weight(.semibold))
                .padding(.horizontal, 12).padding(.vertical, 6)
                .background(on ? Color.accentColor : Color.secondary.opacity(0.15), in: Capsule())
                .foregroundStyle(on ? Color.white : Color.primary)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(on ? .isSelected : [])
    }

    /// Writes the PDF to a temporary file for the share sheet and makes the page previews.
    private func makePDF() {
        let s = sheet
        previews = (0..<s.pageCount).map { s.image(page: $0, width: 1000) }
        page = min(page, s.pageCount - 1)
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("\(script.title) practice sheets.pdf")
        do {
            try s.data().write(to: url, options: .atomic)
            pdfURL = url
        } catch {
            pdfURL = nil
        }
    }
}

/// A sheet page with a PencilKit layer on top for writing.
private struct PageWithInk: View {
    let image: UIImage
    @Binding var drawing: PKDrawing
    let writing: Bool

    var body: some View {
        ZStack {
            Image(uiImage: image).resizable().scaledToFit()
                .accessibilityLabel("Practice sheet page")
            InkCanvas(drawing: $drawing, writing: writing)
        }
        .background(Color.white)
    }
}

private struct InkCanvas: UIViewRepresentable {
    @Binding var drawing: PKDrawing
    let writing: Bool

    func makeUIView(context: Context) -> PKCanvasView {
        let v = PKCanvasView()
        v.drawing = drawing
        v.drawingPolicy = .anyInput
        v.tool = PKInkingTool(.pen, color: UIColor(red: 0.11, green: 0.16, blue: 0.37, alpha: 1), width: 4)
        v.backgroundColor = .clear
        v.isOpaque = false
        v.delegate = context.coordinator
        v.isUserInteractionEnabled = writing
        return v
    }

    func updateUIView(_ v: PKCanvasView, context: Context) {
        // PKDrawing is compared by its strokes and bounds, which is enough to spot a cleared or switched page.
        if v.drawing.strokes.count != drawing.strokes.count || v.drawing.bounds != drawing.bounds { v.drawing = drawing }
        v.isUserInteractionEnabled = writing
    }

    func makeCoordinator() -> Coordinator { Coordinator(drawing: $drawing) }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        var drawing: Binding<PKDrawing>
        init(drawing: Binding<PKDrawing>) { self.drawing = drawing }
        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) { drawing.wrappedValue = canvasView.drawing }
    }
}
