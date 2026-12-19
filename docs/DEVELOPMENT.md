# Senpai · Learn Japanese · Nihongo (SwiftUI)

A native iPhone and iPad app for learning Japanese from JLPT N5 to N2:
hiragana and katakana lessons, kanji for every level with on'yomi and kun'yomi,
flashcards on bold colour cards, quizzes, grammar lessons with exercises, N3
reading practice, an N5 mock test, and spaced repetition based on the FSRS
algorithm with Anki-style answer buttons. Lessons follow the order of common
N5 to N2 courses. Every lesson has a reading help button for furigana and
rōmaji and a kanji-level setting, kanji have animated stroke order, words and
sentences can be spoken in Japanese, every screen has original Japanese-style
art, and finished quizzes and lessons are celebrated by the Senpai study deer
and sakura confetti, with gentle sounds and haptics. A Words tab lists every
word by level and unit with search, a short welcome tour starts new learners,
headings can be switched to English, daily goals, earned rest days and a hanko
stamp book keep the habit going, a weekly summary says what you learned and
what to do next, and the kana section prints A4 practice sheets that also work
with Apple Pencil on iPad. A short intro, a note from one anime fan to another
with an original shamisen and koto style tune, opens the app the first time, and
the backgrounds change with the time of day and the season. The app uses the
Liquid Glass look of iOS 26 and iOS 27, a sidebar on iPad, and keyboard
shortcuts.

## What's inside

| Part | Where |
| --- | --- |
| Xcode project (Xcode 26 or newer, Xcode 27 recommended; runs on iOS 18 and later) | `JapaneseApp.xcodeproj` |
| App code: models, content loading, FSRS scheduler, quiz builder, exercise checking, typed answers, kanji level, card colours, sound and haptics, saving | `JapaneseApp/Core` |
| Screens: intro, home and levels, words, welcome tour, kana and practice sheets, kanji, flashcards, quiz, grammar, reading, mock test, stats, weekly summary, stamp book, review, settings, stroke order, celebrations | `JapaneseApp/Views` |
| Content: 208 kana, 951 words, 177 grammar points, 1,116 kanji, each taught once (N5 105, N4 203, N3 478, N2 330), every reading with an example word, 36 N3 reading passages, a 43-question N5 mock test, furigana and rōmaji for 7,056 lines | `JapaneseApp/Resources/*.json` |
| Stroke order for 1,412 characters (all kana and kanji) (KanjiVG, CC BY-SA 3.0, kept in its own file) | `JapaneseApp/Resources/strokes.json` |
| Original pictures, backgrounds, the study deer mascot (pose pictures) and the app icon | `JapaneseApp/Assets.xcassets` |
| The intro tune, an original piece made for this app (`ContentSource/music.py` rebuilds it) | `JapaneseApp/Resources/intro-music.m4a` |
| Licence text for the KanjiVG data | `LICENSES/KanjiVG-CC-BY-SA-3.0.txt` |
| Unit tests | `JapaneseAppTests` |
| Run the core tests from Terminal | `Package.swift` |
| Editable content sources and the script that builds the JSON and pictures | `ContentSource` |
| The clickable web demo (open in any browser) | `demo/index.html` |
| Backup project recipe for XcodeGen | `project.yml` |

## First run on your Mac

