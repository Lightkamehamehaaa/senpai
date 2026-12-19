import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

/// The free downloadable AI, speaking practice and the study dot grid.
final class VoiceAndModelTests: XCTestCase {

    // MARK: Free AI download

    func testDownloadIsOfferedOnlyWithoutAppleIntelligence() {
        XCTAssertFalse(LocalModelPolicy.isOffered(tutor: .ready, libraryPresent: true, isSimulator: false))
        XCTAssertTrue(LocalModelPolicy.isOffered(tutor: .notEligible, libraryPresent: true, isSimulator: false))
        XCTAssertTrue(LocalModelPolicy.isOffered(tutor: .olderSystem, libraryPresent: true, isSimulator: false))
        XCTAssertFalse(LocalModelPolicy.isOffered(tutor: .notEligible, libraryPresent: false, isSimulator: false))
        XCTAssertFalse(LocalModelPolicy.isOffered(tutor: .notEligible, libraryPresent: true, isSimulator: true))
    }

    func testSizesFollowMemory() {
        let gib: UInt64 = 1_073_741_824
        XCTAssertEqual(LocalModelPolicy.choices(memory: 3 * gib), [])
        XCTAssertEqual(LocalModelPolicy.choices(memory: 4 * gib - 100_000_000), [.light])
        XCTAssertEqual(LocalModelPolicy.choices(memory: 6 * gib - 100_000_000), [.light, .full])
        XCTAssertEqual(LocalModelPolicy.choices(memory: 8 * gib), [.light, .full])
        XCTAssertEqual(LocalModelChoice.allCases.first, .light, "Light is listed first, as the default")
    }

    func testRoomCheck() {
        XCTAssertFalse(LocalModelPolicy.hasRoom(for: .light, free: 500_000_000))
        XCTAssertTrue(LocalModelPolicy.hasRoom(for: .light, free: 2_000_000_000))
        XCTAssertFalse(LocalModelPolicy.hasRoom(for: .full, free: 1_500_000_000))
        XCTAssertTrue(LocalModelPolicy.hasRoom(for: .full, free: nil), "unknown space doesn't block")
    }

    func testModelsComeFromMLXCommunityQwen35() {
        for choice in LocalModelChoice.allCases {
            XCTAssertTrue(choice.repo.hasPrefix("mlx-community/Qwen3.5-"))
            XCTAssertTrue(choice.repo.hasSuffix("-MLX-4bit"))
        }
        XCTAssertLessThan(LocalModelChoice.light.approxBytes, LocalModelChoice.full.approxBytes)
    }

    @MainActor
    func testStoreRemembersTheInstalledSizeAndRemoves() {
        let defaults = UserDefaults(suiteName: "VoiceAndModelTests")!
        defaults.removePersistentDomain(forName: "VoiceAndModelTests")
        XCTAssertNil(LocalModelStore(defaults: defaults).installed)
        defaults.set("full", forKey: LocalModelStore.installedKey)
        let store = LocalModelStore(defaults: defaults)
        XCTAssertEqual(store.installed, .full)
        store.remove()
        XCTAssertNil(store.installed)
        XCTAssertNil(defaults.string(forKey: LocalModelStore.installedKey))
        defaults.removePersistentDomain(forName: "VoiceAndModelTests")
    }

    func testTierOrder() {
        XCTAssertEqual(TutorTier.resolve(availability: .ready, installed: .light, libraryPresent: true), .apple)
        XCTAssertEqual(TutorTier.resolve(availability: .notEligible, installed: .light, libraryPresent: true), .downloaded(.light))
        XCTAssertEqual(TutorTier.resolve(availability: .notEligible, installed: .light, libraryPresent: false), .builtIn)
        XCTAssertEqual(TutorTier.resolve(availability: .turnedOff, installed: nil, libraryPresent: true), .builtIn)
        XCTAssertTrue(TutorTier.downloaded(.full).usesAI)
        XCTAssertFalse(TutorTier.builtIn.usesAI)
    }

    func testThinkingIsStripped() {
        XCTAssertEqual(LocalModelText.clean("<think>hmm</think>\nJP: こんにちは"), "JP: こんにちは")
        XCTAssertEqual(LocalModelText.clean("  hello  "), "hello")
        XCTAssertEqual(LocalModelText.clean("<think>never closed"), "")
    }

    // MARK: Speaking

