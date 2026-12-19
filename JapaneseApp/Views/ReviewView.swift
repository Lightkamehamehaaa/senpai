import SwiftUI

/// Everything answered wrongly, until it is answered right.
struct ReviewView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        let words = model.missedCardIDs
        let grammar = model.missedGrammar
        Group {
            if words.isEmpty && grammar.isEmpty {
                ContentUnavailableView {
                    Label("Nothing to review", systemImage: "checkmark.seal")
                } description: {
                    Text("Words, kana, kanji and grammar you miss in lessons and quizzes will wait here until you get them right.")
                }
            } else {
                List {
                    Section {
                        if !words.isEmpty {
                            Button("Review \(words.count) \(words.count == 1 ? "card" : "cards")") { model.reviewWords() }
                        }
                        if !grammar.isEmpty {
                            Button("Practise \(grammar.count) grammar \(grammar.count == 1 ? "point" : "points")") { model.reviewGrammar() }
                        }
                    } footer: {
                        Text("Hardest first. Each item stays here until you get it right.")
                    }
                    if !words.isEmpty {
                        Section("Words, kana and kanji") {
                            ForEach(words, id: \.self) { MissedRow(id: $0) }
                        }
                    }
                    if !grammar.isEmpty {
                        Section("Grammar") {
                            ForEach(grammar) { point in
                                NavigationLink(value: point) { MissedRow(id: point.id) }
                            }
                        }
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .artBackground(.review)
        .navigationTitle("Review")
    }
}
