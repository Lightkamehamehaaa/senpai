import Foundation

/// How headings and section switchers are labelled. Buttons are always in English; this setting
/// decides whether Japanese headings show beside the English or are replaced by English alone.
enum LabelLanguage: String, CaseIterable, Identifiable, Sendable {
    case both, english

    static let storageKey = "labelLanguage"

    var id: String { rawValue }
    var label: String { self == .both ? "日本語 + English" : "English" }

    /// A heading in the chosen language: "文法 Grammar" style for both, the English alone otherwise.
    func title(_ japanese: String, _ english: String) -> String {
        self == .english ? english : "\(japanese) \(english)"
    }

    static var current: LabelLanguage {
        LabelLanguage(rawValue: UserDefaults.standard.string(forKey: storageKey) ?? "") ?? .both
    }
}
