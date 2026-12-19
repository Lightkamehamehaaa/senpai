import SwiftUI

/// Study days as dots that fill up like a game board. One column per week, newest on the right.
struct StudyGridCard: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        let weeks = model.studyGrid
        let active = StudyGrid.activeDays(weeks)
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Study days").font(.headline)
                Spacer()
                Text("\(active) in 12 weeks").font(.footnote.bold()).foregroundStyle(.secondary)
            }
            HStack(spacing: 5) {
                ForEach(weeks.indices, id: \.self) { w in
                    VStack(spacing: 5) {
                        ForEach(weeks[w]) { dot in
                            StudyDotView(dot: dot)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("Study days: \(active) of the last 12 weeks")
            HStack(spacing: 6) {
                Text("Less").font(.caption2).foregroundStyle(.secondary)
                ForEach(0..<4) { level in
                    Circle().fill(StudyDotView.color(level)).frame(width: 9, height: 9)
                }
                Text("More").font(.caption2).foregroundStyle(.secondary)
            }
        }
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct StudyDotView: View {
    let dot: StudyDot

    static func color(_ level: Int) -> Color {
        switch level {
        case 0: Color.secondary.opacity(0.16)
        case 1: Color.green.opacity(0.4)
        case 2: Color.green.opacity(0.7)
        default: Color.green
        }
    }

    var body: some View {
        Circle()
            .fill(dot.isFuture ? Color.clear : Self.color(dot.level))
            .overlay {
                if dot.rest && dot.answers == 0 {
                    Circle().stroke(Color.blue.opacity(0.6), lineWidth: 1.5)
                } else if dot.isToday {
                    Circle().stroke(Color.orange, lineWidth: 1.5)
                }
            }
            .frame(width: 13, height: 13)
    }
}
