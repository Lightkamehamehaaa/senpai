import Foundation

/// Works out the time of day and the season that the moving backgrounds show.
/// Pure date logic, so it can be tested on any platform.
enum Ambience {
    static let motionKey = "movingBackgrounds"
    static let hemisphereKey = "seasonHemisphere"

    /// Whose seasons the backgrounds follow. Japan's by default, since the art is Japanese;
    /// learners in Australia or South America can switch to their own.
    enum Hemisphere: String, CaseIterable, Identifiable {
        case japan, south
        var id: String { rawValue }
        var label: String { self == .japan ? "Japan" : "Southern hemisphere" }
    }

    enum TimeOfDay: String, CaseIterable {
        case dawn, day, dusk, night
    }

    enum Season: String, CaseIterable {
        case spring, summer, autumn, winter
        /// 春 夏 秋 冬
        var kanji: String {
            switch self {
            case .spring: return "春"
            case .summer: return "夏"
            case .autumn: return "秋"
            case .winter: return "冬"
            }
        }
    }

    /// Dawn 5 to 8, day 8 to 17, dusk 17 to 20, night otherwise.
    static func timeOfDay(hour: Int) -> TimeOfDay {
        switch hour {
        case 5..<8: return .dawn
        case 8..<17: return .day
        case 17..<20: return .dusk
        default: return .night
        }
    }

    /// Spring is March to May in Japan, and September to November in the southern hemisphere.
    static func season(month: Int, hemisphere: Hemisphere) -> Season {
        let m = hemisphere == .japan ? month : (month + 5) % 12 + 1
        switch m {
        case 3...5: return .spring
        case 6...8: return .summer
        case 9...11: return .autumn
        default: return .winter
        }
    }

    static func now(_ date: Date = Date(), calendar: Calendar = .current,
                    hemisphere: Hemisphere) -> (timeOfDay: TimeOfDay, season: Season) {
        let c = calendar.dateComponents([.hour, .month], from: date)
        return (timeOfDay(hour: c.hour ?? 12), season(month: c.month ?? 1, hemisphere: hemisphere))
    }
}
