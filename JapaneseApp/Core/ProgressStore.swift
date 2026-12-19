import Foundation

/// Saves `StudyState` as a JSON file in Application Support.
struct ProgressStore: Sendable {
    let url: URL

    init(url: URL? = nil) {
        if let url {
            self.url = url
        } else {
            let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
                ?? FileManager.default.temporaryDirectory
            self.url = base.appendingPathComponent("progress.json")
        }
    }

    /// A copy of the progress file from up to a day ago, used if the main file can't be read.
    var backupURL: URL { url.deletingPathExtension().appendingPathExtension("backup.json") }

    /// Reads saved progress. If the file exists but can't be read, it is kept aside under a new name
    /// (so the next save can't overwrite it) and the daily backup is used instead.
    func load() -> StudyState {
        let fm = FileManager.default
        guard let data = try? Data(contentsOf: url) else { return Self.read(backupURL) ?? StudyState() }
        if let state = try? Self.decoder.decode(StudyState.self, from: data) { return state }
        let stamp = Int(Date().timeIntervalSince1970)
        let aside = url.deletingPathExtension().appendingPathExtension("unreadable-\(stamp).json")
        try? fm.copyItem(at: url, to: aside)
        return Self.read(backupURL) ?? StudyState()
    }

    func save(_ state: StudyState) throws {
        let fm = FileManager.default
        try fm.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        refreshBackup()
        try Self.encoder.encode(state).write(to: url, options: .atomic)
    }

    /// Copies the current file to the backup once a day, and only if it still reads correctly.
    private func refreshBackup() {
        let fm = FileManager.default
        guard fm.fileExists(atPath: url.path), Self.read(url) != nil else { return }
        if let attrs = try? fm.attributesOfItem(atPath: backupURL.path),
           let modified = attrs[.modificationDate] as? Date,
           Date().timeIntervalSince(modified) < 86_400 { return }
        try? fm.removeItem(at: backupURL)
        try? fm.copyItem(at: url, to: backupURL)
    }

    func reset() throws {
        let fm = FileManager.default
        for file in [url, backupURL] where fm.fileExists(atPath: file.path) {
            try fm.removeItem(at: file)
        }
    }

    private static func read(_ file: URL) -> StudyState? {
        guard let data = try? Data(contentsOf: file) else { return nil }
        return try? decoder.decode(StudyState.self, from: data)
    }

    private static let encoder: JSONEncoder = {
        let e = JSONEncoder()
        e.dateEncodingStrategy = .iso8601
        e.outputFormatting = [.sortedKeys]
        return e
    }()
    private static let decoder: JSONDecoder = {
        let d = JSONDecoder()
        d.dateDecodingStrategy = .iso8601
        return d
    }()
}
