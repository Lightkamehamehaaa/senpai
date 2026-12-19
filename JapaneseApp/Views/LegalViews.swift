import SwiftUI

/// Facts shown on the privacy and licence screens. Fill in `privacyPolicyURL` and `contactEmail` once the
/// policy is hosted (App Store Connect asks for the same address). Until then the full policy is shown in the app.
enum AppInfo {
    static let privacyPolicyURL: URL? = nil
    static let contactEmail: String? = nil
    static let policyDate = "19 December 2026"
}

/// The privacy policy, in full, so it is always reachable inside the app (App Review Guideline 5.1.1(i)).
struct PrivacyPolicyView: View {
    var body: some View {
        List {
            Section {
                Text("This app collects no personal data. It has no accounts, no ads, no analytics and no tracking. The only time it uses the internet is if you choose to download the free AI, described below.")
            }
            Section("What stays on your device") {
                Text("Your study progress (which cards you have seen, your answers and when each card is due), your scores and your settings are saved only on this device, in the app's own storage. They are not sent to the developer or to anyone else.")
                Text("If your device backs up apps to iCloud or a computer, this data is included in that backup under Apple's terms. The developer cannot see it.")
                Text("You can erase it at any time with Settings › Reset all progress, or by deleting the app.")
            }
            Section("Speech and sound") {
                Text("Spoken Japanese uses your device's built-in voice. The text is turned into speech on the device.")
                Text("Speaking practice and voice chat use the microphone only while the mic button is on, after you allow it. Your speech is turned into text by Apple's speech recognition on the device itself, never on a server. Recordings and text are not saved or sent anywhere.")
            }
            Section("AI features") {
                Text("On iPhones with Apple Intelligence, mistake explanations and chat with the deer use Apple's on-device model. Your answers and messages stay on the device.")
                Text("On other iPhones you can choose to download a free AI model in Settings. The file comes from Hugging Face (huggingface.co), which sees a normal web request from your device, such as its IP address, under its own privacy policy. After that the model runs on your device, even offline, and nothing you type or say is sent anywhere. Remove deletes the file.")
                Text("AI answers can be wrong. Senpai's lessons, not the AI, are the reference.")
            }
            Section("Weekly reminder") {
                Text("The weekly summary is worked out on this device from your own progress. If you turn on the weekly reminder, the app asks for permission and then schedules a notification on this device for Sunday evening. Its text holds no study data, and nothing is sent to the developer or to any notification service.")
            }
            Section("Practice sheets") {
                Text("Practice sheets are made on this device. Writing on a sheet with Apple Pencil or a finger stays on screen and is not saved or sent anywhere. A sheet you share goes only where you choose in the share sheet.")
            }
            Section("Children") {
                Text("The app collects nothing from anyone, including children.")
            }
            Section("Changes and contact") {
                Text("If this policy changes, the new version will be shown here and on the policy web page, with a new date. Last updated \(AppInfo.policyDate).")
                if let email = AppInfo.contactEmail {
                    Text("Questions: \(email)")
                }
                if let url = AppInfo.privacyPolicyURL {
                    Link("Open the policy on the web", destination: url)
                }
            }
        }
        .navigationTitle("Privacy")
    }
}

/// Third-party notices. KanjiVG is CC BY-SA 3.0, which asks for the author, the title, the licence's address
/// and a note of any changes (sections 3(b) and 4(c)) with every copy.
struct LicencesView: View {
    var body: some View {
        List {
            Section {
                Text("Kanji and kana stroke order data: KanjiVG, copyright © Ulrich Apel, used under the Creative Commons Attribution-Share Alike 3.0 licence.")
                Text("Changes: only the stroke paths and stroke number positions were kept and repacked into one data file. That adapted data is shared under the same licence.")
                Link("KanjiVG: kanjivg.tagaini.net", destination: URL(string: "https://kanjivg.tagaini.net")!)
                Link("Licence: CC BY-SA 3.0", destination: URL(string: "https://creativecommons.org/licenses/by-sa/3.0/")!)
                Text("KanjiVG is provided as is, without warranties of any kind. Its author does not endorse this app.")
                    .font(.footnote)
            } header: {
                Text("KanjiVG")
            }
            Section {
                Text("Kanji readings, stroke counts and word readings were checked against Jisho and the dictionaries it draws on, JMdict and KANJIDIC2 by the Electronic Dictionary Research and Development Group, used under the Creative Commons Attribution-ShareAlike 4.0 licence. Meanings and examples were written for this app, and no dictionary text is copied.")
                Link("EDRDG licence", destination: URL(string: "https://www.edrdg.org/edrdg/licence.html")!)
            } header: {
                Text("Dictionary checks")
            }
            Section {
                Text("The optional free AI is Qwen 3.5 (0.8B or 2B) by the Qwen team at Alibaba Cloud, used under the Apache License 2.0, in 4-bit builds from the MLX Community on Hugging Face. The model is not part of the app; it downloads only if you choose it.")
                Text("It runs with MLX Swift and MLX Swift LM (MIT licence), swift-transformers (Apache License 2.0) and the open-source packages they use. Every notice is listed under Licence texts below.")
                Text("Neither the Qwen team, Apple nor Hugging Face endorses this app.")
            } header: {
                Text("Free AI")
            }
            Section {
                Text("Card spacing uses the FSRS-4.5 formulas and default weights published by the open-spaced-repetition project (MIT licence). The scheduler code was written for this app.")
                Link("open-spaced-repetition on GitHub", destination: URL(string: "https://github.com/open-spaced-repetition")!)
            } header: {
                Text("FSRS")
            }
            Section {
                Text("All lesson text, example sentences, quizzes, reading passages, mock test questions, pictures, backgrounds, the deer character, the sound effects and the intro music were made for this app.")
                Text("JLPT levels (N5 to N2) are used only to describe difficulty. This app is not made, approved or endorsed by the Japan Foundation or Japan Educational Exchanges and Services, which run the Japanese-Language Proficiency Test, or by any textbook publisher.")
                Text("JLPT publishes no official word or grammar lists, so levels follow common study lists.")
            } header: {
                Text("This app")
            }
            Section("Licence texts") {
                ForEach(LicenceTextView.files, id: \.file) { item in
                    NavigationLink(item.title) { LicenceTextView(title: item.title, file: item.file) }
                }
            }
        }
        .navigationTitle("Credits and licences")
    }
}

/// Shows one licence file bundled with the app (Resources/Licences).
struct LicenceTextView: View {
    static let files: [(title: String, file: String)] = [
        ("MIT licence: MLX Swift LM", "mlx-swift-lm-MIT"),
        ("Apache License 2.0: Qwen, swift-transformers", "Apache-2.0-Qwen-swift-transformers"),
        ("CC BY-SA 3.0: KanjiVG", "KanjiVG-CC-BY-SA-3.0"),
        ("MIT licence: FSRS", "FSRS-MIT"),
        ("Open-source notices for the free AI", "Third-party-notices-free-AI")
    ]

    let title: String
    let file: String

    private var text: String {
        guard let url = Bundle.main.url(forResource: file, withExtension: "txt"),
              let body = try? String(contentsOf: url, encoding: .utf8) else {
            return "This licence text is missing from the app bundle."
        }
        return body
    }

    var body: some View {
        // Long notices are split into paragraphs so the list scrolls smoothly.
        let parts = text.components(separatedBy: "\n\n")
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 10) {
                ForEach(parts.indices, id: \.self) { i in
                    Text(parts[i])
                        .font(.system(.footnote, design: .monospaced))
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding()
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
