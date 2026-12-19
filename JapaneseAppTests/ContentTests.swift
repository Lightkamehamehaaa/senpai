import XCTest
#if canImport(JapaneseCore)
@testable import JapaneseCore
#else
@testable import JapaneseApp
#endif

final class ContentTests: XCTestCase {
    let content = Fixtures.content

    func testCounts() {
        XCTAssertEqual(content.vocab(for: .n5).count, 252)
        XCTAssertEqual(content.vocab(for: .n4).count, 188)
        XCTAssertEqual(content.vocab(for: .n3).count, 263)
        XCTAssertEqual(content.vocab(for: .n2).count, 248)
        XCTAssertEqual(content.grammar(for: .n5).count, 38)
        XCTAssertEqual(content.grammar(for: .n4).count, 47)
        XCTAssertEqual(content.grammar(for: .n3).count, 40)
        XCTAssertEqual(content.grammar(for: .n2).count, 52)
    }

    func testIDsAreUniqueAndLookupsWork() {
        XCTAssertEqual(Set(content.vocab.map(\.id)).count, content.vocab.count)
        XCTAssertEqual(Set(content.grammar.map(\.id)).count, content.grammar.count)
        XCTAssertEqual(content.vocabItem("n5-01")?.word, "水")
        XCTAssertEqual(content.grammarPoint("g-n5-01")?.level, .n5)
        XCTAssertTrue(Content.isGrammar("g-n4-03"))
        XCTAssertFalse(Content.isGrammar("n4-03"))
    }

    func testEveryWordHasExampleWithReadingAndTranslation() {
        for item in content.vocab {
            XCTAssertFalse(item.example.jp.isEmpty, item.id)
            XCTAssertFalse(item.example.kana.isEmpty, item.id)
            XCTAssertFalse(item.example.en.isEmpty, item.id)
            XCTAssertFalse(item.romaji.isEmpty, item.id)
        }
    }

    func testGrammarPointsAreComplete() {
        for point in content.grammar {
            XCTAssertFalse(point.formation.isEmpty, point.id)
            XCTAssertTrue((2...3).contains(point.examples.count), "\(point.id) examples")
            XCTAssertFalse(point.mistakes.isEmpty, point.id)
            XCTAssertEqual(Set(point.examples.map(\.jp)).count, point.examples.count, "\(point.id) duplicate example")
            XCTAssertEqual(Set(point.drills.map(\.type)), [.fill, .choose, .order], "\(point.id) drill kinds")
            for drill in point.drills {
                switch drill.type {
                case .fill:
                    XCTAssertEqual(drill.prompt?.components(separatedBy: "___").count, 2, "\(point.id) one blank")
                    XCTAssertEqual(drill.options?.count, 4)
                    XCTAssertEqual(Set(drill.options ?? []).count, 4, "\(point.id) distinct options")
                    XCTAssertTrue(drill.options?.contains(drill.answer ?? "") ?? false, "\(point.id) answer offered")
                case .choose:
                    XCTAssertEqual(Set(drill.options ?? []).count, 4, "\(point.id) distinct options")
                    XCTAssertTrue(drill.options?.contains(drill.answer ?? "") ?? false, "\(point.id) answer offered")
                case .order:
                    let tiles = drill.tiles ?? []
                    XCTAssertGreaterThanOrEqual(tiles.count, 3, point.id)
                    for alt in drill.alternatives ?? [] {
                        XCTAssertEqual(alt.sorted(), tiles.sorted(), "\(point.id) alternative uses the same tiles")
                    }
                }
            }
        }
    }

    func testPicturesNamedInContentExistAsFiles() throws {
        let names = Set(content.vocab.compactMap(\.image)
                        + content.grammar.map(\.image)
                        + content.grammar.flatMap { $0.examples.compactMap(\.image) }
                        + content.stories.flatMap { $0.paragraphs.map(\.art) })
        XCTAssertGreaterThan(names.count, 20)
        // Asset catalogs are compiled into the app, so check the source folder next to this file.
        let assets = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("JapaneseApp/Assets.xcassets/Art")
        guard FileManager.default.fileExists(atPath: assets.path) else {
            throw XCTSkip("Source folder not available on this device")
        }
        for name in names {
            let svg = assets.appendingPathComponent("\(name).imageset/\(name).svg")
            XCTAssertTrue(FileManager.default.fileExists(atPath: svg.path), "missing picture \(name)")
        }
    }

