import SwiftUI

// MARK: - Why? (explain my mistake)

/// Shown under a wrong answer. On phones with Apple Intelligence the deer explains with the on-device model;
/// on every other phone, or if the model can't answer, it shows a built-in tip made from the app's own content.
struct MistakeHelp: View {
    let builtIn: String
    let mistake: Mistake

    @State private var text: String?
    @State private var fromAI = false
    @State private var loading = false
    @State private var tier: TutorTier = .builtIn

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let text {
                Label(fromAI ? "Senpai explains · \(tier.badge)" : "Senpai's tip",
                      systemImage: fromAI ? "sparkles" : "lightbulb")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Text(text)
                    .font(.callout)
                    .fixedSize(horizontal: false, vertical: true)
                    .textSelection(.enabled)
            } else if loading {
                HStack(spacing: 8) {
                    ProgressView()
                    Text("Senpai is thinking…").font(.callout).foregroundStyle(.secondary)
                }
            } else {
                Button {
                    Task { await explain() }
                } label: {
                    Label("Why?", systemImage: tier.usesAI ? "sparkles" : "lightbulb")
                        .font(.subheadline.bold())
                }
                .buttonStyle(.bordered)
                .accessibilityHint("Explains why this answer was wrong")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear { tier = TutorTier.current() }
    }

    private func explain() async {
        tier = TutorTier.current()
        if tier.usesAI {
            loading = true
            let answer = await MistakeExplainer.ai(for: mistake)
            loading = false
            if let answer {
                text = answer
                fromAI = true
                return
            }
        }
        text = builtIn
    }
}

// MARK: - Chat with the deer: hub

struct DeerChatCallout: View {
    var body: some View {
        HStack(spacing: 12) {
            Image("deer-hello").resizable().scaledToFit().frame(width: 56, height: 56)
            VStack(alignment: .leading, spacing: 3) {
                Text("Chat with the deer").font(.headline)
                Text(TutorTier.current().usesAI ? "Talk or type, on-device AI" : "Guided conversations at your level")
                    .font(.footnote).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding(12)
        .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        .contentShape(Rectangle())
    }
}

struct DeerChatHubView: View {
    @Environment(AppModel.self) private var model
    let level: Level
    @State private var tier: TutorTier = .builtIn
    /// The level free chat talks at. Starts at the learner's study level; they can change it here.
    @AppStorage("chatLevel") private var chatLevelName = ""
    private var chatLevel: Level { Level(rawValue: chatLevelName) ?? level }

    static let topics: [(title: String, prompt: String)] = [
        ("Introduce yourself", "meeting for the first time and introducing yourselves"),
        ("Your weekend", "what you both did or will do at the weekend"),
        ("Food you love", "favourite foods and places to eat"),
        ("Anime and manga", "favourite anime, manga and characters"),
        ("Travel in Japan", "places to visit in Japan and travel plans"),
        ("Anything", "anything the learner wants to talk about")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 12) {
                    Image(tier.usesAI ? "deer-happy" : "deer-hello")
                        .resizable().scaledToFit().frame(width: 72, height: 72)
                    Text(tier.note()).font(.footnote).foregroundStyle(.secondary)
                }
                if tier.usesAI {
                    Text("Free chat").font(.title3.bold())
                    Picker("Chat level", selection: Binding(get: { chatLevel }, set: { chatLevelName = $0.rawValue })) {
                        ForEach(Level.allCases) { Text($0.name).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    Text("Pick a topic, then type or tap the mic.")
                        .font(.footnote).foregroundStyle(.secondary)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        ForEach(Self.topics, id: \.title) { topic in
                            NavigationLink {
                                FreeChatView(level: chatLevel, topic: topic.prompt, title: topic.title)
                            } label: {
                                Text(topic.title).font(.subheadline.bold())
                                    .frame(maxWidth: .infinity, minHeight: 48)
                                    .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                            }
                            .buttonStyle(.springy)
                        }
                    }
                }
                Text(tier.usesAI ? "Guided chats" : "Chats").font(.title3.bold())
                ForEach(model.content.chats) { chat in
                    NavigationLink {
                        GuidedChatView(chat: chat)
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(chat.title).font(.headline)
                                Text("\(chat.jlpt.name) · \(chat.japanese) · \(chat.summary)")
                                    .font(.footnote).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 0)
                            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
                        }
                        .padding(12)
                        .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.springy)
                }
            }
            .padding()
        }
        .artBackground(.home)
        .navigationTitle("Chat with the deer")
        .onAppear { tier = TutorTier.current() }
    }
}

