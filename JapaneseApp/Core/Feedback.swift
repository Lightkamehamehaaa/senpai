import Foundation
#if canImport(AVFoundation)
import AVFoundation
#endif
#if canImport(UIKit)
import UIKit
#endif

/// The three kinds of feedback, each with its own switch in Settings:
/// haptics (iPhone only), two small sound effects, and spoken Japanese.
enum FeedbackSettings {
    static let hapticsKey = "haptics"
    static let soundKey = "soundEffects"
    static let speechKey = "spokenJapanese"

    static func isOn(_ key: String) -> Bool {
        UserDefaults.standard.object(forKey: key) as? Bool ?? true
    }
}

enum FeedbackEvent {
    /// A card turned over.
    case flip
    /// A right answer.
    case correct
    /// A wrong answer.
    case wrong
    /// The deer's celebration after a quiz, or the confetti after a lesson.
    case celebrate
}

@MainActor
final class Feedback {
    static let shared = Feedback()

    private init() {}

    func play(_ event: FeedbackEvent) {
        if FeedbackSettings.isOn(FeedbackSettings.hapticsKey) { haptic(event) }
        if FeedbackSettings.isOn(FeedbackSettings.soundKey) { SoundEffects.shared.play(event) }
    }

    // MARK: Haptics

    private func haptic(_ event: FeedbackEvent) {
        #if canImport(UIKit) && !os(tvOS)
        switch event {
        case .flip:
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
        case .correct:
            UIImpactFeedbackGenerator(style: .soft).impactOccurred(intensity: 0.8)
        case .wrong:
            let tap = UIImpactFeedbackGenerator(style: .rigid)
            tap.impactOccurred(intensity: 0.7)
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 120_000_000)
                tap.impactOccurred(intensity: 0.7)
            }
        case .celebrate:
            UINotificationFeedbackGenerator().notificationOccurred(.success)
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: 180_000_000)
                UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
            }
        }
        #endif
    }

    // MARK: Spoken Japanese

    #if canImport(AVFoundation)
    private let synthesizer = AVSpeechSynthesizer()
    #endif

    /// Reads Japanese text aloud with the system's Japanese voice.
    /// `force` plays even when spoken Japanese is off in Settings, for a Listen button the learner pressed.
    func speak(_ text: String, force: Bool = false) {
        guard force || FeedbackSettings.isOn(FeedbackSettings.speechKey), !text.isEmpty else { return }
        #if canImport(AVFoundation)
        SoundEffects.shared.prepareSession()
        if synthesizer.isSpeaking { synthesizer.stopSpeaking(at: .immediate) }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "ja-JP")
        utterance.rate = 0.45
        synthesizer.speak(utterance)
        #endif
    }
}

/// Two original sounds made in code when the app starts, so there are no audio files to license:
/// a small bell for right answers and celebrations, and a soft wooden clack for wrong answers and flips.
/// They play through the ambient audio session, so the silent switch mutes them.
@MainActor
final class SoundEffects {
    static let shared = SoundEffects()

    #if canImport(AVFoundation)
    private let engine = AVAudioEngine()
    private let player = AVAudioPlayerNode()
    private let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
    private var buffers: [String: AVAudioPCMBuffer] = [:]
    private var started = false
    #endif

    private init() {}

    func prepareSession() {
        #if os(iOS)
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        #endif
    }

    func play(_ event: FeedbackEvent) {
        #if canImport(AVFoundation)
        let name: String
        switch event {
        case .flip: name = "tick"
        case .correct: name = "bell"
        case .wrong: name = "clack"
        case .celebrate: name = "chime"
        }
        guard start(), let buffer = buffer(name) else { return }
        player.scheduleBuffer(buffer, at: nil, options: .interrupts)
        if !player.isPlaying { player.play() }
        #endif
    }

    #if canImport(AVFoundation)
    private func start() -> Bool {
        if started { return true }
        prepareSession()
        engine.attach(player)
        engine.connect(player, to: engine.mainMixerNode, format: format)
        do { try engine.start() } catch { return false }
        started = true
        return true
    }

    private func buffer(_ name: String) -> AVAudioPCMBuffer? {
        if let b = buffers[name] { return b }
        let samples: [Float]
        switch name {
        case "bell": samples = Self.bell(notes: [1318.5], length: 0.9)
        case "chime": samples = Self.bell(notes: [1046.5, 1318.5, 1568.0], length: 1.4)
        case "clack": samples = Self.clack(pitch: 520, length: 0.16, level: 0.55)
        default: samples = Self.clack(pitch: 1400, length: 0.05, level: 0.18)
        }
        guard let b = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: AVAudioFrameCount(samples.count)) else { return nil }
        b.frameLength = AVAudioFrameCount(samples.count)
        let out = b.floatChannelData![0]
        for (i, s) in samples.enumerated() { out[i] = s }
        buffers[name] = b
        return b
    }
    #endif

    /// A small temple-bell tone: a few inharmonic partials that fade out. Several notes are struck one after another.
    nonisolated static func bell(notes: [Double], length: Double, rate: Double = 44_100) -> [Float] {
        let gap = 0.11
        let total = Int((length + gap * Double(notes.count - 1)) * rate)
        var out = [Float](repeating: 0, count: total)
        let partials: [(ratio: Double, level: Double, decay: Double)] = [(1, 1, 3.2), (2.76, 0.42, 6), (5.4, 0.2, 9), (8.9, 0.08, 14)]
        for (n, f) in notes.enumerated() {
            let start = Int(Double(n) * gap * rate)
            for i in 0..<(total - start) {
                let t = Double(i) / rate
                let attack = min(1, t / 0.004)
                var v = 0.0
                for p in partials { v += p.level * exp(-p.decay * t) * sin(2 * .pi * f * p.ratio * t) }
                out[start + i] = max(-0.98, min(0.98, out[start + i] + Float(v * attack * 0.22)))
            }
        }
        return out
    }

    /// A short knock like two pieces of wood: a quick noise burst over a low, fast-fading tone.
    nonisolated static func clack(pitch: Double, length: Double, level: Double, rate: Double = 44_100) -> [Float] {
        var seed: UInt32 = 12_345
        func noise() -> Double {
            seed = seed &* 1_664_525 &+ 1_013_904_223
            return Double(seed >> 8) / Double(1 << 24) * 2 - 1
        }
        let count = Int(length * rate)
        return (0..<count).map { i in
            let t = Double(i) / rate
            let body = sin(2 * .pi * pitch * t) * exp(-38 * t) + 0.5 * sin(2 * .pi * pitch * 2.3 * t) * exp(-55 * t)
            let click = noise() * exp(-220 * t)
            return Float(max(-0.98, min(0.98, (body * 0.8 + click * 0.5) * level)))
        }
    }
}
