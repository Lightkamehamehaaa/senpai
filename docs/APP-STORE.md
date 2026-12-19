# App Store listing (draft)

Ready-to-paste text for App Store Connect, for when Senpai goes on the App Store or TestFlight. Check every line against the build you submit.

## Basics

- **Name (30 characters max):** Senpai: Learn Japanese. "Senpai" on its own is likely taken; search App Store Connect for the name before you commit to it.
- **Subtitle (30 max):** Kana, kanji and JLPT N5 to N2
- **Category:** Education. Secondary: Reference.
- **Price:** Free.
- **Age rating:** answer the questionnaire honestly. Free AI chat is on, so 13+ is the cautious choice.

## Promotional text (170 max)

Learn Japanese with a study deer: kana, 1,116 kanji, 951 words and 177 grammar points from N5 to N2, with speaking practice and an on-device AI tutor.

## Description

Senpai is a friendly way to learn Japanese, from your first hiragana to JLPT N2.

- Hiragana and katakana with stroke-order animations and printable practice sheets
- 1,116 kanji with on'yomi, kun'yomi and example words
- 951 words and 177 grammar points, grouped by theme, easier first
- Flashcards with smart spaced repetition, quizzes and grammar exercises
- N3 reading passages, short illustrated stories and an N5 mock test
- Furigana and rōmaji whenever you need them
- Speaking practice checked on your iPhone
- Chat with the study deer: guided chats on every iPhone, and free AI chat that runs on the phone itself
- Streaks, a study dot grid, stamps and a weekly summary

No accounts, no ads, no tracking. Your progress and your voice stay on your device.

JLPT levels describe difficulty only. Senpai is not affiliated with the JLPT organisers or any textbook publisher.

## Keywords (100 max, comma separated, no spaces)

japanese,jlpt,kanji,hiragana,katakana,kana,nihongo,flashcards,grammar,vocabulary,anime,study

## Screenshots to take

Take them in the simulator with ⌘S. App Store Connect lists the exact sizes it asks for; currently the largest iPhone (6.9-inch) and, if you keep iPad support, the 13-inch iPad.

1. Home with the study dot grid and today's goal
2. A word flashcard, with furigana on
3. Kanji stroke-order animation
4. A grammar point with its exercises
5. Speaking practice with the big mic
6. Chat with the deer
7. Kana practice sheet (iPad)

## App Privacy answers

Data Not Collected. Progress is stored on the device; speech is recognised on the device; the AI runs on the device; the weekly reminder is a local notification.

## Review notes

- The microphone and speech recognition are used only for speaking practice and voice chat, after the user taps the mic. Recognition is on-device only.
- On iPhones without Apple Intelligence, Settings offers an optional download of an open AI model (Qwen 3.5, Apache 2.0) from Hugging Face. It is model data run by code already in the app, not downloaded code. It downloads only on the user's tap and can be removed.
- AI chat is limited to Japanese practice and shows "AI replies can be wrong."
- Privacy policy URL: put the address where you host `docs/PRIVACY.md`, and the same address in `AppInfo.privacyPolicyURL` in `JapaneseApp/Views/LegalViews.swift`.