1. Install **Xcode 27** (or Xcode 26 at least) from the Mac App Store and open it once so it can finish setting up.
2. Unzip this folder and double-click **`JapaneseApp.xcodeproj`** (not `Package.swift`).
3. In Xcode, click the blue **JapaneseApp** project at the top left, pick the **JapaneseApp** target, then **Signing & Capabilities**:
   - **Team:** choose your Apple ID (Xcode calls it a Personal Team; add it under Xcode › Settings › Accounts if it isn't listed).
   - **Bundle Identifier:** change `com.example.JapaneseApp` to something of your own, such as `com.yourname.JapaneseApp`.
4. At the top of the window choose an iPhone simulator (for example iPhone 17) and press **⌘R** to build and run.
5. Press **⌘U** to run the unit tests.

To run the app on your own iPhone, plug it in, pick it at the top of the window, and press ⌘R. The first time, iOS asks you to turn on Developer Mode and trust your Apple ID under Settings › General › VPN & Device Management. Haptics only work on a real iPhone, not in the simulator. Spoken Japanese uses the iPhone's Japanese voice; if it sounds robotic, download a better one under Settings › Accessibility › Spoken Content › Voices › Japanese.

### Tests from Terminal

The core logic (scheduler, quiz building, exercise checking, typed answers, kanji level, colours, sounds, content and saving) also runs as a Swift package:

```
cd path/to/japanese-app
swift test
```

### If the project won't open

`JapaneseApp.xcodeproj` uses the folder format from Xcode 16 onward. On an older Xcode, make the project with XcodeGen instead:

```
brew install xcodegen
xcodegen
```

## Syllabus and sources

Senpai uses its own order. Words are grouped into everyday themes (meeting people, numbers and time, places, daily life and so on), easier words first. Grammar points are grouped by what they do (wants and invitations, the te-form, reasons, if and when, looks and hearsay, polite speech), easier points first. Kanji are in our own themed lessons and days. The N3 reading course goes from short reading skills to everyday texts, notices and charts, then practice with the four public JLPT N3 reading question types. Every item keeps its id, so saved progress follows it whatever the order.

Every sentence, explanation, example word, reading passage, mock-test question and quiz was written for this project; no text, exercises, questions, passages or pictures were copied from any book, test or app. Kanji readings and common words are standard dictionary facts; meanings, notes and quizzes are our own.

Example sentences and stories are written the way people really talk: often casual (plain form, てる and ちゃう, よ and ね), with polite or keigo lines where the situation calls for it. Drills and the mock test keep the exam's polite style on purpose.

Each kanji shows its on'yomi (in katakana) and kun'yomi (in hiragana) separately, usually with an example word, typed for this project and checked with a dictionary tool.

This project is not affiliated with or endorsed by any textbook publisher, the JLPT organisers, or any other learning app. App names elsewhere in these notes only say where a general idea came from.

## How the app works

- **Kana:** hiragana and katakana in 20 lessons each, with an example word, a picture where one fits, and a tip for look-alikes. Each group has a lesson and a quiz.
- **Kanji:** an N5 / N4 / N3 / N2 switch. N5 and N4 kanji come in numbered lessons, N3 and N2 in weeks and days. Each kanji has its meaning, labelled on'yomi and kun'yomi rows with example words and a speaker button, two everyday words, and stroke order. The quiz feedback repeats the readings.
- **Word and kanji cards:** one big word or kanji per card on a bold colour from the traditional Japanese palette (藍, 朱, 若竹, 江戸紫, 浅葱, 紅梅, 鶯, 栗), with its level seal, reading and meaning in a tight block underneath. A card always keeps the same colour, so the colour becomes part of the memory. Every colour keeps white text at a contrast of at least 4.5 to 1. The back shows a small picture and one example sentence with the word highlighted in colour, the English, and speaker buttons for the word and the sentence.
- **Kanji level:** in Settings, choose かな, N5, N4, N3, N2 or All. Kanji above that level are written in kana everywhere, so every sentence stays readable. It works alongside the furigana and rōmaji button.
- **Reading help:** a ふりがな rōmaji button on every lesson, quiz and grammar screen. On "How do you read this?" questions it stays hidden, since the reading is the answer.
- **Spaced repetition (FSRS):** after each card, answer Again, Hard, Good or Easy; each button shows when the card will come back. New cards go through learning steps of 1 and 10 minutes, then into review, where the FSRS-4.5 model schedules each card for 90% recall. A forgotten card relearns after 10 minutes. Cards forgotten six times are marked Tricky. Quizzes and grammar practice feed the same scheduler.
- **Daily limits:** new cards a day (5, 10, 20 or 30) and reviews a day (50, 100 or 200), with a due count on the home screen. A lesson you pick yourself shows all its new cards.
- **Directions and typing:** cards can go Japanese → English, English → Japanese, or both. The two directions of one word never come up on the same day. An optional typed-answer mode accepts kana, katakana, kanji or rōmaji.
- **Pause and skip:** swipe a word in a level's list, or use the card's menu, to pause it or skip it until tomorrow.
- **Stats:** today's numbers, a 17-week heatmap, retention for young and mature cards over 30 days, card counts and a seven-day forecast.
- **Grammar:** pattern, meaning, how to form it, examples, common mistakes and three exercises per point.
- **Reading (N3):** four parts with original passages, each with questions and an English explanation for every answer, a tip, furigana on demand, and a bar chart for the information-search texts. Scores are saved.
- **Mock test (N5):** a timed paper in two sections, scored by vocabulary, grammar and reading, with explanations and a best score.
- **Feedback:** each has its own switch in Settings. Haptics: a light tap on flip, a soft buzz for right, a double tap for wrong, a stronger pulse for the deer and the confetti. Sound effects: an original bell and a wooden clack, made in code, quiet when the silent switch is on. Spoken Japanese: words, sentences and readings read aloud with the iPhone's Japanese voice.
- **Motion:** the study deer thinks and blinks beside each question, nods at a right answer and shakes its head at a wrong one, and cheers on the result screen. The goal ring fills up on Home and answer buttons give a small springy squeeze. All of it stays still when Reduce Motion is on.
- **The deer as tutor (`Core/Tutor.swift`, `Views/TutorViews.swift`):** on launch the app checks Apple's on-device model (Foundation Models, iOS 26+, Apple Intelligence on). Where it's ready, a wrong quiz or grammar answer gets a **Why?** button that asks the model for a short explanation built only from the app's own facts, and **Chat with the deer** offers free conversation at the learner's level with gentle corrections. Every other phone (older models, iOS 18 to 25, or Apple Intelligence off) gets the built-in versions: tips made from the word, reading and grammar notes (including small っ, long vowel and dakuten hints), and six guided chats where you pick a reply and see how natural it sounds. If the model fails mid-way, the app falls back to the built-in tip. Nothing leaves the phone.
- **Stroke order, celebrations:** unchanged from earlier versions, and both respect Reduce Motion.
- **Intro:** the first time the app opens, a short note from one anime fan to another plays over the art with the app's own tune, then the welcome tour starts. A speaker button turns the music off, and the music respects the ring switch. Settings › Look and sound can replay it or turn the music off. The words are in `IntroView.swift` (`IntroText`) so they're easy to change.
- **Moving backgrounds:** each screen's art gets a sky tint for dawn, day, dusk and night, and a light layer of drifting sakura petals in spring, fireflies in summer, maple leaves in autumn and snow in winter. Seasons follow Japan's calendar, or the southern hemisphere's (Settings › Look and sound › Seasons follow). The drifting stops when Reduce Motion or Low Power Mode is on, or when Moving backgrounds is off; the tint stays clear in the middle so text keeps its contrast.
- **iOS 26 and iOS 27 look:** bars, tab bars and sheets use Liquid Glass when built with Xcode 26 or later, the main buttons use the glass button styles, and the tab bar shrinks while you scroll. On iOS 18 the same screens fall back to the earlier look.
- **iPad:** the tabs become a sidebar that can be shown or hidden, the app works in resizable windows and every orientation, long screens keep a comfortable reading width on wide windows, and with a keyboard ⌘1 to ⌘5 switch tabs and ⌘, opens Settings (also listed in the iPadOS menu bar).
- **Words tab:** every word for a level, grouped by theme, with search (English, kana, kanji or rōmaji, across all levels), filters for new, learning, known and due, a detail sheet with the example sentence and a speaker button, and a Learn button per unit.
- **Welcome tour:** five short pages for new learners (what the app does, pick a level, how the four answer buttons work, a daily goal and heading language, and where everything is). It can be replayed from Settings.
- **Button language:** Settings › App › Button language switches the Japanese titles and section buttons (文法, 読解, かな and so on) to English only, for learners who want a plainer screen.
- **Habits:** three goals each day (your daily goal plus two that change with the date), a stamp on each day you reach your goal, a stamp book with a five-week calendar and milestones, a word of the day, and rest days: every seven days in a row earns one (up to two saved), and a saved rest day covers a missed day so the streak survives. Rest days are only earned, never bought.
- **Weekly summary:** each week from Monday: days studied, answers, how many reviews you remembered, stamps, what you learned (words, kana, kanji, grammar, readings), the items that need work, and up to three next steps with a button for each. An optional Sunday evening reminder opens it. It is a local notification that asks permission first; everything is worked out on the device.
- **Free downloadable AI (`Core/LocalModel.swift`, `Views/LocalModelViews.swift`):** on iPhones without Apple Intelligence, Settings › Free AI for this iPhone offers **Light** (Qwen 3.5 0.8B, about 620 MB, the default) or **Full** (Qwen 3.5 2B, about 1.3 GB, shown only on phones with 6 GB of memory or more). Nothing downloads until the learner taps; progress shows while it downloads, Cancel and Remove delete the files. It runs with [MLX Swift LM](https://github.com/ml-explore/mlx-swift-lm) 2.31 (added to the Xcode project as a Swift package) and becomes the second tier for Why? and free chat: Apple Intelligence first, then the download, then the built-in tips. It needs a real iPhone; the simulator hides it.
- **Speaking practice (`Core/SpeechMatch.swift`, `Views/SpeakingViews.swift`):** Home › Speaking practice gives 10 short example sentences at your level. Tap Listen, then the big mic, and say it. Apple's speech recogniser runs on the device only (`requiresOnDeviceRecognition`), and both sides are turned into rōmaji before comparing, so kanji or kana choices don't matter. Phones that can't recognise Japanese on the device get a "say it, then check yourself" version.
- **Free chat engine (`Core/DeerChat.swift`):** each turn sends the model the rules, the last 10 messages and the learner's newest message, so the deer answers what was just said (a request for recommendations gets an answer first, then one follow-up question) and sees what it already asked. On Apple Intelligence the reply comes back as a typed structure (reply, English, correction, why, reply ideas); the free Qwen model uses labelled lines. Before showing it, the app drops any "correction" that isn't a real change to the learner's own sentence, and asks once more if the reply repeats one of the deer's recent lines. Corrections show on the learner's bubble; reply ideas stay folded under a "Reply ideas" button. The hub has a Chat level picker (N5 to N2).
- **Talk to the deer by voice:** guided chats have a mic (the closest of the three replies counts) and a speaker to hear the deer; free chat has a mic and reads the deer's replies aloud (switch at the top right).
- **Study dot grid (`Core/StudyGrid.swift`, `Views/StudyGridView.swift`):** 12 weeks of study days as dots on Home, darker for bigger days, with rest days ringed.
- **Kana practice sheets:** in the kana section, pick hiragana or katakana, the rows and 0, 2 or 4 grey tracing boxes, then share an A4 PDF to print or save to Files. Each row has a model with stroke numbers, tracing copies and empty boxes with guide lines. On iPad, "Write on it" lets you practise on the page with Apple Pencil or a finger (writing stays on screen). Every page carries the KanjiVG credit.
- Progress is saved on the device as `progress.json` in Application Support. Progress from the older five-step scheduler is carried across on first launch. Settings use `UserDefaults`.

### Habit features: what inspired them, and how ours differ

These ideas come from publicly known features of popular learning apps. No code,
pictures, mascots, names, wording or sounds were taken, and nothing was
decompiled or scraped.

- **Duolingo:** a daily streak, a way to protect it, daily goals, reminders and
  celebrations. Ours: rest days are earned by studying seven days in a row and
  can never be bought; goals use plain words ("Finish a quiz") with no points
  currency; there are no hearts, gems, leagues, leaderboards or shop, and the
  reminder is weekly and optional. The study deer is our own character.
- **Anki:** scheduling, the heatmap and stats (see below).
- **Drops:** short sessions and a word of the day.
- **WaniKani and Bunpro:** level-by-level structure.
- **Our own:** a hanko stamp book, the weekly summary with next steps, and
  printable kana sheets with our own layout.

### What was taken from Anki, and what wasn't

Taken (ideas only, no Anki code; Anki is AGPL): the four answer buttons with
intervals, learning and relearning steps, FSRS scheduling, daily new and review
limits with a due count, leech flagging (Tricky), suspend (Pause) and bury
(Skip until tomorrow), both card directions with siblings spaced apart, typed
answers, and a stats screen with a heatmap, retention and a forecast.

Left out: custom decks and note types, filtered decks, add-ons, FSRS parameter
optimisation from your own history, deck option presets, and sync. They add
setup work that a guided course doesn't need.

## Adding or changing content

Edit the files in `ContentSource` (`vocab.js`, `grammar.js`, `kana.js`, `kanji.js`, `reading.js`, `mock.js`, `art.js`, `backgrounds.js`, `celebrate.js`), then run:

```
node ContentSource/generate.js
```

When you add or change Japanese text, rebuild the furigana and rōmaji first (needs `pip install fugashi unidic-lite cutlet`):

```
python3 ContentSource/ruby.py
node ContentSource/generate.js
```

For a new kanji, download its file from KanjiVG (`kanji/<5-digit hex code>.svg` at github.com/KanjiVG/kanjivg) into a folder with the others and run `python3 -I ContentSource/strokes.py <that folder> ContentSource/strokes.js`, then `generate.js`.

## Credits and licences

**Kanji stroke order:** from [KanjiVG](https://kanjivg.tagaini.net), copyright Ulrich Apel, under the [Creative Commons Attribution-Share Alike 3.0](https://creativecommons.org/licenses/by-sa/3.0/) licence. Only the stroke paths and number positions were kept, in `JapaneseApp/Resources/strokes.json` and `ContentSource/strokes.js`, which stay under CC BY-SA 3.0. The licence text is in `LICENSES/KanjiVG-CC-BY-SA-3.0.txt`. The app credits it in Settings › Credits, under every stroke order drawing and on every page of the kana practice sheets; keep all three.

A practical note, not legal advice: share-alike applies to the stroke data, not your app, because the data is a separate file loaded at run time. CC BY-SA 3.0 asks that the data isn't locked by technical measures, and App Store apps use FairPlay, so also publish the stroke file and its licence somewhere free (a website or public repository) to stay on the safe side, or ask the KanjiVG maintainer.

**Scheduling:** the FSRS-4.5 formulas and default weights come from the open [FSRS](https://github.com/open-spaced-repetition) project (open-spaced-repetition, MIT licence). The Swift code was written for this project from the published formulas; no FSRS or Anki code was copied. Credit is in Settings › Credits.

**Free AI:** Qwen 3.5 (0.8B and 2B) by the Qwen team, Apache License 2.0, in 4-bit MLX builds from the MLX Community on Hugging Face. The model is never bundled; learners download it on demand. It runs with MLX Swift LM (MIT) and swift-transformers (Apache 2.0). Licence texts are in `LICENSES/` and in `JapaneseApp/Resources/Licences/`, and the app shows them under Settings › Credits and licences. The privacy policy says that the download contacts Hugging Face; `PrivacyInfo.xcprivacy` declares the free-space check (reason E174.1).

**Sounds:** the bell, chime and clack are synthesised in code at run time for this project. No recordings are used.

**Intro music:** an original tune written for this project in the miyako-bushi scale, played by synthesised plucked strings in a shamisen and koto style over a low drone. `ContentSource/music.py` builds it from scratch (Python with NumPy, then ffmpeg to make the .m4a). No samples, recordings or existing melodies are used.

**Pictures, backgrounds and the study deer:** original drawings made for this project. None are based on existing anime, characters, studios, artworks, apps or brands. The card colours and layout take ideas from kanji and word apps, not their look.

## What was and wasn't checked

- Checked (latest round): the intro, its music button and replay, the moving backgrounds for every time of day and season, both hemispheres, the Moving backgrounds switch and Reduce Motion, with 19 more demo checks; the time of day and season logic has Swift unit tests too.
- Checked: the web demo end to end in a simulated browser (kana, kanji at all four levels with on'yomi and kun'yomi, every grammar exercise, reading, the mock test, the FSRS buttons and limits, both directions, typed answers, pause and skip, stats, the kanji level, colour cards, highlighted examples, the sound and speech switches); every kanji's readings (on'yomi in katakana, kun'yomi in hiragana, each example word contains the kanji); every reading and mock question's answer is among its options; furigana and rōmaji for all 7,056 lines; every kanji, kanji word and vocab reading against Jisho and its dictionaries (JMdict and KANJIDIC2); every card word fits on one line at iPhone SE and Pro Max widths; a 4,200-tap walk through every screen with no script errors or broken text; the new Words, tour, heading language, goals, rest days, stamp book, weekly summary and practice sheet features with 67 extra demo checks; every Swift file with a Swift syntax parser.
- Checked (voice and AI round): speaking practice, the dot grid, voice in chats and the free AI row in the demo, with 35 more checks; Swift unit tests for the model policy, speech matching and the grid. The MLX calls were written against the mlx-swift-lm 2.31.3 source.
- Not yet checked: compiling and running the Swift code, because no Mac or Xcode was available when this was written. Expect to fix small compiler messages on the first build. Haptics, sound and speech need a real iPhone to judge.

## Ideas for next steps

1. Build, run and fix anything Xcode reports.
2. Add an N4 mock test and N2 reading, following the same pattern.
3. Add a home or lock screen widget with the word of the day.
4. Make a layered app icon in Icon Composer (comes with Xcode 26 and later) so the icon gets the full Liquid Glass look.
5. Prepare App Store details: screenshots, description and privacy answers (the app collects no data; the weekly reminder is a local notification, speech is recognised on the device and the optional AI runs on the device, so none need a privacy label entry).
6. Try the free AI on a real iPhone without Apple Intelligence and check its Japanese explanations are good enough; if Full is noticeably better, consider making it the default on 8 GB phones.
