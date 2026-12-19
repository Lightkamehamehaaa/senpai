import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// The moving backgrounds: time of day and season.
final class AmbienceTests: XCTestCase {
    func testTimeOfDayBoundaries() {
        XCTAssertEqual(Ambience.timeOfDay(hour: 4), .night)
        XCTAssertEqual(Ambience.timeOfDay(hour: 5), .dawn)
        XCTAssertEqual(Ambience.timeOfDay(hour: 8), .day)
        XCTAssertEqual(Ambience.timeOfDay(hour: 16), .day)
        XCTAssertEqual(Ambience.timeOfDay(hour: 17), .dusk)
        XCTAssertEqual(Ambience.timeOfDay(hour: 20), .night)
        XCTAssertEqual(Ambience.timeOfDay(hour: 0), .night)
    }

    func testJapanSeasons() {
        XCTAssertEqual(Ambience.season(month: 4, hemisphere: .japan), .spring)
        XCTAssertEqual(Ambience.season(month: 7, hemisphere: .japan), .summer)
        XCTAssertEqual(Ambience.season(month: 10, hemisphere: .japan), .autumn)
        XCTAssertEqual(Ambience.season(month: 12, hemisphere: .japan), .winter)
        XCTAssertEqual(Ambience.season(month: 2, hemisphere: .japan), .winter)
    }

    func testSouthernSeasonsAreFlipped() {
        XCTAssertEqual(Ambience.season(month: 12, hemisphere: .south), .summer)
        XCTAssertEqual(Ambience.season(month: 4, hemisphere: .south), .autumn)
        XCTAssertEqual(Ambience.season(month: 7, hemisphere: .south), .winter)
        XCTAssertEqual(Ambience.season(month: 10, hemisphere: .south), .spring)
        for m in 1...12 {
            XCTAssertNotEqual(Ambience.season(month: m, hemisphere: .japan), Ambience.season(month: m, hemisphere: .south))
        }
    }

    func testNowUsesTheCalendar() {
        var c = Calendar(identifier: .gregorian)
        c.timeZone = TimeZone(identifier: "Asia/Tokyo")!
        // 2026-04-01 06:30 in Tokyo is 2026-03-31 21:30 UTC.
        let d = Date(timeIntervalSince1970: 1_774_992_600)
        let n = Ambience.now(d, calendar: c, hemisphere: .japan)
        XCTAssertEqual(n.timeOfDay, .dawn)
        XCTAssertEqual(n.season, .spring)
    }
}
