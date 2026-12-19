import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class ProgressStoreTests: XCTestCase {
    func testSaveLoadAndReset() throws {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
            .appendingPathComponent("progress.json")
        let store = ProgressStore(url: url)
        XCTAssertEqual(store.load(), StudyState(), "no file means a fresh start")

        let engine = SRSEngine(calendar: TestClock.calendar)
        var state = StudyState()
        engine.know("n5-01", in: &state, now: TestClock.start)
        engine.miss("g-n5-01", in: &state, now: TestClock.start)
        try store.save(state)
        XCTAssertEqual(store.load(), state)

        try store.reset()
        XCTAssertEqual(store.load(), StudyState())
    }

    func testCorruptFileStartsFresh() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".json")
        try Data("not json".utf8).write(to: url)
        XCTAssertEqual(ProgressStore(url: url).load(), StudyState())
    }

    func testUnreadableFileIsKeptAndBackupIsUsed() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let store = ProgressStore(url: dir.appendingPathComponent("progress.json"))
        let engine = SRSEngine(calendar: TestClock.calendar)
        var state = StudyState()
        engine.know("n5-01", in: &state, now: TestClock.start)
        try store.save(state)
        try store.save(state)   // the second save copies the good file to the daily backup
        XCTAssertTrue(FileManager.default.fileExists(atPath: store.backupURL.path))
        try Data("{ broken".utf8).write(to: store.url)
        XCTAssertEqual(store.load(), state, "the backup is used when the main file can't be read")
        let names = try FileManager.default.contentsOfDirectory(atPath: dir.path)
        XCTAssertTrue(names.contains { $0.hasPrefix("progress.unreadable-") }, "the unreadable file is kept aside")
    }

    func testOddOldRecordsStillLoad() throws {
        let json = #"{"reviews":{"2026-12-01":{"young":[3]}},"mock":{"n5":{"best":5}},"today":{"day":"2026-12-01"}}"#
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".json")
        try Data(json.utf8).write(to: url)
        let state = ProgressStore(url: url).load()
        XCTAssertEqual(state.reviews["2026-12-01"]?.young, [3, 0])
        XCTAssertEqual(state.reviews["2026-12-01"]?.mature, [0, 0])
        XCTAssertEqual(state.mock["n5"]?.best, 5)
        XCTAssertEqual(state.today?.new, 0)
    }
}
