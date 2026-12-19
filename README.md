# Senpai · Learn Japanese

A free, open-source iPhone and iPad app for learning Japanese from JLPT N5 to N2, with a study deer who helps along the way.

<p>
  <img src="docs/screenshots/upload-56c9fc0ca1dbf0cf.png" alt="The Home screen with the daily goal, study days and Continue N5" width="200">
  <img src="docs/screenshots/upload-6ab0dcafb2277e81.png" alt="A flashcard for 水 (みず, water) with an example sentence" width="200">
  <img src="docs/screenshots/upload-d66e7c65a582d2a9.png" alt="Stroke order for 水" width="200">
  <img src="docs/screenshots/upload-6bb3aa7355376434.png" alt="Chatting with the study deer in Japanese" width="200">
</p>

Website: https://lightkamehamehaaa.github.io/senpai/

**Senpai isn't on the App Store.** iPhones can only install apps from the App Store, TestFlight or a Mac running Xcode, so to use Senpai you build it onto your own iPhone with a Mac. The steps are below, and a free Apple ID is enough.

Want a look first? Open `demo/index.html` in any web browser. It's the web version of the lessons and runs without a Mac.

## What's inside

- Hiragana and katakana with stroke-order animations and printable practice sheets
- 951 words, 177 grammar points and 1,116 kanji from N5 to N2, with on'yomi and kun'yomi
- Flashcards with spaced repetition (FSRS), quizzes, grammar exercises and an N5 mock test
- N3 reading passages and short illustrated stories, with furigana and rōmaji on tap
- Speaking practice, checked by Apple's on-device speech recognition
- Chat with the deer: guided chats on every phone, and free AI chat on the phone itself (Apple Intelligence, or an optional free model download on other iPhones)
- Study streaks, a study dot grid, stamps and a weekly summary
- App menus in English and 16 other languages (lessons are in English)

Everything runs on the device. The app has no accounts, ads, analytics or tracking.

## What you need

- A Mac with Apple silicon (M1 or later) that can run Xcode 26 or later. Tested with Xcode 27.3.
- An iPhone or iPad on iOS 18 or later, and a cable. Tested on iOS 27.
- A free Apple ID.
- Optional: an iPhone with Apple Intelligence (iOS 26 or later) for the built-in AI tutor. Other iPhones get built-in tips and guided chats, and can download the free AI in Settings.

## Build it onto your iPhone

1. **Install Xcode** from the Mac App Store and open it once so it can finish setting up.
2. **Get the code.** Click **Code › Download ZIP** on this page and unzip it, or clone it with Git.
3. **Open the project.** Double-click `JapaneseApp.xcodeproj` (not `Package.swift`). Wait while Xcode downloads the Swift packages; the top bar shows "Resolving packages" the first time.
4. **Trust the packages.** If Xcode asks you to trust and enable a package's build plugin or macro, click **Trust & Enable**. These come from the MLX packages that run the optional free AI. If Xcode says the Metal Toolchain is missing, open **Xcode › Settings › Components** and download it.
5. **Set your signing.** Click the blue **JapaneseApp** project at the top left, pick the **JapaneseApp** target, then **Signing & Capabilities**:
   - Tick **Automatically manage signing**.
   - **Team:** choose your Apple ID (Personal Team). If it isn't there, choose **Add an Account…** and sign in.
   - **Bundle Identifier:** change `com.example.JapaneseApp` to something unique to you, such as `com.yourname.senpai`.
   - Do the same for the **JapaneseAppTests** target if it shows a red signing message.
6. **Turn on Developer Mode on the iPhone.** Plug it in, tap **Trust** if asked, then open **Settings › Privacy & Security › Developer Mode** and turn it on. The phone restarts.
7. **Run it.** Choose your iPhone at the top of the Xcode window and press **⌘R**. The first build takes a few minutes.
8. **Trust yourself on the phone.** The first time, the iPhone says the developer isn't trusted. Open **Settings › General › VPN & Device Management**, tap your Apple ID, then **Trust**. Open Senpai again.

### Every 7 days

With a free Apple ID, the app stops opening after 7 days. Plug the iPhone into the Mac and press **⌘R** again; your progress stays. A paid Apple Developer Program membership makes builds last a year and lets you share through TestFlight.

### Try it in the simulator

Pick an iPhone simulator at the top of Xcode instead and press **⌘R**. The microphone and the free AI download need a real iPhone.

### Run the tests

Press **⌘U** in Xcode. The core logic also runs from Terminal with `swift test` in the project folder.

## If the build fails

Press **⌘5** to see the list of issues and click the first red one. Xcode often offers a **Fix** button. Then try **Product › Clean Build Folder** (⇧⌘K) and build again. If you're stuck, open an issue with the error text.

## Project layout

| Folder | What's in it |
|---|---|
| `JapaneseApp/` | The SwiftUI app: `App`, `Core` (logic), `Views`, `Resources` (lesson data) |
| `JapaneseAppTests/` | Unit tests |
| `ContentSource/` | The lesson sources and the scripts that build the JSON in `Resources` |
| `demo/` | The web version |
| `docs/` | The website (GitHub Pages), developer notes and reading checks |
| `LICENSES/` | Full licence texts |

To change lessons, edit `ContentSource` and run `node ContentSource/generate.js` (needs Node.js). See `docs/DEVELOPMENT.md` for more.

## Privacy

Progress, settings and your voice stay on the device. Speech is turned into text on the iPhone itself. The only internet use is the optional free AI download from Hugging Face. The full policy is in the app under Settings › Privacy and on the web at https://lightkamehamehaaa.github.io/senpai/privacy.html.

## Licence and credits

Senpai's code and content are under the MIT licence (see `LICENSE`). The kanji and kana stroke order data comes from KanjiVG by Ulrich Apel and stays under CC BY-SA 3.0. All third-party credits are in `CREDITS.md`.

Senpai is not affiliated with the JLPT organisers, any textbook publisher, or Apple.
