import Foundation

/// Bold card colours from the traditional Japanese palette. Each one keeps white text
/// at a contrast of at least 4.5 to 1. A card always gets the same colour, worked out from its id,
/// so the colour becomes part of how the word is remembered.
struct CardColor: Hashable, Sendable {
    let kanji: String
    let romaji: String
    let red: Double, green: Double, blue: Double

    static let palette: [CardColor] = [
        CardColor(hex: 0x2F5D8A, "藍", "ai"),
        CardColor(hex: 0xB54A2A, "朱", "shu"),
        CardColor(hex: 0x2A7D62, "若竹", "wakatake"),
        CardColor(hex: 0x6A4F8F, "江戸紫", "edo murasaki"),
        CardColor(hex: 0x1C7480, "浅葱", "asagi"),
        CardColor(hex: 0xAD4468, "紅梅", "kōbai"),
        CardColor(hex: 0x5F6B24, "鶯", "uguisu"),
        CardColor(hex: 0x7A4A2E, "栗", "kuri"),
    ]

    init(hex: Int, _ kanji: String, _ romaji: String) {
        self.kanji = kanji
        self.romaji = romaji
        red = Double((hex >> 16) & 0xFF) / 255
        green = Double((hex >> 8) & 0xFF) / 255
        blue = Double(hex & 0xFF) / 255
    }

    /// The same hash as the web demo, so a word has the same colour in both.
    static func of(_ id: String) -> CardColor {
        var h: UInt32 = 7
        for unit in SRSEngine.baseID(id).utf16 { h = h &* 31 &+ UInt32(unit) }
        return palette[Int(h % UInt32(palette.count))]
    }

    /// Contrast ratio against white, by the WCAG formula.
    var contrastWithWhite: Double {
        func lin(_ c: Double) -> Double { c <= 0.03928 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
        let l = 0.2126 * lin(red) + 0.7152 * lin(green) + 0.0722 * lin(blue)
        return 1.05 / (l + 0.05)
    }
}
