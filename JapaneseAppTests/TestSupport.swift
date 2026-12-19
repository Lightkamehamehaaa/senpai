import Foundation
import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// A fixed calendar and start date so tests don't depend on the machine's time zone.
enum TestClock {
    static let calendar: Calendar = {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "Australia/Brisbane")!
        return c
    }()
    /// 17 December 2026, 9:00 in Brisbane.
    static let start = calendar.date(from: DateComponents(year: 2026, month: 12, day: 17, hour: 9))!
    static func days(_ n: Int, from date: Date = start) -> Date {
        calendar.date(byAdding: .day, value: n, to: date)!
    }
}

/// Seeded random numbers, so shuffles in tests repeat.
struct SeededRandom: RandomNumberGenerator {
    var state: UInt64
    init(seed: UInt64) { state = seed == 0 ? 0x9E3779B97F4A7C15 : seed }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
}

/// Loads the bundled content once for all tests.
enum Fixtures {
    static let content: Content = {
        do { return try Content.load() } catch { fatalError("Content failed to load: \(error)") }
    }()
}
