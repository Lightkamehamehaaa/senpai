# Jisho check: change log (18 December 2026)

How it was checked: the first 168 kanji (N5 and early N4) one at a time on jisho.org kanji pages, then every kanji and word against JMdict and KANJIDIC2, the dictionaries Jisho's pages come from. For each kanji: meaning, on'yomi, kun'yomi with okurigana, stroke count, JLPT level and both common words. Glosses and examples are our own words; nothing was copied.

## Results
- 842 kanji (before the additions below): every on'yomi and kun'yomi is in the dictionary; every stroke count matches; every word's kana matches.
- 951 vocab words: every reading matches. Three are set phrases the dictionary doesn't list as one entry (外国人向け, 春らしい, 胸がいっぱい); their readings are right.
- Meanings: 78 use different wording from Jisho; all checked by eye, none wrong.
- JLPT levels: Jisho still shows the old four-level lists, so 114 kanji sit one level apart (mostly our N2 against old level 1). Ours follow the current N5 to N2 study lists.

## Changes
| Kanji | What was wrong | What changed |
|---|---|---|
| 下 | kun written くだ(さい), a form of the verb | くだ(さる), example 下さい |
| 好 | kun written す(き), a form of the verb | す(く), example 好き |
| 天 | kun あめ had no everyday word | あま, example 天の川 |
| 達 | kun written (〜たち) | たち, example 私達 |
| 23 kanji (信 号 両 降 閉 内 交 科 形 返 利 米 細 暖 雪 化 活 変 府 産 季 節 涼) | taught twice, at N4 and again at N3 or N2 | kept once at N4, words merged |
| 間 花 魚 早 門 牛 | basic kanji missing from the course | added to N5 and N4 lessons |
| 器 暮 曇 燥 | two N2 lessons left short by the merge | added to Industry and Seasons |
| 242 readings | no example word | example word written for each; 2 rare on'yomi with no everyday word (鍋 カ, 靴 カ) taken out |

## Added later the same day: the untaught N3 and N2 kanji
- 274 kanji added: the 273 from Jisho's old level-2 list that had no lesson, plus 頃.
- Level: Jisho's old list doesn't split N3 from N2, so school grade decides. Grade 1 to 6 kanji (184) went to N3, the rest (90) to N2.
- N3: 29 new themed days in weeks 7 to 11, after the book-ordered weeks 1 to 6. N2: 18 new days of five in weeks 9 to 11. The earlier lessons keep their order.
- Each has a meaning, the common on'yomi and kun'yomi, two everyday words and an example word for every reading, all written for this app. Every reading, stroke count and word was checked against KANJIDIC2 and JMdict. Rare readings with no everyday word were left out (for example 静 ジョウ, 坂 ハン, 頃 ケイ).
- Stroke order: 160 of them already had KanjiVG files. The other 114 come from the KanjiVG data in the @madcat/kanjivg package (same licence); those files have no stroke numbers, so each number was placed next to the start of its stroke.
- Totals now: 1,116 kanji (N5 105, N4 203, N3 478, N2 330).

## Added later the same day: new features
- **Words tab:** every word by level and unit, with search across all levels, filters, a detail sheet and a Learn button per unit.
- **Welcome tour:** five pages for new learners, skippable, replayable from Settings. Returning learners never see it.
- **Button language:** most buttons were already English; the new setting swaps the Japanese headings and section switchers for English only.
- **Habits:** three daily goals, a stamp for each goal day, a hanko stamp book, a word of the day, and rest days earned by seven days in a row (up to two saved) that cover a missed day.
- **Weekly summary:** what was learned, how many reviews were remembered, what needs work and up to three next steps. An optional Sunday 6 pm reminder is a local notification that asks permission first. Everything is worked out on the device, so the privacy answer stays "Data Not Collected".
- **Kana practice sheets:** A4 PDF with stroke-numbered models, grey tracing boxes and empty boxes, shared through the share sheet to print or save. Apple Pencil or finger writing on the page on iPad. KanjiVG credit on every page.
- **Inspiration:** ideas only, from publicly known features of Duolingo, Anki, Drops, WaniKani and Bunpro. No code, art, mascots, names or wording copied; nothing decompiled or scraped. Rest days are earned, never bought; there are no hearts, gems, leagues, leaderboards or shop.
- **Fixed on the way:** the Review list crashed in the demo when a reversed card was missed.
- **Checks:** all earlier demo tests, 67 new checks and a full tap-through pass. The Swift code passes a syntax parser and has new unit tests, but has not been compiled, because no Mac was available.

## Added later the same day: fixes, intro, moving backgrounds and iOS 27
- **Practice sheets fixed:** two-kana sounds such as ぎょ and じゃ spilled out of their box. Each kana now gets its own box, and the pair is outlined together, so the small ょ keeps its size and place.
- **Bugs fixed:** the weekly reminder opened last week's summary on Sunday instead of this week's; starting a lesson from a word's sheet or the weekly summary could fail while the sheet was closing; the practice sheet preview redrew on every pen stroke; scrolling fought with Pencil writing; the sheet code would have stopped the Terminal test build on a Mac; a missing settings file for Button language was added.
- **Intro:** a note from one anime fan to another, with an original intro tune in a shamisen and koto style (miyako-bushi scale, made in code, no samples). Plays once for new learners, then the tour; replay and music switch in Settings.
- **Moving backgrounds:** a sky tint for dawn, day, dusk and night, and drifting petals, fireflies, maple leaves or snow by season, following Japan's seasons or the southern hemisphere's. Still under Reduce Motion, Low Power Mode or the Settings switch.
- **iOS 26 and iOS 27:** Liquid Glass buttons and panels, a tab bar that shrinks while scrolling, the iPad sidebar, resizable iPad windows with a comfortable reading width, and keyboard shortcuts. The minimum is now iOS 18 (every iPhone that ran iOS 17 can run iOS 18), so the newer tab code can be used. Build with Xcode 27 (Xcode 26 at least); from April 2027 the App Store asks for Xcode 27.
- **Checks:** all demo tests, 19 new checks, the 531-drill grammar pass and a full tap-through. Swift: syntax parser plus new unit tests; still not compiled, as no Mac was available.
