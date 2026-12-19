import Foundation
import Observation
#if canImport(MLXLLM)
import MLXLLM
import MLXLMCommon
#endif

// MARK: - The free downloadable AI (phones without Apple Intelligence)
//
// Senpai's AI tiers, best first:
//   1. Apple Intelligence (FoundationModels), on phones that have it.
//   2. A free Qwen 3.5 model the learner chooses to download, on phones without it.
//   3. The built-in tips and guided chats, on every phone.
// The model is never part of the app. It downloads only when the learner taps Download,
// and Remove deletes it. Qwen 3.5 is Apache 2.0; MLX Swift LM is MIT.

/// The two sizes a learner can pick.
enum LocalModelChoice: String, CaseIterable, Identifiable, Codable, Sendable {
    case light, full

    var id: String { rawValue }

    /// Hugging Face repository the files come from (4-bit MLX builds).
    var repo: String {
        switch self {
        case .light: "mlx-community/Qwen3.5-0.8B-MLX-4bit"
        case .full: "mlx-community/Qwen3.5-2B-MLX-4bit"
        }
    }

    var title: String {
        switch self {
        case .light: "Light"
        case .full: "Full"
        }
    }

    /// Rough download size, for the learner.
    var sizeText: String {
        switch self {
        case .light: "about 620 MB"
        case .full: "about 1.3 GB"
        }
    }

    /// Rough bytes on disk, used to check there is room before downloading.
    var approxBytes: Int64 {
        switch self {
        case .light: 650_000_000
        case .full: 1_400_000_000
        }
    }

    var detail: String {
        switch self {
        case .light: "Recommended. Quick answers that cover the basics."
        case .full: "Better explanations and chat, but uses more space and memory."
        }
    }

    /// The least memory the phone should have to run this size comfortably.
    var minimumMemory: UInt64 {
        switch self {
        case .light: 4 * 1_073_741_824 - 268_435_456   // phones sold as 4 GB report a little under 4 GiB
        case .full: 6 * 1_073_741_824 - 268_435_456
        }
    }
}

/// Who gets offered the download, and which sizes.
enum LocalModelPolicy {
    /// Offered only when Apple Intelligence isn't ready, the library is built in, and it's a real phone.
    static func isOffered(tutor: TutorAvailability, libraryPresent: Bool = LocalModelRunner.isAvailable,
                          isSimulator: Bool = LocalModelPolicy.runningInSimulator) -> Bool {
        tutor != .ready && libraryPresent && !isSimulator
    }

    /// Sizes this phone has enough memory for.
    static func choices(memory: UInt64 = ProcessInfo.processInfo.physicalMemory) -> [LocalModelChoice] {
        LocalModelChoice.allCases.filter { memory >= $0.minimumMemory }
    }

    static var runningInSimulator: Bool {
        #if targetEnvironment(simulator)
        true
        #else
        false
        #endif
    }

    /// True if there's room for the download plus a little to spare.
    static func hasRoom(for choice: LocalModelChoice, free: Int64?) -> Bool {
        guard let free else { return true }
        return free >= choice.approxBytes + 300_000_000
    }

    /// Free space on the phone, in bytes, or nil if it can't be read.
    /// Declared in PrivacyInfo.xcprivacy (disk space, reason E174.1: checking there's room before writing).
    static func freeSpace() -> Int64? {
        let url = URL(fileURLWithPath: NSHomeDirectory())
        #if os(iOS)
        let values = try? url.resourceValues(forKeys: [.volumeAvailableCapacityForImportantUsageKey])
        return values?.volumeAvailableCapacityForImportantUsage
        #else
        let values = try? url.resourceValues(forKeys: [.volumeAvailableCapacityKey])
        return values?.volumeAvailableCapacity.map(Int64.init)
        #endif
    }

    static func byteText(_ bytes: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: bytes, countStyle: .file)
    }
}

/// What the Settings row shows.
enum LocalModelPhase: Equatable, Sendable {
    case notInstalled
    case downloading(Double)
    case installed(LocalModelChoice)
    case failed(String)
}

/// Keeps track of the downloaded model and runs it. One shared instance for the app.
@MainActor
@Observable
final class LocalModelStore {
    static let shared = LocalModelStore()

    static let installedKey = "localModelInstalled"

