import SwiftUI

/// Today's work, a 17-week calendar of study days, how much is remembered, card counts
/// and the reviews coming up this week.
struct StatsView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        let s = model.statsSummary
        List {
            Section("Today") {
                HStack {
                    stat("\(s.reviewedToday)", "reviewed")
                    stat("\(s.learnedToday)", "in learning")
                    stat("\(s.newToday)", "new")
                }
            }
            Section {
                heatmap(s.heatmap)
                Text("\(s.daysStudied30) of the last 30 days studied · \(model.streak)-day streak")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text("Study days")
            }
            Section {
                HStack {
                    stat(StudyStatsSummary.percent(s.retention.all), "all reviews")
                    stat(StudyStatsSummary.percent(s.retention.young), "young cards")
                    stat(StudyStatsSummary.percent(s.retention.mature), "mature cards")
                }
            } header: {
                Text("Remembered, last 30 days")
            } footer: {
                Text("Young cards come back within three weeks; mature cards are spaced three weeks or more. About 90% means the spacing suits you.")
            }
            Section {
                countRow("New", s.counts.new)
                countRow("Learning", s.counts.learning)
                countRow("Young", s.counts.young)
                countRow("Mature", s.counts.mature)
                countRow("Paused", s.counts.paused)
                if s.counts.tricky > 0 {
                    Text("\(s.counts.tricky) tricky cards: forgotten six times or more. A new example sentence or a memory trick often helps.")
                        .font(.footnote)
                }
            } header: {
                Text("Cards")
            }
            Section {
                forecast(s.forecast)
            } header: {
                Text("Due this week")
            } footer: {
                Text("Spacing by FSRS, the open-source scheduler from the open-spaced-repetition project, aiming for 90% remembered.")
            }
        }
        .artListBackground(.review)
        .navigationTitle("Stats")
    }

    private func stat(_ value: String, _ label: String) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.title2.bold()).monospacedDigit()
            Text(label).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private func countRow(_ label: String, _ n: Int) -> some View {
        HStack {
            Text(label)
            Spacer()
            Text("\(n)").monospacedDigit().foregroundStyle(.secondary)
        }
    }

    private func heatmap(_ days: [(day: String, count: Int)]) -> some View {
        let weeks = stride(from: 0, to: days.count, by: 7).map { Array(days[$0..<min($0 + 7, days.count)]) }
        return HStack(alignment: .top, spacing: 3) {
            ForEach(Array(weeks.enumerated()), id: \.offset) { _, week in
                VStack(spacing: 3) {
                    ForEach(Array(week.enumerated()), id: \.offset) { _, d in
                        RoundedRectangle(cornerRadius: 2)
                            .fill(d.count == 0 ? Color.secondary.opacity(0.12) : Color.green.opacity(0.25 + 0.18 * Double(min(4, 1 + d.count / 10))))
                            .aspectRatio(1, contentMode: .fit)
                            .accessibilityLabel("\(d.day): \(d.count) answers")
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }

    private func forecast(_ counts: [Int]) -> some View {
        let top = max(counts.max() ?? 1, 1)
        let labels = ["Now", "+1", "+2", "+3", "+4", "+5", "+6"]
        return HStack(alignment: .bottom, spacing: 8) {
            ForEach(Array(counts.enumerated()), id: \.offset) { i, n in
                VStack(spacing: 4) {
                    Text("\(n)").font(.caption2).monospacedDigit()
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.accentColor.opacity(i == 0 ? 0.9 : 0.55))
                        .frame(height: max(4, 70 * CGFloat(n) / CGFloat(top)))
                    Text(labels[min(i, labels.count - 1)]).font(.caption2).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .frame(height: 110, alignment: .bottom)
    }
}