    func testStoriesLoadWithPicturesAndQuestions() {
        XCTAssertEqual(content.stories.count, 8)
        XCTAssertEqual(Set(content.stories.map(\.id)).count, content.stories.count)
        for story in content.stories {
            XCTAssertEqual(content.story(story.id)?.title, story.title)
            XCTAssertGreaterThanOrEqual(story.paragraphs.count, 3, story.id)
            XCTAssertFalse(story.questions.isEmpty, story.id)
            for p in story.paragraphs {
                XCTAssertFalse(p.sentences.isEmpty, story.id)
                XCTAssertFalse(p.english.isEmpty, story.id)
            }
            for q in story.questions {
                XCTAssertTrue(q.options.indices.contains(q.answer), "\(story.id): answer out of range")
                XCTAssertFalse(q.explanation.isEmpty, story.id)
            }
        }
    }

    func testDictionarySearchFindsEachKind() {
        let search = DictionarySearch(content: content)
        XCTAssertNil(search.search("  "))
        XCTAssertEqual(search.romajiToHiragana("kitte"), "きって")
        XCTAssertEqual(search.romajiToHiragana("konnichiwa"), "こんにちわ")
        XCTAssertEqual(search.romajiToHiragana("kon'ya"), "こんや")
        XCTAssertEqual(search.romajiToHiragana("onna"), "おんな")
        XCTAssertEqual(search.romajiToHiragana("xq"), "")
        XCTAssertEqual(search.search("eat")?.words.first?.word, "食べる")
        XCTAssertEqual(search.search("たべる")?.words.first?.word, "食べる")
        XCTAssertEqual(search.search("taberu")?.words.first?.word, "食べる")
        XCTAssertEqual(search.search("水")?.kanji.first?.kanji, "水")
        XCTAssertEqual(search.search("mizu")?.kanji.first?.kanji, "水")
        XCTAssertTrue(search.search("kara")?.grammar.contains { $0.pattern.contains("から") } ?? false)
        XCTAssertEqual(search.search("ka")?.kana.first?.kana, "か")
        XCTAssertEqual(search.search("qqqzzz")?.count, 0)
        XCTAssertEqual(DictionarySearch.englishRank("to eat", "eat"), 0)
        XCTAssertEqual(DictionarySearch.englishRank("weather", "eat"), 3)
        XCTAssertNil(DictionarySearch.englishRank("tea", "eat"))
    }

    func testUnitsAreSenpaisOwnThemes() {
        // Words: starter words first, then each theme in one unbroken run, with no textbook lesson or week labels.
        for level in [Level.n5, .n4, .n3, .n2] {
            let groups = Content.groupedByUnit(content.vocab(for: level), unit: \.unit, starter: "Starter words")
            XCTAssertEqual(Set(groups.map(\.name)).count, groups.count, "\(level.name) word units are not split")
            XCTAssertGreaterThan(groups.count, 10, "\(level.name) has themed units")
            XCTAssertFalse(groups.contains { $0.name.hasPrefix("Lesson ") || $0.name.hasPrefix("Week ") }, level.name)
        }
        // Grammar: each group in one unbroken run, named by what the points do.
        for level in Level.allCases {
            let units = content.grammar(for: level).compactMap(\.unit)
            var seen: [String] = []
            for u in units where seen.last != u {
                XCTAssertFalse(seen.contains(u), "\(level.name) grammar group \(u) is split")
                seen.append(u)
            }
            XCTAssertFalse(units.contains { $0.hasPrefix("Lesson ") || $0.hasPrefix("Week ") }, level.name)
        }
        XCTAssertEqual(content.grammar(for: .n5).first?.id, "g-n5-01")
        XCTAssertEqual(content.grammar(for: .n4).compactMap(\.unit).last, "Polite speech")
        // Ids stay with their items after the reorder, so saved progress still matches.
        XCTAssertEqual(content.vocabItem("n5-01")?.word, "水")
    }
}