    private(set) var phase: LocalModelPhase
    @ObservationIgnored private let defaults: UserDefaults
    @ObservationIgnored private var downloadTask: Task<Void, Never>?

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let raw = defaults.string(forKey: Self.installedKey), let choice = LocalModelChoice(rawValue: raw) {
            phase = .installed(choice)
        } else {
            phase = .notInstalled
        }
    }

    var installed: LocalModelChoice? {
        if case .installed(let choice) = phase { return choice }
        return nil
    }

    var isDownloading: Bool {
        if case .downloading = phase { return true }
        return false
    }

    /// True when the downloaded model can answer right now.
    var isReady: Bool { installed != nil && LocalModelRunner.isAvailable }

    /// Starts the download. Only call this from the learner's own tap.
    func download(_ choice: LocalModelChoice) {
        guard !isDownloading else { return }
        guard LocalModelPolicy.hasRoom(for: choice, free: LocalModelPolicy.freeSpace()) else {
            phase = .failed("There isn't enough free space. \(choice.title) needs \(choice.sizeText).")
            return
        }
        let previous = installed
        phase = .downloading(0)
        downloadTask = Task { [weak self] in
            do {
                try await LocalModelRunner.shared.prepare(choice) { fraction in
                    Task { @MainActor in
                        guard let self, case .downloading = self.phase else { return }
                        self.phase = .downloading(min(max(fraction, 0), 1))
                    }
                }
                guard let self else { return }
                if let previous, previous != choice { await LocalModelRunner.shared.delete(previous) }
                self.defaults.set(choice.rawValue, forKey: Self.installedKey)
                self.phase = .installed(choice)
            } catch is CancellationError {
                await LocalModelRunner.shared.delete(choice)
                self?.restore(previous)
            } catch {
                await LocalModelRunner.shared.delete(choice)
                self?.phase = .failed("The download didn't finish. Check your connection and try again.")
                if let previous { self?.restore(previous) }
            }
        }
    }

    func cancel() {
        downloadTask?.cancel()
        downloadTask = nil
    }

    /// Deletes the model files and frees the space.
    func remove() {
        cancel()
        let choice = installed
        defaults.removeObject(forKey: Self.installedKey)
        phase = .notInstalled
        Task {
            if let choice { await LocalModelRunner.shared.delete(choice) }
        }
    }

    private func restore(_ previous: LocalModelChoice?) {
        if let previous { phase = .installed(previous) } else { phase = .notInstalled }
    }
}

/// Loads and runs the downloaded Qwen model with MLX Swift LM.
/// Without the MLX package (for example in `swift test`), every call quietly does nothing.
actor LocalModelRunner {
    static let shared = LocalModelRunner()

    /// True when the MLX library is built into the app.
    nonisolated static var isAvailable: Bool {
        #if canImport(MLXLLM)
        true
        #else
        false
        #endif
    }

    #if canImport(MLXLLM)
    private var container: ModelContainer?
    private var loaded: LocalModelChoice?
    #endif

    /// Downloads the model if needed and loads it. `progress` gets 0...1.
    func prepare(_ choice: LocalModelChoice, progress: @escaping @Sendable (Double) -> Void) async throws {
        #if canImport(MLXLLM)
        if loaded == choice, container != nil { progress(1); return }
        let configuration = ModelConfiguration(id: choice.repo)
        let model = try await LLMModelFactory.shared.loadContainer(configuration: configuration) { p in
            progress(p.fractionCompleted)
        }
        try Task.checkCancellation()
        container = model
        loaded = choice
        #else
        throw LocalModelError.notBuiltIn
        #endif
    }

    /// One answer to one prompt, with no chat history. Nil if the model can't answer.
    func answer(_ choice: LocalModelChoice, instructions: String, prompt: String, maxTokens: Int = 180) async -> String? {
        #if canImport(MLXLLM)
        do {
            try await prepare(choice) { _ in }
            guard let container else { return nil }
            let session = ChatSession(container, instructions: instructions,
                                      generateParameters: GenerateParameters(maxTokens: maxTokens, temperature: 0.5),
                                      additionalContext: ["enable_thinking": false])
            let text = LocalModelText.clean(try await session.respond(to: prompt))
            return text.isEmpty ? nil : text
        } catch {
            return nil
        }
        #else
        return nil
        #endif
    }

    /// Deletes the files for one size and unloads it from memory.
    func delete(_ choice: LocalModelChoice) {
        #if canImport(MLXLLM)
        if loaded == choice {
            container = nil
            loaded = nil
        }
        let folder = ModelConfiguration(id: choice.repo).modelDirectory(hub: defaultHubApi)
        try? FileManager.default.removeItem(at: folder)
        #endif
    }
}

enum LocalModelError: Error {
    case notBuiltIn
}

/// Tidies the model's raw output.
enum LocalModelText {
    /// Drops any thinking block and surrounding space.
    static func clean(_ raw: String) -> String {
        var text = raw
        while let open = text.range(of: "<think>") {
            if let close = text.range(of: "</think>", range: open.upperBound..<text.endIndex) {
                text.removeSubrange(open.lowerBound..<close.upperBound)
            } else {
                text.removeSubrange(open.lowerBound..<text.endIndex)
            }
        }
        text = text.replacingOccurrences(of: "</think>", with: "")
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