// MARK: - Guided chat (every phone)

struct GuidedChatView: View {
    let chat: GuidedChat

    @State private var index = 0
    @State private var picked: ChatReply?
    @State private var natural = 0
    @State private var order: [[Int]] = []
    @State private var showEnglish = false
    @State private var listener = SpeechListener()
    @State private var heardNote: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                if index < chat.turns.count {
                    turn(chat.turns[index])
                } else {
                    finished
                }
            }
            .padding()
        }
        .artBackground(.lesson)
        .navigationTitle(chat.title)
        .onAppear {
            if order.isEmpty { order = chat.turns.map { Array($0.replies.indices).shuffled() } }
        }
        .onDisappear { listener.cancel() }
    }

    /// Say a reply out loud; the closest of the three choices counts as picked.
    @ViewBuilder
    private func voiceRow(_ t: ChatTurn) -> some View {
        if listener.canListen && picked == nil {
            HStack(spacing: 12) {
                GlowMicButton(listening: listener.state == .listening, size: 52) {
                    listener.onFinish = { text in pickByVoice(text, in: t) }
                    listener.toggle()
                }
                Text(listener.state == .listening ? (listener.transcript.isEmpty ? "Listening…" : listener.transcript)
                     : (heardNote ?? "Or say your reply"))
                    .font(.footnote).foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)
            if listener.state == .denied {
                Text("Allow the microphone and speech recognition in the Settings app to answer by voice.")
                    .font(.footnote).foregroundStyle(.orange)
            }
        }
    }

    private func pickByVoice(_ text: String, in t: ChatTurn) {
        guard picked == nil else { return }
        let options = t.replies.map { (text: $0.jp, kana: $0.kana) }
        if let match = SpeechMatch.bestMatch(heard: text, options: options) {
            heardNote = nil
            choose(t.replies[match.index])
        } else {
            heardNote = text.isEmpty ? "I didn't catch that. Try again." : "I heard \(text). Try again, or tap a reply."
        }
    }

    @ViewBuilder
    private func turn(_ t: ChatTurn) -> some View {
        Text("\(index + 1) of \(chat.turns.count)").font(.caption.bold()).foregroundStyle(.secondary)
        deerBubble(t.deer)
        Text("Pick your reply").font(.subheadline.bold()).foregroundStyle(.secondary)
        voiceRow(t)
        let indices = order.indices.contains(index) ? order[index] : Array(t.replies.indices)
        ForEach(indices, id: \.self) { i in
            let reply = t.replies[i]
            Button { choose(reply) } label: {
                VStack(alignment: .leading, spacing: 4) {
                    RubyText(text: reply.jp)
                    if picked != nil || showEnglish {
                        Text(reply.en).font(.footnote).foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .background(color(for: reply).opacity(picked == nil ? 0 : 0.15), in: RoundedRectangle(cornerRadius: 14))
                .background(Color.card, in: RoundedRectangle(cornerRadius: 14))
                .overlay(RoundedRectangle(cornerRadius: 14).stroke(picked?.jp == reply.jp ? color(for: reply) : .clear, lineWidth: 2))
            }
            .buttonStyle(.springy)
            .disabled(picked != nil)
        }
        if let picked {
            VStack(alignment: .leading, spacing: 8) {
                Text(verdict(picked)).font(.headline).foregroundStyle(color(for: picked))
                Text(picked.why).font(.callout)
                if picked.score < 2, let best = t.replies.first(where: { $0.score == 2 }) {
                    Text("Natural reply").font(.caption.bold()).foregroundStyle(.secondary)
                    RubyText(text: best.jp)
                }
                Button(action: next) {
                    Text(index + 1 < chat.turns.count ? "Continue" : "Finish").frame(maxWidth: .infinity).padding(.vertical, 6)
                }
                .primaryGlassButton()
            }
            .padding()
            .background(Color.card, in: RoundedRectangle(cornerRadius: 18))
        } else {
            Toggle("Show English", isOn: $showEnglish).font(.footnote)
        }
    }

    private var finished: some View {
        VStack(spacing: 14) {
            deerBubble(chat.ending)
            Image(natural == chat.turns.count ? "deer-cheer" : "deer-happy")
                .resizable().scaledToFit().frame(width: 120, height: 120)
            Text("\(natural) of \(chat.turns.count) replies sounded natural").font(.headline)
            Button("Chat again") {
                index = 0; natural = 0; picked = nil
                order = chat.turns.map { Array($0.replies.indices).shuffled() }
            }
            .buttonStyle(.bordered)
        }
        .frame(maxWidth: .infinity)
    }

    private func deerBubble(_ line: ChatLine) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image("deer-think").resizable().scaledToFit().frame(width: 44, height: 44).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                RubyText(text: line.jp)
                Text(line.en).font(.footnote).foregroundStyle(.secondary)
            }
            .padding(12)
            .background(Color.card, in: RoundedRectangle(cornerRadius: 16))
            Button { Feedback.shared.speak(line.jp, force: true) } label: {
                Image(systemName: "speaker.wave.2.fill")
            }
            .buttonStyle(.borderless)
            .accessibilityLabel("Hear the deer")
        }
    }

    private func color(for reply: ChatReply) -> Color {
        switch reply.score {
        case 2: .green
        case 1: .orange
        default: .red
        }
    }

    private func verdict(_ reply: ChatReply) -> String {
        switch reply.score {
        case 2: "Natural!"
        case 1: "Understood, but…"
        default: "Not quite"
        }
    }

    private func choose(_ reply: ChatReply) {
        guard picked == nil else { return }
        picked = reply
        if reply.score == 2 { natural += 1 }
        Feedback.shared.play(reply.score == 2 ? .correct : .wrong)
    }

    private func next() {
        picked = nil
        showEnglish = false
        heardNote = nil
        index += 1
        if index < chat.turns.count { Feedback.shared.speak(chat.turns[index].deer.jp) }
    }
}

