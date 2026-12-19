import SwiftUI
import AVFoundation
#if canImport(Speech)
import Speech
#endif

// MARK: - Listening (Apple's speech recogniser, on the device only)

/// Listens for Japanese through the microphone and writes down what it hears.
/// It only uses on-device recognition, so recordings never leave the phone. Phones that can't
/// recognise Japanese on the device get the "say it, then check yourself" version instead.
@MainActor
@Observable
final class SpeechListener {
    enum State: Equatable { case idle, listening, denied, unavailable }

    private(set) var state: State = .idle
    private(set) var transcript = ""
    /// Called once with the final text when listening ends.
    var onFinish: ((String) -> Void)?

    #if canImport(Speech)
    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "ja-JP"))
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    #endif
    private let engine = AVAudioEngine()
    private var stopTimer: Task<Void, Never>?
    private var stopping = false

    /// True when this phone can recognise Japanese without sending audio anywhere.
    var canListen: Bool {
        #if canImport(Speech) && os(iOS)
        return recognizer?.supportsOnDeviceRecognition == true
        #else
        return false
        #endif
    }

    func toggle() {
        if state == .listening { stop() } else { Task { await start() } }
    }

    func start() async {
        #if canImport(Speech) && os(iOS)
        guard state != .listening else { return }
        guard canListen, let recognizer else { state = .unavailable; return }
        let speechAllowed = await withCheckedContinuation { (done: CheckedContinuation<Bool, Never>) in
            SFSpeechRecognizer.requestAuthorization { done.resume(returning: $0 == .authorized) }
        }
        let micAllowed = await AVAudioApplication.requestRecordPermission()
        guard speechAllowed, micAllowed else { state = .denied; return }
        transcript = ""
        stopping = false
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .measurement, options: [.duckOthers, .defaultToSpeaker])
            try session.setActive(true, options: .notifyOthersOnDeactivation)
            let request = SFSpeechAudioBufferRecognitionRequest()
            request.requiresOnDeviceRecognition = true
            request.shouldReportPartialResults = true
            self.request = request
            Self.installTap(on: engine.inputNode, feeding: request)
            engine.prepare()
            try engine.start()
            state = .listening
            task = Self.recognise(with: recognizer, request: request) { [weak self] text, isFinal in
                Task { @MainActor in
                    guard let self, self.state == .listening else { return }
                    if let text { self.transcript = text }
                    if isFinal { self.finish() }
                }
            }
            stopTimer = Task { [weak self] in
                try? await Task.sleep(for: .seconds(8))
                guard !Task.isCancelled else { return }
                self?.stop()
            }
        } catch {
            cleanUp()
            state = .unavailable
        }
        #else
        state = .unavailable
        #endif
    }

    /// Stops listening and waits a moment for the last words to come through.
    func stop() {
        guard state == .listening, !stopping else { return }
        stopping = true
        #if canImport(Speech)
        request?.endAudio()
        #endif
        if engine.isRunning { engine.stop() }
        engine.inputNode.removeTap(onBus: 0)
        Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(1200))
            self?.finish()
        }
    }

    /// Stops without reporting, for when the screen closes.
    func cancel() {
        onFinish = nil
        if state == .listening { cleanUp(); state = .idle }
    }

    private func finish() {
        guard state == .listening else { return }
        cleanUp()
        state = .idle
        onFinish?(transcript)
    }

    private func cleanUp() {
        stopTimer?.cancel()
        stopTimer = nil
        #if canImport(Speech)
        task?.cancel()
        task = nil
        request = nil
        #endif
        if engine.isRunning { engine.stop() }
        engine.inputNode.removeTap(onBus: 0)
        SoundEffects.shared.prepareSession()
    }

    #if canImport(Speech) && os(iOS)
    /// Set up outside the main actor: the audio thread calls these closures.
    nonisolated private static func installTap(on input: AVAudioInputNode, feeding request: SFSpeechAudioBufferRecognitionRequest) {
        input.removeTap(onBus: 0)
        let format = input.outputFormat(forBus: 0)
        input.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
            request.append(buffer)
        }
    }

    nonisolated private static func recognise(with recognizer: SFSpeechRecognizer,
                                              request: SFSpeechAudioBufferRecognitionRequest,
                                              update: @escaping @Sendable (String?, Bool) -> Void) -> SFSpeechRecognitionTask {
        recognizer.recognitionTask(with: request) { result, error in
            update(result?.bestTranscription.formattedString, (result?.isFinal ?? false) || error != nil)
        }
    }
    #endif
}

// MARK: - The big mic

/// One large, softly glowing mic button. It pulses while listening.
struct GlowMicButton: View {
    let listening: Bool
    var size: CGFloat = 112
    let action: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pulse = false

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(listening ? 0.28 : 0.14))
                    .frame(width: size * 1.45, height: size * 1.45)
                    .scaleEffect(listening && pulse && !reduceMotion ? 1.12 : 1)
                    .blur(radius: 10)
                Circle()
                    .fill(LinearGradient(colors: [Color.accentColor, Color.accentColor.opacity(0.75)],
                                         startPoint: .top, endPoint: .bottom))
                    .frame(width: size, height: size)
                    .shadow(color: Color.accentColor.opacity(0.45), radius: listening ? 22 : 12)
                Image(systemName: listening ? "stop.fill" : "mic.fill")
                    .font(.system(size: size * 0.36, weight: .bold))
                    .foregroundStyle(.white)
            }
        }
        .buttonStyle(.springy)
        .accessibilityLabel(listening ? "Stop listening" : "Start speaking")
        .onChange(of: listening) { _, on in
            if on && !reduceMotion {
                withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { pulse = true }
            } else {
                pulse = false
            }
        }
    }
}

