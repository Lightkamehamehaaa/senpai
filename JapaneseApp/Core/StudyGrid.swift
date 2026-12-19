import Foundation

/// One day on the study dot grid.
struct StudyDot: Identifiable, Equatable, Sendable {
    let id: String
    let date: Date
    let answers: Int
    let rest: Bool
    let isToday: Bool
    let isFuture: Bool

    /// 0 nothing, 1 a little, 2 a good session, 3 a big day.
    var level: Int {
        switch answers {
        case 0: 0
        case 1..<10: 1
        case 10..<30: 2
        default: 3
        }
    }
}

/// Study days as a board of dots, one column per week, filling up as you study.
enum StudyGrid {
    static func weeks(log: [String: Int], rest: Set<String>, now: Date, calendar: Calendar,
                      key: (Date) -> String, count: Int = 12) -> [[StudyDot]] {
        let today = calendar.startOfDay(for: now)
        let weekStart = calendar.dateInterval(of: .weekOfYear, for: today)?.start ?? today
        guard let first = calendar.date(byAdding: .weekOfYear, value: -(count - 1), to: weekStart) else { return [] }
        return (0..<count).map { week in
            (0..<7).compactMap { offset -> StudyDot? in
                guard let day = calendar.date(byAdding: .day, value: week * 7 + offset, to: first) else { return nil }
                let k = key(day)
                return StudyDot(id: k, date: day, answers: log[k] ?? 0, rest: rest.contains(k),
                                isToday: calendar.isDate(day, inSameDayAs: today), isFuture: day > today)
            }
        }
    }

    /// Days with answers on the grid.
    static func activeDays(_ weeks: [[StudyDot]]) -> Int {
        weeks.joined().filter { $0.answers > 0 }.count
    }
}