// MARK: - Free chat (phones with on-device AI: Apple Intelligence or the free download)

struct FreeChatView: View {
    let level: Level
    let topic: String
    let title: String

    @State private var messages: [DeerMessage] = []
    @State private var draft = ""
    @State private var waiting = false
    @State private var failed = false
    @State private var showIdeas = false
    @State private var chat: DeerChatSession?
    @State private var listener = SpeechListener()
    @AppStorage("deerSpeaksAloud") private var speakAloud = true

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("AI replies can be wrong. The lessons are the reference.")
                            .font(.caption).foregroundStyle(.secondary)
                        ForEach(messages) { m in
                            bubble(m).id(m.id)
                        }
                        if waiting {
                            HStack(spacing: 8) {
                                ProgressView()
                                Text("Senpai is typing…").font(.footnote).foregroundStyle(.secondary)
                            }
                            .id("waiting")
                        } else if failed {
                            HStack {
                                Text("The deer couldn't answer just now.").font(.footnote).foregroundStyle(.secondary)
                                Button("Try again", action: retry).font(.footnote.bold())
                            }
                        } else if let ideas = messages.last(where: { $0.speaker == .deer })?.ideas,
                                  messages.last?.speaker == .deer, !ideas.isEmpty {
                            ideaRow(ideas)
                        }
                    }
                    .padding()
                }
                .onChange(of: messages.count) {
                    if let last = messages.last { withAnimation { proxy.scrollTo(last.id, anchor: .bottom) } }
                }
            }
            HStack(spacing: 8) {
                if listener.canListen {
                    Button {
                        listener.onFinish = { text in
                            let said = text.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !said.isEmpty else { return }
                            draft = said
                            send()
                        }
                        listener.toggle()
                    } label: {
                        Image(systemName: listener.state == .listening ? "stop.circle.fill" : "mic.circle.fill")
                            .font(.title)
                            .symbolEffect(.pulse, isActive: listener.state == .listening)
                    }
                    .disabled(waiting)
                    .accessibilityLabel(listener.state == .listening ? "Stop listening" : "Speak your reply")
                }
                TextField(listener.state == .listening ? "Listening…" : "Reply in Japanese…",
                          text: listener.state == .listening ? .constant(listener.transcript) : $draft, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)
                    .submitLabel(.send)
                    .onSubmit(send)
                Button(action: send) {
                    Image(systemName: "arrow.up.circle.fill").font(.title)
                }
                .disabled(draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || waiting)
                .accessibilityLabel("Send")
            }
            .padding()
            .background(.bar)
        }
        .artBackground(.lesson)
        .navigationTitle(title)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { speakAloud.toggle() } label: {
                    Image(systemName: speakAloud ? "speaker.wave.2.fill" : "speaker.slash.fill")
                }
                .accessibilityLabel(speakAloud ? "Deer speaks aloud: on" : "Deer speaks aloud: off")
            }
        }
        .onDisappear { listener.cancel() }
        .task {
            guard chat == nil else { return }
            let session = DeerChatSession(level: level, topic: topic)
            chat = session
            await ask(session, learner: "")
        }
    }

    private func bubble(_ m: DeerMessage) -> some View {
        HStack(alignment: .top, spacing: 10) {
            if m.speaker == .deer {
                Image("deer-happy").resizable().scaledToFit().frame(width: 40, height: 40).accessibilityHidden(true)
            } else {
                Spacer(minLength: 40)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(m.japanese).font(.body)
                if !m.english.isEmpty {
                    Text(m.english).font(.footnote).foregroundStyle(.secondary)
                }
                if m.speaker == .deer {
                    Button { Feedback.shared.speak(m.japanese, force: true) } label: {
                        Label("Hear it", systemImage: "speaker.wave.2").font(.caption)
                    }
                    .buttonStyle(.borderless)
                }
                if !m.correction.isEmpty {
                    Divider()
                    Label {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(m.correction).font(.callout)
                            if !m.why.isEmpty {
                                Text(m.why).font(.caption).foregroundStyle(.secondary)
                            }
                        }
                    } icon: {
                        Image(systemName: "lightbulb").foregroundStyle(.orange)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("More natural: \(m.correction). \(m.why)")
                }
            }
            .padding(12)
            .background(m.speaker == .deer ? Color.card : Color.accentColor.opacity(0.18), in: RoundedRectangle(cornerRadius: 16))
            if m.speaker == .deer { Spacer(minLength: 24) }
        }
    }

    /// Reply ideas stay folded until asked for, so the chat stays clean.
    @ViewBuilder
    private func ideaRow(_ ideas: [String]) -> some View {
        if showIdeas {
            VStack(alignment: .leading, spacing: 6) {
                ForEach(ideas, id: \.self) { idea in
                    Button { draft = idea; showIdeas = false } label: {
                        Text(idea).font(.callout)
                            .padding(.horizontal, 12).padding(.vertical, 7)
                            .background(Color.card, in: Capsule())
                    }
                    .buttonStyle(.springy)
                }
            }
            .padding(.leading, 50)
        } else {
            Button { showIdeas = true } label: {
                Label("Reply ideas", systemImage: "text.bubble").font(.footnote.bold())
            }
            .buttonStyle(.borderless)
            .padding(.leading, 50)
        }
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, !waiting, let chat else { return }
        draft = ""
        showIdeas = false
        messages.append(DeerMessage(speaker: .learner, japanese: text))
        Task { await ask(chat, learner: text) }
    }

    /// Asks again for the last message after a failed answer.
    private func retry() {
        guard let chat, !waiting else { return }
        let learner = messages.last.flatMap { $0.speaker == .learner ? $0.japanese : nil } ?? ""
        Task { await ask(chat, learner: learner) }
    }

    private func ask(_ session: DeerChatSession, learner: String) async {
        waiting = true
        failed = false
        // The history is the chat before the learner's newest message.
        var history = messages
        if !learner.isEmpty, history.last?.speaker == .learner { history.removeLast() }
        let reply = await session.reply(to: learner, history: history)
        waiting = false
        guard let reply else { failed = true; return }
        if !learner.isEmpty, let i = messages.lastIndex(where: { $0.speaker == .learner }) {
            messages[i].correction = reply.correction
            messages[i].why = reply.why
        }
        messages.append(DeerMessage(speaker: .deer, japanese: reply.japanese, english: reply.english, ideas: reply.ideas))
        if speakAloud { Feedback.shared.speak(reply.japanese, force: true) }
    }
}
