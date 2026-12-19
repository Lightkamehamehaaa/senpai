import SwiftUI
import AVFoundation

/// The welcome intro: shown the first time the app opens, and again from Settings.
/// A short note from one anime fan to another, over the moving background, with the app's own
/// intro tune (an original piece in a shamisen and koto style, made for this app).
struct IntroView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @AppStorage(IntroMusic.storageKey) private var musicOn = true
    @State private var shown = false
    @State private var player = IntroMusic()

    var body: some View {
        ScrollView {
            VStack(spacing: 22) {
                VStack(spacing: 6) {
                    Image("deer-hello")
                        .resizable().scaledToFit()
                        .frame(width: 128, height: 128)
                        .opacity(shown ? 1 : 0)
                        .offset(y: shown || reduceMotion ? 0 : 20)
                        .accessibilityHidden(true)
                    Text("Senpai")
                        .font(.system(size: 64, weight: .heavy, design: .serif))
                        .opacity(shown ? 1 : 0)
                        .scaleEffect(shown || reduceMotion ? 1 : 0.92)
                    Text("Learn Japanese · Nihongo")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .opacity(shown ? 1 : 0)
                }
                .padding(.top, 40)

                VStack(alignment: .leading, spacing: 12) {
                    Text("From one anime fan to another")
                        .font(.title2.bold())
                    Text(IntroText.note)
                        .font(.body)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(IntroText.signOff)
                        .font(.headline)
                }
                .padding(22)
                .frame(maxWidth: 560, alignment: .leading)
                .introPanel()
                .opacity(shown ? 1 : 0)
                .offset(y: shown || reduceMotion ? 0 : 16)

                Button {
                    player.stop()
                    dismiss()
                } label: {
                    Text("Begin").font(.title3.bold()).frame(maxWidth: 320)
                }
                .controlSize(.large)
                .primaryGlassButton()
                .opacity(shown ? 1 : 0)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
            .frame(maxWidth: .infinity)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background { ArtBackground(art: .home) }
        .overlay(alignment: .topTrailing) {
            Button {
                musicOn.toggle()
                if musicOn { player.play() } else { player.stop() }
            } label: {
                Image(systemName: musicOn ? "speaker.wave.2.fill" : "speaker.slash.fill")
                    .font(.title3)
                    .frame(width: 44, height: 44)
            }
            .accessibilityLabel(musicOn ? "Turn the intro music off" : "Turn the intro music on")
            .glassCircle()
            .padding()
        }
        .interactiveDismissDisabled()
        .onAppear {
            withAnimation(reduceMotion ? nil : .easeOut(duration: 1.2)) { shown = true }
            if musicOn { player.play() }
        }
        .onDisappear { player.stop() }
    }
}

/// The words of the intro note, kept in one place so they are easy to change.
enum IntroText {
    static let note = """
    Like a lot of you, I came to Japanese through anime: singing along to openings before I knew \
    the words, and wanting to catch the jokes before the subtitles did. I made this app as a fan, \
    for fans. It's free, it has no ads, and it takes you from your first かな to reading real \
    Japanese, one small step a day.

    Grab a drink, get comfy, and let's begin.
    """
    static let signOff = "一緒に頑張ろう！ Let's do our best together."
}

/// Plays the intro tune once, quietly, and only when the ring switch is on.
@Observable
final class IntroMusic {
    static let storageKey = "introMusic"
    private var player: AVAudioPlayer?

    func play() {
        guard let url = Bundle.main.url(forResource: "intro-music", withExtension: "m4a") else { return }
        do {
            // Ambient: mixes with other audio and stays silent when the ring switch is off.
            try AVAudioSession.sharedInstance().setCategory(.ambient)
            try AVAudioSession.sharedInstance().setActive(true)
            if player == nil { player = try AVAudioPlayer(contentsOf: url) }
            player?.volume = 0.7
            player?.currentTime = 0
            player?.play()
        } catch {
            player = nil
        }
    }

    func stop() {
        player?.setVolume(0, fadeDuration: 0.4)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.45) { [weak self] in self?.player?.stop() }
    }
}
