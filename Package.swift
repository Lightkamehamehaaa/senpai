// swift-tools-version: 6.0
// Lets you run the core logic tests from Terminal with `swift test`.
// The app itself is built from JapaneseApp.xcodeproj.
import PackageDescription

let package = Package(
    name: "JapaneseCore",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [
        .library(name: "JapaneseCore", targets: ["JapaneseCore"])
    ],
    targets: [
        .target(
            name: "JapaneseCore",
            path: "JapaneseApp",
            exclude: ["App", "Views", "Assets.xcassets", "Resources/intro-music.m4a", "Resources/Licences", "Localizable.xcstrings"],
            sources: ["Core"],
            resources: [
                .copy("Resources/vocab.json"),
                .copy("Resources/grammar.json"),
                .copy("Resources/levels.json"),
                .copy("Resources/kana.json"),
                .copy("Resources/ruby.json"),
                .copy("Resources/kanji.json"),
                .copy("Resources/reading.json"),
                .copy("Resources/mock.json"),
                .copy("Resources/stories.json"),
                .copy("Resources/chats.json"),
                // KanjiVG stroke data (CC BY-SA 3.0) stays in its own file.
                .copy("Resources/strokes.json")
            ]
        ),
        .testTarget(
            name: "JapaneseCoreTests",
            dependencies: ["JapaneseCore"],
            path: "JapaneseAppTests"
        )
    ],
    swiftLanguageModes: [.v5]
)
