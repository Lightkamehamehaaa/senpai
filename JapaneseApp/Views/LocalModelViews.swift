import SwiftUI

/// Settings section for the free downloadable AI. Shown only on phones without Apple Intelligence.
struct LocalModelSection: View {
    @State private var store = LocalModelStore.shared
    @State private var confirmRemove = false
    private let availability = TutorAvailability.current()
    private let choices = LocalModelPolicy.choices()

    var body: some View {
        if LocalModelPolicy.isOffered(tutor: availability), !choices.isEmpty {
            Section {
                switch store.phase {
                case .notInstalled, .failed:
                    ForEach(choices) { choice in
                        Button { store.download(choice) } label: {
                            row(choice, trailing: "Download")
                        }
                    }
                    if case .failed(let message) = store.phase {
                        Text(message).font(.footnote).foregroundStyle(.orange)
                    }
                case .downloading(let fraction):
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Downloading…").font(.subheadline.bold())
                        ProgressView(value: fraction)
                        Text("\(Int(fraction * 100))%").font(.caption).foregroundStyle(.secondary)
                    }
                    Button("Cancel", role: .cancel) { store.cancel() }
                case .installed(let choice):
                    Label("\(choice.title) is on", systemImage: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                    if let other = choices.first(where: { $0 != choice }) {
                        Button { store.download(other) } label: {
                            row(other, trailing: other == .full ? "Upgrade" : "Switch")
                        }
                    }
                    Button("Remove and free \(choice.sizeText.replacingOccurrences(of: "about ", with: ""))", role: .destructive) {
                        confirmRemove = true
                    }
                }
            } header: {
                Text("Free AI for this iPhone")
            } footer: {
                Text("Optional. Adds AI explanations and chat on iPhones without Apple Intelligence. It downloads only when you tap, then runs on your iPhone, even offline. Use Wi‑Fi for the download.")
            }
            .confirmationDialog("Remove the free AI?", isPresented: $confirmRemove, titleVisibility: .visible) {
                Button("Remove", role: .destructive) { store.remove() }
            } message: {
                Text("Senpai goes back to its built-in tips. You can download it again any time.")
            }
        }
    }

    private func row(_ choice: LocalModelChoice, trailing: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("\(choice.title) · \(choice.sizeText)").font(.body.bold()).foregroundStyle(.primary)
                Text(choice.detail).font(.footnote).foregroundStyle(.secondary)
            }
            Spacer()
            Text(trailing).font(.subheadline.bold())
        }
    }
}
