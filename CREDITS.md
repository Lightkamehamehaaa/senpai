# Credits and third-party notices

Senpai's own code, lesson text, example sentences, stories, chats, quizzes, mock-test questions, pictures, backgrounds, the deer character, sound effects and intro music were made for this project and are covered by the MIT licence in `LICENSE`. Everything else is listed here with its licence. Full licence texts are in `LICENSES/`.

## Included in this repository

| What | Where | Licence | What it asks |
|---|---|---|---|
| Kanji and kana stroke order data, adapted from [KanjiVG](https://kanjivg.tagaini.net) by Ulrich Apel | `JapaneseApp/Resources/strokes.json`, `ContentSource/strokes.js`, and the copies built into `demo/index.html` and `docs/demo/index.html` | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | Credit the author, link the licence, say what changed, and share changed versions of the data under the same licence. Changes: only the stroke paths and stroke-number positions were kept and repacked into one file. The app shows this credit in Settings › Credits, under every stroke-order drawing and on every page of the kana practice sheets. Keep all three. |
| FSRS-4.5 formulas and default weights, from [open-spaced-repetition](https://github.com/open-spaced-repetition) | `JapaneseApp/Core/SRSEngine.swift` (code written for this project from the published formulas) | MIT | Keep the notice: `LICENSES/FSRS-MIT.txt`. |

## Downloaded when you build (not in this repository)

Xcode fetches these Swift packages from GitHub. They are compiled into the app, so their notices ship inside it: `JapaneseApp/Resources/Licences/Third-party-notices-free-AI.txt` reproduces every licence, and the app shows them under Settings › Credits and licences.

| Package | Licence |
|---|---|
| [MLX Swift LM](https://github.com/ml-explore/mlx-swift-lm), [MLX Swift](https://github.com/ml-explore/mlx-swift), MLX, MLX C | MIT |
| [swift-transformers](https://github.com/huggingface/swift-transformers), swift-jinja, swift-huggingface | Apache 2.0 |
| Swift Collections, Swift Numerics, Swift Crypto | Apache 2.0 (Crypto includes BoringSSL notices) |
| yyjson | MIT |
| Libraries MLX itself uses (PocketFFT, metal-cpp, nlohmann json and others) | BSD, Apache 2.0, MIT; listed in the notices file |

If Xcode resolves a package that isn't in that notices file, add its licence before you share a build.

## Downloaded only if a learner chooses it (never in this repository or the app)

| What | Licence |
|---|---|
| Qwen 3.5 0.8B and 2B by the Qwen team (Alibaba Cloud), 4-bit MLX builds from the MLX Community on Hugging Face | Apache 2.0 |

The app offers this download only on iPhones without Apple Intelligence. Check the model pages still say Apache 2.0 before you release a build.

## Used to make the content, not shipped

- Readings were checked against Jisho and the dictionaries it draws on, JMdict and KANJIDIC2 by the Electronic Dictionary Research and Development Group ([CC BY-SA 4.0](https://www.edrdg.org/edrdg/licence.html)). Meanings, notes and examples are our own words; no dictionary text is copied.
- `ContentSource/ruby.py` uses [fugashi](https://github.com/polm/fugashi) with a UniDic dictionary to suggest readings while building furigana. Neither is included here; install them yourself if you rebuild the furigana.
- `ContentSource/music.py` builds the intro music from scratch with NumPy and ffmpeg. No samples or existing melodies are used.

## Names

JLPT levels (N5 to N2) are used only to describe difficulty. Senpai is not made, approved or endorsed by the Japan Foundation or Japan Educational Exchanges and Services, which run the Japanese-Language Proficiency Test, or by any textbook publisher or other learning app. Apple, iPhone, iPad, Xcode and Apple Intelligence are trademarks of Apple Inc., used here only to describe what the app runs on.