    func testRomajiFromKana() {
        let sushi = SpeechMatch.normalize(SpeechMatch.romaji(fromKana: "すし"))
        XCTAssertFalse(sushi.isEmpty)
        XCTAssertEqual(sushi, SpeechMatch.normalize(SpeechMatch.romaji(fromKana: "スシ")))
        XCTAssertEqual(SpeechMatch.normalize(SpeechMatch.romaji(fromKana: "コーヒー")), SpeechMatch.normalize(SpeechMatch.romaji(fromKana: "こうひい")))
    }

    func testNormalizeFoldsLongVowels() {
        XCTAssertEqual(SpeechMatch.normalize("Tōkyō"), "tokyo")
        XCTAssertEqual(SpeechMatch.normalize("toukyou"), "tokyo")
        XCTAssertEqual(SpeechMatch.normalize("wo"), "o")
    }

    func testSimilarity() {
        XCTAssertEqual(SpeechMatch.similarity("abc", "abc"), 1)
        XCTAssertEqual(SpeechMatch.similarity("", "abc"), 0)
        XCTAssertEqual(SpeechMatch.similarity("kitten", "sitting"), 1 - 3.0 / 7.0, accuracy: 0.001)
    }

    func testScoreAndVerdict() {
        XCTAssertEqual(SpeechMatch.score(targetText: "水をください。", targetKana: "みずをください。", heard: "水をください"), 1)
        XCTAssertEqual(SpeechMatch.verdict(SpeechMatch.score(targetText: "みずをください", targetKana: "みずをください", heard: "みずをください")), .great)
        XCTAssertEqual(SpeechMatch.verdict(SpeechMatch.score(targetText: "みずをください", targetKana: "みずをください", heard: "やまにいきます")), .again)
        XCTAssertEqual(SpeechMatch.verdict(0.7), .close)
        XCTAssertEqual(SpeechMatch.score(targetText: "みず", targetKana: "みず", heard: ""), 0)
    }

    func testBestMatchPicksTheClosestReply() {
        let options = [(text: "はじめまして。", kana: "はじめまして。"), (text: "おやすみ。", kana: "おやすみ。"), (text: "ありがとう。", kana: "ありがとう。")]
        XCTAssertEqual(SpeechMatch.bestMatch(heard: "はじめまして", options: options)?.index, 0)
        XCTAssertEqual(SpeechMatch.bestMatch(heard: "ありがと", options: options)?.index, 2)
        XCTAssertNil(SpeechMatch.bestMatch(heard: "すしがすきです", options: options))
    }

    func testSpeakingDeckHasShortUniqueSentencesAtTheLevel() {
        let deck = SpeakingDeck.sentences(from: Fixtures.content.vocab, level: .n5)
        XCTAssertFalse(deck.isEmpty)
        XCTAssertLessThanOrEqual(deck.count, 10)
        XCTAssertEqual(Set(deck.map(\.jp)).count, deck.count)
        XCTAssertTrue(deck.allSatisfy { $0.jp.count <= 16 && !$0.kana.isEmpty })
    }

    // MARK: Study dot grid

    func testGridIsTwelveWeeksOfSevenDays() {
        let cal = TestClock.calendar
        let key: (Date) -> String = { d in
            let c = cal.dateComponents([.year, .month, .day], from: d)
            return String(format: "%04d-%02d-%02d", c.year!, c.month!, c.day!)
        }
        let today = key(TestClock.start)
        let yesterday = key(TestClock.days(-1))
        let grid = StudyGrid.weeks(log: [today: 12, yesterday: 3, "2020-01-01": 5], rest: [key(TestClock.days(-2))],
                                   now: TestClock.start, calendar: cal, key: key)
        XCTAssertEqual(grid.count, 12)
        XCTAssertTrue(grid.allSatisfy { $0.count == 7 })
        let dots = grid.flatMap { $0 }
        XCTAssertEqual(dots.filter(\.isToday).count, 1)
        XCTAssertEqual(dots.first { $0.isToday }?.level, 2)
        XCTAssertEqual(dots.first { $0.id == yesterday }?.level, 1)
        XCTAssertTrue(dots.first { $0.id == key(TestClock.days(-2)) }?.rest ?? false)
        XCTAssertEqual(StudyGrid.activeDays(grid), 2, "old days off the grid don't count")
        XCTAssertTrue(dots.filter(\.isFuture).allSatisfy { $0.date > TestClock.start })
        XCTAssertEqual(Set(dots.map(\.id)).count, 84)
    }
}