// MARK: - Speaking practice

struct SpeakingCallout: View {
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "mic.circle.fill")
                .font(.system(size: 44))
                .foregroundStyle(Color.accentColor)
                .frame(width: 56, height: 56)
            VStack(alignment: .leading, spacing: 3) {
                Text("Speaking practice").font(.headline)
                Text("Say short sentences out loud").font(.footnote).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        .contentShape(Rectangle())
    }
}

struct SpeakingPracticeView: View {
    @Environment(AppModel.self) private var model
    let level: Level

    @State private var deck: [Example] = []
    @State private var index = 0
    @State private var listener = SpeechListener()
    @State private var heard: String?
    @State private var verdict: SpeechMatch.Verdict?
    @State private var great = 0
    @State private var showEnglish = false

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if deck.isEmpty {
                    Text("No sentences at this level yet.").foregroundStyle(.secondary)
                } else if index < deck.count {
                    card(deck[index])
                } else {
                    finished
                }
            }
            .padding()
        }
        .artBackground(.lesson)
        .navigationTitle("Speaking · \(level.name)")
        .onAppear {
            if deck.isEmpty { deck = SpeakingDeck.sentences(from: model.content.vocab, level: level) }
        }
        .onDisappear { listener.cancel() }
    }

    @ViewBuilder
    private func card(_ example: Example) -> some View {
        Text("\(index + 1) of \(deck.count)").font(.caption.bold()).foregroundStyle(.secondary)
        VStack(spacing: 10) {
            RubyText(text: example.jp, size: 24, weight: .semibold)
            if showEnglish || verdict != nil {
                Text(example.en).font(.subheadline).foregroundStyle(.secondary)
            }
            HStack {
                Button { Feedback.shared.speak(example.jp, force: true) } label: {
                    Label("Listen", systemImage: "speaker.wave.2.fill")
                }
                .buttonStyle(.bordered)
                if verdict == nil {
                    Toggle("English", isOn: $showEnglish).fixedSize()
                }
            }
            .font(.subheadline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.card, in: RoundedRectangle(cornerRadius: 20))

        if listener.canListen {
            GlowMicButton(listening: listener.state == .listening) {
                listener.onFinish = { text in check(text, against: example) }
                listener.toggle()
            }
            .disabled(verdict != nil)
            .opacity(verdict != nil ? 0.4 : 1)
            Text(listener.state == .listening ? (listener.transcript.isEmpty ? "Listening…" : listener.transcript)
                 : "Tap the mic and say the sentence")
                .font(.callout)
                .foregroundStyle(.secondary)
            if listener.state == .denied {
                Text("Senpai needs the microphone and speech recognition to check your speaking. You can allow them in the Settings app.")
                    .font(.footnote).foregroundStyle(.orange).multilineTextAlignment(.center)
            }
        } else if verdict == nil {
            Text("Say the sentence out loud, then tap Listen to compare.")
                .font(.callout).foregroundStyle(.secondary).multilineTextAlignment(.center)
            HStack {
                Button("Sounded right") { selfCheck(.great) }.buttonStyle(.borderedProminent)
                Button("Try again") { Feedback.shared.speak(example.jp, force: true) }.buttonStyle(.bordered)
            }
        }

        if let verdict {
            VStack(spacing: 8) {
                Text(verdict.title).font(.title3.bold()).foregroundStyle(color(verdict))
                if let heard, !heard.isEmpty {
                    Text("Senpai heard: \(heard)").font(.callout)
                }
                HStack {
                    if verdict != .great {
                        Button("Try again") { self.verdict = nil; self.heard = nil }.buttonStyle(.bordered)
                    }
                    Button(index + 1 < deck.count ? "Next" : "Finish") { next() }.primaryGlassButton()
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private var finished: some View {
        VStack(spacing: 14) {
            Image(great == deck.count ? "deer-cheer" : "deer-happy")
                .resizable().scaledToFit().frame(width: 130, height: 130)
            Text("\(great) of \(deck.count) sounded great").font(.headline)
            Button("Practise again") {
                deck = SpeakingDeck.sentences(from: model.content.vocab, level: level)
                index = 0; great = 0; verdict = nil; heard = nil
            }
            .buttonStyle(.bordered)
        }
    }

    private func check(_ text: String, against example: Example) {
        heard = text
        let score = SpeechMatch.score(targetText: example.jp, targetKana: example.kana, heard: text)
        let result = text.isEmpty ? .again : SpeechMatch.verdict(score)
        verdict = result
        if result == .great { great += 1 }
        Feedback.shared.play(result == .again ? .wrong : .correct)
    }

    private func selfCheck(_ result: SpeechMatch.Verdict) {
        verdict = result
        heard = nil
        if result == .great { great += 1 }
        Feedback.shared.play(.correct)
    }

    private func next() {
        verdict = nil
        heard = nil
        showEnglish = false
        index += 1
    }

    private func color(_ v: SpeechMatch.Verdict) -> Color {
        switch v {
        case .great: .green
        case .close: .orange
        case .again: .red
        }
    }
}
