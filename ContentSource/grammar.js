// Grammar points in Senpai's own order: grouped by what they do, easier points first. Every sentence, explanation and exercise is original.
// unit: the group a point belongs to. ex: [Japanese, kana reading, English, picture key or '']
// drills: fill = pick the word for the blank; choose = pick the correct sentence; order = tap tiles into order
const GRAMMAR=[
 {
  "id": "g-n5-01",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "〜は〜です",
  "mean": "X is Y (polite statement)",
  "img": "classroom",
  "form": [
   "Noun + は + Noun + です",
   "Negative: じゃありません (spoken) or ではありません (formal)",
   "Past: でした"
  ],
  "ex": [
   [
    "はじめまして。マリアです。大学の学生です。",
    "はじめまして。マリアです。だいがくのがくせいです。",
    "Nice to meet you. I'm Maria. I'm a university student.",
    "student"
   ],
   [
    "これは何ですか？あ、それは本ですよ。",
    "これはなんですか？あ、それはほんですよ。",
    "What's this? Oh, that's a book.",
    ""
   ],
   [
    "田中さんは先生じゃありません。学生ですよ。",
    "たなかさんはせんせいじゃありません。がくせいですよ。",
    "Tanaka-san isn't a teacher. She's a student.",
    "teacher"
   ]
  ],
  "mist": [
   "The particle は is written ha but said wa.",
   "Keep です at the end in polite speech: 私は学生 sounds unfinished to a stranger."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "私___学生です。",
    "a": "は",
    "o": [
     "は",
     "を",
     "に",
     "で"
    ],
    "en": "I am a student."
   },
   {
    "t": "choose",
    "en": "Tanaka-san is not a teacher.",
    "a": "田中さんは先生じゃありません。",
    "o": [
     "田中さんは先生じゃありません。",
     "田中さんは先生ありません。",
     "田中さんは先生をありません。",
     "田中さんは先生でしたありません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あの人は",
     "私の",
     "友達",
     "です"
    ],
    "en": "That person is my friend."
   }
  ]
 },
 {
  "id": "g-n5-11",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "〜も／〜の",
  "mean": "も = also, too; の links two nouns (my, of)",
  "img": "nametag",
  "form": [
   "Noun + も replaces は or が: 私も学生です",
   "Noun + の + Noun: 私の傘, 日本語の先生"
  ],
  "ex": [
   [
    "山田さんも会社員なんですか？私もです！",
    "やまださんもかいしゃいんなんですか？わたしもです！",
    "You're an office worker too, Yamada-san? So am I!"
   ],
   [
    "これ、兄の自転車なんだ。借りてきた。",
    "これ、あにのじてんしゃなんだ。かりてきた。",
    "This is my brother's bike. I borrowed it."
   ]
  ],
  "mist": [
   "も takes the place of は; don't say 私はも."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "リンさんは学生です。私___学生です。",
    "a": "も",
    "o": [
     "も",
     "の",
     "を",
     "へ"
    ],
    "en": "Lin-san is a student. I am a student too."
   },
   {
    "t": "choose",
    "en": "This is the teacher's pen.",
    "a": "これは先生のペンです。",
    "o": [
     "これは先生のペンです。",
     "これは先生もペンです。",
     "これは先生をペンです。",
     "これはペンの先生です。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あれは",
     "父の",
     "車",
     "です"
    ],
    "en": "That is my father's car."
   }
  ]
 },
 {
  "id": "g-n5-12",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "これ／それ／あれ・この／その／あの",
  "mean": "This, that, that over there",
  "img": "classroom",
  "form": [
   "これ・それ・あれ stand alone: これは辞書です",
   "この・その・あの need a noun after them: この辞書"
  ],
  "ex": [
   [
    "あ、それ私のノートです！",
    "あ、それわたしのノートです！",
    "Oh, that's my notebook!"
   ],
   [
    "あの建物は何ですか？あれは図書館ですよ。",
    "あのたてものはなんですか？あれはとしょかんですよ。",
    "What's that building? That's the library."
   ]
  ],
  "mist": [
   "この must have a noun after it: say この本は, not このは."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "___かばんはだれのですか。",
    "a": "この",
    "o": [
     "この",
     "これ",
     "ここ",
     "こちら"
    ],
    "en": "Whose bag is this?"
   },
   {
    "t": "choose",
    "en": "That over there is a hospital.",
    "a": "あれは病院です。",
    "o": [
     "あれは病院です。",
     "あのは病院です。",
     "あそこは病院のです。",
     "あれの病院です。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "その",
     "傘は",
     "私の",
     "です"
    ],
    "en": "That umbrella is mine."
   }
  ]
 },
 {
  "id": "g-n5-13",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "ここ／そこ／あそこ・どこ・いくら",
  "mean": "Here, there, where, how much",
  "img": "map",
  "form": [
   "Place + は + ここ／そこ／あそこ + です",
   "どこですか asks where; いくらですか asks the price"
  ],
  "ex": [
   [
    "すみません、トイレはどこですか？あそこです。",
    "すみません、トイレはどこですか？あそこです。",
    "Excuse me, where's the toilet? It's over there."
   ],
   [
    "すみません、このシャツ、いくらですか？",
    "すみません、このシャツ、いくらですか？",
    "Excuse me, how much is this shirt?"
   ]
  ],
  "mist": [
   "Use こちら for a polite \"this way\" when guiding a guest."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "駅は___ですか。",
    "a": "どこ",
    "o": [
     "どこ",
     "だれ",
     "なに",
     "いつ"
    ],
    "en": "Where is the station?"
   },
   {
    "t": "choose",
    "en": "How much is that bag?",
    "a": "そのかばんはいくらですか。",
    "o": [
     "そのかばんはいくらですか。",
     "そのかばんはどこですか。",
     "それかばんはいくらですか。",
     "そのかばんをいくらですか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "受付は",
     "あちら",
     "です"
    ],
    "en": "Reception is that way."
   }
  ]
 },
 {
  "id": "g-n5-05",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "〜があります／〜がいます",
  "mean": "There is (things) / there is (people and animals)",
  "img": "park",
  "form": [
   "Place + に + thing + が + あります",
   "Place + に + person or animal + が + います",
   "Events also use あります: テストがあります"
  ],
  "ex": [
   [
    "あ、机の上に本がありますよ。",
    "あ、つくえのうえにほんがありますよ。",
    "Oh, there's a book on the desk.",
    ""
   ],
   [
    "見て！庭に犬がいますよ。",
    "みて！にわにいぬがいますよ。",
    "Look! There's a dog in the garden.",
    "park"
   ],
   [
    "明日テストがあります。どうしよう…。",
    "あしたテストがあります。どうしよう…。",
    "I've got a test tomorrow. What do I do...",
    ""
   ]
  ],
  "mist": [
   "People and animals take います: 先生があります is wrong.",
   "Plants take あります even though they are alive."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "教室に学生が___。",
    "a": "います",
    "o": [
     "います",
     "あります",
     "です",
     "します"
    ],
    "en": "There are students in the classroom."
   },
   {
    "t": "choose",
    "en": "There is a bank near the station.",
    "a": "駅の近くに銀行があります。",
    "o": [
     "駅の近くに銀行があります。",
     "駅の近くに銀行がいます。",
     "駅の近くに銀行をあります。",
     "駅の近くに銀行にあります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "冷蔵庫に",
     "ジュースが",
     "あります"
    ],
    "en": "There is juice in the fridge.",
    "alts": [
     [
      "ジュースが",
      "冷蔵庫に",
      "あります"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-19",
  "lv": "n5",
  "unit": "Basic sentences",
  "pat": "上／下／中・〜や〜など",
  "mean": "Positions; A, B and so on",
  "img": "kitchen",
  "form": [
   "Thing + の + 上, 下, 中, 前, 後ろ, 隣 + に あります",
   "Noun や Noun (など): some examples, not all"
  ],
  "ex": [
   [
    "辞書ですか？机の上にありますよ。",
    "じしょですか？つくえのうえにありますよ。",
    "The dictionary? It's on the desk."
   ],
   [
    "冷蔵庫に卵や牛乳などがあるから、何か作れるよ。",
    "れいぞうこにたまごやぎゅうにゅうなどがあるから、なにかつくれるよ。",
    "There's eggs, milk and stuff in the fridge, so we can make something."
   ]
  ],
  "mist": [
   "や gives examples; と lists everything."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "猫はいすの___にいます。",
    "a": "下",
    "o": [
     "下",
     "中",
     "とき",
     "前に"
    ],
    "en": "The cat is under the chair."
   },
   {
    "t": "choose",
    "en": "There are apples, oranges and so on in the box.",
    "a": "箱の中にりんごやみかんなどがあります。",
    "o": [
     "箱の中にりんごやみかんなどがあります。",
     "箱の中をりんごやみかんなどがあります。",
     "箱の中にりんごもみかんなどがいます。",
     "箱の中でりんごやみかんなどあります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅の",
     "前に",
     "銀行が",
     "あります"
    ],
    "en": "There is a bank in front of the station."
   }
  ]
 },
 {
  "id": "g-n5-06",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜ます／〜ません／〜ました",
  "mean": "Polite verb endings: do, don't, did, didn't",
  "img": "study",
  "form": [
   "Stem + ます (do, will do)",
   "Stem + ません (don't)",
   "Stem + ました (did)",
   "Stem + ませんでした (didn't)",
   "食べる→食べます, 飲む→飲みます, する→します, 来る→来ます (きます)"
  ],
  "ex": [
   [
    "毎日ちょっとだけ運動します。",
    "まいにちちょっとだけうんどうします。",
    "I do a little exercise every day.",
    ""
   ],
   [
    "昨日は全然勉強しませんでした。",
    "きのうはぜんぜんべんきょうしませんでした。",
    "I didn't study at all yesterday.",
    "study"
   ],
   [
    "週末、久しぶりに映画を見ました。",
    "しゅうまつ、ひさしぶりにえいがをみました。",
    "I saw a movie at the weekend for the first time in ages.",
    "tv"
   ]
  ],
  "mist": [
   "来る becomes きます, not くます.",
   "The polite past negative is ませんでした."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "昨日、本を読み___。",
    "a": "ました",
    "o": [
     "ました",
     "ます",
     "ません",
     "ましょう"
    ],
    "en": "I read a book yesterday."
   },
   {
    "t": "choose",
    "en": "My friend came yesterday.",
    "a": "昨日、友達が来ました。",
    "o": [
     "昨日、友達が来ました。",
     "昨日、友達が来るました。",
     "昨日、友達が来ますた。",
     "昨日、友達が来ませんだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "今朝",
     "朝ご飯を",
     "食べませんでした"
    ],
    "en": "I didn't eat breakfast this morning.",
    "alts": [
     [
      "朝ご飯を",
      "今朝",
      "食べませんでした"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-02",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜を (object)",
  "mean": "Marks the thing an action is done to",
  "img": "eat",
  "form": [
   "Object + を + Verb",
   "を is said o"
  ],
  "ex": [
   [
    "のどが渇きました。水を飲みます。",
    "のどがかわきました。みずをのみます。",
    "I'm thirsty. I'll have some water.",
    "water"
   ],
   [
    "朝はいつもパンを食べます。",
    "あさはいつもパンをたべます。",
    "I always have bread in the morning.",
    "eat"
   ],
   [
    "今、日本語を勉強しています。楽しいです！",
    "いま、にほんごをべんきょうしています。たのしいです！",
    "I'm studying Japanese now. It's fun!",
    "study"
   ]
  ],
  "mist": [
   "Use を, not が, for what you eat or drink: 水が飲みます is wrong.",
   "あります and います never take を."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "テレビ___見ます。",
    "a": "を",
    "o": [
     "を",
     "に",
     "へ",
     "が"
    ],
    "en": "I watch TV."
   },
   {
    "t": "choose",
    "en": "I read a book.",
    "a": "本を読みます。",
    "o": [
     "本を読みます。",
     "本に読みます。",
     "本が読みます。",
     "本へ読みます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "毎朝",
     "コーヒーを",
     "飲みます"
    ],
    "en": "I drink coffee every morning.",
    "alts": [
     [
      "コーヒーを",
      "毎朝",
      "飲みます"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-03",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜に／〜へ (destination)",
  "mean": "To a place; に also marks a clock time",
  "img": "station",
  "form": [
   "Place + に or へ + 行く／来る／帰る",
   "へ is said e",
   "Time + に: 八時に (at eight)"
  ],
  "ex": [
   [
    "明日、学校に行きますか？",
    "あした、がっこうにいきますか？",
    "Are you going to school tomorrow?",
    "school"
   ],
   [
    "いつか日本へ行きたいです。",
    "いつかにほんへいきたいです。",
    "I want to go to Japan someday.",
    "airport"
   ],
   [
    "今日は八時に家に帰ります。",
    "きょうははちじにいえにかえります。",
    "I'll be home at eight today.",
    "clock"
   ]
  ],
  "mist": [
   "Don't use を for a destination: 学校を行きます is wrong.",
   "Words like 今日, 明日 and 毎日 take no に."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "来年、日本___行きます。",
    "a": "へ",
    "o": [
     "へ",
     "を",
     "で",
     "が"
    ],
    "en": "I am going to Japan next year."
   },
   {
    "t": "choose",
    "en": "I go home at seven.",
    "a": "七時に家に帰ります。",
    "o": [
     "七時に家に帰ります。",
     "七時で家に帰ります。",
     "七時を家に帰ります。",
     "七時家を帰ります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "明日",
     "友達と",
     "京都に",
     "行きます"
    ],
    "en": "Tomorrow I am going to Kyoto with a friend.",
    "alts": [
     [
      "友達と",
      "明日",
      "京都に",
      "行きます"
     ],
     [
      "明日",
      "京都に",
      "友達と",
      "行きます"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-04",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜で (place of action, means)",
  "mean": "Where an action happens, or what you use",
  "img": "train",
  "form": [
   "Place + で + action verb",
   "Tool or transport + で + verb"
  ],
  "ex": [
   [
    "いつも図書館で勉強します。静かですから。",
    "いつもとしょかんでべんきょうします。しずかですから。",
    "I always study at the library. It's quiet.",
    "study"
   ],
   [
    "駅までバスで行きますか？",
    "えきまでバスでいきますか？",
    "Are you taking the bus to the station?",
    "station"
   ],
   [
    "お箸で食べますか？フォークもありますよ。",
    "おはしでたべますか？フォークもありますよ。",
    "Will you eat with chopsticks? We have forks too.",
    "eat"
   ]
  ],
  "mist": [
   "Where something exists takes に: 公園に犬がいます, not 公園で.",
   "Where something is done takes で: 公園で遊びます."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "レストラン___昼ご飯を食べます。",
    "a": "で",
    "o": [
     "で",
     "に",
     "を",
     "へ"
    ],
    "en": "I eat lunch at a restaurant."
   },
   {
    "t": "choose",
    "en": "There is a cat in the park.",
    "a": "公園に猫がいます。",
    "o": [
     "公園に猫がいます。",
     "公園で猫がいます。",
     "公園を猫がいます。",
     "公園へ猫がいます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "電車で",
     "会社に",
     "行きます"
    ],
    "en": "I go to work by train.",
    "alts": [
     [
      "会社に",
      "電車で",
      "行きます"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-15",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜と (together with)・いつ",
  "mean": "と = with someone; いつ = when",
  "img": "friends",
  "form": [
   "Person + と + verb: 友達と行きます",
   "Alone: 一人で行きます",
   "いつ + verb + か: いつ来ますか"
  ],
  "ex": [
   [
    "日曜日、家族と動物園に行きました。パンダ、かわいかったです！",
    "にちようび、かぞくとどうぶつえんにいきました。パンダ、かわいかったです！",
    "On Sunday I went to the zoo with my family. The pandas were so cute!"
   ],
   [
    "いつ国へ帰りますか？",
    "いつくにへかえりますか？",
    "When are you going back home?"
   ]
  ],
  "mist": [
   "Alone is 一人で, not 一人と."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "昨日、姉___映画を見ました。",
    "a": "と",
    "o": [
     "と",
     "を",
     "が",
     "へ"
    ],
    "en": "Yesterday I saw a movie with my older sister."
   },
   {
    "t": "choose",
    "en": "When did you come to Japan?",
    "a": "いつ日本へ来ましたか。",
    "o": [
     "いつ日本へ来ましたか。",
     "いつに日本へ来ましたか。",
     "どこ日本へ来ましたか。",
     "いつ日本を来ましたか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "彼女と",
     "京都へ",
     "行きます"
    ],
    "en": "I will go to Kyoto with my girlfriend."
   }
  ]
 },
 {
  "id": "g-n5-14",
  "lv": "n5",
  "unit": "Particles and verbs",
  "pat": "〜時〜分・〜から〜まで・〜に (time)",
  "mean": "Telling time, from…until, at a time",
  "img": "clock",
  "form": [
   "〜時〜分です: 今、三時十分です",
   "Start から end まで",
   "A set time + に: 七時に起きます"
  ],
  "ex": [
   [
    "銀行は九時から三時までですよ。",
    "ぎんこうはくじからさんじまでですよ。",
    "The bank's open from nine till three."
   ],
   [
    "毎朝六時半に起きます。早いでしょう？",
    "まいあさろくじはんにおきます。はやいでしょう？",
    "I get up at six thirty every morning. Early, right?"
   ]
  ],
  "mist": [
   "Don't put に after 毎朝, 今日 or 明日: say 明日行きます."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "昼休みは十二時から一時___です。",
    "a": "まで",
    "o": [
     "まで",
     "から",
     "に",
     "で"
    ],
    "en": "Lunch break is from twelve until one."
   },
   {
    "t": "choose",
    "en": "I go to bed at eleven.",
    "a": "十一時に寝ます。",
    "o": [
     "十一時に寝ます。",
     "十一時で寝ます。",
     "十一時を寝ます。",
     "十一時まで寝ます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "授業は",
     "九時",
     "から",
     "です"
    ],
    "en": "Class starts at nine."
   }
  ]
 },
 {
  "id": "g-n5-07",
  "lv": "n5",
  "unit": "Describing",
  "pat": "い-adjectives and な-adjectives",
  "mean": "Describing things, now and in the past",
  "img": "weather",
  "form": [
   "い-adj: 高い → 高くない (not), 高かった (was)",
   "な-adj: 静か → 静かな公園 (before a noun), 静かじゃない, 静かでした",
   "いい → よくない, よかった"
  ],
  "ex": [
   [
    "わあ、この部屋、広いですね！",
    "わあ、このへや、ひろいですね！",
    "Wow, this room is so spacious!",
    "hotel"
   ],
   [
    "静かな公園ですね。気持ちいいです。",
    "しずかなこうえんですね。きもちいいです。",
    "What a quiet park. It feels nice.",
    "park"
   ],
   [
    "昨日は本当に寒かったですね。",
    "きのうはほんとうにさむかったですね。",
    "It was really cold yesterday, wasn't it?",
    "weather"
   ]
  ],
  "mist": [
   "寒いでした is wrong. Say 寒かったです.",
   "な-adjectives need な before a noun: きれいな公園, not きれい公園."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "きれい___花ですね。",
    "a": "な",
    "o": [
     "な",
     "の",
     "い",
     "に"
    ],
    "en": "What a pretty flower."
   },
   {
    "t": "choose",
    "en": "It was hot yesterday.",
    "a": "昨日は暑かったです。",
    "o": [
     "昨日は暑かったです。",
     "昨日は暑いでした。",
     "昨日は暑いだった。",
     "昨日は暑くでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あの",
     "レストランは",
     "とても",
     "おいしいです"
    ],
    "en": "That restaurant is very good."
   }
  ]
 },
 {
  "id": "g-n5-17",
  "lv": "n5",
  "unit": "Describing",
  "pat": "とても／あまり〜ない・〜が (but)",
  "mean": "Very, not very; but",
  "img": "weather",
  "form": [
   "とても + adjective: とても静かです",
   "あまり + negative: あまり高くないです",
   "Sentence が、sentence: 安いですが、おいしくないです"
  ],
  "ex": [
   [
    "この町はとても静かで、住みやすいです。",
    "このまちはとてもしずかで、すみやすいです。",
    "This town is very quiet and easy to live in."
   ],
   [
    "このカレー、ちょっと辛いですが、おいしいですよ。",
    "このカレー、ちょっとからいですが、おいしいですよ。",
    "This curry's a bit spicy, but it's good."
   ]
  ],
  "mist": [
   "あまり needs a negative ending: あまり好きじゃありません."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "今日は___寒くないです。",
    "a": "あまり",
    "o": [
     "あまり",
     "とても",
     "もう",
     "よく"
    ],
    "en": "It isn't very cold today."
   },
   {
    "t": "choose",
    "en": "The room is small, but clean.",
    "a": "部屋は狭いですが、きれいです。",
    "o": [
     "部屋は狭いですが、きれいです。",
     "部屋は狭いですと、きれいです。",
     "部屋は狭いが、きれいくないです。",
     "部屋はあまり狭いです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "富士山は",
     "とても",
     "高い",
     "山です"
    ],
    "en": "Mt. Fuji is a very tall mountain."
   }
  ]
 },
 {
  "id": "g-n5-21",
  "lv": "n5",
  "unit": "Describing",
  "pat": "Past adjectives・〜より・いちばん",
  "mean": "Was; more than; the most",
  "img": "mountain",
  "form": [
   "い-adj: 暑い → 暑かったです; いい → よかったです",
   "な-adj and nouns: 静かでした",
   "A は B より adj; 〜でいちばん adj"
  ],
  "ex": [
   [
    "昨日、めちゃくちゃ暑かったですね。",
    "きのう、めちゃくちゃあつかったですね。",
    "It was crazy hot yesterday, wasn't it?"
   ],
   [
    "東京は大阪より大きいですよ。",
    "とうきょうはおおさかよりおおきいですよ。",
    "Tokyo is bigger than Osaka."
   ],
   [
    "うちの家族の中で、料理がいちばん上手なのは母です。",
    "うちのかぞくのなかで、りょうりがいちばんじょうずなのはははです。",
    "In my family, my mum's the best cook."
   ]
  ],
  "mist": [
   "The past of いい is よかった, not いかった."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "旅行は楽し___です。",
    "a": "かった",
    "o": [
     "かった",
     "でした",
     "だった",
     "くて"
    ],
    "en": "The trip was fun."
   },
   {
    "t": "choose",
    "en": "The train is faster than the bus.",
    "a": "電車はバスより速いです。",
    "o": [
     "電車はバスより速いです。",
     "電車よりバスは速いです。",
     "電車はバスほど速いです。",
     "電車はバスでいちばん速いです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "スポーツで",
     "何が",
     "いちばん",
     "好きですか"
    ],
    "en": "Which sport do you like best?"
   }
  ]
 },
 {
  "id": "g-n5-20",
  "lv": "n5",
  "unit": "Describing",
  "pat": "Counters・〜だけ",
  "mean": "How many; only",
  "img": "cafe",
  "form": [
   "Small things: 一つ, 二つ… 十; people: 一人, 二人, 三人",
   "Noun を counter verb: りんごを三つ買いました",
   "Number + だけ = only that many"
  ],
  "ex": [
   [
    "すみません、コーヒーを二つお願いします。",
    "すみません、コーヒーをふたつおねがいします。",
    "Excuse me, two coffees, please."
   ],
   [
    "今日のクラス、学生が五人だけでした。",
    "きょうのクラス、がくせいがごにんだけでした。",
    "There were only five students in class today."
   ]
  ],
  "mist": [
   "One person is ひとり and two is ふたり, not いちにん or ににん."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "卵を___買いました。",
    "a": "六つ",
    "o": [
     "六つ",
     "六人",
     "六時",
     "六日"
    ],
    "en": "I bought six eggs."
   },
   {
    "t": "choose",
    "en": "I have only one brother.",
    "a": "兄弟は一人だけです。",
    "o": [
     "兄弟は一人だけです。",
     "兄弟は一つだけです。",
     "兄弟はだけ一人です。",
     "兄弟を一人だけです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "切手を",
     "五枚",
     "ください"
    ],
    "en": "Five stamps, please."
   }
  ]
 },
 {
  "id": "g-n5-18",
  "lv": "n5",
  "unit": "Describing",
  "pat": "〜が好きです／上手です・〜から (because)",
  "mean": "Likes and skills take が; から gives a reason",
  "img": "study",
  "form": [
   "Noun + が + 好き・嫌い・上手・下手・わかります",
   "Reason + から、result: 時間がありませんから、行きません"
  ],
  "ex": [
   [
    "日本の音楽が好きです。特にアニメの歌が！",
    "にほんのおんがくがすきです。とくにアニメのうたが！",
    "I like Japanese music. Especially anime songs!"
   ],
   [
    "今月はお金がありませんから、旅行はやめます。",
    "こんげつはおかねがありませんから、りょこうはやめます。",
    "I don't have any money this month, so I'm skipping the trip."
   ]
  ],
  "mist": [
   "Say 料理が上手です, not 料理を上手です."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "兄はテニス___上手です。",
    "a": "が",
    "o": [
     "が",
     "を",
     "に",
     "で"
    ],
    "en": "My older brother is good at tennis."
   },
   {
    "t": "choose",
    "en": "I'm busy, so I can't come.",
    "a": "忙しいですから、行けません。",
    "o": [
     "忙しいですから、行けません。",
     "忙しいから、ですから行けません。",
     "行けませんから、忙しいです。",
     "忙しいですが、行けません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "私は",
     "魚が",
     "嫌いです"
    ],
    "en": "I dislike fish."
   }
  ]
 },
 {
  "id": "g-n5-08",
  "lv": "n5",
  "unit": "Wants and invitations",
  "pat": "〜たいです",
  "mean": "I want to do",
  "img": "airport",
  "form": [
   "Stem + たい: 行く → 行きたい",
   "Works like an い-adjective: たくない (don't want), たかった (wanted)",
   "The object can take を or が"
  ],
  "ex": [
   [
    "いつか日本に行きたいです。",
    "いつかにほんにいきたいです。",
    "I want to go to Japan someday.",
    "airport"
   ],
   [
    "あー、冷たい水が飲みたい！",
    "あー、つめたいみずがのみたい！",
    "Ugh, I want some cold water!",
    "water"
   ],
   [
    "今日はもう何もしたくない…。",
    "きょうはもうなにもしたくない…。",
    "I don't want to do anything else today...",
    ""
   ]
  ],
  "mist": [
   "Use the stem: 行くたい is wrong, 行きたい is right.",
   "たい is for your own wishes. For someone else, use 〜たがっています."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "すしが食べ___です。",
    "a": "たい",
    "o": [
     "たい",
     "ます",
     "ない",
     "て"
    ],
    "en": "I want to eat sushi."
   },
   {
    "t": "choose",
    "en": "I want to buy a new phone.",
    "a": "新しいスマホを買いたいです。",
    "o": [
     "新しいスマホを買いたいです。",
     "新しいスマホを買うたいです。",
     "新しいスマホを買いますたい。",
     "新しいスマホを買ってたいです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "夏休みに",
     "沖縄へ",
     "行きたいです"
    ],
    "en": "I want to go to Okinawa in the summer holidays.",
    "alts": [
     [
      "沖縄へ",
      "夏休みに",
      "行きたいです"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n5-22",
  "lv": "n5",
  "unit": "Wants and invitations",
  "pat": "〜が欲しい・〜に行きます (purpose)",
  "mean": "Want a thing; go to do",
  "img": "station",
  "form": [
   "Noun + が欲しいです",
   "Verb stem + に + 行く／来る／帰る: 買い物に行きます"
  ],
  "ex": [
   [
    "新しいパソコンが欲しいなあ。",
    "あたらしいパソコンがほしいなあ。",
    "I really want a new computer."
   ],
   [
    "ちょっとデパートに靴を買いに行ってきます。",
    "ちょっとデパートにくつをかいにいってきます。",
    "I'm just going to the department store to buy some shoes."
   ]
  ],
  "mist": [
   "欲しい is for things; for actions use 〜たい."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "公園へ写真を撮り___行きました。",
    "a": "に",
    "o": [
     "に",
     "で",
     "を",
     "と"
    ],
    "en": "I went to the park to take photos."
   },
   {
    "t": "choose",
    "en": "I want a car.",
    "a": "車が欲しいです。",
    "o": [
     "車が欲しいです。",
     "車を欲しいたいです。",
     "車に欲しいです。",
     "車が欲しいに行きます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "日本へ",
     "日本語を",
     "勉強しに",
     "来ました"
    ],
    "en": "I came to Japan to study Japanese."
   }
  ]
 },
 {
  "id": "g-n5-10",
  "lv": "n5",
  "unit": "Wants and invitations",
  "pat": "〜ましょう／〜ませんか",
  "mean": "Let's… / Would you like to…?",
  "img": "cafe",
  "form": [
   "Stem + ましょう (let's)",
   "Stem + ませんか (would you like to, a polite invitation)",
   "Stem + ましょうか (shall we, shall I)"
  ],
  "ex": [
   [
    "お腹すきましたね。一緒にお昼を食べましょう。",
    "おなかすきましたね。いっしょにおひるをたべましょう。",
    "I'm hungry. Let's have lunch together.",
    "eat"
   ],
   [
    "今度の週末、映画を見に行きませんか？",
    "こんどのしゅうまつ、えいがをみにいきませんか？",
    "Would you like to go see a movie this weekend?",
    "friends"
   ],
   [
    "ちょっと疲れましたね。少し休みましょうか。",
    "ちょっとつかれましたね。すこしやすみましょうか。",
    "I'm a bit tired. Shall we take a break?",
    "cafe"
   ]
  ],
  "mist": [
   "Here ませんか is an invitation, not a negative question.",
   "Accept with いいですね. Decline softly with ちょっと…, not a plain いいえ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "一緒に帰り___。",
    "a": "ましょう",
    "o": [
     "ましょう",
     "ません",
     "ました",
     "たい"
    ],
    "en": "Let's go home together."
   },
   {
    "t": "choose",
    "en": "Would you like to have coffee together?",
    "a": "一緒にコーヒーを飲みませんか。",
    "o": [
     "一緒にコーヒーを飲みませんか。",
     "一緒にコーヒーを飲みましょうですか。",
     "一緒にコーヒーを飲むませんか。",
     "一緒にコーヒーを飲みませんでしたか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅の",
     "前で",
     "会いましょう"
    ],
    "en": "Let's meet in front of the station."
   }
  ]
 },
 {
  "id": "g-n5-37",
  "lv": "n5",
  "unit": "Wants and invitations",
  "pat": "だれか・なにか・どこか／でも (but)",
  "mean": "Someone, something, somewhere; but",
  "img": "friends",
  "form": [
   "Question word + か = some: だれか someone, なにか something, どこか somewhere, いつか some day",
   "With a negative use も instead: だれも, なにも, どこも",
   "でも at the start of a sentence means but or however"
  ],
  "ex": [
   [
    "あ、だれか来ましたよ。",
    "あ、だれかきましたよ。",
    "Oh, someone's here."
   ],
   [
    "何か飲みませんか？",
    "なにかのみませんか？",
    "Would you like something to drink?"
   ],
   [
    "日曜日、どこか行きましたか？",
    "にちようび、どこかいきましたか？",
    "Did you go anywhere on Sunday?"
   ],
   [
    "この店、安いです。でも、ちょっと遠いんですよね。",
    "このみせ、やすいです。でも、ちょっととおいんですよね。",
    "This shop is cheap. But it's a bit far."
   ]
  ],
  "mist": [
   "なにかありますか asks if there is anything. なにもありません answers that there is nothing. Do not say なにかありません."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "のどがかわきました。___飲みたいです。",
    "a": "なにか",
    "o": [
     "なにか",
     "なにも",
     "だれか",
     "どこか"
    ],
    "en": "I am thirsty. I want something to drink."
   },
   {
    "t": "choose",
    "en": "Nobody was in the room.",
    "a": "部屋にだれもいませんでした。",
    "o": [
     "部屋にだれもいませんでした。",
     "部屋にだれかいませんでした。",
     "部屋になにもいませんでした。",
     "部屋にどこもいませんでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "夏休みに",
     "どこか",
     "行きたいです"
    ],
    "en": "I want to go somewhere in the summer holidays."
   }
  ]
 },
 {
  "id": "g-n5-16",
  "lv": "n5",
  "unit": "Wants and invitations",
  "pat": "あげます／もらいます・もう〜ました",
  "mean": "Give and receive; already did",
  "img": "package",
  "form": [
   "Giver は receiver に thing を あげます",
   "Receiver は giver に／から thing を もらいます",
   "もう + past: もう食べました; not yet: まだです"
  ],
  "ex": [
   [
    "妹の誕生日に、本をあげました。",
    "いもうとのたんじょうびに、ほんをあげました。",
    "I gave my little sister a book for her birthday."
   ],
   [
    "もう宿題、やりましたか？",
    "もうしゅくだい、やりましたか？",
    "Have you done your homework yet?"
   ]
  ],
  "mist": [
   "Answer \"not yet\" with いいえ、まだです, not まだしませんでした."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "友達___花をもらいました。",
    "a": "から",
    "o": [
     "から",
     "を",
     "で",
     "も"
    ],
    "en": "I got flowers from a friend."
   },
   {
    "t": "choose",
    "en": "Have you already bought the tickets? No, not yet.",
    "a": "もう切符を買いましたか。いいえ、まだです。",
    "o": [
     "もう切符を買いましたか。いいえ、まだです。",
     "もう切符を買いましたか。いいえ、もうです。",
     "まだ切符を買いましたか。はい、まだです。",
     "もう切符を買いますか。いいえ、まだでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "父に",
     "ネクタイを",
     "あげました"
    ],
    "en": "I gave my father a tie."
   }
  ]
 },
 {
  "id": "g-n5-09",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜てください",
  "mean": "Please do",
  "img": "teacher",
  "form": [
   "Te-form + ください",
   "書く→書いて, 待つ→待って, 話す→話して, 食べる→食べて",
   "行く→行って is an exception"
  ],
  "ex": [
   [
    "ここにお名前を書いてください。",
    "ここにおなまえをかいてください。",
    "Please write your name here.",
    "nametag"
   ],
   [
    "ちょっと待ってください！すぐ行きます。",
    "ちょっとまってください！すぐいきます。",
    "Hang on a moment! I'll be right there.",
    "clock"
   ],
   [
    "すみません、もう少しゆっくり話してください。",
    "すみません、もうすこしゆっくりはなしてください。",
    "Sorry, could you speak a little more slowly?",
    "teacher"
   ]
  ],
  "mist": [
   "行く becomes 行って, not 行いて.",
   "Don't drop the て: 待ちください is wrong (お待ちください is a separate polite phrase)."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "窓を開け___ください。",
    "a": "て",
    "o": [
     "て",
     "た",
     "に",
     "ない"
    ],
    "en": "Please open the window."
   },
   {
    "t": "choose",
    "en": "Please wait here.",
    "a": "ここで待ってください。",
    "o": [
     "ここで待ってください。",
     "ここで待ちてください。",
     "ここで待ってくださいます。",
     "ここで待ったください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "もう",
     "一度",
     "言ってください"
    ],
    "en": "Please say it once more."
   }
  ]
 },
 {
  "id": "g-n5-23",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜ています (now)・〜ましょうか",
  "mean": "Is doing right now; shall I…?",
  "img": "tv",
  "form": [
   "て-form + います: 今、雨が降っています",
   "Verb stem + ましょうか: 窓を開けましょうか"
  ],
  "ex": [
   [
    "弟は部屋でゲームをしています。",
    "おとうとはへやでゲームをしています。",
    "My little brother's playing games in his room."
   ],
   [
    "重そうですね。荷物、持ちましょうか？",
    "じゅうそうですね。にもつ、もちましょうか？",
    "That looks heavy. Shall I carry your bags?"
   ]
  ],
  "mist": [
   "ましょうか offers help; ませんか invites someone."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "今、ご飯を食べ___。",
    "a": "ています",
    "o": [
     "ています",
     "てください",
     "ましょう",
     "たいです"
    ],
    "en": "I am eating now."
   },
   {
    "t": "choose",
    "en": "Shall I call a taxi?",
    "a": "タクシーを呼びましょうか。",
    "o": [
     "タクシーを呼びましょうか。",
     "タクシーを呼んでいますか。",
     "タクシーを呼びませんでした。",
     "タクシーを呼びたいですか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "子どもたちが",
     "公園で",
     "遊んでいます"
    ],
    "en": "The children are playing in the park."
   }
  ]
 },
 {
  "id": "g-n5-34",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜ています (state, job, habit)",
  "mean": "Lives in, knows, works as",
  "img": "office",
  "form": [
   "住んでいます, 知っています, 持っています describe a state that continues",
   "〜で働いています / 〜を教えています say what someone does for a living",
   "Negative of 知っています is 知りません"
  ],
  "ex": [
   [
    "姉は大阪に住んでいます。",
    "あねはおおさかにすんでいます。",
    "My older sister lives in Osaka."
   ],
   [
    "父は銀行で働いています。",
    "ちちはぎんこうではたらいています。",
    "My dad works at a bank."
   ],
   [
    "田中さんの電話番号、知っていますか？",
    "たなかさんのでんわばんごう、しっていますか？",
    "Do you know Tanaka-san's phone number?"
   ]
  ],
  "mist": [
   "Say 知りません, not 知っていません."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "兄は車を二台持って___。",
    "a": "います",
    "o": [
     "います",
     "あります",
     "ください",
     "みます"
    ],
    "en": "My older brother owns two cars."
   },
   {
    "t": "choose",
    "en": "I don't know that person.",
    "a": "あの人は知りません。",
    "o": [
     "あの人は知りません。",
     "あの人は知っていません。",
     "あの人は知らないです。",
     "あの人は知りませんでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "リーさんは",
     "大学で",
     "英語を",
     "教えています"
    ],
    "en": "Ms Lee teaches English at a university."
   }
  ]
 },
 {
  "id": "g-n5-24",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜て、〜て・〜てから",
  "mean": "Linking actions; after doing",
  "img": "eat",
  "form": [
   "て-form joins actions in order: 起きて、顔を洗って、出かけます",
   "い-adj くて, な-adj で: 安くて、便利です",
   "て-form + から = after doing"
  ],
  "ex": [
   [
    "朝ご飯を食べて、歯をみがいて、会社に行きます。",
    "あさごはんをたべて、はをみがいて、かいしゃにいきます。",
    "I have breakfast, brush my teeth and head to work."
   ],
   [
    "仕事が終わってから、ジムに行きます。",
    "しごとがおわってから、ジムにいきます。",
    "I go to the gym after work."
   ],
   [
    "この店、安くて、おいしいんですよ。",
    "このみせ、やすくて、おいしいんですよ。",
    "This place is cheap, and the food's good."
   ]
  ],
  "mist": [
   "い-adjectives link with くて: 大きくて, not 大きいで."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "手を洗っ___、食べてください。",
    "a": "てから",
    "o": [
     "てから",
     "たから",
     "ないで",
     "ても"
    ],
    "en": "Please eat after washing your hands."
   },
   {
    "t": "choose",
    "en": "My room is small and dark.",
    "a": "私の部屋は狭くて、暗いです。",
    "o": [
     "私の部屋は狭くて、暗いです。",
     "私の部屋は狭いで、暗いです。",
     "私の部屋は狭くで、暗いです。",
     "私の部屋は狭いて、暗いです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅で",
     "電車を降りて",
     "バスに",
     "乗ります"
    ],
    "en": "I get off the train at the station and take a bus."
   }
  ]
 },
 {
  "id": "g-n5-33",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜てもいいです・〜てはいけません",
  "mean": "You may; you must not",
  "img": "classroom",
  "form": [
   "て-form + もいいです = you may (permission)",
   "て-form + はいけません = you must not (a rule)",
   "Ask with 〜てもいいですか"
  ],
  "ex": [
   [
    "すみません、ここで写真を撮ってもいいですか？",
    "すみません、ここでしゃしんをとってもいいですか？",
    "Excuse me, is it okay to take photos here?"
   ],
   [
    "教室で食べてはいけませんよ。",
    "きょうしつでたべてはいけませんよ。",
    "You're not allowed to eat in the classroom."
   ],
   [
    "この辞書、使ってもいいですよ。",
    "このじしょ、つかってもいいですよ。",
    "You can use this dictionary."
   ]
  ],
  "mist": [
   "Answer 〜てもいいですか with ええ、いいですよ or すみません、ちょっと…. A flat はい、いけません sounds rude."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "図書館で電話をかけて___。",
    "a": "はいけません",
    "o": [
     "はいけません",
     "もいいです",
     "ください",
     "います"
    ],
    "en": "You must not make phone calls in the library."
   },
   {
    "t": "choose",
    "en": "May I open the window?",
    "a": "窓を開けてもいいですか。",
    "o": [
     "窓を開けてもいいですか。",
     "窓を開けるもいいですか。",
     "窓を開けてはいいですか。",
     "窓を開けてもいけませんか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この",
     "ペンを",
     "借りても",
     "いいですか"
    ],
    "en": "May I borrow this pen?"
   }
  ]
 },
 {
  "id": "g-n5-25",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "〜ないでください・〜なくてもいいです",
  "mean": "Please don't; you don't have to",
  "img": "park",
  "form": [
   "ない-form: 行く → 行かない, 食べる → 食べない, する → しない",
   "ない-form + でください: please don't",
   "ない-form minus い + くてもいいです: no need to"
  ],
  "ex": [
   [
    "すみません、ここで写真を撮らないでください。",
    "すみません、ここでしゃしんをとらないでください。",
    "Sorry, please don't take photos here."
   ],
   [
    "明日は来なくてもいいですよ。ゆっくり休んでください。",
    "あしたはこなくてもいいですよ。ゆっくりやすんでください。",
    "You don't have to come tomorrow. Get some rest."
   ]
  ],
  "mist": [
   "The ない-form of ある is just ない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "心配し___ください。",
    "a": "ないで",
    "o": [
     "ないで",
     "なくて",
     "ないと",
     "なくても"
    ],
    "en": "Please don't worry."
   },
   {
    "t": "choose",
    "en": "You don't have to take your shoes off.",
    "a": "靴を脱がなくてもいいです。",
    "o": [
     "靴を脱がなくてもいいです。",
     "靴を脱がないでもいいです。",
     "靴を脱がなくていけません。",
     "靴を脱いでくださいません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この部屋に",
     "入らないで",
     "ください"
    ],
    "en": "Please don't enter this room."
   }
  ]
 },
 {
  "id": "g-n5-31",
  "lv": "n5",
  "unit": "The te-form",
  "pat": "くれます・〜てあげます／〜てもらいます／〜てくれます",
  "mean": "Giving to me; doing favours",
  "img": "friends",
  "form": [
   "Someone gives to me: 友達が私にくれました",
   "て-form + あげる (I do for others), もらう (I get done), くれる (done for me)"
  ],
  "ex": [
   [
    "母がこのセーターを買ってくれたんです。",
    "ははがこのセーターをかってくれたんです。",
    "My mum bought me this sweater."
   ],
   [
    "同僚に仕事を手伝ってもらいました。助かりました！",
    "どうりょうにしごとをてつだってもらいました。たすかりました！",
    "A coworker helped me with my work. It was a lifesaver!"
   ]
  ],
  "mist": [
   "Never use あげる when someone gives to you; use くれる."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "先輩が駅まで送って___。",
    "a": "くれました",
    "o": [
     "くれました",
     "あげました",
     "もらいました",
     "やりました"
    ],
    "en": "My senior drove me to the station."
   },
   {
    "t": "choose",
    "en": "I lent my umbrella to my friend.",
    "a": "友達に傘を貸してあげました。",
    "o": [
     "友達に傘を貸してあげました。",
     "友達に傘を貸してくれました。",
     "友達が傘を貸してあげました。",
     "友達に傘を貸してもらいました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "兄に",
     "宿題を",
     "見てもらいました"
    ],
    "en": "I had my older brother look at my homework."
   }
  ]
 },
 {
  "id": "g-n5-28",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "普通形",
  "mean": "The everyday style used with friends",
  "img": "friends",
  "form": [
   "です → だ; ます → dictionary form; ません → ない; ました → た",
   "Questions drop か and rise: 行く？"
  ],
  "ex": [
   [
    "明日、ひま？",
    "あした、ひま？",
    "You free tomorrow?"
   ],
   [
    "うん、何も予定ないよ。どうしたの？",
    "うん、なにもよていないよ。どうしたの？",
    "Yeah, I've got nothing on. Why?"
   ]
  ],
  "mist": [
   "い-adjectives drop です without adding だ: 高い, not 高いだ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "昨日、映画を見___。",
    "a": "た",
    "o": [
     "た",
     "だ",
     "る",
     "ない"
    ],
    "en": "I watched a movie yesterday."
   },
   {
    "t": "choose",
    "en": "This ramen is tasty. (casual)",
    "a": "このラーメン、おいしい。",
    "o": [
     "このラーメン、おいしい。",
     "このラーメン、おいしいだ。",
     "このラーメン、おいしいだった。",
     "このラーメン、おいしくだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "一緒に",
     "コーヒー",
     "飲まない？"
    ],
    "en": "Want to get a coffee together?"
   }
  ]
 },
 {
  "id": "g-n5-26",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "〜ことができます・〜まえに",
  "mean": "Can do; before doing",
  "img": "card",
  "form": [
   "Dictionary form + ことができます: 泳ぐことができます",
   "Noun + ができます: 日本語ができます",
   "Dictionary form + まえに; noun + のまえに"
  ],
  "ex": [
   [
    "このカードで切符を買うことができますよ。",
    "このカードできっぷをかうことができますよ。",
    "You can buy tickets with this card."
   ],
   [
    "寝るまえに、ちょっと本を読みます。",
    "ねるまえに、ちょっとほんをよみます。",
    "I read a bit before I go to bed."
   ]
  ],
  "mist": [
   "まえに takes the dictionary form even for past events: 来るまえに."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "食事の___、手を洗います。",
    "a": "まえに",
    "o": [
     "まえに",
     "あとで",
     "とき",
     "から"
    ],
    "en": "I wash my hands before eating."
   },
   {
    "t": "choose",
    "en": "I can play the piano.",
    "a": "ピアノを弾くことができます。",
    "o": [
     "ピアノを弾くことができます。",
     "ピアノを弾きことができます。",
     "ピアノを弾いてことができます。",
     "ピアノが弾くできます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "日本へ",
     "来るまえに",
     "少し",
     "勉強しました"
    ],
    "en": "I studied a little before coming to Japan."
   }
  ]
 },
 {
  "id": "g-n5-27",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "〜たり〜たりします・〜くなります／になります",
  "mean": "Things like A and B; to become",
  "img": "calendar",
  "form": [
   "た-form + り, た-form + り + します: examples of actions",
   "い-adj く + なります; な-adj and nouns に + なります"
  ],
  "ex": [
   [
    "週末は掃除をしたり、買い物に行ったりします。",
    "しゅうまつはそうじをしたり、かいものにいったりします。",
    "At the weekend I do things like cleaning and going shopping."
   ],
   [
    "だんだん寒くなってきましたね。",
    "だんだんさむくなってきましたね。",
    "It's slowly getting colder, isn't it?"
   ]
  ],
  "mist": [
   "End the list with します: 見たり、読んだりします."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "部屋がきれい___なりました。",
    "a": "に",
    "o": [
     "に",
     "く",
     "で",
     "が"
    ],
    "en": "The room became clean."
   },
   {
    "t": "choose",
    "en": "On holidays I watch films and sleep, that kind of thing.",
    "a": "休みの日は映画を見たり、寝たりします。",
    "o": [
     "休みの日は映画を見たり、寝たりします。",
     "休みの日は映画を見たり、寝ます。",
     "休みの日は映画を見て、寝たりです。",
     "休みの日は映画を見るたり、寝るたりします。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "春に",
     "なって",
     "暖かく",
     "なりました"
    ],
    "en": "Spring came and it got warm."
   }
  ]
 },
 {
  "id": "g-n5-38",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "〜しか〜ない／で (material, cause)",
  "mean": "Only (with a negative); made of; because of",
  "img": "kitchen",
  "form": [
   "Noun + しか + negative verb = only that and nothing more",
   "しか always takes a negative ending, even though the meaning is only",
   "Noun + で can name what something is made from: 木で作ります",
   "Noun + で can name a cause: かぜで休みます"
  ],
  "ex": [
   [
    "うわ、財布に百円しかない！",
    "うわ、さいふにひゃくえんしかない！",
    "Oh no, I've only got 100 yen in my wallet!"
   ],
   [
    "昨日は三時間しか寝てないんだ。",
    "きのうはさんじかんしかねてないんだ。",
    "I only got three hours of sleep last night."
   ],
   [
    "このいす、木で作ったんですよ。",
    "このいす、きでつくったんですよ。",
    "I made this chair out of wood."
   ],
   [
    "雨で試合がなくなっちゃった。",
    "あめでしあいがなくなっちゃった。",
    "The game got called off because of the rain."
   ]
  ],
  "mist": [
   "Say 一つしかありません, not 一つしかあります. しか needs the negative form."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "今日は水___飲んでいません。",
    "a": "しか",
    "o": [
     "しか",
     "だけ",
     "も",
     "で"
    ],
    "en": "Today I have only drunk water."
   },
   {
    "t": "choose",
    "en": "The trains stopped because of the snow.",
    "a": "雪で電車が止まりました。",
    "o": [
     "雪で電車が止まりました。",
     "雪を電車が止まりました。",
     "雪しか電車が止まりました。",
     "雪に電車が止まりました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "教室には",
     "学生が",
     "二人しか",
     "いません"
    ],
    "en": "There are only two students in the classroom."
   }
  ]
 },
 {
  "id": "g-n5-35",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "〜と思います・〜と言いました",
  "mean": "I think that; said that",
  "img": "friends",
  "form": [
   "Plain form + と思います = I think",
   "Plain form + と言いました = (someone) said",
   "な-adj and nouns take だ: 静かだと思います"
  ],
  "ex": [
   [
    "明日は雨が降ると思いますよ。",
    "あしたはあめがふるとおもいますよ。",
    "I think it'll rain tomorrow."
   ],
   [
    "先生が、来週テストがあると言っていました。",
    "せんせいが、らいしゅうテストがあるといっていました。",
    "The teacher said there's a test next week."
   ],
   [
    "この店のケーキ、おいしいと思うよ。",
    "このみせのケーキ、おいしいとおもうよ。",
    "I think the cakes here are really good."
   ]
  ],
  "mist": [
   "Use the plain form before と思います: 行くと思います, not 行きますと思います."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "山田さんはもう帰った___思います。",
    "a": "と",
    "o": [
     "と",
     "を",
     "が",
     "に"
    ],
    "en": "I think Mr Yamada has already gone home."
   },
   {
    "t": "choose",
    "en": "I think that hotel is quiet.",
    "a": "あのホテルは静かだと思います。",
    "o": [
     "あのホテルは静かだと思います。",
     "あのホテルは静かと思います。",
     "あのホテルは静かなと思います。",
     "あのホテルは静かですと思います。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "ジョンさんは",
     "パーティーに",
     "行かないと",
     "言いました"
    ],
    "en": "John said he won't go to the party."
   }
  ]
 },
 {
  "id": "g-n5-29",
  "lv": "n5",
  "unit": "Plain form",
  "pat": "名詞修飾",
  "mean": "A whole sentence can describe a noun",
  "img": "cafe",
  "form": [
   "Plain form + noun: 昨日買った本",
   "The doer inside takes が: 母が作ったケーキ"
  ],
  "ex": [
   [
    "これ、京都で撮った写真なんです。",
    "これ、きょうとでとったしゃしんなんです。",
    "This is a photo I took in Kyoto."
   ],
   [
    "眼鏡をかけている人が田中さんですよ。",
    "めがねをかけているひとがたなかさんですよ。",
    "The person wearing glasses is Tanaka-san."
   ]
  ],
  "mist": [
   "Use が, not は, for the doer inside the describing part."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "これは姉___作ったケーキです。",
    "a": "が",
    "o": [
     "が",
     "は",
     "を",
     "で"
    ],
    "en": "This is a cake my older sister made."
   },
   {
    "t": "choose",
    "en": "The book I read yesterday was interesting.",
    "a": "昨日読んだ本はおもしろかったです。",
    "o": [
     "昨日読んだ本はおもしろかったです。",
     "本は昨日読んだおもしろかったです。",
     "昨日読みました本はおもしろかったです。",
     "昨日本を読んだはおもしろかったです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅の前に",
     "ある",
     "店で",
     "買いました"
    ],
    "en": "I bought it at the shop in front of the station."
   }
  ]
 },
 {
  "id": "g-n5-30",
  "lv": "n5",
  "unit": "Time and conditions",
  "pat": "〜とき・〜と (whenever)",
  "mean": "When; every time A, B happens",
  "img": "train",
  "form": [
   "Plain form or noun + の + とき",
   "Dictionary form + と + natural result: このボタンを押すと、水が出ます"
  ],
  "ex": [
   [
    "子どものとき、よく川で遊びました。",
    "こどものとき、よくかわであそびました。",
    "When I was a kid, I often played in the river."
   ],
   [
    "この橋を渡ると、右に郵便局がありますよ。",
    "このはしをわたると、みぎにゆうびんきょくがありますよ。",
    "Cross this bridge, and the post office is on your right."
   ]
  ],
  "mist": [
   "After と you can't ask or tell someone to do something."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "暇な___、本を読みます。",
    "a": "とき",
    "o": [
     "とき",
     "と",
     "から",
     "まえに"
    ],
    "en": "When I'm free, I read books."
   },
   {
    "t": "choose",
    "en": "When you turn right, there is a post office.",
    "a": "右へ曲がると、郵便局があります。",
    "o": [
     "右へ曲がると、郵便局があります。",
     "右へ曲がるのとき、郵便局があります。",
     "右へ曲がりと、郵便局があります。",
     "右へ曲がったと、郵便局があります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "道が",
     "わからないとき",
     "電話して",
     "ください"
    ],
    "en": "Please call me when you don't know the way."
   }
  ]
 },
 {
  "id": "g-n5-36",
  "lv": "n5",
  "unit": "Time and conditions",
  "pat": "〜たら",
  "mean": "If; when (after)",
  "img": "calendar",
  "form": [
   "Past plain form + ら: 雨が降ったら, 安かったら, 暇だったら",
   "For something sure to happen, たら means \"when\": 駅に着いたら"
  ],
  "ex": [
   [
    "暇だったら、一緒に映画見ない？",
    "ひまだったら、いっしょにえいがみない？",
    "If you're free, want to watch a movie together?"
   ],
   [
    "駅に着いたら、電話してね。",
    "えきについたら、でんわしてね。",
    "Call me when you get to the station."
   ],
   [
    "お金があったら、世界中を旅行したいなあ。",
    "おかねがあったら、せかいちゅうをりょこうしたいなあ。",
    "If I had the money, I'd travel all over the world."
   ]
  ],
  "mist": [
   "たら joins the past form: 行ったら, not 行くたら."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "安かっ___、買います。",
    "a": "たら",
    "o": [
     "たら",
     "ても",
     "から",
     "ので"
    ],
    "en": "If it's cheap, I'll buy it."
   },
   {
    "t": "choose",
    "en": "When I get home, I'll take a shower.",
    "a": "家に帰ったら、シャワーを浴びます。",
    "o": [
     "家に帰ったら、シャワーを浴びます。",
     "家に帰るたら、シャワーを浴びます。",
     "家に帰ったでも、シャワーを浴びます。",
     "家に帰りたら、シャワーを浴びます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "雨が",
     "降ったら",
     "行きません"
    ],
    "en": "If it rains, I won't go."
   }
  ]
 },
 {
  "id": "g-n5-32",
  "lv": "n5",
  "unit": "Time and conditions",
  "pat": "〜ても",
  "mean": "Even if, even though",
  "img": "rain",
  "form": [
   "て-form + も: 雨が降っても、行きます",
   "い-adj くても; な-adj and nouns でも"
  ],
  "ex": [
   [
    "いくら考えても、分からない…。",
    "いくらかんがえても、わからない…。",
    "No matter how much I think about it, I don't get it..."
   ],
   [
    "あの店、日曜日でも開いてるよ。",
    "あのみせ、にちようびでもあいてるよ。",
    "That shop's open even on Sundays."
   ]
  ],
  "mist": [
   "ても means \"even if\"; たら means \"if/when\". Don't swap them."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "高く___、この本を買います。",
    "a": "ても",
    "o": [
     "ても",
     "たら",
     "から",
     "ので"
    ],
    "en": "Even if it's expensive, I'll buy this book."
   },
   {
    "t": "choose",
    "en": "Even if you are busy, please eat.",
    "a": "忙しくても、ご飯を食べてください。",
    "o": [
     "忙しくても、ご飯を食べてください。",
     "忙しいでも、ご飯を食べてください。",
     "忙しくたら、ご飯を食べてください。",
     "忙しいても、ご飯を食べてください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "薬を",
     "飲んでも",
     "熱が",
     "下がりません"
    ],
    "en": "Even after taking medicine, my fever won't go down."
   }
  ]
 },
 {
  "id": "g-n4-01",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜ている",
  "mean": "Doing now; a job or habit; a state that stays",
  "img": "rain",
  "form": [
   "Te-form + いる／います",
   "Action in progress: 雨が降っている",
   "Job or habit: 銀行で働いている",
   "State after a change: 結婚している (is married)"
  ],
  "ex": [
   [
    "あ、雨降ってる。傘ある？",
    "あ、あめふってる。かさある？",
    "Oh, it's raining. Got an umbrella?",
    "rain"
   ],
   [
    "姉は銀行で働いてるんだ。",
    "あねはぎんこうではたらいてるんだ。",
    "My sister works at a bank.",
    "office"
   ],
   [
    "田中さん、もう結婚してるんだって。",
    "たなかさん、もうけっこんしてるんだって。",
    "Apparently Tanaka-san's already married.",
    ""
   ]
  ],
  "mist": [
   "I know is 知っています, but I don't know is 知りません, not 知っていません.",
   "結婚しています means is married, not is getting married."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "弟は今テレビを見て___。",
    "a": "います",
    "o": [
     "います",
     "あります",
     "ください",
     "みます"
    ],
    "en": "My younger brother is watching TV now."
   },
   {
    "t": "choose",
    "en": "I don't know that person.",
    "a": "その人を知りません。",
    "o": [
     "その人を知りません。",
     "その人を知っていません。",
     "その人を知りていません。",
     "その人を知るません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "母は",
     "台所で",
     "料理を",
     "しています"
    ],
    "en": "My mother is cooking in the kitchen.",
    "alts": [
     [
      "台所で",
      "母は",
      "料理を",
      "しています"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n4-03",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜てもいい／〜てはいけない",
  "mean": "May (permission) / must not (prohibition)",
  "img": "classroom",
  "form": [
   "Te-form + もいいです (may)",
   "Te-form + はいけません (must not)",
   "Nai-form minus い + くてもいい (don't have to): 来なくてもいい"
  ],
  "ex": [
   [
    "すみません、ここで写真撮ってもいいですか？",
    "すみません、ここでしゃしんとってもいいですか？",
    "Excuse me, is it okay to take photos here?",
    ""
   ],
   [
    "図書館の中で食べちゃだめだよ。",
    "としょかんのなかでたべちゃだめだよ。",
    "You can't eat inside the library.",
    "classroom"
   ],
   [
    "明日は来なくてもいいよ。ゆっくり休んで。",
    "あしたはこなくてもいいよ。ゆっくりやすんで。",
    "You don't need to come in tomorrow. Get some rest.",
    ""
   ]
  ],
  "mist": [
   "Answer もいいですか with はい、どうぞ or すみません、ちょっと….",
   "Don't mix the two: 食べてもいけません is wrong."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ここでたばこを吸っては___。",
    "a": "いけません",
    "o": [
     "いけません",
     "いいです",
     "ください",
     "あります"
    ],
    "en": "You must not smoke here."
   },
   {
    "t": "choose",
    "en": "May I sit here?",
    "a": "ここに座ってもいいですか。",
    "o": [
     "ここに座ってもいいですか。",
     "ここに座りてもいいですか。",
     "ここに座ってはいいですか。",
     "ここに座ってもいけますか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この",
     "ペンを",
     "使っても",
     "いいですか"
    ],
    "en": "May I use this pen?"
   }
  ]
 },
 {
  "id": "g-n4-04",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜なければなりません",
  "mean": "Must, have to",
  "img": "clock",
  "form": [
   "Nai-form minus い + ければなりません",
   "行く→行かなければ, 食べる→食べなければ, する→しなければ, 来る→来なければ (こなければ)",
   "Casual: 〜なきゃ"
  ],
  "ex": [
   [
    "この薬、毎日飲まなければならないんです。",
    "このくすり、まいにちのまなければならないんです。",
    "I have to take this medicine every day.",
    "water"
   ],
   [
    "明日は五時に起きなきゃいけないんだ。",
    "あしたはごじにおきなきゃいけないんだ。",
    "I've got to get up at five tomorrow.",
    "clock"
   ],
   [
    "やばい、レポート出さなきゃ！",
    "やばい、レポートださなきゃ！",
    "Oh no, I've got to hand in my report!",
    "study"
   ]
  ],
  "mist": [
   "行かないければ is wrong. Drop the い first: 行かなければ.",
   "Don't use たい for duties: たい is about wanting."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "宿題をし___なりません。",
    "a": "なければ",
    "o": [
     "なければ",
     "なくても",
     "ないで",
     "たら"
    ],
    "en": "I have to do my homework."
   },
   {
    "t": "choose",
    "en": "I have to go to the bank.",
    "a": "銀行に行かなければなりません。",
    "o": [
     "銀行に行かなければなりません。",
     "銀行に行かないければなりません。",
     "銀行に行きなければなりません。",
     "銀行に行くなければなりません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "八時までに",
     "会社に",
     "着かなければ",
     "なりません"
    ],
    "en": "I have to get to work by eight.",
    "alts": [
     [
      "会社に",
      "八時までに",
      "着かなければ",
      "なりません"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n4-02",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜たことがある",
  "mean": "Have done before (experience)",
  "img": "mountain",
  "form": [
   "Ta-form + ことがある",
   "Never: ta-form + ことがない／ありません"
  ],
  "ex": [
   [
    "富士山、一回だけ登ったことあるよ。",
    "ふじさん、いっかいだけのぼったことあるよ。",
    "I've climbed Mount Fuji, just once.",
    "mountain"
   ],
   [
    "納豆、食べたことある？",
    "なっとう、たべたことある？",
    "Have you ever tried natto?",
    "eat"
   ],
   [
    "実は、一度も海外に行ったことがないんです。",
    "じつは、いちどもかいがいにいったことがないんです。",
    "Actually, I've never been overseas.",
    "airport"
   ]
  ],
  "mist": [
   "Not for something you did today or do every day.",
   "Use the ta-form. Dictionary form + ことがある means sometimes."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "日本の映画を見た___があります。",
    "a": "こと",
    "o": [
     "こと",
     "もの",
     "ため",
     "ところ"
    ],
    "en": "I have seen a Japanese film."
   },
   {
    "t": "choose",
    "en": "I have never worn a kimono.",
    "a": "着物を着たことがありません。",
    "o": [
     "着物を着たことがありません。",
     "着物を着ることがありません。",
     "着物を着たことがいません。",
     "着物を着てことがありません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "北海道に",
     "行った",
     "ことが",
     "あります"
    ],
    "en": "I have been to Hokkaido."
   }
  ]
 },
 {
  "id": "g-n4-06",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜と思います",
  "mean": "I think",
  "img": "weather",
  "form": [
   "Plain form + と思います",
   "Nouns and な-adj take だ: 便利だと思います"
  ],
  "ex": [
   [
    "明日は晴れると思うよ。",
    "あしたははれるとおもうよ。",
    "I think it'll be sunny tomorrow.",
    "weather"
   ],
   [
    "この本、絶対おもしろいと思う！",
    "このほん、ぜったいおもしろいとおもう！",
    "I really think this book is good!",
    ""
   ],
   [
    "田中さん、たぶん来ないと思うな。",
    "たなかさん、たぶんこないとおもうな。",
    "I don't think Tanaka-san's going to come.",
    ""
   ]
  ],
  "mist": [
   "Use the plain form before と: 行きますと思います is wrong.",
   "Nouns need だ: 学生だと思います."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "あの店は有名だ___思います。",
    "a": "と",
    "o": [
     "と",
     "を",
     "に",
     "が"
    ],
    "en": "I think that shop is famous."
   },
   {
    "t": "choose",
    "en": "I think he is a teacher.",
    "a": "彼は先生だと思います。",
    "o": [
     "彼は先生だと思います。",
     "彼は先生ですと思います。",
     "彼は先生なと思います。",
     "彼は先生でと思います。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この",
     "映画は",
     "人気があると",
     "思います"
    ],
    "en": "I think this film is popular."
   }
  ]
 },
 {
  "id": "g-n4-15",
  "lv": "n4",
  "unit": "Review and explaining",
  "pat": "〜んです／〜んですが",
  "mean": "Explaining, or asking for an explanation; softening a request",
  "img": "office",
  "form": [
   "Plain form + んです (な-adj and nouns: 〜なんです)",
   "〜んですが、〜ていただけませんか: polite lead-in to a favour",
   "〜たらいいですか: asking what to do"
  ],
  "ex": [
   [
    "どうしたんですか？ちょっと頭が痛いんです。",
    "どうしたんですか？ちょっとあたまがいたいんです。",
    "What's wrong? I've got a bit of a headache."
   ],
   [
    "すみません、道に迷っちゃったんですが…。",
    "すみません、みちにまよっちゃったんですが…。",
    "Excuse me, I'm a bit lost..."
   ]
  ],
  "mist": [
   "Use んです when there is a reason or situation to explain, not for plain facts."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "すみません、パスワードを忘れた___が、どうしたらいいですか。",
    "a": "ん",
    "o": [
     "ん",
     "の",
     "こと",
     "もの"
    ],
    "en": "Sorry, I forgot my password. What should I do?"
   },
   {
    "t": "choose",
    "en": "Why are you late? The train stopped.",
    "a": "どうして遅れたんですか。電車が止まったんです。",
    "o": [
     "どうして遅れたんですか。電車が止まったんです。",
     "どうして遅れたんですか。電車が止まりますんです。",
     "どうして遅れたですか。電車が止まったです。",
     "どうして遅れるんでしたか。電車が止まるんです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "どこで",
     "切符を",
     "買ったらいいですか"
    ],
    "en": "Where should I buy a ticket?"
   }
  ]
 },
 {
  "id": "g-n4-16",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "可能形",
  "mean": "Being able to do something",
  "img": "study",
  "form": [
   "Group 1: 書く → 書ける; Group 2: 食べる → 食べられる; する → できる, 来る → 来られる",
   "The object often takes が: 漢字が読めます",
   "見える／聞こえる: can be seen or heard naturally"
  ],
  "ex": [
   [
    "刺身、食べられる？",
    "さしみ、たべられる？",
    "Can you eat sashimi?"
   ],
   [
    "ここから海が見えるんだよ。",
    "ここからうみがみえるんだよ。",
    "You can see the sea from here."
   ]
  ],
  "mist": [
   "見られる means \"you are able to watch\"; 見える means something comes into view by itself."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "このアプリで日本語の新聞が読___ます。",
    "a": "め",
    "o": [
     "め",
     "ま",
     "み",
     "も"
    ],
    "en": "You can read Japanese newspapers with this app."
   },
   {
    "t": "choose",
    "en": "I can swim 100 metres.",
    "a": "百メートル泳げます。",
    "o": [
     "百メートル泳げます。",
     "百メートル泳ぎられます。",
     "百メートル泳ぐできます。",
     "百メートル泳がれます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "隣の部屋から",
     "ピアノの音が",
     "聞こえます"
    ],
    "en": "I can hear a piano from the next room."
   }
  ]
 },
 {
  "id": "g-n4-09",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "〜ながら",
  "mean": "While doing (two actions at once)",
  "img": "cafe",
  "form": [
   "Stem + ながら: 聞く → 聞きながら",
   "The main action comes last"
  ],
  "ex": [
   [
    "いつも音楽を聞きながら勉強してる。",
    "いつもおんがくをききながらべんきょうしてる。",
    "I always study with music on.",
    "study"
   ],
   [
    "歩きながらスマホ見るの、危ないよ。",
    "あるきながらスマホみるの、あぶないよ。",
    "It's dangerous to look at your phone while walking.",
    ""
   ],
   [
    "コーヒーでも飲みながら話そうか。",
    "コーヒーでものみながらはなそうか。",
    "Let's talk over a coffee or something.",
    "cafe"
   ]
  ],
  "mist": [
   "Both actions must be done by the same person.",
   "Use the stem: 聞くながら is wrong."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "テレビを見___ご飯を食べます。",
    "a": "ながら",
    "o": [
     "ながら",
     "ので",
     "のに",
     "から"
    ],
    "en": "I eat dinner while watching TV."
   },
   {
    "t": "choose",
    "en": "I work part-time while going to school.",
    "a": "学校に通いながら、アルバイトをしています。",
    "o": [
     "学校に通いながら、アルバイトをしています。",
     "学校に通うながら、アルバイトをしています。",
     "学校に通ってながら、アルバイトをしています。",
     "学校に通いたながら、アルバイトをしています。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "ガムを",
     "かみながら",
     "運転します"
    ],
    "en": "I drive while chewing gum."
   }
  ]
 },
 {
  "id": "g-n4-33",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "〜てみます",
  "mean": "Try doing (to see what it's like)",
  "img": "cafe",
  "form": [
   "て-form + みます",
   "Polite ask: 着てみてもいいですか"
  ],
  "ex": [
   [
    "駅前の新しいカフェ、行ってみたよ！",
    "えきまえのあたらしいカフェ、いってみたよ！",
    "I tried that new café by the station!"
   ],
   [
    "この靴、履いてみてもいいですか？",
    "このくつ、はいてみてもいいですか？",
    "Can I try these shoes on?"
   ]
  ],
  "mist": [
   "てみる is trying something out; trying hard is ようとする."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "一度、富士山に登っ___たいです。",
    "a": "てみ",
    "o": [
     "てみ",
     "てしま",
     "てお",
     "てあ"
    ],
    "en": "I'd like to try climbing Mt. Fuji once."
   },
   {
    "t": "choose",
    "en": "Try asking the station staff.",
    "a": "駅員に聞いてみてください。",
    "o": [
     "駅員に聞いてみてください。",
     "駅員に聞きてみてください。",
     "駅員に聞いてみるください。",
     "駅員を聞いてみてください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この料理を",
     "食べてみて",
     "ください"
    ],
    "en": "Please try this dish."
   }
  ]
 },
 {
  "id": "g-n4-18",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "〜てしまいます",
  "mean": "Finish completely, or something regrettable happened",
  "img": "suitcase",
  "form": [
   "て-form + しまいます／しまいました",
   "Casual: 〜ちゃった／〜じゃった"
  ],
  "ex": [
   [
    "しまった、電車に傘忘れちゃった！",
    "しまった、でんしゃにかさわすれちゃった！",
    "Oh no, I left my umbrella on the train!"
   ],
   [
    "この本、おもしろすぎて一日で読んじゃった。",
    "このほん、おもしろすぎていちにちでよんじゃった。",
    "This book was so good I read the whole thing in one day."
   ]
  ],
  "mist": [
   "Use しまう for regret or completion, not for every past action."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "大切なカップを割っ___ました。",
    "a": "てしまい",
    "o": [
     "てしまい",
     "ておき",
     "てあり",
     "てみ"
    ],
    "en": "I broke my precious cup."
   },
   {
    "t": "choose",
    "en": "I overslept and missed the bus.",
    "a": "寝坊して、バスに乗り遅れてしまいました。",
    "o": [
     "寝坊して、バスに乗り遅れてしまいました。",
     "寝坊して、バスに乗り遅れておきました。",
     "寝坊して、バスに乗り遅れてありました。",
     "寝坊して、バスに乗り遅れしまいました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "レポートは",
     "もう",
     "書いてしまいました"
    ],
    "en": "I've already finished writing the report."
   }
  ]
 },
 {
  "id": "g-n4-19",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "〜てあります・〜ておきます",
  "mean": "Has been done (and stays that way); do in advance",
  "img": "calendar",
  "form": [
   "Object が + transitive て-form + あります: ドアが開けてあります",
   "て-form + おきます: do now for later, or leave as it is"
  ],
  "ex": [
   [
    "会議室はもう予約してありますよ。",
    "かいぎしつはもうよやくしてありますよ。",
    "The meeting room's already booked."
   ],
   [
    "お客さんが来る前に、部屋を片付けておこう。",
    "おきゃくさんがくるまえに、へやをかたづけておこう。",
    "Let's tidy the room before the guests arrive."
   ]
  ],
  "mist": [
   "てある uses transitive verbs (開ける), unlike ている with intransitive ones (開く)."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "旅行のまえに、ホテルを予約して___ます。",
    "a": "おき",
    "o": [
     "おき",
     "あり",
     "しまい",
     "い"
    ],
    "en": "I'll book a hotel before the trip."
   },
   {
    "t": "choose",
    "en": "A map is posted on the wall.",
    "a": "壁に地図がはってあります。",
    "o": [
     "壁に地図がはってあります。",
     "壁に地図をはっています。",
     "壁に地図がはっておきます。",
     "壁に地図がはってしまいます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "窓は",
     "開けて",
     "おいてください"
    ],
    "en": "Please leave the window open."
   }
  ]
 },
 {
  "id": "g-n4-26",
  "lv": "n4",
  "unit": "Doing things",
  "pat": "〜て／〜ないで (how you do it)",
  "mean": "Doing B with or without A",
  "img": "eat",
  "form": [
   "て-form + verb: 傘を持って出かけます",
   "ない-form + で + verb: 朝ご飯を食べないで出かけます (without doing)"
  ],
  "ex": [
   [
    "今朝は時間がなくて、朝ご飯食べないで出てきちゃった。",
    "けさはじかんがなくて、あさごはんたべないででてきちゃった。",
    "I had no time this morning, so I left without breakfast."
   ],
   [
    "しょうゆをつけて食べてみて。",
    "しょうゆをつけてたべてみて。",
    "Try it dipped in soy sauce."
   ]
  ],
  "mist": [
   "\"Without doing\" is ないで, not なくて, when it describes how you do the next action."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "辞書を使わ___読んでみてください。",
    "a": "ないで",
    "o": [
     "ないで",
     "なくて",
     "なければ",
     "ないと"
    ],
    "en": "Try reading it without using a dictionary."
   },
   {
    "t": "choose",
    "en": "I went to the meeting without my glasses.",
    "a": "眼鏡をかけないで会議に出ました。",
    "o": [
     "眼鏡をかけないで会議に出ました。",
     "眼鏡をかけなくて会議に出ました。",
     "眼鏡をかけずにで会議に出ました。",
     "眼鏡をかけないの会議に出ました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "コーヒーは",
     "砂糖を",
     "入れないで",
     "飲みます"
    ],
    "en": "I drink my coffee without sugar."
   }
  ]
 },
 {
  "id": "g-n4-08",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "〜つもりです",
  "mean": "I plan to, I intend to",
  "img": "airport",
  "form": [
   "Dictionary form + つもりです",
   "Nai-form + つもりです (plan not to)"
  ],
  "ex": [
   [
    "来年は日本で働くつもりなんだ。",
    "らいねんはにほんではたらくつもりなんだ。",
    "I'm planning to work in Japan next year.",
    "office"
   ],
   [
    "今夜は外食しないで、家で作るつもり。",
    "こんやはがいしょくしないで、いえでつくるつもり。",
    "I'm not going to eat out tonight. I'll cook at home.",
    ""
   ],
   [
    "週末、何するつもり？",
    "しゅうまつ、なにするつもり？",
    "What are you planning to do this weekend?",
    "friends"
   ]
  ],
  "mist": [
   "Use the dictionary form: 行きますつもり is wrong.",
   "Asking a senior person about their plans? 予定ですか sounds more polite."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "夏休みに国へ帰る___です。",
    "a": "つもり",
    "o": [
     "つもり",
     "ことが",
     "ために",
     "ながら"
    ],
    "en": "I plan to go back to my country in the summer holidays."
   },
   {
    "t": "choose",
    "en": "I plan to buy a car.",
    "a": "車を買うつもりです。",
    "o": [
     "車を買うつもりです。",
     "車を買いますつもりです。",
     "車を買いつもりです。",
     "車を買ってつもりです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "大学で",
     "日本語を",
     "勉強する",
     "つもりです"
    ],
    "en": "I plan to study Japanese at university.",
    "alts": [
     [
      "日本語を",
      "大学で",
      "勉強する",
      "つもりです"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n4-20",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "Volitional form・〜(よ)うと思っています",
  "mean": "Let's; I'm thinking of doing",
  "img": "airport",
  "form": [
   "Group 1: 行く → 行こう; Group 2: 食べる → 食べよう; する → しよう, 来る → 来よう",
   "Volitional + と思っています: a plan you have had for a while"
  ],
  "ex": [
   [
    "夏休みは北海道に行こうと思ってるんだ。",
    "なつやすみはほっかいどうにいこうとおもってるんだ。",
    "I'm thinking of going to Hokkaido over the summer holidays."
   ],
   [
    "疲れたね。ちょっと休もう。",
    "つかれたね。ちょっとやすもう。",
    "I'm beat. Let's take a quick break."
   ]
  ],
  "mist": [
   "と思っています shows an ongoing plan; と思います is a decision now."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "来年、車を買___と思っています。",
    "a": "おう",
    "o": [
     "おう",
     "いたい",
     "える",
     "った"
    ],
    "en": "I'm thinking of buying a car next year."
   },
   {
    "t": "choose",
    "en": "Let's eat together. (casual)",
    "a": "一緒に食べよう。",
    "o": [
     "一緒に食べよう。",
     "一緒に食べろう。",
     "一緒に食べるよう。",
     "一緒に食べこう。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "週末は",
     "部屋を",
     "掃除しようと",
     "思っています"
    ],
    "en": "I'm planning to clean my room this weekend."
   }
  ]
 },
 {
  "id": "g-n4-21",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "〜たほうがいいです",
  "mean": "You'd better; it's best to",
  "img": "rain",
  "form": [
   "た-form + ほうがいいです",
   "Negative advice: ない-form + ほうがいいです"
  ],
  "ex": [
   [
    "熱あるなら、今日は早く寝たほうがいいよ。",
    "ねつあるなら、きょうははやくねたほうがいいよ。",
    "If you've got a fever, you'd better get an early night."
   ],
   [
    "夜道は一人で歩かないほうがいいよ。",
    "よみちはひとりであるかないほうがいいよ。",
    "You shouldn't walk alone at night."
   ]
  ],
  "mist": [
   "For \"better not\", use ないほうがいい, not なかったほうがいい."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "雨が降りそうですから、傘を持って行っ___ほうがいいです。",
    "a": "た",
    "o": [
     "た",
     "て",
     "ない",
     "る"
    ],
    "en": "It looks like rain, so you'd better take an umbrella."
   },
   {
    "t": "choose",
    "en": "You'd better not drink too much.",
    "a": "お酒を飲みすぎないほうがいいです。",
    "o": [
     "お酒を飲みすぎないほうがいいです。",
     "お酒を飲みすぎなかったほうがいいです。",
     "お酒を飲みすぎるほうがいいです。",
     "お酒を飲みすぎないのがいいです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "医者に",
     "行ったほうが",
     "いいですよ"
    ],
    "en": "You should see a doctor."
   }
  ]
 },
 {
  "id": "g-n4-22",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "〜でしょう・〜かもしれません",
  "mean": "Probably; might",
  "img": "weather",
  "form": [
   "Plain form + でしょう: fairly sure",
   "Plain form + かもしれません: possible (な-adj and nouns drop だ)"
  ],
  "ex": [
   [
    "明日はたぶん晴れるでしょう。",
    "あしたはたぶんはれるでしょう。",
    "It'll probably be sunny tomorrow."
   ],
   [
    "道が混んでるから、ちょっと遅れるかもしれない。",
    "みちがこんでるから、ちょっとおくれるかもしれない。",
    "The roads are busy, so I might be a bit late."
   ]
  ],
  "mist": [
   "Before でしょう and かもしれない, drop だ: 雨でしょう, 静かかもしれない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "田中さんはもう帰った___しれません。",
    "a": "かも",
    "o": [
     "かも",
     "でも",
     "でしょう",
     "ので"
    ],
    "en": "Tanaka-san may have already gone home."
   },
   {
    "t": "choose",
    "en": "The exam will probably be difficult.",
    "a": "試験は難しいでしょう。",
    "o": [
     "試験は難しいでしょう。",
     "試験は難しいだでしょう。",
     "試験は難しくでしょう。",
     "試験は難しかもしれません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "午後から",
     "雪が",
     "降るかもしれません"
    ],
    "en": "It might snow from the afternoon."
   }
  ]
 },
 {
  "id": "g-n4-28",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "〜ように・〜ようにしています",
  "mean": "So that; make a habit of",
  "img": "study",
  "form": [
   "Dictionary or ない-form + ように: aim (often with potential verbs)",
   "〜ようにしています: making an effort to do regularly"
  ],
  "ex": [
   [
    "後ろの人にも聞こえるように、大きい声で話してください。",
    "うしろのひとにもきこえるように、おおきいこえではなしてください。",
    "Please speak up so the people at the back can hear."
   ],
   [
    "毎日三十分は歩くようにしてるんだ。",
    "まいにちさんじゅっぷんはあるくようにしてるんだ。",
    "I make a point of walking at least thirty minutes a day."
   ]
  ],
  "mist": [
   "ように goes with verbs you can't simply choose (見える, 忘れない); ために with actions you control."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "駅の名前を忘れない___、写真を撮っておきます。",
    "a": "ように",
    "o": [
     "ように",
     "ために",
     "ので",
     "から"
    ],
    "en": "I'll take a photo so I don't forget the station name."
   },
   {
    "t": "choose",
    "en": "I try not to stay up late.",
    "a": "夜遅くまで起きていないようにしています。",
    "o": [
     "夜遅くまで起きていないようにしています。",
     "夜遅くまで起きていないためにしています。",
     "夜遅くまで起きていないようになっています。",
     "夜遅くまで起きていないようでしています。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "早く",
     "日本語が話せるように",
     "練習しています"
    ],
    "en": "I practise so I can speak Japanese soon."
   }
  ]
 },
 {
  "id": "g-n4-23",
  "lv": "n4",
  "unit": "Plans and advice",
  "pat": "命令形と 〜な",
  "mean": "Do it! Don't do it! (signs, coaches, emergencies)",
  "img": "car",
  "form": [
   "Command: 行く → 行け, 止まる → 止まれ, 食べる → 食べろ, する → しろ, 来る → 来い",
   "Prohibition: dictionary form + な: 入るな"
  ],
  "ex": [
   [
    "道路に「止まれ」って書いてあるでしょ？stopって意味だよ。",
    "どうろに「とまれ」ってかいてあるでしょ？stopっていみだよ。",
    "See where it says 止まれ on the road? It means stop."
   ],
   [
    "危ない！走るな！",
    "あぶない！はしるな！",
    "Watch out! Don't run!"
   ]
  ],
  "mist": [
   "These forms sound rough; in daily life use 〜てください or 〜ないでください."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ここにごみを捨てる___。",
    "a": "な",
    "o": [
     "な",
     "ろ",
     "れ",
     "よ"
    ],
    "en": "Don't throw rubbish here."
   },
   {
    "t": "choose",
    "en": "\"Hurry!\" (command form)",
    "a": "急げ！",
    "o": [
     "急げ！",
     "急ぎろ！",
     "急ぐろ！",
     "急がれ！"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あの漢字は",
     "どういう",
     "意味ですか"
    ],
    "en": "What does that kanji mean?"
   }
  ]
 },
 {
  "id": "g-n4-07",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜ので／〜から",
  "mean": "Because, so",
  "img": "rain",
  "form": [
   "Plain form + ので or から",
   "Nouns and な-adj: 雨なので, 雨だから",
   "ので is softer and suits polite requests"
  ],
  "ex": [
   [
    "雨なので、今日は出かけません。",
    "あめなので、きょうはでかけません。",
    "It's raining, so I'm not going out today.",
    "rain"
   ],
   [
    "時間ないから、タクシーで行こう。",
    "じかんないから、タクシーでいこう。",
    "We're out of time, so let's take a taxi.",
    "car"
   ],
   [
    "すみません、頭が痛いので、早めに帰ってもいいですか？",
    "すみません、あたまがいたいので、はやめにかえってもいいですか？",
    "Sorry, I've got a headache. Would it be okay if I went home early?",
    ""
   ]
  ],
  "mist": [
   "Nouns need な before ので: 雨ので is wrong.",
   "For a request to a boss, ので sounds more polite than から."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "明日は休み___ので、遅くまで寝ます。",
    "a": "な",
    "o": [
     "な",
     "だ",
     "の",
     "に"
    ],
    "en": "Tomorrow is a day off, so I'll sleep in."
   },
   {
    "t": "choose",
    "en": "It's expensive, so I won't buy it.",
    "a": "高いので、買いません。",
    "o": [
     "高いので、買いません。",
     "高いなので、買いません。",
     "高くので、買いません。",
     "高いでので、買いません。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "疲れたので",
     "今日は",
     "早く",
     "寝ます"
    ],
    "en": "I'm tired, so I'll go to bed early today."
   }
  ]
 },
 {
  "id": "g-n4-17",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜し、〜し",
  "mean": "Listing reasons: and what's more",
  "img": "hotel",
  "form": [
   "Plain form + し: 安いし、近いし",
   "Often ends with a conclusion: それで、この店にします"
  ],
  "ex": [
   [
    "このホテル、駅から近いし、部屋もきれいだし、最高！",
    "このホテル、えきからちかいし、へやもきれいだし、さいこう！",
    "This hotel's close to the station, the rooms are clean... it's perfect!"
   ],
   [
    "雨だし、疲れたし、今日は家にいよう。",
    "あめだし、つかれたし、きょうはいえにいよう。",
    "It's raining and I'm tired, so I'm staying in today."
   ]
  ],
  "mist": [
   "Nouns and な-adjectives take だし: 便利だし."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この町は静かだ___、緑も多いです。",
    "a": "し",
    "o": [
     "し",
     "から",
     "のに",
     "ても"
    ],
    "en": "This town is quiet, and there's lots of greenery too."
   },
   {
    "t": "choose",
    "en": "The food is tasty and cheap, so I often go there.",
    "a": "料理もおいしいし、安いし、よく行きます。",
    "o": [
     "料理もおいしいし、安いし、よく行きます。",
     "料理もおいしいだし、安いだし、よく行きます。",
     "料理もおいしくし、安くし、よく行きます。",
     "料理もおいしいのし、安いのし、よく行きます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "時間もないし",
     "お金もないし",
     "旅行は無理です"
    ],
    "en": "I have no time and no money, so a trip is out."
   }
  ]
 },
 {
  "id": "g-n4-31",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜て／〜くて／〜で (cause and feeling)",
  "mean": "Because of A, I feel B",
  "img": "friends",
  "form": [
   "て-form + feeling or state: 手紙をもらって、うれしかったです",
   "い-adj くて, な-adj で; event nouns + で: 地震で"
  ],
  "ex": [
   [
    "久しぶりに手紙をもらって、すごくうれしかった。",
    "ひさしぶりにてがみをもらって、すごくうれしかった。",
    "I was so happy to get a letter after so long."
   ],
   [
    "台風で電車が止まっちゃった。",
    "たいふうででんしゃがとまっちゃった。",
    "The trains stopped because of the typhoon."
   ]
  ],
  "mist": [
   "The second part should be a feeling or a result, not a request."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "問題が難し___、わかりませんでした。",
    "a": "くて",
    "o": [
     "くて",
     "いで",
     "くで",
     "いて"
    ],
    "en": "The question was hard, so I didn't understand."
   },
   {
    "t": "choose",
    "en": "I couldn't sleep because of the noise.",
    "a": "うるさくて、寝られませんでした。",
    "o": [
     "うるさくて、寝られませんでした。",
     "うるさいで、寝られませんでした。",
     "うるさくで、寝てください。",
     "うるさいて、寝られませんでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "事故で",
     "道が",
     "混んでいます"
    ],
    "en": "The road is crowded because of an accident."
   }
  ]
 },
 {
  "id": "g-n4-13",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜ために",
  "mean": "In order to; because of",
  "img": "office",
  "form": [
   "Dictionary form of an action you control + ために",
   "Noun + の + ために",
   "After a cause it means because of: 台風のために"
  ],
  "ex": [
   [
    "日本で働くために、日本語を勉強してるんだ。",
    "にほんではたらくために、にほんごをべんきょうしてるんだ。",
    "I'm studying Japanese so I can work in Japan.",
    "study"
   ],
   [
    "健康のために、毎朝走ってます。",
    "けんこうのために、まいあさはしってます。",
    "I go for a run every morning for my health.",
    "park"
   ],
   [
    "台風のために、飛行機が遅れています。",
    "たいふうのために、ひこうきがおくれています。",
    "The plane is delayed due to the typhoon.",
    "airport"
   ]
  ],
  "mist": [
   "With abilities or things you can't control, use ように: 聞こえるように.",
   "Nouns need の: 家族のために."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "家族の___に働いています。",
    "a": "ため",
    "o": [
     "ため",
     "こと",
     "はず",
     "ところ"
    ],
    "en": "I work for my family."
   },
   {
    "t": "choose",
    "en": "I saved money to buy a house.",
    "a": "家を買うために、お金をためました。",
    "o": [
     "家を買うために、お金をためました。",
     "家を買いために、お金をためました。",
     "家を買うのために、お金をためました。",
     "家を買うようなために、お金をためました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "留学する",
     "ために",
     "アルバイトを",
     "しています"
    ],
    "en": "I'm working part-time to study abroad."
   }
  ]
 },
 {
  "id": "g-n4-35",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜のに (used for)",
  "mean": "Used for, needed for",
  "img": "kitchen",
  "form": [
   "Dictionary form + のに + 使います／便利です／必要です",
   "Noun + に: 料理に使います"
  ],
  "ex": [
   [
    "このはさみは、紙を切るのに使うんだよ。",
    "このはさみは、かみをきるのにつかうんだよ。",
    "These scissors are for cutting paper."
   ],
   [
    "引っ越すのに十万円もかかっちゃった。",
    "ひっこすのにじゅうまんえんもかかっちゃった。",
    "Moving house cost me a whole 100,000 yen."
   ]
  ],
  "mist": [
   "This のに means purpose, unlike the のに of complaint in Lesson 45."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この箱は荷物を送る___便利です。",
    "a": "のに",
    "o": [
     "のに",
     "ので",
     "のは",
     "のを"
    ],
    "en": "This box is handy for sending packages."
   },
   {
    "t": "choose",
    "en": "You need a passport to open a bank account.",
    "a": "銀行の口座を作るのにパスポートが必要です。",
    "o": [
     "銀行の口座を作るのにパスポートが必要です。",
     "銀行の口座を作るのでパスポートが必要です。",
     "銀行の口座を作りのにパスポートが必要です。",
     "銀行の口座を作るのはパスポートが必要です。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅まで",
     "行くのに",
     "三十分かかります"
    ],
    "en": "It takes thirty minutes to get to the station."
   }
  ]
 },
 {
  "id": "g-n4-39",
  "lv": "n4",
  "unit": "Reasons and purpose",
  "pat": "〜のに (even though)",
  "mean": "Even though (with surprise or disappointment)",
  "img": "rain",
  "form": [
   "Plain form + のに (な-adj and nouns: 〜なのに)",
   "The result is unexpected or frustrating"
  ],
  "ex": [
   [
    "約束したのに、結局来なかったんだよ。",
    "やくそくしたのに、けっきょくこなかったんだよ。",
    "He promised, and in the end he didn't even come."
   ],
   [
    "日曜日なのに、会社に行かなきゃいけない…。",
    "にちようびなのに、かいしゃにいかなきゃいけない…。",
    "It's Sunday, and I still have to go to work..."
   ]
  ],
  "mist": [
   "Don't end a のに sentence with a request or an invitation."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "一生懸命勉強した___、試験に落ちました。",
    "a": "のに",
    "o": [
     "のに",
     "ので",
     "から",
     "ために"
    ],
    "en": "Even though I studied hard, I failed the exam."
   },
   {
    "t": "choose",
    "en": "Even though it's spring, it's cold.",
    "a": "春なのに、寒いです。",
    "o": [
     "春なのに、寒いです。",
     "春のに、寒いです。",
     "春だのに、寒いです。",
     "春ので、寒いです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "薬を飲んだのに",
     "まだ",
     "頭が痛いです"
    ],
    "en": "I took medicine, but my head still hurts."
   }
  ]
 },
 {
  "id": "g-n4-05",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜たら",
  "mean": "If, when (once something happens)",
  "img": "rain",
  "form": [
   "Ta-form + ら: 降ったら, 着いたら",
   "い-adj: 安かったら",
   "な-adj and nouns: 暇だったら, 学生だったら"
  ],
  "ex": [
   [
    "雨が降ったら、家でゆっくりしよう。",
    "あめがふったら、いえでゆっくりしよう。",
    "If it rains, let's just chill at home.",
    "rain"
   ],
   [
    "駅に着いたら、連絡してね。",
    "えきについたら、れんらくしてね。",
    "Let me know when you get to the station.",
    "station"
   ],
   [
    "安かったら、買っちゃおうかな。",
    "やすかったら、かっちゃおうかな。",
    "If it's cheap, I might just buy it.",
    ""
   ]
  ],
  "mist": [
   "Use the ta-form even for the future: 着くたら is wrong.",
   "The second half can be a request or plan, unlike 〜と."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "暇だっ___、遊びに来てください。",
    "a": "たら",
    "o": [
     "たら",
     "ても",
     "から",
     "ので"
    ],
    "en": "If you're free, please come over."
   },
   {
    "t": "choose",
    "en": "If I win the lottery, I'll travel the world.",
    "a": "宝くじが当たったら、世界旅行をします。",
    "o": [
     "宝くじが当たったら、世界旅行をします。",
     "宝くじが当たるたら、世界旅行をします。",
     "宝くじが当たりたら、世界旅行をします。",
     "宝くじが当たってら、世界旅行をします。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "家に",
     "帰ったら",
     "すぐ",
     "寝ます"
    ],
    "en": "I'll go to bed as soon as I get home."
   }
  ]
 },
 {
  "id": "g-n4-14",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜ば",
  "mean": "If (condition)",
  "img": "station",
  "form": [
   "u-verbs: u → e + ば (行く→行けば)",
   "ru-verbs: る → れば (食べれば)",
   "する → すれば, 来る → 来れば (くれば)",
   "い-adj: い → ければ (安ければ)",
   "な-adj and nouns: なら"
  ],
  "ex": [
   [
    "安ければ買うんだけどなあ。",
    "やすければかうんだけどなあ。",
    "If it were cheaper, I'd buy it.",
    ""
   ],
   [
    "急げば、まだ間に合うよ！",
    "いそげば、まだまにあうよ！",
    "If we hurry, we can still make it!",
    "train"
   ],
   [
    "どうすればいいと思う？",
    "どうすればいいとおもう？",
    "What do you think I should do?",
    ""
   ]
  ],
  "mist": [
   "いい becomes よければ, not いければ.",
   "〜ばいいですか is a set way to ask for advice."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "時間があれ___、手伝います。",
    "a": "ば",
    "o": [
     "ば",
     "たら",
     "と",
     "なら"
    ],
    "en": "If I have time, I'll help."
   },
   {
    "t": "choose",
    "en": "If the weather is good, let's go to the beach.",
    "a": "天気がよければ、海に行きましょう。",
    "o": [
     "天気がよければ、海に行きましょう。",
     "天気がいければ、海に行きましょう。",
     "天気がよいければ、海に行きましょう。",
     "天気がよかれば、海に行きましょう。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "もっと",
     "練習すれば",
     "上手に",
     "なります"
    ],
    "en": "If you practise more, you'll get better."
   }
  ]
 },
 {
  "id": "g-n4-27",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜なら",
  "mean": "If it's about…; if that's the case",
  "img": "ryokan",
  "form": [
   "Noun / plain form + なら: picks up a topic and gives advice",
   "温泉なら、箱根がいいですよ"
  ],
  "ex": [
   [
    "日本料理なら、駅の近くにいい店があるよ。",
    "にほんりょうりなら、えきのちかくにいいみせがあるよ。",
    "If you're after Japanese food, there's a great place near the station."
   ],
   [
    "疲れてるなら、無理しないでね。",
    "つかれてるなら、むりしないでね。",
    "If you're tired, don't push yourself."
   ]
  ],
  "mist": [
   "なら often answers what someone just said; ば and たら state conditions more generally."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "パソコンを買う___、秋葉原が便利です。",
    "a": "なら",
    "o": [
     "なら",
     "ので",
     "のに",
     "ても"
    ],
    "en": "If you're buying a computer, Akihabara is handy."
   },
   {
    "t": "choose",
    "en": "If it's Kyoto you want to see, autumn is best.",
    "a": "京都なら、秋がいちばんいいです。",
    "o": [
     "京都なら、秋がいちばんいいです。",
     "京都ならば、秋がいちばんいいでした。",
     "京都だなら、秋がいちばんいいです。",
     "京都にならば、秋がいちばんいいです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "英語なら",
     "少し",
     "わかります"
    ],
    "en": "If it's English, I understand a little."
   }
  ]
 },
 {
  "id": "g-n4-38",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜場合は",
  "mean": "In case of, if",
  "img": "hotel",
  "form": [
   "Plain form + 場合は; noun + の + 場合は",
   "Used in rules, notices and instructions"
  ],
  "ex": [
   [
    "道に迷った場合は、この番号に電話してください。",
    "みちにまよったばあいは、このばんごうにでんわしてください。",
    "If you get lost, call this number."
   ],
   [
    "予約を取り消す場合は、前日までにご連絡ください。",
    "よやくをとりけすばあいは、ぜんじつまでにごれんらくください。",
    "If you need to cancel, please let us know by the day before."
   ]
  ],
  "mist": [
   "場合は is formal; in chat, たら sounds more natural."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "会議に遅れる___は、連絡してください。",
    "a": "場合",
    "o": [
     "場合",
     "ところ",
     "あいだ",
     "うち"
    ],
    "en": "If you'll be late for the meeting, please contact us."
   },
   {
    "t": "choose",
    "en": "In case of rain, the event will be cancelled.",
    "a": "雨の場合は、イベントは中止です。",
    "o": [
     "雨の場合は、イベントは中止です。",
     "雨な場合は、イベントは中止です。",
     "雨だ場合は、イベントは中止です。",
     "雨場合は、イベントは中止です。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "カードを",
     "なくした場合は",
     "すぐ電話してください"
    ],
    "en": "If you lose your card, call right away."
   }
  ]
 },
 {
  "id": "g-n4-25",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜とおりに・〜たあとで",
  "mean": "Exactly as; after",
  "img": "map",
  "form": [
   "Verb + とおりに: 言ったとおりに; noun + のとおりに: 地図のとおりに",
   "た-form + あとで; noun + のあとで"
  ],
  "ex": [
   [
    "説明書に書いてあるとおりに組み立ててね。",
    "せつめいしょにかいてあるとおりにくみたててね。",
    "Put it together exactly like the manual says."
   ],
   [
    "授業のあとで、図書館寄っていかない？",
    "じゅぎょうのあとで、としょかんよっていかない？",
    "Want to drop by the library after class?"
   ]
  ],
  "mist": [
   "あとで takes the た-form even for the future: 食べたあとで."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "私が言う___に書いてください。",
    "a": "とおり",
    "o": [
     "とおり",
     "あと",
     "まえ",
     "ため"
    ],
    "en": "Please write it as I say it."
   },
   {
    "t": "choose",
    "en": "I'll have a bath after dinner.",
    "a": "晩ご飯を食べたあとで、お風呂に入ります。",
    "o": [
     "晩ご飯を食べたあとで、お風呂に入ります。",
     "晩ご飯を食べるあとで、お風呂に入ります。",
     "晩ご飯を食べあとで、お風呂に入ります。",
     "晩ご飯を食べてあとで、お風呂に入ります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "先生が",
     "やったとおりに",
     "やってみてください"
    ],
    "en": "Please try doing it the way the teacher did."
   }
  ]
 },
 {
  "id": "g-n4-40",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜ところです",
  "mean": "About to, in the middle of, just did",
  "img": "clock",
  "form": [
   "Dictionary form + ところ: about to",
   "ている + ところ: in the middle of",
   "た-form + ところ: just finished"
  ],
  "ex": [
   [
    "ちょうど今から出かけるところなんだ。",
    "ちょうどいまからでかけるところなんだ。",
    "I'm just about to head out."
   ],
   [
    "今、晩ご飯作ってるところだから、あとでかけ直すね。",
    "いま、ばんごはんつくってるところだから、あとでかけなおすね。",
    "I'm in the middle of making dinner, so I'll call you back."
   ]
  ],
  "mist": [
   "The tense of the verb before ところ decides the meaning."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ちょうど今、駅に着い___ところです。",
    "a": "た",
    "o": [
     "た",
     "て",
     "ている",
     "る"
    ],
    "en": "I've just arrived at the station."
   },
   {
    "t": "choose",
    "en": "I'm checking the email right now.",
    "a": "今、メールを確認しているところです。",
    "o": [
     "今、メールを確認しているところです。",
     "今、メールを確認したところでした。",
     "今、メールを確認ところです。",
     "今、メールを確認するばかりです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "今から",
     "映画が",
     "始まるところです"
    ],
    "en": "The film is just about to start."
   }
  ]
 },
 {
  "id": "g-n4-41",
  "lv": "n4",
  "unit": "If and when",
  "pat": "〜たばかりです・〜はずです",
  "mean": "Just did (feels recent); should be, is expected to",
  "img": "package",
  "form": [
   "た-form + ばかり: it hasn't been long",
   "Plain form + はずです: a reasoned expectation (noun + のはず)"
  ],
  "ex": [
   [
    "日本に来たばかりで、まだ何も分からないんです。",
    "にほんにきたばかりで、まだなにもわからないんです。",
    "I've only just arrived in Japan, so I don't know anything yet."
   ],
   [
    "荷物、今日届くはずなんだけど…。",
    "にもつ、きょうとどくはずなんだけど…。",
    "The parcel's supposed to arrive today, but..."
   ]
  ],
  "mist": [
   "はず is your reasoning from facts; it isn't a plan or a wish."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "このパソコンは先週買った___なのに、もう壊れました。",
    "a": "ばかり",
    "o": [
     "ばかり",
     "ところ",
     "はず",
     "つもり"
    ],
    "en": "I only bought this computer last week, and it's already broken."
   },
   {
    "t": "choose",
    "en": "He left at five, so he should be home by now.",
    "a": "五時に出たから、もう家に着いているはずです。",
    "o": [
     "五時に出たから、もう家に着いているはずです。",
     "五時に出たから、もう家に着いているばかりです。",
     "五時に出たから、もう家に着いているつもりです。",
     "五時に出たから、もう家に着くのはずです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この店は",
     "十時に",
     "開くはずです"
    ],
    "en": "This shop should open at ten."
   }
  ]
 },
 {
  "id": "g-n4-11",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜そう (looks like)",
  "mean": "Looks like, seems about to",
  "img": "rain",
  "form": [
   "Stem + そう: 降りそう",
   "い-adj minus い + そう: おいしそう",
   "な-adj + そう: 元気そう",
   "いい → よさそう, ない → なさそう"
  ],
  "ex": [
   [
    "わあ、このパン、おいしそう！",
    "わあ、このパン、おいしそう！",
    "Wow, this bread looks delicious!",
    "cafe"
   ],
   [
    "今にも雨が降りそう。急ごう。",
    "いまにもあめがふりそう。いそごう。",
    "It looks like it's about to rain. Let's hurry.",
    "rain"
   ],
   [
    "久しぶりに会ったけど、彼、元気そうだったよ。",
    "ひさしぶりにあったけど、かれ、げんきそうだったよ。",
    "I saw him for the first time in ages, and he looked well.",
    ""
   ]
  ],
  "mist": [
   "いいそう means I hear it's good. Looks good is よさそう.",
   "Plain form + そうだ is hearsay, a different pattern."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この本はおもしろ___です。",
    "a": "そう",
    "o": [
     "そう",
     "よう",
     "らしい",
     "みたい"
    ],
    "en": "This book looks interesting."
   },
   {
    "t": "choose",
    "en": "The weather looks good today.",
    "a": "今日は天気がよさそうです。",
    "o": [
     "今日は天気がよさそうです。",
     "今日は天気がいいそうです。",
     "今日は天気がよそうです。",
     "今日は天気がいさそうです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あの",
     "子は",
     "眠そうな",
     "顔をしています"
    ],
    "en": "That child looks sleepy."
   }
  ]
 },
 {
  "id": "g-n4-12",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜そうだ (I hear)",
  "mean": "I heard that, they say",
  "img": "tv",
  "form": [
   "Plain form + そうです",
   "Nouns and な-adj take だ: 学生だそうです",
   "Often with 〜によると (according to)"
  ],
  "ex": [
   [
    "天気予報によると、明日は雪が降るそうです。",
    "てんきよほうによると、あしたはゆきがふるそうです。",
    "According to the forecast, it's going to snow tomorrow.",
    "tv"
   ],
   [
    "田中さん、来月結婚するそうだよ。",
    "たなかさん、らいげつけっこんするそうだよ。",
    "I hear Tanaka-san's getting married next month.",
    ""
   ],
   [
    "あのレストラン、すごくおいしいそうだよ。",
    "あのレストラン、すごくおいしいそうだよ。",
    "Apparently that restaurant is really good.",
    "eat"
   ]
  ],
  "mist": [
   "Nouns need だ: 学生そうです is wrong.",
   "Hearsay そうだ doesn't take a past form: put the past on the verb instead (降ったそうです)."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "山田さんは病気だ___です。",
    "a": "そう",
    "o": [
     "そう",
     "よう",
     "こと",
     "もの"
    ],
    "en": "I heard Yamada-san is ill."
   },
   {
    "t": "choose",
    "en": "I heard the test was difficult.",
    "a": "テストは難しかったそうです。",
    "o": [
     "テストは難しかったそうです。",
     "テストは難しそうでした。",
     "テストは難しいそうでした。",
     "テストは難しかったそうでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "ニュースに",
     "よると",
     "事故があった",
     "そうです"
    ],
    "en": "According to the news, there was an accident."
   }
  ]
 },
 {
  "id": "g-n4-42",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜ようです (it seems)",
  "mean": "It seems, judging from what I see",
  "img": "weather",
  "form": [
   "Plain form + ようです (な-adj 〜なようです, noun 〜のようです)",
   "Based on your own observation"
  ],
  "ex": [
   [
    "電気が消えてる。だれもいないようだね。",
    "でんきがきえてる。だれもいないようだね。",
    "The lights are off. Looks like nobody's home."
   ],
   [
    "みんなコート着てる。外は寒いようだね。",
    "みんなコートきてる。そとはさむいようだね。",
    "Everyone's wearing a coat. It must be cold out."
   ]
  ],
  "mist": [
   "そうです (hearsay) passes on what you heard; ようです is your own guess."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "道がぬれています。夜、雨が降った___です。",
    "a": "よう",
    "o": [
     "よう",
     "そう",
     "はず",
     "ばかり"
    ],
    "en": "The road is wet. It seems it rained last night."
   },
   {
    "t": "choose",
    "en": "The baby seems to be sleepy.",
    "a": "赤ちゃんは眠いようです。",
    "o": [
     "赤ちゃんは眠いようです。",
     "赤ちゃんは眠いのようです。",
     "赤ちゃんは眠いなようです。",
     "赤ちゃんは眠くようです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "隣の部屋で",
     "何か",
     "あったようです"
    ],
    "en": "Something seems to have happened in the next room."
   }
  ]
 },
 {
  "id": "g-n4-47",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜のような／〜のように",
  "mean": "Like, such as",
  "img": "park",
  "form": [
   "Noun + のような + noun = a thing like that noun",
   "Noun + のように + verb or adjective = in the way that noun does",
   "Also used for examples: 東京のような大きい町"
  ],
  "ex": [
   [
    "母のような先生になりたいんです。",
    "ははのようなせんせいになりたいんです。",
    "I want to be a teacher like my mum."
   ],
   [
    "ここ、図書館のように静かだね。",
    "ここ、としょかんのようにしずかだね。",
    "It's as quiet as a library in here."
   ],
   [
    "すしのような日本料理が大好き！",
    "すしのようなにほんりょうりがだいすき！",
    "I love Japanese food like sushi!"
   ]
  ],
  "mist": [
   "Before a noun use のような. Before a verb or adjective use のように."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "兄は鳥___速く走ります。",
    "a": "のように",
    "o": [
     "のように",
     "のような",
     "らしい",
     "ために"
    ],
    "en": "My older brother runs as fast as a bird."
   },
   {
    "t": "choose",
    "en": "I want to live in a big city like Tokyo.",
    "a": "東京のような大きい町に住みたいです。",
    "o": [
     "東京のような大きい町に住みたいです。",
     "東京のように大きい町に住みたいです。",
     "東京らしい大きい町に住みたいです。",
     "東京ような大きい町に住みたいです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "氷の",
     "ように",
     "冷たい",
     "手"
    ],
    "en": "Hands as cold as ice"
   }
  ]
 },
 {
  "id": "g-n4-24",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜という意味です・〜と言っていました",
  "mean": "It means; someone said (passing a message on)",
  "img": "nametag",
  "form": [
   "A は B という意味です",
   "Person が \"message\" と言っていました",
   "〜と伝えていただけませんか: please pass on"
  ],
  "ex": [
   [
    "「禁煙」は、たばこを吸っちゃいけないって意味だよ。",
    "「きんえん」は、たばこをすっちゃいけないっていみだよ。",
    "禁煙 means you're not allowed to smoke."
   ],
   [
    "部長、明日は休むって言ってたよ。",
    "ぶちょう、あしたはやすむっていってたよ。",
    "The manager said he's off tomorrow."
   ]
  ],
  "mist": [
   "Use と言っていました to pass on a message, not と言いました."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "鈴木さんは少し遅れる___言っていました。",
    "a": "と",
    "o": [
     "と",
     "を",
     "に",
     "が"
    ],
    "en": "Suzuki-san said she'd be a little late."
   },
   {
    "t": "choose",
    "en": "What does this word mean?",
    "a": "この言葉はどういう意味ですか。",
    "o": [
     "この言葉はどういう意味ですか。",
     "この言葉はどうの意味ですか。",
     "この言葉は何という意味ありますか。",
     "この言葉はどう意味しましたか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "会議は",
     "三時からだと",
     "伝えてください"
    ],
    "en": "Please tell them the meeting is from three."
   }
  ]
 },
 {
  "id": "g-n4-32",
  "lv": "n4",
  "unit": "Looks and hearsay",
  "pat": "〜か・〜かどうか",
  "mean": "Embedded questions: whether, what, when",
  "img": "airport",
  "form": [
   "Question word + plain form + か: 何時に着くか教えてください",
   "Plain form + かどうか: whether or not"
  ],
  "ex": [
   [
    "会議が何時に終わるか、まだ分からないんだ。",
    "かいぎがなんじにおわるか、まだわからないんだ。",
    "I don't know yet what time the meeting will finish."
   ],
   [
    "忘れ物がないかどうか、もう一回確かめて。",
    "わすれものがないかどうか、もういっかいたしかめて。",
    "Check one more time that you haven't forgotten anything."
   ]
  ],
  "mist": [
   "Without a question word, use かどうか: 来るかどうか, not 来るか来ないかどうか."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "明日晴れる___、わかりません。",
    "a": "かどうか",
    "o": [
     "かどうか",
     "のか",
     "ことか",
     "ように"
    ],
    "en": "I don't know whether it'll be sunny tomorrow."
   },
   {
    "t": "choose",
    "en": "Please tell me where you bought it.",
    "a": "どこで買ったか教えてください。",
    "o": [
     "どこで買ったか教えてください。",
     "どこで買ったかどうか教えてください。",
     "どこで買ったのを教えてください。",
     "どこで買いましたか教えてください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この服が",
     "似合うかどうか",
     "見てください"
    ],
    "en": "Please see whether these clothes suit me."
   }
  ]
 },
 {
  "id": "g-n4-10",
  "lv": "n4",
  "unit": "Describing more",
  "pat": "〜やすい／〜にくい",
  "mean": "Easy to do / hard to do",
  "img": "study",
  "form": [
   "Stem + やすい (easy to)",
   "Stem + にくい (hard to)",
   "Both work like い-adjectives: わかりやすかった"
  ],
  "ex": [
   [
    "このペン、すごく書きやすい！",
    "このペン、すごくかきやすい！",
    "This pen is so easy to write with!",
    "study"
   ],
   [
    "この漢字、なかなか覚えにくいんだよね。",
    "このかんじ、なかなかおぼえにくいんだよね。",
    "This kanji is really hard to remember.",
    ""
   ],
   [
    "先生の説明、分かりやすかったね。",
    "せんせいのせつめい、わかりやすかったね。",
    "The teacher's explanation was easy to follow.",
    "teacher"
   ]
  ],
  "mist": [
   "Use the stem: 書くやすい is wrong.",
   "This やすい is not 安い (cheap)."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この靴は歩き___です。",
    "a": "やすい",
    "o": [
     "やすい",
     "たい",
     "ながら",
     "ので"
    ],
    "en": "These shoes are easy to walk in."
   },
   {
    "t": "choose",
    "en": "This medicine is hard to swallow.",
    "a": "この薬は飲みにくいです。",
    "o": [
     "この薬は飲みにくいです。",
     "この薬は飲むにくいです。",
     "この薬は飲んでにくいです。",
     "この薬は飲みにくくです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この",
     "地図は",
     "とても",
     "見やすいです"
    ],
    "en": "This map is very easy to read."
   }
  ]
 },
 {
  "id": "g-n4-36",
  "lv": "n4",
  "unit": "Describing more",
  "pat": "〜すぎます",
  "mean": "Too much, overly",
  "img": "drink",
  "form": [
   "Verb stem + すぎる: 食べすぎる",
   "い-adj stem + すぎる: 高すぎる; な-adj + すぎる: 静かすぎる"
  ],
  "ex": [
   [
    "昨日、ちょっと飲みすぎちゃった…。",
    "きのう、ちょっとのみすぎちゃった…。",
    "I drank a bit too much last night..."
   ],
   [
    "このスープ、しょっぱすぎない？",
    "このスープ、しょっぱすぎない？",
    "Isn't this soup way too salty?"
   ]
  ],
  "mist": [
   "いい becomes よすぎる, and ない becomes なさすぎる."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "このかばんは重___て、持てません。",
    "a": "すぎ",
    "o": [
     "すぎ",
     "そう",
     "やす",
     "にく"
    ],
    "en": "This bag is too heavy to carry."
   },
   {
    "t": "choose",
    "en": "I worked too much and got tired.",
    "a": "働きすぎて、疲れました。",
    "o": [
     "働きすぎて、疲れました。",
     "働くすぎて、疲れました。",
     "働いてすぎて、疲れました。",
     "働きすぎで、疲れまして。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この問題は",
     "私には",
     "難しすぎます"
    ],
    "en": "This question is too hard for me."
   }
  ]
 },
 {
  "id": "g-n4-37",
  "lv": "n4",
  "unit": "Describing more",
  "pat": "〜く／〜にします",
  "mean": "Make something (adjective); choose",
  "img": "kitchen",
  "form": [
   "い-adj く + します: 短くします",
   "な-adj and nouns に + します: 静かにします, コーヒーにします (I'll have…)"
  ],
  "ex": [
   [
    "短くしてください。夏なので。",
    "みじかくしてください。なつなので。",
    "Cut it short, please. It's summer."
   ],
   [
    "じゃあ、私は紅茶にします。",
    "じゃあ、わたしはこうちゃにします。",
    "Then I'll have tea."
   ]
  ],
  "mist": [
   "なる means it changes by itself; する means someone changes it."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "図書館では静か___してください。",
    "a": "に",
    "o": [
     "に",
     "く",
     "で",
     "が"
    ],
    "en": "Please be quiet in the library."
   },
   {
    "t": "choose",
    "en": "Could you make the room a little warmer?",
    "a": "部屋を少し暖かくしてもらえますか。",
    "o": [
     "部屋を少し暖かくしてもらえますか。",
     "部屋を少し暖かいにしてもらえますか。",
     "部屋を少し暖かくなってもらえますか。",
     "部屋が少し暖かくしてもらえますか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "会議は",
     "来週の月曜日に",
     "しましょう"
    ],
    "en": "Let's make the meeting next Monday."
   }
  ]
 },
 {
  "id": "g-n4-30",
  "lv": "n4",
  "unit": "Describing more",
  "pat": "〜の (turning a verb into a noun)",
  "mean": "The act of doing; のは／のが／のを",
  "img": "park",
  "form": [
   "Plain form + の + は／が／を",
   "〜のが好き／上手／早い; 〜のを忘れました",
   "〜のは＋noun＋です: highlights the key part"
  ],
  "ex": [
   [
    "写真を撮るのが好きなんだ。",
    "しゃしんをとるのがすきなんだ。",
    "I love taking photos."
   ],
   [
    "あ、電気消すの忘れた！",
    "あ、でんきけすのわすれた！",
    "Oh, I forgot to turn off the lights!"
   ],
   [
    "生まれたのは大阪だけど、育ったのは東京なんだ。",
    "うまれたのはおおさかだけど、そだったのはとうきょうなんだ。",
    "I was born in Osaka, but I grew up in Tokyo."
   ]
  ],
  "mist": [
   "After 好き and 上手, use の, not こと, in everyday speech."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "一人で山に登る___は危ないです。",
    "a": "の",
    "o": [
     "の",
     "こと",
     "もの",
     "ん"
    ],
    "en": "Climbing a mountain alone is dangerous."
   },
   {
    "t": "choose",
    "en": "My younger brother is fast at eating.",
    "a": "弟は食べるのが速いです。",
    "o": [
     "弟は食べるのが速いです。",
     "弟は食べるが速いです。",
     "弟は食べるのを速いです。",
     "弟は食べるのに速いです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "宿題を",
     "出すのを",
     "忘れました"
    ],
    "en": "I forgot to hand in my homework."
   }
  ]
 },
 {
  "id": "g-n4-46",
  "lv": "n4",
  "unit": "Describing more",
  "pat": "〜ることがある／number + も",
  "mean": "Sometimes happens; as many as",
  "img": "calendar",
  "form": [
   "Dictionary form + ことがある = it sometimes happens",
   "Negative: 〜ないことがある = sometimes does not",
   "A number or amount + も stresses that it is a lot: 三時間も"
  ],
  "ex": [
   [
    "寝坊して、朝ご飯食べないで会社に行くこともあるよ。",
    "ねぼうして、あさごはんたべないでかいしゃにいくこともあるよ。",
    "Sometimes I sleep in and go to work without breakfast."
   ],
   [
    "この道、夜になると暗くてちょっと怖いことがある。",
    "このみち、よるになるとくらくてちょっとこわいことがある。",
    "This road can get dark and a bit scary at night."
   ],
   [
    "バスが来なくて、駅まで一時間も歩いたんだよ。",
    "バスがこなくて、えきまでいちじかんもあるいたんだよ。",
    "The bus didn't come, so I walked a whole hour to the station."
   ],
   [
    "この時計、十万円もしたんだって！",
    "このとけい、じゅうまんえんもしたんだって！",
    "Apparently this watch cost a whopping 100,000 yen!"
   ]
  ],
  "mist": [
   "〜たことがある is about past experience. 〜ることがある is about something that happens now and then."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "忙しいときは、昼ごはんを食べない___。",
    "a": "ことがあります",
    "o": [
     "ことがあります",
     "ことがありました",
     "ことにします",
     "ようにします"
    ],
    "en": "When I am busy, I sometimes skip lunch."
   },
   {
    "t": "choose",
    "en": "I waited as long as two hours.",
    "a": "二時間も待ちました。",
    "o": [
     "二時間も待ちました。",
     "二時間しか待ちました。",
     "二時間で待ちました。",
     "二時間を待ちました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "週末は",
     "友だちと",
     "山に登る",
     "ことがあります"
    ],
    "en": "At weekends I sometimes climb mountains with friends."
   }
  ]
 },
 {
  "id": "g-n4-34",
  "lv": "n4",
  "unit": "Giving, passive and causative",
  "pat": "いただきます・くださいます・やります",
  "mean": "Polite giving and receiving, and giving to animals or plants",
  "img": "package",
  "form": [
   "From a superior: 先生にいただきました; 先生がくださいました",
   "To a junior, animal or plant: 犬にえさをやります",
   "Favours: 〜ていただく, 〜てくださる, 〜てやる"
  ],
  "ex": [
   [
    "社長に記念品をいただきました。",
    "しゃちょうにきねんひんをいただきました。",
    "I received a commemorative gift from the company president."
   ],
   [
    "先生が推薦状を書いてくださったんです。",
    "せんせいがすいせんじょうをかいてくださったんです。",
    "My teacher kindly wrote me a reference letter."
   ]
  ],
  "mist": [
   "Don't use やる toward people you should respect; use あげる or さしあげる."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "毎朝、花に水を___。",
    "a": "やります",
    "o": [
     "やります",
     "くださいます",
     "いただきます",
     "もらいます"
    ],
    "en": "I water the flowers every morning."
   },
   {
    "t": "choose",
    "en": "The manager kindly showed me the way.",
    "a": "部長が道を教えてくださいました。",
    "o": [
     "部長が道を教えてくださいました。",
     "部長が道を教えていただきました。",
     "部長に道を教えてくださいました。",
     "部長が道を教えてやりました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "先生に",
     "作文を",
     "直していただきました"
    ],
    "en": "My teacher kindly corrected my essay."
   }
  ]
 },
 {
  "id": "g-n4-29",
  "lv": "n4",
  "unit": "Giving, passive and causative",
  "pat": "Passive basics (〜られる)",
  "mean": "Something is done to someone; things made or done by people",
  "img": "classroom",
  "form": [
   "Group 1: 呼ぶ → 呼ばれる; Group 2: 見る → 見られる; する → される, 来る → 来られる",
   "Person に + passive: 先生にほめられました",
   "Things: この寺は八百年前に建てられました; creators with によって"
  ],
  "ex": [
   [
    "子どものころ、よく母に叱られたなあ。",
    "こどものころ、よくははにしかられたなあ。",
    "I used to get told off by my mum a lot as a kid."
   ],
   [
    "この車、日本で作られてるんだよ。",
    "このくるま、にほんでつくられてるんだよ。",
    "This car's made in Japan."
   ]
  ],
  "mist": [
   "The doer takes に (or によって for works and inventions), not が."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "財布を盗ま___ました。",
    "a": "れ",
    "o": [
     "れ",
     "せ",
     "られ",
     "させ"
    ],
    "en": "I had my wallet stolen."
   },
   {
    "t": "choose",
    "en": "I was invited to a party by my coworker.",
    "a": "同僚にパーティーに招待されました。",
    "o": [
     "同僚にパーティーに招待されました。",
     "同僚がパーティーに招待されました。",
     "同僚にパーティーを招待させました。",
     "同僚をパーティーに招待されました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この小説は",
     "多くの国で",
     "読まれています"
    ],
    "en": "This novel is read in many countries."
   }
  ]
 },
 {
  "id": "g-n4-43",
  "lv": "n4",
  "unit": "Giving, passive and causative",
  "pat": "Causative (〜させる)",
  "mean": "Make or let someone do",
  "img": "school",
  "form": [
   "Group 1: 行く → 行かせる; Group 2: 食べる → 食べさせる; する → させる, 来る → 来させる",
   "Person を (make) or に (let, with an object)",
   "〜させていただけませんか: please let me"
  ],
  "ex": [
   [
    "母は弟に無理やり野菜を食べさせた。",
    "はははおとうとにむりやりやさいをたべさせた。",
    "My mum made my little brother eat his vegetables."
   ],
   [
    "ちょっと考えさせてください。",
    "ちょっとかんがえさせてください。",
    "Let me think about it a little."
   ]
  ],
  "mist": [
   "Use させてください to ask permission politely for yourself."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "部長は新人に資料をコピーさ___ました。",
    "a": "せ",
    "o": [
     "せ",
     "れ",
     "られ",
     "え"
    ],
    "en": "The manager had the new employee copy the materials."
   },
   {
    "t": "choose",
    "en": "Could you let me go home early today?",
    "a": "今日は早く帰らせていただけませんか。",
    "o": [
     "今日は早く帰らせていただけませんか。",
     "今日は早く帰られていただけませんか。",
     "今日は早く帰させていただけませんか。",
     "今日は早く帰らせてもらいましたか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "子どもに",
     "好きなことを",
     "させています"
    ],
    "en": "I let my children do what they like."
   }
  ]
 },
 {
  "id": "g-n4-44",
  "lv": "n4",
  "unit": "Polite speech",
  "pat": "Respectful language (尊敬語)",
  "mean": "Raising the other person's actions",
  "img": "hotel",
  "form": [
   "Passive-shaped: 書かれる, 来られる",
   "お + stem + になる: お帰りになる",
   "Special verbs: いらっしゃる (be, go, come), 召し上がる, おっしゃる, ご覧になる, なさる",
   "お + stem + ください: お待ちください"
  ],
  "ex": [
   [
    "社長はもうお帰りになりました。",
    "しゃちょうはもうおかえりになりました。",
    "The president has already left for the day."
   ],
   [
    "どうぞ、こちらでお待ちください。",
    "どうぞ、こちらでおまちください。",
    "Please, have a seat here and wait."
   ]
  ],
  "mist": [
   "Never use 尊敬語 for your own actions; use 謙譲語 instead."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "先生は何時にいらっしゃいますか。…三時に___そうです。",
    "a": "いらっしゃる",
    "o": [
     "いらっしゃる",
     "参る",
     "伺う",
     "おる"
    ],
    "en": "What time is the teacher coming? …I hear he's coming at three."
   },
   {
    "t": "choose",
    "en": "Please have some (food), sir.",
    "a": "どうぞ召し上がってください。",
    "o": [
     "どうぞ召し上がってください。",
     "どうぞいただいてください。",
     "どうぞお食べしてください。",
     "どうぞ召し上がりします。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "お客様は",
     "何を",
     "お飲みになりますか"
    ],
    "en": "What would the guest like to drink?"
   }
  ]
 },
 {
  "id": "g-n4-45",
  "lv": "n4",
  "unit": "Polite speech",
  "pat": "Humble language (謙譲語)",
  "mean": "Lowering your own actions to show respect",
  "img": "office",
  "form": [
   "お + stem + します: お持ちします; ご + する-noun + します: ご案内します",
   "Special verbs: 参る (go, come), おる (be), いただく, 申す (say), 伺う (visit, ask), 拝見する"
  ],
  "ex": [
   [
    "お荷物、お持ちしますね。",
    "おにもつ、おもちしますね。",
    "Let me take your bags."
   ],
   [
    "では、明日十時にそちらへ参ります。",
    "では、あしたじゅうじにそちらへまいります。",
    "Then I'll come to your office at ten tomorrow."
   ]
  ],
  "mist": [
   "Don't use 謙譲語 for the listener's actions: say いらっしゃいますか, not 参りますか."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "はじめまして。山田と___ます。",
    "a": "申し",
    "o": [
     "申し",
     "おっしゃい",
     "言われ",
     "参り"
    ],
    "en": "Nice to meet you. My name is Yamada."
   },
   {
    "t": "choose",
    "en": "I will show you to your room.",
    "a": "お部屋にご案内します。",
    "o": [
     "お部屋にご案内します。",
     "お部屋にご案内になります。",
     "お部屋に案内なさいます。",
     "お部屋にご案内してください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "明日",
     "御社に",
     "伺います"
    ],
    "en": "I will visit your company tomorrow."
   }
  ]
 },
 {
  "id": "g-n3-01",
  "lv": "n3",
  "unit": "Plans and changes",
  "pat": "〜ようにする",
  "mean": "Make a point of, try to (habit you keep up)",
  "img": "eat",
  "form": [
   "Dictionary form or nai-form + ようにする",
   "ようにしている: a habit you keep up",
   "ようにしてください: please make sure to"
  ],
  "ex": [
   [
    "毎日、日本語のニュースを聞くようにしてるんだ。",
    "まいにち、にほんごのニュースをきくようにしてるんだ。",
    "I make a point of listening to the news in Japanese every day.",
    "tv"
   ],
   [
    "夜はコーヒー飲まないようにしてる。眠れなくなるから。",
    "よるはコーヒーのまないようにしてる。ねむれなくなるから。",
    "I try not to drink coffee at night. It keeps me up.",
    "cafe"
   ],
   [
    "明日は寝坊しないようにね！",
    "あしたはねぼうしないようにね！",
    "Try not to sleep in tomorrow!",
    "clock"
   ]
  ],
  "mist": [
   "Don't confuse it with ようになる, which is about a change happening.",
   "Use the plain form, not the masu form."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "忘れない___にしてください。",
    "a": "よう",
    "o": [
     "よう",
     "ため",
     "そう",
     "ほう"
    ],
    "en": "Please make sure you don't forget."
   },
   {
    "t": "choose",
    "en": "I try to walk to work.",
    "a": "会社まで歩くようにしています。",
    "o": [
     "会社まで歩くようにしています。",
     "会社まで歩くようにいます。",
     "会社まで歩きようにしています。",
     "会社まで歩くようでしています。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "健康の",
     "ために",
     "早く寝る",
     "ようにしています"
    ],
    "en": "I try to go to bed early for my health."
   }
  ]
 },
 {
  "id": "g-n3-02",
  "lv": "n3",
  "unit": "Plans and changes",
  "pat": "〜ようになる",
  "mean": "Come to, become able to (a change)",
  "img": "student",
  "form": [
   "Dictionary or potential form + ようになる",
   "Stopped doing: nai-form minus い + くなる (吸わなくなる)"
  ],
  "ex": [
   [
    "やっと日本語で話せるようになった！",
    "やっとにほんごではなせるようになった！",
    "I can finally speak in Japanese!",
    "student"
   ],
   [
    "運動始めてから、よく眠れるようになったよ。",
    "うんどうはじめてから、よくねむれるようになったよ。",
    "Since I started exercising, I've been sleeping much better.",
    ""
   ],
   [
    "うちの子、やっと野菜を食べるようになったの。",
    "うちのこ、やっとやさいをたべるようになったの。",
    "My kid's finally started eating vegetables.",
    "eat"
   ]
  ],
  "mist": [
   "For stopped doing, 〜なくなる sounds more natural than 〜ないようになる.",
   "ようになる shows a change over time, not a single event."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "自転車に乗れる___になりました。",
    "a": "よう",
    "o": [
     "よう",
     "ため",
     "はず",
     "そう"
    ],
    "en": "I've learned to ride a bicycle."
   },
   {
    "t": "choose",
    "en": "He stopped smoking.",
    "a": "彼はたばこを吸わなくなりました。",
    "o": [
     "彼はたばこを吸わなくなりました。",
     "彼はたばこを吸わないになりました。",
     "彼はたばこを吸うなくなりました。",
     "彼はたばこを吸わなくになりました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "漢字が",
     "少し",
     "読めるように",
     "なりました"
    ],
    "en": "I've become able to read a little kanji.",
    "alts": [
     [
      "少し",
      "漢字が",
      "読めるように",
      "なりました"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n3-08",
  "lv": "n3",
  "unit": "Plans and changes",
  "pat": "〜ことにする／〜ことになる",
  "mean": "Decide to / it has been decided that",
  "img": "office",
  "form": [
   "Dictionary or nai-form + ことにする: your own decision",
   "Dictionary or nai-form + ことになる: decided by others or circumstances"
  ],
  "ex": [
   [
    "来年から日本語学校に通うことにしたんだ！",
    "らいねんからにほんごがっこうにかようことにしたんだ！",
    "I've decided to go to a Japanese language school from next year!",
    "school"
   ],
   [
    "来月、大阪に転勤することになりました。",
    "らいげつ、おおさかにてんきんすることになりました。",
    "I'm being transferred to Osaka next month.",
    "office"
   ],
   [
    "お酒、やめることにした。",
    "おさけ、やめることにした。",
    "I've decided to quit drinking.",
    ""
   ]
  ],
  "mist": [
   "ことにする is your choice. ことになる is decided by others, and also sounds modest when you share your own news.",
   "Use the plain form before こと."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "毎朝ジョギングをする___にしました。",
    "a": "こと",
    "o": [
     "こと",
     "ため",
     "はず",
     "そう"
    ],
    "en": "I've decided to go jogging every morning."
   },
   {
    "t": "choose",
    "en": "The company has decided that I will go to Tokyo.",
    "a": "東京に行くことになりました。",
    "o": [
     "東京に行くことになりました。",
     "東京に行くことにしました。",
     "東京に行きことになりました。",
     "東京に行くのことになりました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "今年は",
     "旅行に",
     "行かない",
     "ことにしました"
    ],
    "en": "I've decided not to go on a trip this year."
   }
  ]
 },
 {
  "id": "g-n3-14",
  "lv": "n3",
  "unit": "Plans and changes",
  "pat": "〜ようと思う・〜ようとする・〜ようとしない",
  "mean": "Intend to; try to (or be about to); refuse to",
  "img": "train",
  "form": [
   "Volitional + と思う: intention",
   "Volitional + とする: trying, or just about to",
   "Volitional + としない: won't (another person's refusal)"
  ],
  "ex": [
   [
    "ドアを開けようとしたとき、電話が鳴った。",
    "ドアをあけようとしたとき、でんわがなった。",
    "Just as I was about to open the door, the phone rang."
   ],
   [
    "弟、何回言っても部屋を片付けようとしないんだよ。",
    "おとうと、なんかいいってもへやをかたづけようとしないんだよ。",
    "No matter how many times I tell him, my brother won't tidy his room."
   ]
  ],
  "mist": [
   "としない describes someone else; for yourself use つもりはない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "電車に乗ろう___したら、ドアが閉まってしまった。",
    "a": "と",
    "o": [
     "と",
     "に",
     "を",
     "が"
    ],
    "en": "When I tried to get on the train, the doors closed."
   },
   {
    "t": "choose",
    "en": "The child won't eat vegetables.",
    "a": "その子は野菜を食べようとしない。",
    "o": [
     "その子は野菜を食べようとしない。",
     "その子は野菜を食べようと思わない。",
     "その子は野菜を食べるようとしない。",
     "その子は野菜を食べようにしない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "寝ようとした",
     "ときに",
     "地震があった"
    ],
    "en": "There was an earthquake just as I was about to sleep."
   }
  ]
 },
 {
  "id": "g-n3-13",
  "lv": "n3",
  "unit": "Plans and changes",
  "pat": "〜ように (as, hoping, asking)",
  "mean": "As (shown); I hope; ask someone to",
  "img": "classroom",
  "form": [
   "Verb / noun の + ように: as: 次の例のように書いてください",
   "Verb + ように (hope): 合格しますように",
   "〜ように言う／頼む／伝える: indirect request"
  ],
  "ex": [
   [
    "前にも言ったように、締め切りは金曜日だからね。",
    "まえにもいったように、しめきりはきんようびだからね。",
    "Like I said before, the deadline's Friday."
   ],
   [
    "風邪、早く治りますように。",
    "かぜ、はやくなおりますように。",
    "I hope your cold gets better soon."
   ],
   [
    "医者にお酒を飲まないように言われちゃった。",
    "いしゃにおさけをのまないようにいわれちゃった。",
    "The doctor told me not to drink."
   ]
  ],
  "mist": [
   "After ますように, there is no main verb: it is a wish on its own."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "次の例___書いてください。",
    "a": "のように",
    "o": [
     "のように",
     "ように",
     "そうに",
     "ために"
    ],
    "en": "Please write it like the following example."
   },
   {
    "t": "choose",
    "en": "I asked my son to come home early.",
    "a": "息子に早く帰るように言いました。",
    "o": [
     "息子に早く帰るように言いました。",
     "息子に早く帰るために言いました。",
     "息子に早く帰ったように言いました。",
     "息子に早く帰りますように言いました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "いい",
     "一年に",
     "なりますように"
    ],
    "en": "May it be a good year."
   }
  ]
 },
 {
  "id": "g-n3-05",
  "lv": "n3",
  "unit": "Seems and hearsay",
  "pat": "〜ようだ／〜みたいだ",
  "mean": "It seems, it looks as if (judging from signs)",
  "img": "hotel",
  "form": [
   "Plain form + ようです or みたいです",
   "Nouns: 雨のようです, 雨みたいです",
   "な-adj: 静かなようです, 静かみたいです",
   "みたい is casual, ようです is more formal"
  ],
  "ex": [
   [
    "電気消えてるし、だれもいないようだね。",
    "でんききえてるし、だれもいないようだね。",
    "The lights are off. Looks like nobody's home.",
    ""
   ],
   [
    "なんか寒気がする。風邪ひいたみたい。",
    "なんかさむけがする。かぜひいたみたい。",
    "I feel chilly. I think I've caught a cold.",
    ""
   ],
   [
    "彼、かなり疲れてるみたいだったよ。",
    "かれ、かなりつかれてるみたいだったよ。",
    "He seemed pretty tired.",
    "office"
   ]
  ],
  "mist": [
   "Nouns need の before ようだ: 雨ようです is wrong.",
   "Use ようです in business writing and みたい with friends."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "外は雨の___です。",
    "a": "よう",
    "o": [
     "よう",
     "そう",
     "みたい",
     "らしい"
    ],
    "en": "It seems to be raining outside."
   },
   {
    "t": "choose",
    "en": "It seems the meeting has finished.",
    "a": "会議は終わったようです。",
    "o": [
     "会議は終わったようです。",
     "会議は終わったのようです。",
     "会議は終わりようです。",
     "会議は終わったようなです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "部長は",
     "今日",
     "休みの",
     "ようです"
    ],
    "en": "It seems the manager is off today.",
    "alts": [
     [
      "今日",
      "部長は",
      "休みの",
      "ようです"
     ]
    ]
   }
  ]
 },
 {
  "id": "g-n3-12",
  "lv": "n3",
  "unit": "Seems and hearsay",
  "pat": "〜らしい・〜っぽい",
  "mean": "Apparently; typical of; -ish",
  "img": "friends",
  "form": [
   "Plain form + らしい: I hear that, it seems (from information)",
   "Noun + らしい: typical of a real one: 男らしい, 春らしい",
   "Noun or stem + っぽい: -ish, tends to: 子どもっぽい, 忘れっぽい"
  ],
  "ex": [
   [
    "来週から値上げするらしいよ。",
    "らいしゅうからねあげするらしいよ。",
    "Apparently prices are going up from next week."
   ],
   [
    "今日は秋らしい、気持ちのいい天気だね。",
    "きょうはあきらしい、きもちのいいてんきだね。",
    "It's a lovely, proper autumn day."
   ],
   [
    "最近、忘れっぽくて困ってるんだ。",
    "さいきん、わすれっぽくてこまってるんだ。",
    "I've been so forgetful lately, it's a problem."
   ]
  ],
  "mist": [
   "っぽい is casual and often negative; らしい after a noun praises a true example."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "あの二人、付き合っている___よ。",
    "a": "らしい",
    "o": [
     "らしい",
     "っぽい",
     "ばかり",
     "ようにする"
    ],
    "en": "Apparently those two are dating."
   },
   {
    "t": "choose",
    "en": "He gets angry easily.",
    "a": "彼は怒りっぽい。",
    "o": [
     "彼は怒りっぽい。",
     "彼は怒るっぽい。",
     "彼は怒りらしい人だ。",
     "彼は怒りっぽいらしいだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "今日は",
     "夏らしい",
     "いい天気だ"
    ],
    "en": "It's lovely, summer-like weather today."
   }
  ]
 },
 {
  "id": "g-n3-18",
  "lv": "n3",
  "unit": "Seems and hearsay",
  "pat": "〜という (人／の)・〜というのは",
  "mean": "Called; what X means is; is it true that",
  "img": "nametag",
  "form": [
   "Name + という + noun: 佐藤という人",
   "A というのは B ということだ: defining a word",
   "〜というのは本当ですか: checking a rumour"
  ],
  "ex": [
   [
    "さっき、山本さんという方から電話がありましたよ。",
    "さっき、やまもとさんというかたからでんわがありましたよ。",
    "Someone called Yamamoto phoned earlier."
   ],
   [
    "「積ん読」っていうのは、本を買って読まないで積んでおくことだよ。",
    "「つんどく」っていうのは、ほんをかってよまないでつんでおくことだよ。",
    "積ん読 means buying books and leaving them piled up unread."
   ],
   [
    "会社が引っ越すっていうの、本当？",
    "かいしゃがひっこすっていうの、ほんとう？",
    "Is it true the company's moving offices?"
   ]
  ],
  "mist": [
   "Casual speech shortens というのは to って."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "「ドタキャン」___、直前にキャンセルすることです。",
    "a": "というのは",
    "o": [
     "というのは",
     "というより",
     "といっても",
     "というと"
    ],
    "en": "\"Dotakyan\" means cancelling at the last minute."
   },
   {
    "t": "choose",
    "en": "I read a book called \"Kokoro\".",
    "a": "「こころ」という本を読みました。",
    "o": [
     "「こころ」という本を読みました。",
     "「こころ」と本を読みました。",
     "「こころ」といって本を読みました。",
     "「こころ」というの本を読みました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "部長が辞めるというのは",
     "本当",
     "ですか"
    ],
    "en": "Is it true that the manager is quitting?"
   }
  ]
 },
 {
  "id": "g-n3-31",
  "lv": "n3",
  "unit": "Seems and hearsay",
  "pat": "〜っけ・〜しかない・〜って・〜もん",
  "mean": "Was it…?; have no choice but; they say / called; because (casual)",
  "img": "friends",
  "form": [
   "Plain past + っけ: checking something you've half forgotten",
   "Dictionary form + しかない: only option",
   "って: casual と or という, or \"I heard\"",
   "〜もん(だ): casual reason, often childish"
  ],
  "ex": [
   [
    "会議って何時からだっけ？",
    "かいぎってなんじからだっけ？",
    "What time was the meeting again?"
   ],
   [
    "終電逃しちゃったから、タクシーで帰るしかないね。",
    "しゅうでんのがしちゃったから、タクシーでかえるしかないね。",
    "We've missed the last train, so there's nothing for it but a taxi."
   ],
   [
    "田中さん、来月結婚するって！",
    "たなかさん、らいげつけっこんするって！",
    "Tanaka-san's getting married next month!"
   ]
  ],
  "mist": [
   "These are casual; don't use them with customers."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "あの人の名前、何だった___？",
    "a": "っけ",
    "o": [
     "っけ",
     "って",
     "もん",
     "しか"
    ],
    "en": "What was that person's name again?"
   },
   {
    "t": "choose",
    "en": "Nobody can do it, so I have to do it myself.",
    "a": "だれもできないから、自分でやるしかない。",
    "o": [
     "だれもできないから、自分でやるしかない。",
     "だれもできないから、自分でやるしかある。",
     "だれもできないから、自分でやるっけ。",
     "だれもできないから、自分でやらしかない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "だって",
     "まだ",
     "子どもだもん"
    ],
    "en": "Well, I'm still a kid."
   }
  ]
 },
 {
  "id": "g-n3-30",
  "lv": "n3",
  "unit": "Seems and hearsay",
  "pat": "〜ことはない・〜ということだ・〜ことだ・〜ことか",
  "mean": "No need to; it means / I hear; you should; how very",
  "img": "study",
  "form": [
   "Dictionary form + ことはない: there's no need",
   "〜ということだ: that means; I hear that",
   "Dictionary form + ことだ: advice (the best thing is)",
   "どんなに／何度 + 〜ことか: how much (strong feeling)"
  ],
  "ex": [
   [
    "簡単な手術だから、心配することはないよ。",
    "かんたんなしゅじゅつだから、しんぱいすることはないよ。",
    "It's a simple operation, so there's no need to worry."
   ],
   [
    "合格したいなら、毎日少しずつ勉強することだね。",
    "ごうかくしたいなら、まいにちすこしずつべんきょうすることだね。",
    "If you want to pass, you should study a little every day."
   ],
   [
    "この日をどんなに待っていたことか。",
    "このひをどんなにまっていたことか。",
    "You have no idea how long I've waited for this day."
   ]
  ],
  "mist": [
   "ことはない gives comfort; it isn't a ban."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "まだ時間があるから、急ぐ___はない。",
    "a": "こと",
    "o": [
     "こと",
     "もの",
     "わけ",
     "はず"
    ],
    "en": "There's still time, so no need to hurry."
   },
   {
    "t": "choose",
    "en": "The notice says the shop is closed tomorrow.",
    "a": "お知らせによると、明日は休みだということだ。",
    "o": [
     "お知らせによると、明日は休みだということだ。",
     "お知らせによると、明日は休みだことだ。",
     "お知らせによると、明日は休みだということか。",
     "お知らせによると、明日は休むことはない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "風邪のときは",
     "よく寝る",
     "ことだ"
    ],
    "en": "When you have a cold, the best thing is to sleep well."
   }
  ]
 },
 {
  "id": "g-n3-11",
  "lv": "n3",
  "unit": "Casual speech",
  "pat": "〜ないと／〜なくちゃ・〜ちゃう・〜とく",
  "mean": "Casual forms: have to; end up; do in advance",
  "img": "clock",
  "form": [
   "なければならない → ないと／なくちゃ／なきゃ",
   "てしまう → ちゃう (でしまう → じゃう)",
   "ておく → とく (でおく → どく)"
  ],
  "ex": [
   [
    "やばい、もう八時だ。急がないと！",
    "やばい、もうはちじだ。いそがないと！",
    "Oh no, it's already eight. I've got to hurry!"
   ],
   [
    "ごめん、ケーキ全部食べちゃった。",
    "ごめん、ケーキぜんぶたべちゃった。",
    "Sorry, I ate all the cake."
   ],
   [
    "飲み物、冷蔵庫に入れとくね。",
    "のみもの、れいぞうこにいれとくね。",
    "I'll pop the drinks in the fridge."
   ]
  ],
  "mist": [
   "These are spoken forms; write the full forms in emails and reports."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "明日テストだから、勉強し___。",
    "a": "なくちゃ",
    "o": [
     "なくちゃ",
     "ちゃう",
     "とく",
     "なくて"
    ],
    "en": "There's a test tomorrow, so I have to study."
   },
   {
    "t": "choose",
    "en": "I accidentally deleted the file. (casual)",
    "a": "ファイルを消しちゃった。",
    "o": [
     "ファイルを消しちゃった。",
     "ファイルを消しとった。",
     "ファイルを消さなくちゃった。",
     "ファイルを消しじゃった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "チケットは",
     "私が",
     "買っとくよ"
    ],
    "en": "I'll buy the tickets ahead of time."
   }
  ]
 },
 {
  "id": "g-n3-20",
  "lv": "n3",
  "unit": "Casual speech",
  "pat": "〜てごらん・〜ように言う・〜なと言われた・〜てくれと頼まれた",
  "mean": "Try it (to a junior); passing on orders and requests",
  "img": "school",
  "form": [
   "て-form + ごらん: try (kindly, to a child or junior)",
   "Plain command + と言われた: 走れ／走るなと言われた",
   "て-form + くれと頼まれた: was asked to"
  ],
  "ex": [
   [
    "この問題、自分でやってごらん。",
    "このもんだい、じぶんでやってごらん。",
    "Try this one yourself."
   ],
   [
    "課長に、明日は遅れるなって言われた。",
    "かちょうに、あしたはおくれるなっていわれた。",
    "The section chief told me not to be late tomorrow."
   ],
   [
    "友達に引っ越しを手伝ってくれって頼まれちゃった。",
    "ともだちにひっこしをてつだってくれってたのまれちゃった。",
    "A friend asked me to help them move."
   ]
  ],
  "mist": [
   "てごらん is only for people below you; don't say it to your boss."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "先生に、教室で騒ぐ___と言われた。",
    "a": "な",
    "o": [
     "な",
     "ろ",
     "よう",
     "か"
    ],
    "en": "The teacher told us not to make noise in the classroom."
   },
   {
    "t": "choose",
    "en": "My mother asked me to buy milk.",
    "a": "母に牛乳を買ってくれと頼まれた。",
    "o": [
     "母に牛乳を買ってくれと頼まれた。",
     "母が牛乳を買ってくれと頼まれた。",
     "母に牛乳を買ってくれるを頼まれた。",
     "母に牛乳を買えてと頼まれた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この花の",
     "においを",
     "かいでごらん"
    ],
    "en": "Smell this flower."
   }
  ]
 },
 {
  "id": "g-n3-26",
  "lv": "n3",
  "unit": "Casual speech",
  "pat": "〜たがる・〜てほしい・〜ふりをする",
  "mean": "Someone wants to; I want you to; pretend",
  "img": "friends",
  "form": [
   "Stem + たがる: another person shows they want to (negative たがらない)",
   "て-form + ほしい: I want someone to do",
   "Plain form / noun の + ふりをする: pretend"
  ],
  "ex": [
   [
    "息子が全然野菜を食べたがらないの。",
    "むすこがぜんぜんやさいをたべたがらないの。",
    "My son just won't eat his vegetables."
   ],
   [
    "もうちょっとゆっくり話してほしいな。",
    "もうちょっとゆっくりはなしてほしいな。",
    "I wish you'd speak a little more slowly."
   ],
   [
    "あいつ、寝てるふりしてるだけだよ。",
    "あいつ、ねてるふりしてるだけだよ。",
    "He's just pretending to be asleep."
   ]
  ],
  "mist": [
   "たい is for your own wishes; たがる describes other people."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この仕事は、あなたにやって___。",
    "a": "ほしい",
    "o": [
     "ほしい",
     "たがる",
     "ふり",
     "ほしがる"
    ],
    "en": "I want you to do this job."
   },
   {
    "t": "choose",
    "en": "He pretended not to know.",
    "a": "彼は知らないふりをした。",
    "o": [
     "彼は知らないふりをした。",
     "彼は知らないのふりをした。",
     "彼は知らなかったふりにした。",
     "彼は知らないたがった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "子どもは",
     "何でも",
     "やりたがる"
    ],
    "en": "Children want to try everything."
   }
  ]
 },
 {
  "id": "g-n3-09",
  "lv": "n3",
  "unit": "Passive and causative",
  "pat": "Passive 〜られる",
  "mean": "Be done to (by someone)",
  "img": "teacher",
  "form": [
   "u-verbs: a + れる (書く→書かれる, 言う→言われる)",
   "ru-verbs: られる (見る→見られる)",
   "する → される, 来る → 来られる (こられる)",
   "The doer takes に"
  ],
  "ex": [
   [
    "先生に褒められて、ちょっと照れちゃった。",
    "せんせいにほめられて、ちょっとてれちゃった。",
    "The teacher praised me and I got a bit embarrassed.",
    "teacher"
   ],
   [
    "満員電車で足を踏まれた。最悪…。",
    "まんいんでんしゃであしをふまれた。さいあく…。",
    "Someone stepped on my foot on a packed train. The worst...",
    "train"
   ],
   [
    "このお寺、八百年前に建てられたんだって。",
    "このおてら、はっぴゃくねんまえにたてられたんだって。",
    "Apparently this temple was built eight hundred years ago.",
    ""
   ]
  ],
  "mist": [
   "言う becomes 言われる, not 言あれる.",
   "The person who does it takes に, not が."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "母にしか___ました。",
    "a": "られ",
    "o": [
     "られ",
     "させ",
     "させられ",
     "たがり"
    ],
    "en": "I was scolded by my mother."
   },
   {
    "t": "choose",
    "en": "My bag was stolen.",
    "a": "かばんを盗まれました。",
    "o": [
     "かばんを盗まれました。",
     "かばんを盗みられました。",
     "かばんを盗むられました。",
     "かばんを盗まられました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この",
     "小説は",
     "多くの人に",
     "読まれています"
    ],
    "en": "This novel is read by many people."
   }
  ]
 },
 {
  "id": "g-n3-10",
  "lv": "n3",
  "unit": "Passive and causative",
  "pat": "Causative 〜させる",
  "mean": "Make or let someone do",
  "img": "kitchen",
  "form": [
   "u-verbs: a + せる (行く→行かせる)",
   "ru-verbs: させる (食べる→食べさせる)",
   "する → させる, 来る → 来させる (こさせる)",
   "〜させてください: please let me"
  ],
  "ex": [
   [
    "うちの母、弟に毎日野菜を食べさせてるよ。",
    "うちのはは、おとうとにまいにちやさいをたべさせてるよ。",
    "My mum makes my little brother eat vegetables every day.",
    "kitchen"
   ],
   [
    "部長に急に大阪へ出張させられたんだ。",
    "ぶちょうにきゅうにおおさかへしゅっちょうさせられたんだ。",
    "My boss suddenly sent me on a business trip to Osaka.",
    "office"
   ],
   [
    "うーん、ちょっと考えさせて。",
    "うーん、ちょっとかんがえさせて。",
    "Hmm, let me think about it.",
    ""
   ]
  ],
  "mist": [
   "書く becomes 書かせる, not 書きさせる.",
   "〜させてください is a polite way to ask to do something yourself."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "子どもに部屋を掃除___。",
    "a": "させました",
    "o": [
     "させました",
     "さしました",
     "しさせました",
     "させりました"
    ],
    "en": "I had my child clean the room."
   },
   {
    "t": "choose",
    "en": "Please let me take tomorrow off.",
    "a": "明日は休ませてください。",
    "o": [
     "明日は休ませてください。",
     "明日は休まされてください。",
     "明日は休みさせてください。",
     "明日は休むさせてください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "先生は",
     "学生に",
     "作文を",
     "書かせました"
    ],
    "en": "The teacher had the students write an essay."
   }
  ]
 },
 {
  "id": "g-n3-15",
  "lv": "n3",
  "unit": "Only, even and emphasis",
  "pat": "〜ばかり・〜しか〜ない・〜さえ・〜こそ",
  "mean": "Nothing but; only; even; precisely this",
  "img": "study",
  "form": [
   "ばかり: only, too much of one thing (often negative)",
   "だけしか〜ない: stronger \"only\"",
   "さえ: even (so the rest is obvious)",
   "こそ: this, and nothing else"
  ],
  "ex": [
   [
    "弟、ゲームばっかりしてるんだよね。",
    "おとうと、ゲームばっかりしてるんだよね。",
    "My brother does nothing but play games."
   ],
   [
    "忙しすぎて、水を飲む暇さえないよ。",
    "いそがしすぎて、みずをのむひまさえないよ。",
    "I'm so busy I don't even have time for a drink of water."
   ],
   [
    "今年こそ、絶対N2に合格する！",
    "ことしこそ、ぜったいN2にごうかくする！",
    "This year, I'm definitely passing N2!"
   ]
  ],
  "mist": [
   "しか always needs a negative verb: 一つしかない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "財布の中に百円___ない。",
    "a": "しか",
    "o": [
     "しか",
     "さえ",
     "こそ",
     "ばかり"
    ],
    "en": "I only have 100 yen in my wallet."
   },
   {
    "t": "choose",
    "en": "Even a child can do this.",
    "a": "これは子どもでさえできる。",
    "o": [
     "これは子どもでさえできる。",
     "これは子どもこそできない。",
     "これは子どもしかできる。",
     "これは子どもばかりできる。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "こちらこそ",
     "よろしく",
     "お願いします"
    ],
    "en": "The pleasure is mine. (Likewise, nice to work with you.)"
   }
  ]
 },
 {
  "id": "g-n3-42",
  "lv": "n3",
  "unit": "Only, even and emphasis",
  "pat": "決して〜ない・まったく〜ない・めったに〜ない・少しも〜ない",
  "mean": "Never; not at all; rarely; not even a little",
  "img": "park",
  "form": [
   "These adverbs always come with a negative ending",
   "決して: strong promise or ban",
   "めったに: seldom"
  ],
  "ex": [
   [
    "このことは、決してだれにも言わないからね。",
    "このことは、けっしてだれにもいわないからね。",
    "I'll never tell anyone about this, I promise."
   ],
   [
    "彼はめったに怒らないよね。",
    "かれはめったにおこらないよね。",
    "He hardly ever gets angry, does he?"
   ],
   [
    "昨日のテスト、少しも難しくなかったよ。",
    "きのうのテスト、すこしもむずかしくなかったよ。",
    "Yesterday's test wasn't hard at all."
   ]
  ],
  "mist": [
   "Without the negative ending, these sentences are wrong: めったに行く is not Japanese."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "田舎なので、バスは___来ない。",
    "a": "めったに",
    "o": [
     "めったに",
     "ときどき",
     "よく",
     "たまに"
    ],
    "en": "It's the countryside, so buses rarely come."
   },
   {
    "t": "choose",
    "en": "I don't understand his explanation at all.",
    "a": "彼の説明はまったくわからない。",
    "o": [
     "彼の説明はまったくわからない。",
     "彼の説明はまったくわかる。",
     "彼の説明は決してわかります。",
     "彼の説明はめったにわかった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この恩は",
     "決して",
     "忘れません"
    ],
    "en": "I will never forget this kindness."
   }
  ]
 },
 {
  "id": "g-n3-33",
  "lv": "n3",
  "unit": "Only, even and emphasis",
  "pat": "〜はもちろん・〜ばかりか・〜に比べて・〜に対して",
  "mean": "Not to mention; not only; compared with; toward, in contrast",
  "img": "hotel",
  "form": [
   "A はもちろん B も: B too, A goes without saying",
   "〜ばかりか〜も: not only…but even",
   "Noun + に比べて: compared with",
   "Noun + に対して: toward; whereas"
  ],
  "ex": [
   [
    "このホテル、駅に近いのはもちろん、朝ご飯もおいしいんだよ。",
    "このホテル、えきにちかいのはもちろん、あさごはんもおいしいんだよ。",
    "This hotel's close to the station, of course, and the breakfast is great too."
   ],
   [
    "去年に比べて、観光客がかなり増えたね。",
    "きょねんにくらべて、かんこうきゃくがかなりふえたね。",
    "There are a lot more tourists compared with last year."
   ],
   [
    "お客様に対して、そんな言い方はだめだよ。",
    "おきゃくさまにたいして、そんないいかたはだめだよ。",
    "You can't talk to customers like that."
   ]
  ],
  "mist": [
   "に対して aims at a person or thing; について is just \"about\"."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "都会___、田舎は物価が安い。",
    "a": "に比べて",
    "o": [
     "に比べて",
     "に対して",
     "はもちろん",
     "ばかりか"
    ],
    "en": "Compared with the city, prices are low in the countryside."
   },
   {
    "t": "choose",
    "en": "He not only forgot, he even lost the key.",
    "a": "彼は忘れたばかりか、かぎもなくした。",
    "o": [
     "彼は忘れたばかりか、かぎもなくした。",
     "彼は忘れたに比べて、かぎもなくした。",
     "彼は忘れたはもちろん、かぎもなくなかった。",
     "彼は忘れたに対して、かぎもなくした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "週末は",
     "もちろん",
     "平日も混んでいる"
    ],
    "en": "It's busy on weekdays, not just weekends."
   }
  ]
 },
 {
  "id": "g-n3-29",
  "lv": "n3",
  "unit": "Only, even and emphasis",
  "pat": "〜くらい／〜ほど・〜ば〜ほど・〜くらい〜はいない",
  "mean": "To the extent that; the more…the more; nobody is as",
  "img": "mountain",
  "form": [
   "〜くらい／ほど: to the point that",
   "ば-form + 同じ verb + ほど: the more…",
   "Noun + くらい／ほど + adj + 人はいない: no one is more"
  ],
  "ex": [
   [
    "泣きたいくらい痛かった。",
    "なきたいくらいいたかった。",
    "It hurt so much I wanted to cry."
   ],
   [
    "日本語って、勉強すればするほどおもしろくなるよね。",
    "にほんごって、べんきょうすればするほどおもしろくなるよね。",
    "The more you study Japanese, the more fun it gets."
   ],
   [
    "彼女ほど優しい人はいないよ。",
    "かのじょほどやさしいひとはいないよ。",
    "There's nobody as kind as her."
   ]
  ],
  "mist": [
   "In 〜ば〜ほど, repeat the same verb or adjective both times."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "野菜は新しければ新しい___おいしい。",
    "a": "ほど",
    "o": [
     "ほど",
     "くらい",
     "だけ",
     "ばかり"
    ],
    "en": "The fresher vegetables are, the tastier they are."
   },
   {
    "t": "choose",
    "en": "Nothing is as important as health.",
    "a": "健康ほど大切なものはない。",
    "o": [
     "健康ほど大切なものはない。",
     "健康くらい大切なものがある。",
     "健康ほど大切なものだ。",
     "健康より大切なものほどない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "立っていられない",
     "くらい",
     "疲れた"
    ],
    "en": "I was so tired I could hardly stand."
   }
  ]
 },
 {
  "id": "g-n3-28",
  "lv": "n3",
  "unit": "Reasons and results",
  "pat": "〜おかげで・〜せいで・〜かわりに・〜にかわって",
  "mean": "Thanks to; because of (bad); instead of; on behalf of",
  "img": "office",
  "form": [
   "〜おかげで: good result",
   "〜せいで: bad result, blame",
   "〜かわりに: in exchange, instead",
   "Noun + にかわって: in someone's place"
  ],
  "ex": [
   [
    "先輩のおかげで、仕事にすぐ慣れました。",
    "せんぱいのおかげで、しごとにすぐなれました。",
    "Thanks to my senior, I got used to the job quickly."
   ],
   [
    "寝坊したせいで、会議に遅れちゃった。",
    "ねぼうしたせいで、かいぎにおくれちゃった。",
    "I was late for the meeting because I overslept."
   ],
   [
    "部長にかわりまして、私がご説明いたします。",
    "ぶちょうにかわりまして、わたしがごせつめいいたします。",
    "I'll be explaining on behalf of the manager."
   ]
  ],
  "mist": [
   "Use おかげで for good results and せいで for bad ones."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "台風の___、飛行機が欠航した。",
    "a": "せいで",
    "o": [
     "せいで",
     "おかげで",
     "かわりに",
     "ために"
    ],
    "en": "Because of the typhoon, the flight was cancelled."
   },
   {
    "t": "choose",
    "en": "I'll teach you English in exchange for Japanese.",
    "a": "日本語を教えてもらうかわりに、英語を教えます。",
    "o": [
     "日本語を教えてもらうかわりに、英語を教えます。",
     "日本語を教えてもらうせいで、英語を教えます。",
     "日本語を教えてもらうおかげに、英語を教えます。",
     "日本語を教えてもらうにかわって、英語を教えます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "皆さんの",
     "おかげで",
     "成功しました"
    ],
    "en": "Thanks to you all, it was a success."
   }
  ]
 },
 {
  "id": "g-n3-32",
  "lv": "n3",
  "unit": "Reasons and results",
  "pat": "つまり・そのため・その結果・なぜなら〜から",
  "mean": "Linking words for reasons and results",
  "img": "office",
  "form": [
   "つまり: in other words",
   "そのため(に): for that reason",
   "その結果: as a result",
   "なぜなら〜からだ: the reason is that"
  ],
  "ex": [
   [
    "彼は母の弟。つまり、私のおじさんってこと。",
    "かれはははのおとうと。つまり、わたしのおじさんってこと。",
    "He's my mum's younger brother. In other words, my uncle."
   ],
   [
    "昨日は大雪だった。そのため、電車が全部止まってしまった。",
    "きのうはおおゆきだった。そのため、でんしゃがぜんぶとまってしまった。",
    "There was heavy snow yesterday. Because of that, all the trains stopped."
   ],
   [
    "毎日練習した。その結果、ついに試合に勝てた。",
    "まいにちれんしゅうした。そのけっか、ついにしあいにかてた。",
    "We practised every day. As a result, we finally won a game."
   ]
  ],
  "mist": [
   "After なぜなら, finish the sentence with からだ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この仕事は無理だ。なぜなら、時間が足りない___。",
    "a": "からだ",
    "o": [
     "からだ",
     "ためだ",
     "ことだ",
     "のだから"
    ],
    "en": "This job is impossible, because there isn't enough time."
   },
   {
    "t": "choose",
    "en": "In other words, you can't come?",
    "a": "つまり、来られないということですか。",
    "o": [
     "つまり、来られないということですか。",
     "その結果、来られないということですか。",
     "なぜなら、来られないということですか。",
     "そのため、来られないということですか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "道が混んでいた。",
     "その結果、",
     "遅刻した"
    ],
    "en": "The roads were busy. As a result, I was late."
   }
  ]
 },
 {
  "id": "g-n3-41",
  "lv": "n3",
  "unit": "Reasons and results",
  "pat": "〜わけだ・〜わけではない・〜わけがない・〜わけにはいかない",
  "mean": "No wonder; it doesn't mean; there's no way; can't (for a reason)",
  "img": "office",
  "form": [
   "〜わけだ: that explains it",
   "〜わけではない: it isn't that",
   "〜わけがない: impossible",
   "Dictionary form + わけにはいかない: can't, given the situation"
  ],
  "ex": [
   [
    "三年もアメリカにいたの？どうりで英語がうまいわけだ。",
    "さんねんもアメリカにいたの？どうりでえいごがうまいわけだ。",
    "You were in America for three years? No wonder your English is so good."
   ],
   [
    "肉が嫌いなわけじゃないけど、あんまり食べないんだ。",
    "にくがきらいなわけじゃないけど、あんまりたべないんだ。",
    "It's not that I don't like meat, I just don't eat much of it."
   ],
   [
    "明日は大事な会議があるから、休むわけにはいかないよ。",
    "あしたはだいじなかいぎがあるから、やすむわけにはいかないよ。",
    "I've got an important meeting tomorrow, so I can't take the day off."
   ]
  ],
  "mist": [
   "わけがない means impossible; わけではない only partly denies."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "あんなに優しい人が、うそをつく___がない。",
    "a": "わけ",
    "o": [
     "わけ",
     "はず",
     "こと",
     "もの"
    ],
    "en": "There's no way someone so kind would lie."
   },
   {
    "t": "choose",
    "en": "I can't refuse my boss's request.",
    "a": "上司の頼みを断るわけにはいかない。",
    "o": [
     "上司の頼みを断るわけにはいかない。",
     "上司の頼みを断るわけがない。",
     "上司の頼みを断るわけだ。",
     "上司の頼みを断らないわけではない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "全部",
     "わかったわけでは",
     "ない"
    ],
    "en": "It's not that I understood everything."
   }
  ]
 },
 {
  "id": "g-n3-27",
  "lv": "n3",
  "unit": "Reasons and results",
  "pat": "〜にとって・〜わりには・〜くせに・〜なんか",
  "mean": "For (someone); considering; even though (critical); things like",
  "img": "friends",
  "form": [
   "Person + にとって: from their point of view",
   "〜わりに(は): not as expected for",
   "〜くせに: even though (blame)",
   "Noun + なんか: casual \"things like\", often humble or dismissive"
  ],
  "ex": [
   [
    "私にとって、家族がいちばん大切なんです。",
    "わたしにとって、かぞくがいちばんたいせつなんです。",
    "For me, family comes first."
   ],
   [
    "この店、値段のわりにおいしいね。",
    "このみせ、ねだんのわりにおいしいね。",
    "This place is pretty good for the price."
   ],
   [
    "自分はできないくせに、人には厳しいんだから。",
    "じぶんはできないくせに、ひとにはきびしいんだから。",
    "He can't do it himself, and yet he's so hard on everyone else."
   ]
  ],
  "mist": [
   "くせに sounds like criticism; don't use it about yourself."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "子ども___、この本は難しすぎる。",
    "a": "にとって",
    "o": [
     "にとって",
     "について",
     "によって",
     "として"
    ],
    "en": "This book is too hard for children."
   },
   {
    "t": "choose",
    "en": "He studied a lot, but his score wasn't good.",
    "a": "よく勉強したわりには、点数がよくなかった。",
    "o": [
     "よく勉強したわりには、点数がよくなかった。",
     "よく勉強したくせには、点数がよくなかった。",
     "よく勉強したにとって、点数がよくなかった。",
     "よく勉強したなんか、点数がよくなかった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "私なんか",
     "まだまだ",
     "です"
    ],
    "en": "I still have a long way to go."
   }
  ]
 },
 {
  "id": "g-n3-21",
  "lv": "n3",
  "unit": "If and even if",
  "pat": "〜ても・どんなに〜ても・〜ずに",
  "mean": "Even if; no matter how; without doing",
  "img": "rain",
  "form": [
   "どんなに／いくら + 〜ても: no matter how",
   "ない-form stem + ずに = ないで (する → せずに)"
  ],
  "ex": [
   [
    "どんなに忙しくても、朝ご飯だけは食べるようにしてる。",
    "どんなにいそがしくても、あさごはんだけはたべるようにしてる。",
    "No matter how busy I am, I always make sure to have breakfast."
   ],
   [
    "昨日、傘を持たずに出かけて、びしょぬれになった。",
    "きのう、かさをもたずにでかけて、びしょぬれになった。",
    "I went out without an umbrella yesterday and got soaked."
   ]
  ],
  "mist": [
   "する becomes せずに, not しずに."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "辞書を使わ___、この記事を読んだ。",
    "a": "ずに",
    "o": [
     "ずに",
     "なくて",
     "ても",
     "ないと"
    ],
    "en": "I read this article without using a dictionary."
   },
   {
    "t": "choose",
    "en": "However much I explained, he didn't understand.",
    "a": "いくら説明しても、彼はわかってくれなかった。",
    "o": [
     "いくら説明しても、彼はわかってくれなかった。",
     "いくら説明したら、彼はわかってくれなかった。",
     "いくら説明するのに、彼はわかってくれた。",
     "いくら説明しずに、彼はわかってくれなかった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "彼は",
     "何も言わずに",
     "帰ってしまった"
    ],
    "en": "He went home without saying anything."
   }
  ]
 },
 {
  "id": "g-n3-37",
  "lv": "n3",
  "unit": "If and even if",
  "pat": "たとえ〜ても・〜とは限らない・まるで〜よう",
  "mean": "Even if; not necessarily; just like",
  "img": "weather",
  "form": [
   "たとえ + 〜ても: even if (strong)",
   "〜とは限らない: it's not always so",
   "まるで〜ようだ／みたいだ: as if"
  ],
  "ex": [
   [
    "たとえ雨が降っても、試合はやるよ。",
    "たとえあめがふっても、しあいはやるよ。",
    "Even if it rains, the game's going ahead."
   ],
   [
    "高いものがいいとは限らないよ。",
    "たかいものがいいとはかぎらないよ。",
    "Expensive doesn't always mean good."
   ],
   [
    "今日、まるで夏みたいに暑いね。",
    "きょう、まるでなつみたいにあついね。",
    "It's as hot as summer today."
   ]
  ],
  "mist": [
   "とは限らない often pairs with いつも, 必ず or 全部 to soften a rule."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "日本人が全員納豆が好きだ___。",
    "a": "とは限らない",
    "o": [
     "とは限らない",
     "かもしれない",
     "ようだ",
     "ことだ"
    ],
    "en": "Not all Japanese people like natto."
   },
   {
    "t": "choose",
    "en": "She talks as if she knew everything.",
    "a": "彼女はまるで何でも知っているように話す。",
    "o": [
     "彼女はまるで何でも知っているように話す。",
     "彼女はたとえ何でも知っているように話す。",
     "彼女はまるで何でも知っているとは限らない話す。",
     "彼女はまるで何でも知っているそうに話す。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "たとえ",
     "失敗しても",
     "あきらめない"
    ],
    "en": "Even if I fail, I won't give up."
   }
  ]
 },
 {
  "id": "g-n3-39",
  "lv": "n3",
  "unit": "If and even if",
  "pat": "もし〜たなら・〜としても・もしも〜なら",
  "mean": "If (hypothetical); even supposing",
  "img": "airport",
  "form": [
   "もし + た-form + なら: if it were the case",
   "〜としても: even if that were true",
   "もしも: stronger \"if ever\""
  ],
  "ex": [
   [
    "もし時間があったなら、一緒に行けたのになあ。",
    "もしじかんがあったなら、いっしょにいけたのになあ。",
    "If I'd had the time, I could've gone with you."
   ],
   [
    "たとえ雨だとしても、試合はやります。",
    "たとえあめだとしても、しあいはやります。",
    "Even if it rains, the game will go ahead."
   ],
   [
    "もしもの時のために、水を買っておこう。",
    "もしものときのために、みずをかっておこう。",
    "Let's buy some water, just in case."
   ]
  ],
  "mist": [
   "としても accepts the idea for argument's sake; it isn't a real plan."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "今から急いだ___、間に合わないだろう。",
    "a": "としても",
    "o": [
     "としても",
     "としたら",
     "なら",
     "ので"
    ],
    "en": "Even if we hurry now, we probably won't make it."
   },
   {
    "t": "choose",
    "en": "If you had told me, I would have helped.",
    "a": "もし言ってくれたなら、手伝ったのに。",
    "o": [
     "もし言ってくれたなら、手伝ったのに。",
     "もし言ってくれたとしても、手伝ったのに。",
     "もし言ってくれるなら、手伝ったのに。",
     "もし言ってくれても、手伝ったのに。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "もしも",
     "地震が起きたら",
     "机の下に入って"
    ],
    "en": "If an earthquake ever happens, get under the desk."
   }
  ]
 },
 {
  "id": "g-n3-22",
  "lv": "n3",
  "unit": "If and even if",
  "pat": "〜として・〜にしては・〜にしても・〜としたら",
  "mean": "As; for (surprisingly); even if; supposing",
  "img": "office",
  "form": [
   "Noun + として: in the role of",
   "〜にしては: considering, it's unexpected",
   "〜にしても: even granting that",
   "〜としたら: supposing that"
  ],
  "ex": [
   [
    "彼女は通訳として会議に参加したんだ。",
    "かのじょはつうやくとしてかいぎにさんかしたんだ。",
    "She took part in the meeting as an interpreter."
   ],
   [
    "初めてにしては、上手にできたね！",
    "はじめてにしては、じょうずにできたね！",
    "That was really good for a first try!"
   ],
   [
    "もし宝くじが当たったとしたら、何に使う？",
    "もしたからくじがあたったとしたら、なににつかう？",
    "Say you won the lottery, what would you spend it on?"
   ]
  ],
  "mist": [
   "にしては is a surprise against expectation; として simply states a role."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "十二月___、今日は暖かい。",
    "a": "にしては",
    "o": [
     "にしては",
     "として",
     "にしても",
     "としたら"
    ],
    "en": "It's warm today for December."
   },
   {
    "t": "choose",
    "en": "Even if you're late, please call.",
    "a": "遅れるにしても、電話してください。",
    "o": [
     "遅れるにしても、電話してください。",
     "遅れるにしては、電話してください。",
     "遅れるとして、電話してください。",
     "遅れるにしたら、電話してください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "留学生として",
     "日本に",
     "来ました"
    ],
    "en": "I came to Japan as an exchange student."
   }
  ]
 },
 {
  "id": "g-n3-35",
  "lv": "n3",
  "unit": "If and even if",
  "pat": "〜といいなあ・〜ばよかった(のに)・〜かなあ",
  "mean": "I hope; I wish I had; I wonder",
  "img": "rain",
  "form": [
   "〜といい(なあ): hope",
   "ば-form + よかった: regret about yourself",
   "〜ばよかったのに: you should have",
   "〜かなあ: wondering aloud"
  ],
  "ex": [
   [
    "明日、晴れるといいなあ。",
    "あした、はれるといいなあ。",
    "I hope it's sunny tomorrow."
   ],
   [
    "もっと早く出ればよかった…。",
    "もっとはやくでればよかった…。",
    "I should've left earlier..."
   ],
   [
    "彼、パーティー来るかなあ。",
    "かれ、パーティーくるかなあ。",
    "I wonder if he'll come to the party."
   ]
  ],
  "mist": [
   "ばよかったのに is said to someone else; ばよかった is about yourself."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "傘を持ってくれ___よかった。",
    "a": "ば",
    "o": [
     "ば",
     "たら",
     "と",
     "なら"
    ],
    "en": "I wish I had brought an umbrella."
   },
   {
    "t": "choose",
    "en": "You should have told me sooner.",
    "a": "もっと早く言えばよかったのに。",
    "o": [
     "もっと早く言えばよかったのに。",
     "もっと早く言うといいなあ。",
     "もっと早く言えばよかったかなあ。",
     "もっと早く言ったらよかったなあに。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "合格",
     "できると",
     "いいなあ"
    ],
    "en": "I hope I pass."
   }
  ]
 },
 {
  "id": "g-n3-24",
  "lv": "n3",
  "unit": "Time",
  "pat": "〜ついでに・〜たびに・〜たとたん・〜最中に",
  "mean": "While at it; every time; the moment; right in the middle of",
  "img": "train",
  "form": [
   "Verb / noun の + ついでに: do B while doing A",
   "Dictionary form / noun の + たびに: every time",
   "た-form + とたん(に): just as (sudden)",
   "ている / noun の + 最中に: in the very middle of"
  ],
  "ex": [
   [
    "駅に行くついでに、この手紙出してきてくれる？",
    "えきにいくついでに、このてがみだしてきてくれる？",
    "Since you're going to the station, could you post this letter?"
   ],
   [
    "この歌を聞くたびに、学生時代を思い出すなあ。",
    "このうたをきくたびに、がくせいじだいをおもいだすなあ。",
    "Every time I hear this song, it takes me back to my school days."
   ],
   [
    "大事な会議の最中に、電話が鳴っちゃった。",
    "だいじなかいぎのさいちゅうに、でんわがなっちゃった。",
    "My phone went off right in the middle of an important meeting."
   ]
  ],
  "mist": [
   "たとたん can't be used for your own planned action; it describes a sudden event."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ドアを開けた___、猫が飛び出してきた。",
    "a": "とたん",
    "o": [
     "とたん",
     "ついで",
     "たび",
     "最中"
    ],
    "en": "The moment I opened the door, the cat ran out."
   },
   {
    "t": "choose",
    "en": "Every time I go to Kyoto, I visit this temple.",
    "a": "京都へ行くたびに、このお寺に行きます。",
    "o": [
     "京都へ行くたびに、このお寺に行きます。",
     "京都へ行ったとたんに、このお寺に行きます。",
     "京都へ行く最中に、このお寺に行きます。",
     "京都へ行くのたびに、このお寺に行きます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "買い物の",
     "ついでに",
     "銀行に寄った"
    ],
    "en": "I dropped into the bank while I was out shopping."
   }
  ]
 },
 {
  "id": "g-n3-40",
  "lv": "n3",
  "unit": "Time",
  "pat": "〜たところ・〜ところだった・〜てはじめて・〜うちに",
  "mean": "When I did; nearly; only after; while (before it changes)",
  "img": "clock",
  "form": [
   "た-form + ところ: when I did, I found",
   "Dictionary form + ところだった: almost happened",
   "て-form + はじめて: not until",
   "〜うちに: while it's still so"
  ],
  "ex": [
   [
    "お店に問い合わせたところ、すぐに返事が来た。",
    "おみせにといあわせたところ、すぐにへんじがきた。",
    "When I contacted the shop, they got back to me straight away."
   ],
   [
    "あぶなっ、もう少しで階段から落ちるところだった！",
    "あぶなっ、もうすこしでかいだんからおちるところだった！",
    "Whoa, I nearly fell down the stairs!"
   ],
   [
    "どうぞ、温かいうちに召し上がってください。",
    "どうぞ、あたたかいうちにめしあがってください。",
    "Please, eat it while it's hot."
   ]
  ],
  "mist": [
   "ところだった says it didn't happen in the end."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "病気になっ___、健康の大切さがわかった。",
    "a": "てはじめて",
    "o": [
     "てはじめて",
     "たところ",
     "うちに",
     "ところだった"
    ],
    "en": "Only after getting ill did I understand the value of health."
   },
   {
    "t": "choose",
    "en": "Let's go home while it's still light.",
    "a": "明るいうちに帰りましょう。",
    "o": [
     "明るいうちに帰りましょう。",
     "明るいところに帰りましょう。",
     "明るくてはじめて帰りましょう。",
     "明るかったところ帰りましょう。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "危うく",
     "事故を起こす",
     "ところだった"
    ],
    "en": "I nearly caused an accident."
   }
  ]
 },
 {
  "id": "g-n3-36",
  "lv": "n3",
  "unit": "Time",
  "pat": "〜まで・〜までに・〜から〜にかけて・〜において",
  "mean": "Until; by; over a span; in (formal)",
  "img": "calendar",
  "form": [
   "まで: continuing until; までに: by (deadline)",
   "A から B にかけて: across a period or area",
   "Noun + において: formal \"in, at\""
  ],
  "ex": [
   [
    "レポートは金曜日までに出してね。",
    "レポートはきんようびまでにだしてね。",
    "Hand in the report by Friday."
   ],
   [
    "今夜から明日の朝にかけて、雪が降るでしょう。",
    "こんやからあしたのあさにかけて、ゆきがふるでしょう。",
    "Snow is expected from tonight through tomorrow morning."
   ],
   [
    "式は大ホールにおいて行われます。",
    "しきはだいホールにおいておこなわれます。",
    "The ceremony will be held in the main hall."
   ]
  ],
  "mist": [
   "Use までに for a deadline and まで for something that continues."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "五時___に、この書類をコピーしておいて。",
    "a": "まで",
    "o": [
     "まで",
     "から",
     "かけて",
     "おいて"
    ],
    "en": "Copy these documents by five."
   },
   {
    "t": "choose",
    "en": "It will be crowded from the end of the year into the new year.",
    "a": "年末から年始にかけて混雑します。",
    "o": [
     "年末から年始にかけて混雑します。",
     "年末から年始においてに混雑します。",
     "年末まで年始にかけて混雑します。",
     "年末から年始までにかけて混雑します。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "会議が",
     "終わるまで",
     "待っています"
    ],
    "en": "I'll wait until the meeting ends."
   }
  ]
 },
 {
  "id": "g-n3-25",
  "lv": "n3",
  "unit": "Time",
  "pat": "〜とおり・〜まま・〜っぱなし・〜きり",
  "mean": "As; unchanged; left on; only, ever since",
  "img": "kitchen",
  "form": [
   "〜とおり(に): as",
   "た-form / noun の + まま: in the same state",
   "Stem + っぱなし: left (that way) carelessly",
   "〜きり: only; since then and no more"
  ],
  "ex": [
   [
    "靴を履いたまま上がらないでね。",
    "くつをはいたままあがらないでね。",
    "Don't come in with your shoes on."
   ],
   [
    "昨日、テレビつけっぱなしで寝ちゃった。",
    "きのう、テレビつけっぱなしでねちゃった。",
    "I fell asleep with the TV on last night."
   ],
   [
    "彼とは去年会ったきり、全然連絡してないんだ。",
    "かれとはきょねんあったきり、ぜんぜんれんらくしてないんだ。",
    "I haven't been in touch with him at all since we met last year."
   ]
  ],
  "mist": [
   "っぱなし suggests carelessness; まま is neutral."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "テレビをつけ___で寝てしまった。",
    "a": "っぱなし",
    "o": [
     "っぱなし",
     "まま",
     "きり",
     "とおり"
    ],
    "en": "I fell asleep with the TV left on."
   },
   {
    "t": "choose",
    "en": "I went out with the window open.",
    "a": "窓を開けたまま、出かけました。",
    "o": [
     "窓を開けたまま、出かけました。",
     "窓を開けるまま、出かけました。",
     "窓を開けてまま、出かけました。",
     "窓を開けたきり、出かけてください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "予想した",
     "とおりの",
     "結果だった"
    ],
    "en": "It was the result I expected."
   }
  ]
 },
 {
  "id": "g-n3-34",
  "lv": "n3",
  "unit": "Time",
  "pat": "〜上げる・〜切れない・〜かけ・〜たて",
  "mean": "Finish; can't finish all; half done; freshly made",
  "img": "eat",
  "form": [
   "Stem + 上げる: complete (書き上げる)",
   "Stem + 切れない: too much to finish",
   "Stem + かけ(の): partly done (食べかけ)",
   "Stem + たて: just made (焼きたて)"
  ],
  "ex": [
   [
    "三日かけて、やっとレポートを書き上げた！",
    "みっかかけて、やっとレポートをかきあげた！",
    "It took three days, but I finally finished writing the report!"
   ],
   [
    "料理が多すぎて、食べ切れないよ。",
    "りょうりがおおすぎて、たべきれないよ。",
    "There's so much food, I can't finish it all."
   ],
   [
    "焼きたてのパンって、いいにおいだよね。",
    "やきたてのパンって、いいにおいだよね。",
    "Freshly baked bread smells so good."
   ]
  ],
  "mist": [
   "たて is for things just made or done, like 塗りたて or 生まれたて."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "机の上に読み___の本がある。",
    "a": "かけ",
    "o": [
     "かけ",
     "たて",
     "切れ",
     "上げ"
    ],
    "en": "There's a half-read book on the desk."
   },
   {
    "t": "choose",
    "en": "Wet paint! (Freshly painted)",
    "a": "ペンキ塗りたて",
    "o": [
     "ペンキ塗りたて",
     "ペンキ塗りかけ",
     "ペンキ塗り切れ",
     "ペンキ塗り上げた"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "数え",
     "切れないほど",
     "星が見える"
    ],
    "en": "You can see more stars than you can count."
   }
  ]
 },
 {
  "id": "g-n3-16",
  "lv": "n3",
  "unit": "Topics and opinions",
  "pat": "〜に関して・〜について・〜によれば・〜によって",
  "mean": "About; according to; depending on, by means of",
  "img": "tv",
  "form": [
   "Noun + について／に関して (more formal): about",
   "Noun + によれば／によると: according to (a source)",
   "Noun + によって: depends on; by (a creator, a means)"
  ],
  "ex": [
   [
    "この件について、みなさんの意見を聞かせてください。",
    "このけんについて、みなさんのいけんをきかせてください。",
    "I'd like to hear everyone's thoughts on this."
   ],
   [
    "天気予報によれば、明日は大雨らしいよ。",
    "てんきよほうによれば、あしたはおおあめらしいよ。",
    "According to the forecast, it's going to pour tomorrow."
   ],
   [
    "考え方って、人によって全然違うよね。",
    "かんがえかたって、ひとによってぜんぜんちがうよね。",
    "People really do think completely differently from each other."
   ]
  ],
  "mist": [
   "によれば goes with a hearsay ending such as そうだ or らしい."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ホテルの料金は季節___変わります。",
    "a": "によって",
    "o": [
     "によって",
     "について",
     "にとって",
     "によれば"
    ],
    "en": "Hotel rates change with the season."
   },
   {
    "t": "choose",
    "en": "We received a question about the new service.",
    "a": "新しいサービスに関して質問がありました。",
    "o": [
     "新しいサービスに関して質問がありました。",
     "新しいサービスによれば質問がありました。",
     "新しいサービスにとって質問がありました。",
     "新しいサービスにして質問がありました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "新聞によると",
     "電車の運賃が",
     "上がるらしい"
    ],
    "en": "According to the paper, train fares are going up."
   }
  ]
 },
 {
  "id": "g-n3-17",
  "lv": "n3",
  "unit": "Topics and opinions",
  "pat": "〜さ・〜み・〜のこと・〜のを忘れた",
  "mean": "Turning adjectives into nouns; things about; forgot to",
  "img": "mountain",
  "form": [
   "い-adj stem + さ: degree (高さ, 大きさ); + み: feeling (楽しみ, 痛み)",
   "Person + のこと: about that person",
   "Verb + のを忘れた: forgot to do"
  ],
  "ex": [
   [
    "この山の高さ、三千メートルぐらいあるんだって。",
    "このやまのたかさ、さんぜんメートルぐらいあるんだって。",
    "Apparently this mountain's about three thousand metres high."
   ],
   [
    "来週の旅行、楽しみ！",
    "らいしゅうのりょこう、たのしみ！",
    "Can't wait for next week's trip!"
   ],
   [
    "最近、彼女のことが気になってしょうがない。",
    "さいきん、かのじょのことがきになってしょうがない。",
    "Lately I can't stop thinking about her."
   ]
  ],
  "mist": [
   "Not every adjective takes み; 高さ is right, 高み is a different word."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この部屋の広___はどのくらいですか。",
    "a": "さ",
    "o": [
     "さ",
     "み",
     "こと",
     "もの"
    ],
    "en": "How big is this room?"
   },
   {
    "t": "choose",
    "en": "I forgot to lock the door.",
    "a": "ドアのかぎをかけるのを忘れた。",
    "o": [
     "ドアのかぎをかけるのを忘れた。",
     "ドアのかぎをかけるを忘れた。",
     "ドアのかぎをかけるさを忘れた。",
     "ドアのかぎをかけたのが忘れた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "父の",
     "ことは",
     "心配いらない"
    ],
    "en": "No need to worry about my father."
   }
  ]
 },
 {
  "id": "g-n3-19",
  "lv": "n3",
  "unit": "Topics and opinions",
  "pat": "〜というより・〜というと・〜といっても",
  "mean": "Rather than; speaking of; although I say",
  "img": "cafe",
  "form": [
   "A というより B: B describes it better",
   "Noun + というと: speaking of, it brings to mind",
   "〜といっても: though I said it, it's not much"
  ],
  "ex": [
   [
    "この部屋、静かっていうより、ちょっとさびしいね。",
    "このへや、しずかっていうより、ちょっとさびしいね。",
    "This room isn't so much quiet as a bit lonely."
   ],
   [
    "北海道というと、やっぱり雪とラーメンだよね。",
    "ほっかいどうというと、やっぱりゆきとラーメンだよね。",
    "When you say Hokkaido, it's got to be snow and ramen."
   ],
   [
    "料理できるっていっても、カレーぐらいだけどね。",
    "りょうりできるっていっても、カレーぐらいだけどね。",
    "I say I can cook, but it's really just curry."
   ]
  ],
  "mist": [
   "といっても lowers what you just said; it doesn't mean \"if\"."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "旅行に行った。___、隣の町だけど。",
    "a": "といっても",
    "o": [
     "といっても",
     "というより",
     "というと",
     "というのは"
    ],
    "en": "I went on a trip. Well, just to the next town."
   },
   {
    "t": "choose",
    "en": "He is less a friend than family.",
    "a": "彼は友達というより家族だ。",
    "o": [
     "彼は友達というより家族だ。",
     "彼は友達といっても家族だ。",
     "彼は友達というと家族だ。",
     "彼は友達よりという家族だ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "夏というと",
     "花火を",
     "思い出す"
    ],
    "en": "Summer makes me think of fireworks."
   }
  ]
 },
 {
  "id": "g-n3-23",
  "lv": "n3",
  "unit": "Topics and opinions",
  "pat": "〜つもりだった・〜はずだ・〜べきだ・〜ものだ",
  "mean": "Meant to; should be; ought to; that's how it is",
  "img": "calendar",
  "form": [
   "〜つもりだった: I meant to (but)",
   "〜はずだ: should be (reasoning)",
   "Dictionary form + べきだ: ought to (する → するべき／すべき)",
   "〜ものだ: general truth, or \"used to\" with た-form"
  ],
  "ex": [
   [
    "鍵かけたつもりだったのに、開いてた…。",
    "かぎかけたつもりだったのに、あいてた…。",
    "I was sure I'd locked it, but it was open..."
   ],
   [
    "困ってる人がいたら、助けるべきだと思う。",
    "こまってるひとがいたら、たすけるべきだとおもう。",
    "I think you should help people who are in trouble."
   ],
   [
    "子どものころは、よくこの川で泳いだものだ。",
    "こどものころは、よくこのかわでおよいだものだ。",
    "As a kid, I used to swim in this river all the time."
   ]
  ],
  "mist": [
   "べき is strong; for friendly advice use たほうがいい."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "人の悪口は言う___ではない。",
    "a": "べき",
    "o": [
     "べき",
     "はず",
     "つもり",
     "もの"
    ],
    "en": "You shouldn't speak ill of people."
   },
   {
    "t": "choose",
    "en": "He should know about it. (he was told)",
    "a": "彼はそのことを知っているはずだ。",
    "o": [
     "彼はそのことを知っているはずだ。",
     "彼はそのことを知っているべきだ。",
     "彼はそのことを知っているつもりだ。",
     "彼はそのことを知っているものだった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "年を取ると",
     "時間が速く",
     "感じるものだ"
    ],
    "en": "As you get older, time feels faster."
   }
  ]
 },
 {
  "id": "g-n3-38",
  "lv": "n3",
  "unit": "Linking words",
  "pat": "だけど・ですから・ところが・ところで",
  "mean": "But; so; however (surprise); by the way",
  "img": "cafe",
  "form": [
   "だけど: casual but",
   "ですから: polite so",
   "ところが: but unexpectedly",
   "ところで: changing the subject"
  ],
  "ex": [
   [
    "行きたい。だけど、お金がない。",
    "いきたい。だけど、おかねがない。",
    "I want to go. But I've got no money."
   ],
   [
    "天気予報は晴れだった。ところが、午後から大雨になった。",
    "てんきよほうははれだった。ところが、ごごからおおあめになった。",
    "The forecast said sunny. But then it poured all afternoon."
   ],
   [
    "ところで、来週の飲み会ってどうなった？",
    "ところで、らいしゅうののみかいってどうなった？",
    "By the way, what happened with next week's drinks?"
   ]
  ],
  "mist": [
   "ところが shows surprise; ところで changes topic. They aren't the same."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "楽しかったね。___、明日は何時に起きる？",
    "a": "ところで",
    "o": [
     "ところで",
     "ところが",
     "ですから",
     "だけど"
    ],
    "en": "That was fun. By the way, what time are you getting up tomorrow?"
   },
   {
    "t": "choose",
    "en": "This is a quiet room. So please don't talk loudly.",
    "a": "ここは静かな部屋です。ですから、大きな声で話さないでください。",
    "o": [
     "ここは静かな部屋です。ですから、大きな声で話さないでください。",
     "ここは静かな部屋です。ところで、大きな声で話さないでください。",
     "ここは静かな部屋です。ところが、大きな声で話さないでください。",
     "ここは静かな部屋です。だけど、大きな声で話さないでください。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "急いで行った。",
     "ところが",
     "店は閉まっていた"
    ],
    "en": "I hurried there. But the shop was closed."
   }
  ]
 },
 {
  "id": "g-n3-43",
  "lv": "n3",
  "unit": "Linking words",
  "pat": "それと・それとも・その上",
  "mean": "Also; or (in questions); on top of that",
  "img": "cafe",
  "form": [
   "それと: and also (adding an item)",
   "A ですか。それとも B ですか: or",
   "その上: in addition (often more of the same)"
  ],
  "ex": [
   [
    "コーヒーをお願いします。あ、それとケーキも。",
    "コーヒーをおねがいします。あ、それとケーキも。",
    "A coffee, please. Oh, and some cake too."
   ],
   [
    "電車で行く？それとも、バス？",
    "でんしゃでいく？それとも、バス？",
    "Are we going by train? Or bus?"
   ],
   [
    "この部屋、広くて明るいし、その上家賃も安いんだ。",
    "このへや、ひろくてあかるいし、そのうえやちんもやすいんだ。",
    "This place is big and bright, and on top of that the rent's cheap."
   ]
  ],
  "mist": [
   "それとも is only for choices in questions."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "お茶にしますか。___、ジュースにしますか。",
    "a": "それとも",
    "o": [
     "それとも",
     "その上",
     "それと",
     "ですから"
    ],
    "en": "Would you like tea, or juice?"
   },
   {
    "t": "choose",
    "en": "It was raining, and on top of that it was windy.",
    "a": "雨が降っていた。その上、風も強かった。",
    "o": [
     "雨が降っていた。その上、風も強かった。",
     "雨が降っていた。それとも、風も強かった。",
     "雨が降っていた。ところで、風も強かった。",
     "雨が降っていた。つまり、風も強かった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "卵を",
     "買ってきて。",
     "それと、牛乳も"
    ],
    "en": "Buy some eggs. And milk too."
   }
  ]
 },
 {
  "id": "g-n3-44",
  "lv": "n3",
  "unit": "Linking words",
  "pat": "VたことはVたが／あと (more)",
  "mean": "Did do it, but; more, still to go",
  "img": "study",
  "form": [
   "Verb + たことは + same verb + た(が) = it is true I did it, but the result was not good",
   "あと + number = that much more, or that much still left",
   "あと少し = just a little more"
  ],
  "ex": [
   [
    "レポート、書いたことは書いたけど、まだ見直してないんだ。",
    "レポート、かいたことはかいたけど、まだみなおしてないんだ。",
    "I did write the report, but I haven't checked it yet."
   ],
   [
    "その本、読んだことは読んだけど、よく分からなかった。",
    "そのほん、よんだことはよんだけど、よくわからなかった。",
    "I did read that book, but I didn't really get it."
   ],
   [
    "駅まであと五分だよ。",
    "えきまであとごふんだよ。",
    "It's five more minutes to the station."
   ],
   [
    "あと二人来たら、始めようか。",
    "あとふたりきたら、はじめようか。",
    "Let's start once two more people get here."
   ]
  ],
  "mist": [
   "The same verb is used twice: 行ったことは行った. Do not change it to a different verb."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "電話をかけたことは___が、だれも出なかった。",
    "a": "かけた",
    "o": [
     "かけた",
     "かける",
     "かけて",
     "かけない"
    ],
    "en": "I did call, but nobody answered."
   },
   {
    "t": "choose",
    "en": "Just three more pages to go.",
    "a": "あと三ページで終わりだ。",
    "o": [
     "あと三ページで終わりだ。",
     "あとで三ページで終わりだ。",
     "あと三ページを終わりだ。",
     "また三ページで終わりだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "会議には",
     "出たことは",
     "出たが",
     "何も話さなかった"
    ],
    "en": "I did attend the meeting, but I said nothing."
   }
  ]
 },
 {
  "id": "g-n2-05",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜がち・〜気味・〜っぽい",
  "mean": "Tend to; a touch of; -ish",
  "img": "weather",
  "form": [
   "Verb stem / noun + がち (often, usually something bad)",
   "Verb stem / noun + 気味 (slightly, a touch of)",
   "Noun / verb stem / い-adj stem + っぽい (seems like; easily)"
  ],
  "ex": [
   [
    "冬って、どうしても運動不足になりがちだよね。",
    "ふゆって、どうしてもうんどうふそくになりがちだよね。",
    "In winter, you just tend to end up not exercising enough."
   ],
   [
    "ちょっと風邪気味だから、今日は早めに寝るね。",
    "ちょっとかぜきみだから、きょうははやめにねるね。",
    "I've got a bit of a cold coming on, so I'm going to bed early."
   ],
   [
    "この服、色がちょっと黒っぽいね。",
    "このふく、いろがちょっとくろっぽいね。",
    "This top's a bit on the dark side."
   ]
  ],
  "mist": [
   "がち is for things that happen too often, usually unwanted. Don't use it for good habits."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "最近、仕事が忙しくて、食事が不規則になり___だ。",
    "a": "がち",
    "o": [
     "がち",
     "っぽい",
     "気味",
     "らしい"
    ],
    "en": "Work is busy lately, so my meals tend to be irregular."
   },
   {
    "t": "choose",
    "en": "I feel a little tired.",
    "a": "少し疲れ気味です。",
    "o": [
     "少し疲れ気味です。",
     "少し疲れがちです。",
     "少し疲れっぽいです。",
     "少し疲れ気味だらけです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "彼は",
     "忘れっぽい",
     "性格です"
    ],
    "en": "He tends to forget things."
   }
  ]
 },
 {
  "id": "g-n2-08",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜てたまらない・〜てしょうがない",
  "mean": "Unbearably; so much that I can't help it",
  "img": "weather",
  "form": [
   "て-form + たまらない (feelings and body sensations)",
   "て-form + しょうがない／しかたがない (casual, same idea)",
   "な-adj: で → 心配でたまらない"
  ],
  "ex": [
   [
    "蚊に刺されて、かゆくてたまらない！",
    "かにさされて、かゆくてたまらない！",
    "I got bitten by a mosquito and it's driving me crazy!"
   ],
   [
    "娘が一人で旅行に行くから、心配でしょうがないよ。",
    "むすめがひとりでりょこうにいくから、しんぱいでしょうがないよ。",
    "My daughter's travelling alone, and I can't stop worrying."
   ],
   [
    "合格したって聞いて、うれしくてたまらなかった！",
    "ごうかくしたってきいて、うれしくてたまらなかった！",
    "When I heard I'd passed, I was over the moon!"
   ]
  ],
  "mist": [
   "Use these for your own feelings. For someone else, add そうだ or ようだ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "昨日あまり寝ていないので、眠くて___。",
    "a": "たまらない",
    "o": [
     "たまらない",
     "ならない",
     "ばかりいる",
     "ほかない"
    ],
    "en": "I hardly slept yesterday, so I'm terribly sleepy."
   },
   {
    "t": "choose",
    "en": "I want to see my family so badly.",
    "a": "家族に会いたくてしょうがない。",
    "o": [
     "家族に会いたくてしょうがない。",
     "家族に会いたいでしょうがない。",
     "家族に会いたくてしょうがある。",
     "家族に会いたいてしょうがない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "試験の結果が",
     "気になって",
     "しかたがない"
    ],
    "en": "I can't stop thinking about my exam results."
   }
  ]
 },
 {
  "id": "g-n2-09",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜ないことはない・〜ずにはいられない",
  "mean": "It's not that I can't; can't help doing",
  "img": "eat",
  "form": [
   "ない-form + ことはない／こともない = it is possible, but…",
   "ない-form (ず) + にはいられない = can't stop yourself (する → せずには)"
  ],
  "ex": [
   [
    "辛いのも食べられないことはないけど、あんまり好きじゃない。",
    "からいのもたべられないことはないけど、あんまりすきじゃない。",
    "It's not that I can't eat spicy food, I just don't love it."
   ],
   [
    "あの映画のラスト、泣かずにはいられなかったよ。",
    "あのえいがのラスト、なかずにはいられなかったよ。",
    "I couldn't help crying at the end of that movie."
   ],
   [
    "歩いて行けないこともないけど、タクシーで行こう。",
    "あるいていけないこともないけど、タクシーでいこう。",
    "We could walk there, but let's take a taxi."
   ]
  ],
  "mist": [
   "する becomes せずにはいられない, not しずには."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "彼の話があまりに面白くて、笑わ___いられなかった。",
    "a": "ずには",
    "o": [
     "ずには",
     "ないでは",
     "なくては",
     "ずに"
    ],
    "en": "His story was so funny that I couldn't help laughing."
   },
   {
    "t": "choose",
    "en": "It's not that I can't do it, but it takes time.",
    "a": "できないことはないが、時間がかかる。",
    "o": [
     "できないことはないが、時間がかかる。",
     "できることはないが、時間がかかる。",
     "できないことがないから、時間がかかる。",
     "できずにはいられないが、時間がかかる。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "困っている人を見ると",
     "助けずには",
     "いられない"
    ],
    "en": "When I see someone in trouble, I can't help helping."
   }
  ]
 },
 {
  "id": "g-n2-10",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜てはいられない・〜ねばならない",
  "mean": "Can't afford to keep…; must",
  "img": "study",
  "form": [
   "て-form + はいられない／ばかりはいられない = can't just keep doing",
   "ない-form stem + ねばならない = must (written, formal; する → せねば)"
  ],
  "ex": [
   [
    "試験まであと一週間。遊んでばかりはいられない。",
    "しけんまであといっしゅうかん。あそんでばかりはいられない。",
    "One week until the exam. I can't just keep goofing off."
   ],
   [
    "この問題は早く解決せねばならない。",
    "このもんだいははやくかいけつせねばならない。",
    "This problem must be solved soon."
   ],
   [
    "こんなに散らかっていては、落ち着いて見ていられない。",
    "こんなにちらかっていては、おちついてみていられない。",
    "With it this messy, I can't bear to look."
   ]
  ],
  "mist": [
   "ねばならない is the written form of なければならない. In speech, use なきゃ or なければ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "もう時間がない。のんびりして___。",
    "a": "はいられない",
    "o": [
     "はいられない",
     "たまらない",
     "ならない",
     "しょうがない"
    ],
    "en": "There's no time left. I can't just sit back and relax."
   },
   {
    "t": "choose",
    "en": "We must protect nature for the future.",
    "a": "未来のために自然を守らねばならない。",
    "o": [
     "未来のために自然を守らねばならない。",
     "未来のために自然を守るねばならない。",
     "未来のために自然を守ってはならない。",
     "未来のために自然を守らねばいられない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "いつまでも",
     "落ち込んでは",
     "いられない"
    ],
    "en": "I can't stay down forever."
   }
  ]
 },
 {
  "id": "g-n2-29",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜かねない・〜がたい",
  "mean": "Might (something bad); hard to",
  "img": "car",
  "form": [
   "Verb stem + かねない = could well happen (bad result)",
   "Verb stem + かねる = can't (polite refusal)",
   "Verb stem + がたい = very hard to (feelings, belief)",
   "Verb dictionary form + っこない = no way (casual)"
  ],
  "ex": [
   [
    "そんなにスピード出したら、事故を起こしかねないよ。",
    "そんなにスピードだしたら、じこをおこしかねないよ。",
    "If you drive that fast, you could easily cause an accident."
   ],
   [
    "申し訳ございませんが、そのご質問にはお答えしかねます。",
    "もうしわけございませんが、そのごしつもんにはおこたえしかねます。",
    "I'm very sorry, but I'm unable to answer that question."
   ],
   [
    "彼が犯人だなんて、信じがたいよ。",
    "かれがはんにんだなんて、しんじがたいよ。",
    "It's hard to believe he's the culprit."
   ]
  ],
  "mist": [
   "かねない means it might happen. かねる means I can't. They look alike but mean opposite things."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "無理をすると、病気になり___よ。",
    "a": "かねない",
    "o": [
     "かねない",
     "かねる",
     "がたい",
     "っこない"
    ],
    "en": "If you push yourself too hard, you could get sick."
   },
   {
    "t": "choose",
    "en": "I'm afraid I can't agree with that idea.",
    "a": "その考えには賛成しかねます。",
    "o": [
     "その考えには賛成しかねます。",
     "その考えには賛成しかねません。",
     "その考えには賛成しがたくないです。",
     "その考えには賛成しっこないです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "一日で",
     "終わりっこ",
     "ないよ"
    ],
    "en": "There's no way it'll be done in a day."
   }
  ]
 },
 {
  "id": "g-n2-27",
  "lv": "n2",
  "unit": "Tendencies and feelings",
  "pat": "〜ざるをえない・〜にすぎない",
  "mean": "Have no choice but to; merely",
  "img": "office",
  "form": [
   "ない-form stem + ざるをえない = have no choice but to (する → せざるをえない)",
   "Noun / plain form + にすぎない = is only, no more than",
   "Dictionary form + べきだ = should"
  ],
  "ex": [
   [
    "この大雨じゃ、試合は中止せざるをえないね。",
    "このおおあめじゃ、しあいはちゅうしせざるをえないね。",
    "With this downpour, they'll have no choice but to call off the game."
   ],
   [
    "これはあくまで私の個人的な意見にすぎませんが…。",
    "これはあくまでわたしのこじんてきないけんにすぎませんが…。",
    "This is only my personal opinion, but..."
   ],
   [
    "困ったときは、一人で悩まないで相談するべきだよ。",
    "こまったときは、ひとりでなやまないでそうだんするべきだよ。",
    "When you're in trouble, you should talk to someone rather than worry alone."
   ]
  ],
  "mist": [
   "ざるをえない sounds reluctant. It means you don't want to, but must."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "部長の命令だから、従わ___。",
    "a": "ざるをえない",
    "o": [
     "ざるをえない",
     "にすぎない",
     "べきではない",
     "ことになっている"
    ],
    "en": "It's the manager's order, so I have no choice but to follow it."
   },
   {
    "t": "choose",
    "en": "He is merely a beginner.",
    "a": "彼はまだ初心者にすぎない。",
    "o": [
     "彼はまだ初心者にすぎない。",
     "彼はまだ初心者ざるをえない。",
     "彼はまだ初心者すぎない。",
     "彼はまだ初心者べきだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この部屋では",
     "靴を脱ぐ",
     "ことになっている"
    ],
    "en": "In this room, you're supposed to take off your shoes."
   }
  ]
 },
 {
  "id": "g-n2-03",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜おかげで／〜せいで",
  "mean": "Thanks to (good result) / because of (bad result)",
  "img": "student",
  "form": [
   "Noun + の + おかげで／せいで",
   "Plain form + おかげで／せいで"
  ],
  "ex": [
   [
    "先生のおかげで、試験に受かりました！",
    "せんせいのおかげで、しけんにうかりました！",
    "Thanks to you, I passed the exam!",
    "student"
   ],
   [
    "雨のせいで、試合が中止になっちゃった。",
    "あめのせいで、しあいがちゅうしになっちゃった。",
    "The game got cancelled because of the rain.",
    "rain"
   ],
   [
    "薬を飲んだおかげで、熱が下がったよ。",
    "くすりをのんだおかげで、ねつがさがったよ。",
    "The medicine brought my fever down.",
    ""
   ]
  ],
  "mist": [
   "おかげで is for good results and せいで puts the blame for bad ones.",
   "おかげで after a bad result sounds sarcastic."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "寝坊した___で、電車に乗り遅れました。",
    "a": "せい",
    "o": [
     "せい",
     "おかげ",
     "ため",
     "ところ"
    ],
    "en": "Because I overslept, I missed the train."
   },
   {
    "t": "choose",
    "en": "Thanks to your help, the work finished early.",
    "a": "手伝ってくれたおかげで、仕事が早く終わりました。",
    "o": [
     "手伝ってくれたおかげで、仕事が早く終わりました。",
     "手伝ってくれたせいで、仕事が早く終わりました。",
     "手伝ってくれたおかげに、仕事が早く終わりました。",
     "手伝ってくれたのおかげで、仕事が早く終わりました。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "みんなの",
     "おかげで",
     "イベントは",
     "成功しました"
    ],
    "en": "Thanks to everyone, the event was a success."
   }
  ]
 },
 {
  "id": "g-n2-06",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜ものだから・〜ものの",
  "mean": "Because (excuse); although",
  "img": "clock",
  "form": [
   "Plain form + ものだから (spoken: もんだから) to give a reason or excuse",
   "Plain form + ものの = although (the result is not what you expect)"
  ],
  "ex": [
   [
    "電車が止まっちゃったものだから、遅れてしまいまして…。",
    "でんしゃがとまっちゃったものだから、おくれてしまいまして…。",
    "The train stopped, you see, so I ended up being late..."
   ],
   [
    "ジムに入会したものの、まだ一度も行っていない。",
    "ジムににゅうかいしたものの、まだいちどもいっていない。",
    "I joined the gym, but I haven't been once yet."
   ],
   [
    "道が混んでいたもんだから、間に合わなかったんだ。",
    "みちがこんでいたもんだから、まにあわなかったんだ。",
    "The roads were jammed, so I didn't make it in time."
   ]
  ],
  "mist": [
   "ものだから gives your own excuse. Don't use it for orders or requests; use ので for those."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "料理を習い始めた___、忙しくてなかなか作れない。",
    "a": "ものの",
    "o": [
     "ものの",
     "ものだから",
     "ものなら",
     "ものか"
    ],
    "en": "I started learning to cook, but I'm so busy I hardly ever make anything."
   },
   {
    "t": "choose",
    "en": "I was so sleepy that I didn't hear the phone.",
    "a": "あまりに眠かったものだから、電話に気づかなかった。",
    "o": [
     "あまりに眠かったものだから、電話に気づかなかった。",
     "あまりに眠かったものの、電話に気づかなかった。",
     "あまりに眠いものなら、電話に気づかなかった。",
     "あまりに眠かったものか、電話に気づかなかった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "免許は",
     "取ったものの",
     "運転していない"
    ],
    "en": "I got my licence, but I don't drive."
   }
  ]
 },
 {
  "id": "g-n2-14",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜さえ〜ば・〜からこそ",
  "mean": "If only; precisely because",
  "img": "friends",
  "form": [
   "Noun + さえ + ば-form = as long as X, (that's enough)",
   "Verb stem + さえすれば; て-form + さえいれば",
   "Plain form + からこそ = it's exactly because"
  ],
  "ex": [
   [
    "地図さえあれば、一人でも行けるよ。",
    "ちずさえあれば、ひとりでもいけるよ。",
    "As long as I've got a map, I can go on my own."
   ],
   [
    "この薬を飲みさえすれば、すぐ良くなりますよ。",
    "このくすりをのみさえすれば、すぐよくなりますよ。",
    "Just take this medicine and you'll feel better soon."
   ],
   [
    "信じてるからこそ、本当のことを言うんだよ。",
    "しんじてるからこそ、ほんとうのことをいうんだよ。",
    "It's precisely because I trust you that I'm telling you the truth."
   ]
  ],
  "mist": [
   "からこそ stresses a positive or important reason. Don't use it for a simple, everyday reason."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "健康で___あれば、ほかに何もいらない。",
    "a": "さえ",
    "o": [
     "さえ",
     "こそ",
     "ばかり",
     "まで"
    ],
    "en": "As long as I'm healthy, I don't need anything else."
   },
   {
    "t": "choose",
    "en": "It's because it was hard that I learned a lot.",
    "a": "大変だったからこそ、多くを学んだ。",
    "o": [
     "大変だったからこそ、多くを学んだ。",
     "大変だったさえ、多くを学んだ。",
     "大変だったばかりに、多くを学んだ。",
     "大変だったからでないと、多くを学んだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "このボタンを",
     "押しさえすれば",
     "動きます"
    ],
    "en": "Just press this button and it will work."
   }
  ]
 },
 {
  "id": "g-n2-32",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜だけあって・〜ばかりに",
  "mean": "As you'd expect from; just because",
  "img": "hotel",
  "form": [
   "Plain form / noun + だけあって = as expected from (praise)",
   "Plain form + ばかりに = only because (bad result)",
   "Plain form + ばかりか／のみならず = not only"
  ],
  "ex": [
   [
    "さすが一流ホテルだけあって、サービスが素晴らしいね。",
    "さすがいちりゅうホテルだけあって、サービスがすばらしいね。",
    "As you'd expect from a top hotel, the service is superb."
   ],
   [
    "一言多かったばかりに、友達を怒らせちゃった。",
    "ひとことおおかったばかりに、ともだちをおこらせちゃった。",
    "I said one word too many, and it made my friend angry."
   ],
   [
    "彼は英語ばかりか、中国語も話せる。",
    "かれはえいごばかりか、ちゅうごくごもはなせる。",
    "He speaks not only English but Chinese too."
   ]
  ],
  "mist": [
   "ばかりに leads to a regret. For a good result, use だけあって or おかげで."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "十年住んでいた___、この町のことはよく知っている。",
    "a": "だけあって",
    "o": [
     "だけあって",
     "ばかりに",
     "ばかりか",
     "のみならず"
    ],
    "en": "Having lived here ten years, I know this town well."
   },
   {
    "t": "choose",
    "en": "Just because I overslept, I missed the plane.",
    "a": "寝坊したばかりに、飛行機に乗り遅れた。",
    "o": [
     "寝坊したばかりに、飛行機に乗り遅れた。",
     "寝坊しただけあって、飛行機に乗り遅れた。",
     "寝坊したばかりか、飛行機に乗り遅れた。",
     "寝坊するばかりに、飛行機に乗り遅れた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この店は",
     "味のみならず",
     "値段も魅力だ"
    ],
    "en": "This place appeals not only for its taste but its prices too."
   }
  ]
 },
 {
  "id": "g-n2-30",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜のことだから・〜ないことには",
  "mean": "Knowing X; unless",
  "img": "friends",
  "form": [
   "Noun (person) + のことだから = since it's X (we can guess)",
   "ない-form + ことには + negative = unless … can't",
   "Plain form + ことから = from the fact that; ことなく = without"
  ],
  "ex": [
   [
    "時間に正確な彼のことだから、もうすぐ来るでしょ。",
    "じかんにせいかくなかれのことだから、もうすぐくるでしょ。",
    "Knowing him, he's always on time, so he'll be here soon."
   ],
   [
    "実際に使ってみないことには、良さは分からないよ。",
    "じっさいにつかってみないことには、よさはわからないよ。",
    "You won't know how good it is until you actually try it."
   ],
   [
    "彼は休むことなく、十時間働き続けた。",
    "かれはやすむことなく、じゅうじかんはたらきつづけた。",
    "He worked ten hours straight without a break."
   ]
  ],
  "mist": [
   "After ないことには, the second part must be negative, like 分からない or できない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "料金を確認し___、申し込めない。",
    "a": "ないことには",
    "o": [
     "ないことには",
     "たことから",
     "ないことなく",
     "ないもので"
    ],
    "en": "I can't sign up unless I check the price."
   },
   {
    "t": "choose",
    "en": "Knowing her, she's probably already finished.",
    "a": "まじめな彼女のことだから、もう終わっているだろう。",
    "o": [
     "まじめな彼女のことだから、もう終わっているだろう。",
     "まじめな彼女のことから、もう終わっているだろう。",
     "まじめな彼女ことだから、もう終わっているだろう。",
     "まじめな彼女のことなく、もう終わっているだろう。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "顔が似ている",
     "ことから",
     "姉妹だと分かった"
    ],
    "en": "From their similar faces, I could tell they were sisters."
   }
  ]
 },
 {
  "id": "g-n2-37",
  "lv": "n2",
  "unit": "Reasons",
  "pat": "〜からといって・〜にかけては",
  "mean": "Just because; when it comes to",
  "img": "school",
  "form": [
   "Plain form + からといって + negative = just because X doesn't mean",
   "Noun + にかけては = when it comes to (a skill)",
   "Noun + から + noun + にかけて = from … through to",
   "Verb て-form + からでないと = not until"
  ],
  "ex": [
   [
    "高いからといって、品質がいいとは限らないよ。",
    "たかいからといって、ひんしつがいいとはかぎらないよ。",
    "Just because it's expensive doesn't mean it's good quality."
   ],
   [
    "料理の腕にかけては、彼女に勝てる人はいないよ。",
    "りょうりのうでにかけては、かのじょにかてるひとはいないよ。",
    "When it comes to cooking, nobody can beat her."
   ],
   [
    "お金を払ってからでないと、商品は受け取れません。",
    "おかねをはらってからでないと、しょうひんはうけとれません。",
    "You can't collect the item until you've paid."
   ]
  ],
  "mist": [
   "にかけては is for praising a skill. Don't use it for a time range; that's から〜にかけて."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "足の速さ___、クラスで一番だ。",
    "a": "にかけては",
    "o": [
     "にかけては",
     "からといって",
     "から言うと",
     "にかけて"
    ],
    "en": "When it comes to speed, he's the fastest in the class."
   },
   {
    "t": "choose",
    "en": "Just because you're busy doesn't mean you can skip meals.",
    "a": "忙しいからといって、食事を抜いてはいけない。",
    "o": [
     "忙しいからといって、食事を抜いてはいけない。",
     "忙しいにかけては、食事を抜いてはいけない。",
     "忙しいからでないと、食事を抜いてはいけない。",
     "忙しいからして、食事を抜いてはいけない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "九州から",
     "四国にかけて",
     "大雨が降った"
    ],
    "en": "Heavy rain fell from Kyushu through to Shikoku."
   }
  ]
 },
 {
  "id": "g-n2-04",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜だけでなく",
  "mean": "Not only… but also",
  "img": "hotel",
  "form": [
   "Noun or plain form + だけでなく、〜も",
   "な-adj + な + だけでなく"
  ],
  "ex": [
   [
    "彼、英語だけじゃなくて、中国語も話せるんだって。",
    "かれ、えいごだけじゃなくて、ちゅうごくごもはなせるんだって。",
    "Apparently he speaks Chinese as well as English.",
    "friends"
   ],
   [
    "このホテル、部屋が広いだけでなく、景色もきれいなんだ。",
    "このホテル、へやがひろいだけでなく、けしきもきれいなんだ。",
    "This hotel's rooms aren't just spacious, the view is lovely too.",
    "hotel"
   ],
   [
    "子どもだけでなく、大人も楽しめる映画だよ。",
    "こどもだけでなく、おとなもたのしめるえいがだよ。",
    "It's a film adults can enjoy, not just kids.",
    "tv"
   ]
  ],
  "mist": [
   "The second part usually takes も.",
   "な-adjectives need な: 便利なだけでなく."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この町は静かな___でなく、交通も便利です。",
    "a": "だけ",
    "o": [
     "だけ",
     "しか",
     "ほど",
     "まで"
    ],
    "en": "This town is not only quiet but also easy to get around."
   },
   {
    "t": "choose",
    "en": "She is not only smart but also has a nice personality.",
    "a": "彼女は頭がいいだけでなく、性格もいいです。",
    "o": [
     "彼女は頭がいいだけでなく、性格もいいです。",
     "彼女は頭がよいだけなく、性格もいいです。",
     "彼女は頭がいいだけでなく、性格しかいいです。",
     "彼女は頭がいいなだけでなく、性格もいいです。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "日本人",
     "だけでなく",
     "外国人にも",
     "人気がある"
    ],
    "en": "It's popular not only with Japanese people but with visitors from abroad too."
   }
  ]
 },
 {
  "id": "g-n2-07",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜はともかく・〜はもとより",
  "mean": "Leaving aside; not to mention",
  "img": "cafe",
  "form": [
   "Noun + はともかく = setting that aside (the next part matters more)",
   "Noun + はもとより = of course, and also…"
  ],
  "ex": [
   [
    "値段はともかく、この店、雰囲気はすごくいいね。",
    "ねだんはともかく、このみせ、ふんいきはすごくいいね。",
    "Price aside, this place has a really nice atmosphere."
   ],
   [
    "このアプリ、学生はもとより、社会人にも人気なんだって。",
    "このアプリ、がくせいはもとより、しゃかいにんにもにんきなんだって。",
    "Apparently this app is popular with working adults, not to mention students."
   ],
   [
    "結果はともかく、最後まで頑張ったことが大切だ。",
    "けっかはともかく、さいごまでがんばったことがたいせつだ。",
    "Whatever the result, what matters is that you tried to the end."
   ]
  ],
  "mist": [
   "はもとより is formal. In conversation, はもちろん means the same."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "見た目___、味はとてもおいしい。",
    "a": "はともかく",
    "o": [
     "はともかく",
     "はもとより",
     "にかかわらず",
     "に対して"
    ],
    "en": "Looks aside, it tastes really good."
   },
   {
    "t": "choose",
    "en": "This park is busy on weekends, not to mention holidays.",
    "a": "この公園は祝日はもとより、週末も混んでいる。",
    "o": [
     "この公園は祝日はもとより、週末も混んでいる。",
     "この公園は祝日はともかく、週末も混んでいる。",
     "この公園は祝日にもとより、週末も混んでいる。",
     "この公園は祝日をもとより、週末も混んでいる。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "冗談は",
     "ともかく",
     "本題に入りましょう"
    ],
    "en": "Jokes aside, let's get to the point."
   }
  ]
 },
 {
  "id": "g-n2-22",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜一方だ・〜反面",
  "mean": "Keeps getting; on the other hand",
  "img": "tv",
  "form": [
   "Dictionary form + 一方だ = keeps changing in one direction (often bad)",
   "Plain form + 反面／一方(で) = but on the other side",
   "Noun + に反して = against, contrary to"
  ],
  "ex": [
   [
    "物価は上がる一方なのに、給料は全然変わらない。",
    "ぶっかはあがるいっぽうなのに、きゅうりょうはぜんぜんかわらない。",
    "Prices keep going up, but my pay hasn't changed at all."
   ],
   [
    "都会の生活って、便利な反面、ストレスも多いよね。",
    "とかいのせいかつって、べんりなはんめん、ストレスもおおいよね。",
    "City life is convenient, but there's a lot of stress too."
   ],
   [
    "予想に反して、チームは初戦で負けた。",
    "よそうにはんして、チームはしょせんでまけた。",
    "Against expectations, the team lost its first match."
   ]
  ],
  "mist": [
   "一方だ needs a change verb like 増える or 悪くなる. It doesn't work with a single action."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "最近、仕事が増える___だ。",
    "a": "一方",
    "o": [
     "一方",
     "反面",
     "ばかり",
     "だらけ"
    ],
    "en": "Lately my workload just keeps growing."
   },
   {
    "t": "choose",
    "en": "This job pays well, but it's demanding.",
    "a": "この仕事は給料がいい反面、きつい。",
    "o": [
     "この仕事は給料がいい反面、きつい。",
     "この仕事は給料がいい一方だ、きつい。",
     "この仕事は給料がいいに反して、きつい。",
     "この仕事は給料のいい反面だ、きつい。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "親の期待に",
     "反して",
     "彼は画家になった"
    ],
    "en": "Contrary to his parents' hopes, he became a painter."
   }
  ]
 },
 {
  "id": "g-n2-02",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜に対して",
  "mean": "Towards, against; in contrast to",
  "img": "hotel",
  "form": [
   "Noun + に対して (towards, against)",
   "Plain form + のに対して (whereas)",
   "Before a noun: に対する"
  ],
  "ex": [
   [
    "お客様に対して、そんな失礼なこと言っちゃだめだよ。",
    "おきゃくさまにたいして、そんなしつれいなこといっちゃだめだよ。",
    "You can't say rude things like that to customers.",
    "hotel"
   ],
   [
    "兄は背が高いのに対して、弟は低いんだよね。",
    "あにはせがたかいのにたいして、おとうとはひくいんだよね。",
    "My older brother's tall, whereas my younger brother's short.",
    "friends"
   ],
   [
    "この意見に対して、反対する人もけっこう多いよ。",
    "このいけんにたいして、はんたいするひともけっこうおおいよ。",
    "Quite a lot of people are against this view.",
    "office"
   ]
  ],
  "mist": [
   "Before a noun use に対する: 環境に対する意識.",
   "For whereas, add の after a verb or adjective: 高いのに対して."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "東京は人口が多いのに___、この町は少ない。",
    "a": "対して",
    "o": [
     "対して",
     "ついて",
     "とって",
     "よって"
    ],
    "en": "Tokyo has a large population, whereas this town has a small one."
   },
   {
    "t": "choose",
    "en": "We need to raise awareness of the environment.",
    "a": "環境に対する意識を高める必要がある。",
    "o": [
     "環境に対する意識を高める必要がある。",
     "環境に対し意識を高める必要がある。",
     "環境を対する意識を高める必要がある。",
     "環境に対意識を高める必要がある。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "子どもに",
     "対して",
     "厳しすぎる",
     "親もいる"
    ],
    "en": "Some parents are too strict with their children."
   }
  ]
 },
 {
  "id": "g-n2-20",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜どころではない・〜どころか",
  "mean": "No time for; far from",
  "img": "office",
  "form": [
   "Noun / dictionary form + どころではない = this is no time for",
   "Plain form + どころか = far from it, actually the opposite",
   "Noun の / verb + ところ(を) = at a time when (polite)"
  ],
  "ex": [
   [
    "仕事が山積みで、旅行どころじゃないよ。",
    "しごとがやまづみで、りょこうどころじゃないよ。",
    "I'm buried in work. A trip's out of the question."
   ],
   [
    "雨はやむどころか、ますます強くなってきた。",
    "あめはやむどころか、ますますつよくなってきた。",
    "Far from stopping, the rain got even heavier."
   ],
   [
    "お忙しいところ、ありがとうございます。",
    "おいそがしいところ、ありがとうございます。",
    "Thank you for taking the time when you're so busy."
   ]
  ],
  "mist": [
   "どころか introduces the opposite of what you expected. The second part is usually stronger."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "熱があって、パーティー___。",
    "a": "どころではない",
    "o": [
     "どころではない",
     "どころか",
     "ところだ",
     "わけがない"
    ],
    "en": "I have a fever; a party is the last thing I can manage."
   },
   {
    "t": "choose",
    "en": "Far from saving money, I ran up debt.",
    "a": "貯金どころか、借金をしてしまった。",
    "o": [
     "貯金どころか、借金をしてしまった。",
     "貯金どころではない、借金をしてしまった。",
     "貯金ところか、借金をしてしまった。",
     "貯金だけあって、借金をしてしまった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "電話した",
     "ところ",
     "すぐ返事が来た"
    ],
    "en": "When I called, I got an answer right away."
   }
  ]
 },
 {
  "id": "g-n2-41",
  "lv": "n2",
  "unit": "Not only, and contrast",
  "pat": "〜にもかかわらず・〜を問わず",
  "mean": "Despite; regardless of",
  "img": "park",
  "form": [
   "Plain form / noun + にもかかわらず = despite, even though",
   "Noun + にかかわらず／を問わず = no matter (age, weather, etc.)",
   "Noun + もかまわず = without caring about"
  ],
  "ex": [
   [
    "雨にもかかわらず、たくさんの人が集まった。",
    "あめにもかかわらず、たくさんのひとがあつまった。",
    "Despite the rain, lots of people turned up."
   ],
   [
    "このイベントは年齢を問わず、どなたでも参加できます。",
    "このイベントはねんれいをとわず、どなたでもさんかできます。",
    "Anyone can take part in this event, whatever their age."
   ],
   [
    "彼は周りの目もかまわず、大声で歌い出した。",
    "かれはまわりのめもかまわず、おおごえでうたいだした。",
    "Without caring who was watching, he burst into loud song."
   ]
  ],
  "mist": [
   "にかかわらず often follows pairs like 晴雨 or 経験の有無. にもかかわらず means despite."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "経験の有無___、応募できます。",
    "a": "を問わず",
    "o": [
     "を問わず",
     "にもかかわらず",
     "もかまわず",
     "に限って"
    ],
    "en": "You can apply whether or not you have experience."
   },
   {
    "t": "choose",
    "en": "Despite studying hard, he failed.",
    "a": "一生懸命勉強したにもかかわらず、不合格だった。",
    "o": [
     "一生懸命勉強したにもかかわらず、不合格だった。",
     "一生懸命勉強したを問わず、不合格だった。",
     "一生懸命勉強したもかまわず、不合格だった。",
     "一生懸命勉強するにかかわらず、不合格だった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "服が汚れるのも",
     "かまわず",
     "子どもは遊んでいる"
    ],
    "en": "The kids are playing without caring about getting dirty."
   }
  ]
 },
 {
  "id": "g-n2-01",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜わけではない",
  "mean": "It's not that…, not necessarily",
  "img": "eat",
  "form": [
   "Plain form + わけではない",
   "な-adj + な + わけではない",
   "Noun + という + わけではない"
  ],
  "ex": [
   [
    "嫌いなわけじゃないんだけど、あんまり食べないんだ。",
    "きらいなわけじゃないんだけど、あんまりたべないんだ。",
    "It's not that I don't like it, I just don't eat it much.",
    "eat"
   ],
   [
    "高いものがいつもいいわけじゃないよ。",
    "たかいものがいつもいいわけじゃないよ。",
    "Expensive things aren't always better.",
    ""
   ],
   [
    "全部分かったわけではありません。",
    "ぜんぶわかったわけではありません。",
    "It's not that I understood all of it.",
    "study"
   ]
  ],
  "mist": [
   "It denies only part of the idea and softens what you say.",
   "Don't confuse it with わけがない, which means there's no way that."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "日本料理が嫌いな___ではありません。",
    "a": "わけ",
    "o": [
     "わけ",
     "ので",
     "から",
     "まで"
    ],
    "en": "It's not that I dislike Japanese food."
   },
   {
    "t": "choose",
    "en": "Being rich doesn't necessarily make you happy.",
    "a": "お金持ちだからといって、幸せなわけではない。",
    "o": [
     "お金持ちだからといって、幸せなわけではない。",
     "お金持ちだからといって、幸せなはずがない。",
     "お金持ちだからといって、幸せわけではない。",
     "お金持ちだからといって、幸せのわけではない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "毎日",
     "料理する",
     "わけでは",
     "ありません"
    ],
    "en": "It's not that I cook every day."
   }
  ]
 },
 {
  "id": "g-n2-18",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜わけがない・〜わけにはいかない",
  "mean": "No way that; can't (for a reason)",
  "img": "office",
  "form": [
   "Plain form + わけがない = there's no way (strong denial)",
   "Dictionary form + わけにはいかない = I can't (because of duty or common sense)",
   "ない-form + わけにはいかない = I have to"
  ],
  "ex": [
   [
    "こんなに練習したんだから、負けるわけがない！",
    "こんなにれんしゅうしたんだから、まけるわけがない！",
    "We've practised this much, there's no way we'll lose!"
   ],
   [
    "明日は大事な会議があるので、休むわけにはいかない。",
    "あしたはだいじなかいぎがあるので、やすむわけにはいかない。",
    "There's an important meeting tomorrow, so I can't take the day off."
   ],
   [
    "先輩に誘われたら、行かないわけにはいかないよね。",
    "せんぱいにさそわれたら、いかないわけにはいかないよね。",
    "If a senior invites you, you can't really say no."
   ]
  ],
  "mist": [
   "わけにはいかない is about social or moral reasons, not ability. For ability, use the potential form."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "彼がそんなひどいことを言う___。",
    "a": "わけがない",
    "o": [
     "わけがない",
     "わけにはいかない",
     "わけではない",
     "わけだ"
    ],
    "en": "There's no way he would say something so cruel."
   },
   {
    "t": "choose",
    "en": "It's my friend's wedding, so I can't not go.",
    "a": "友人の結婚式だから、出席しないわけにはいかない。",
    "o": [
     "友人の結婚式だから、出席しないわけにはいかない。",
     "友人の結婚式だから、出席しないわけがない。",
     "友人の結婚式だから、出席するわけではない。",
     "友人の結婚式だから、出席しないわけだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "お酒を飲んだので",
     "運転する",
     "わけにはいかない"
    ],
    "en": "I've been drinking, so I can't drive."
   }
  ]
 },
 {
  "id": "g-n2-39",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜に決まっている・〜とは限らない",
  "mean": "Must be; not always",
  "img": "weather",
  "form": [
   "Plain form + に決まっている = surely, definitely (strong guess)",
   "Plain form + とは限らない = not necessarily",
   "Dictionary form + よりほかない = have no other choice",
   "Noun + にほかならない = is nothing other than"
  ],
  "ex": [
   [
    "こんな時間に電話してくるのは、母に決まってる。",
    "こんなじかんにでんわしてくるのは、ははにきまってる。",
    "If someone's calling at this hour, it's got to be my mum."
   ],
   [
    "有名な店がいつもおいしいとは限らないよね。",
    "ゆうめいなみせがいつもおいしいとはかぎらないよね。",
    "Famous places aren't always good."
   ],
   [
    "成功の理由は、毎日の努力にほかならない。",
    "せいこうのりゆうは、まいにちのどりょくにほかならない。",
    "The reason for his success is nothing other than daily effort."
   ]
  ],
  "mist": [
   "に決まっている is a confident spoken guess. In formal writing, use に違いない."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "そんな高い所から落ちたら、けがをする___。",
    "a": "に決まっている",
    "o": [
     "に決まっている",
     "とは限らない",
     "よりほかない",
     "にほかならない"
    ],
    "en": "If you fall from that high up, you're sure to get hurt."
   },
   {
    "t": "choose",
    "en": "The last train has gone, so we have no choice but to walk.",
    "a": "終電が出たので、歩いて帰るよりほかない。",
    "o": [
     "終電が出たので、歩いて帰るよりほかない。",
     "終電が出たので、歩いて帰るとは限らない。",
     "終電が出たので、歩いて帰るにほかならない。",
     "終電が出たので、歩いて帰りよりほかない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "お金持ちが",
     "幸せだ",
     "とは限らない"
    ],
    "en": "Rich people aren't necessarily happy."
   }
  ]
 },
 {
  "id": "g-n2-36",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜からすると・〜からして",
  "mean": "Judging from; to start with",
  "img": "nametag",
  "form": [
   "Noun + からすると／から見ると／から言うと = from the point of view of",
   "Noun + からして = judging from; even (to begin with)"
  ],
  "ex": [
   [
    "親からすると、子どもの一人旅は心配なものだ。",
    "おやからすると、こどものひとりたびはしんぱいなものだ。",
    "From a parent's point of view, a child travelling alone is worrying."
   ],
   [
    "あの話し方からして、彼は関西の人だろうね。",
    "あのはなしかたからして、かれはかんさいのひとだろうね。",
    "Judging by the way he talks, he must be from Kansai."
   ],
   [
    "この店、看板からして高そうだね。",
    "このみせ、かんばんからしてたかそうだね。",
    "Just from the sign, this place looks expensive."
   ]
  ],
  "mist": [
   "からして often points to a small detail that tells you about the whole."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "空の色___、明日は晴れそうだ。",
    "a": "からすると",
    "o": [
     "からすると",
     "からには",
     "からこそ",
     "からといって"
    ],
    "en": "Judging from the colour of the sky, it looks like it'll be sunny tomorrow."
   },
   {
    "t": "choose",
    "en": "From my point of view, this plan is risky.",
    "a": "私から見ると、この計画は危ない。",
    "o": [
     "私から見ると、この計画は危ない。",
     "私からには、この計画は危ない。",
     "私からこそ、この計画は危ない。",
     "私から見ても見ないと、この計画は危ない。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "タイトル",
     "からして",
     "面白そうな本だ"
    ],
    "en": "Even the title makes it look like an interesting book."
   }
  ]
 },
 {
  "id": "g-n2-33",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜ようがない・〜かのようだ",
  "mean": "No way to; as if",
  "img": "package",
  "form": [
   "Verb stem + ようがない = there's no way to do it",
   "Plain form + かのようだ／かのように = as if (it isn't really)",
   "Verb stem + そうにない = unlikely to"
  ],
  "ex": [
   [
    "住所が分からないから、手紙の送りようがないよ。",
    "じゅうしょがわからないから、てがみのおくりようがないよ。",
    "I don't know the address, so there's no way to send the letter."
   ],
   [
    "まだ四月なのに、真夏が来たかのような暑さだね。",
    "まだしがつなのに、まなつがきたかのようなあつさだね。",
    "It's only April, but it's as hot as midsummer."
   ],
   [
    "この雨は今日中にやみそうにない。",
    "このあめはきょうじゅうにやみそうにない。",
    "This rain doesn't look like it'll stop today."
   ]
  ],
  "mist": [
   "かのようだ describes something that isn't true. If it might be true, use ようだ."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "こんなに壊れていては、直し___。",
    "a": "ようがない",
    "o": [
     "ようがない",
     "そうにない",
     "かのようだ",
     "っこない"
    ],
    "en": "With it this broken, there's no way to fix it."
   },
   {
    "t": "choose",
    "en": "He talked as if he had seen it himself.",
    "a": "彼は自分で見たかのように話した。",
    "o": [
     "彼は自分で見たかのように話した。",
     "彼は自分で見ようがなく話した。",
     "彼は自分で見たそうにないように話した。",
     "彼は自分で見るかのようだに話した。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "仕事が",
     "終わり",
     "そうにない"
    ],
    "en": "The work doesn't look like it'll get finished."
   }
  ]
 },
 {
  "id": "g-n2-31",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜も同然だ・〜だけましだ",
  "mean": "As good as; at least",
  "img": "rain",
  "form": [
   "Noun / plain form + も同然だ = practically, as good as",
   "Plain form + だけましだ = at least (it could be worse)",
   "Plain form + のももっともだ = it's only natural that"
  ],
  "ex": [
   [
    "このパソコン、十年前のだから、壊れてるも同然だよ。",
    "このパソコン、じゅうねんまえのだから、こわれてるもどうぜんだよ。",
    "This computer's ten years old, so it's as good as broken."
   ],
   [
    "財布はなくしたけど、カードが無事だっただけましだよ。",
    "さいふはなくしたけど、カードがぶじだっただけましだよ。",
    "I lost my wallet, but at least my cards are safe."
   ],
   [
    "あれだけ練習したのだから、彼が怒るのももっともだ。",
    "あれだけれんしゅうしたのだから、かれがおこるのももっともだ。",
    "After practising that much, it's only natural that he's angry."
   ]
  ],
  "mist": [
   "だけましだ is for a bad situation with one good point. Don't use it for something simply good."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "試合はまだ終わっていないが、もう勝った___だ。",
    "a": "も同然",
    "o": [
     "も同然",
     "だけまし",
     "ももっとも",
     "に違いない"
    ],
    "en": "The match isn't over yet, but we've practically won."
   },
   {
    "t": "choose",
    "en": "It was raining, but at least there was no wind.",
    "a": "雨だったが、風がなかっただけましだ。",
    "o": [
     "雨だったが、風がなかっただけましだ。",
     "雨だったが、風がなかったも同然だ。",
     "雨だったが、風がなかっただけましではない。",
     "雨だったが、風がないましだ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "頑張ったのだから",
     "合格して",
     "当然だ"
    ],
    "en": "You worked hard, so of course you passed."
   }
  ]
 },
 {
  "id": "g-n2-38",
  "lv": "n2",
  "unit": "Judging and certainty",
  "pat": "〜まい・〜ようか〜まいか",
  "mean": "Will not; whether or not to",
  "img": "cafe",
  "form": [
   "Dictionary form + まい = will not; probably not (written)",
   "Volitional form + か + まい + か = wondering whether or not to",
   "Plain form + とか = I heard that (casual hearsay)"
  ],
  "ex": [
   [
    "もう二度とあの店には行くまいと思った。",
    "もうにどとあのみせにはいくまいとおもった。",
    "I swore I'd never go to that place again."
   ],
   [
    "新しいスマホ、買おうか買うまいか、ずっと迷ってるんだ。",
    "あたらしいスマホ、かおうかかうまいか、ずっとまよってるんだ。",
    "I keep going back and forth on whether to buy a new phone."
   ],
   [
    "駅前に新しいカフェができたとか。",
    "えきまえにあたらしいカフェができたとか。",
    "I hear a new café's opened by the station."
   ]
  ],
  "mist": [
   "まい is formal and written. In speech, use ないつもりだ or ないだろう."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "同じ失敗は二度と繰り返す___。",
    "a": "まい",
    "o": [
     "まい",
     "まいか",
     "とか",
     "ようか"
    ],
    "en": "I won't make the same mistake again."
   },
   {
    "t": "choose",
    "en": "I was wondering whether or not to tell him.",
    "a": "彼に話そうか話すまいか考えていた。",
    "o": [
     "彼に話そうか話すまいか考えていた。",
     "彼に話すか話そうまいか考えていた。",
     "彼に話そうか話さないまいか考えていた。",
     "彼に話すまいか話そうか考えていたとか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "あの二人は",
     "結婚する",
     "とか"
    ],
    "en": "I hear those two are getting married."
   }
  ]
 },
 {
  "id": "g-n2-16",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜につれて・〜にともなって",
  "mean": "As (one thing changes, another does)",
  "img": "park",
  "form": [
   "Verb dictionary form / noun + につれて = as X changes, Y changes too",
   "Noun / verb + にともなって／とともに (more formal)",
   "Verb + にしたがって = as, in line with"
  ],
  "ex": [
   [
    "秋が深まるにつれて、木の葉がどんどん赤くなっていく。",
    "あきがふかまるにつれて、このはがどんどんあかくなっていく。",
    "As autumn deepens, the leaves turn redder and redder."
   ],
   [
    "人口の増加にともなって、住宅が足りなくなった。",
    "じんこうのぞうかにともなって、じゅうたくがたりなくなった。",
    "With the growth in population, housing ran short."
   ],
   [
    "年をとるとともに、朝早く目が覚めるようになったなあ。",
    "としをとるとともに、あさはやくめがさめるようになったなあ。",
    "As I've got older, I've started waking up early."
   ]
  ],
  "mist": [
   "Both parts must be gradual changes. Don't use につれて for a one-time action."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "日本語が上手になる___、日本の生活が楽しくなった。",
    "a": "につれて",
    "o": [
     "につれて",
     "に対して",
     "において",
     "に限って"
    ],
    "en": "As my Japanese got better, life in Japan got more enjoyable."
   },
   {
    "t": "choose",
    "en": "With the spread of smartphones, fewer people read newspapers.",
    "a": "スマホの普及にともなって、新聞を読む人が減った。",
    "o": [
     "スマホの普及にともなって、新聞を読む人が減った。",
     "スマホの普及につれ、新聞を読む人が減らない。",
     "スマホの普及にしたらって、新聞を読む人が減った。",
     "スマホの普及をともなって、新聞を読む人が減った。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "山を登るに",
     "したがって",
     "空気が冷たくなった"
    ],
    "en": "As we climbed the mountain, the air got colder."
   }
  ]
 },
 {
  "id": "g-n2-26",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜つつ・〜つつある",
  "mean": "While; is in the process of",
  "img": "study",
  "form": [
   "Verb stem + つつ = while (formal ながら)",
   "Verb stem + つつ(も) = although",
   "Verb stem + つつある = is gradually changing"
  ],
  "ex": [
   [
    "体に悪いと知りつつ、夜中にラーメン食べちゃうんだよね。",
    "からだにわるいとしりつつ、よなかにラーメンたべちゃうんだよね。",
    "I know it's bad for me, but I end up eating ramen in the middle of the night."
   ],
   [
    "この町の人口は少しずつ増えつつある。",
    "このまちのじんこうはすこしずつふえつつある。",
    "This town's population is gradually growing."
   ],
   [
    "景色を楽しみつつ、ゆっくり歩いた。",
    "けしきをたのしみつつ、ゆっくりあるいた。",
    "I took my time walking, enjoying the scenery."
   ]
  ],
  "mist": [
   "つつある is for slow change in progress. Don't use it for a single action happening now."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "早く寝なければと思い___、ついゲームをしてしまう。",
    "a": "つつも",
    "o": [
     "つつも",
     "つつある",
     "ながらに",
     "くせに"
    ],
    "en": "I know I should go to bed early, but I end up gaming anyway."
   },
   {
    "t": "choose",
    "en": "The economy is slowly recovering.",
    "a": "経済はゆっくり回復しつつある。",
    "o": [
     "経済はゆっくり回復しつつある。",
     "経済はゆっくり回復しつつだ。",
     "経済はゆっくり回復しながらある。",
     "経済はゆっくり回復するつつある。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "知っている",
     "くせして",
     "教えてくれない"
    ],
    "en": "He knows, yet he won't tell me."
   }
  ]
 },
 {
  "id": "g-n2-19",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜とたん・〜あげく",
  "mean": "The instant; after a lot of (bad result)",
  "img": "eat",
  "form": [
   "Verb た-form + とたん(に) = just as, suddenly",
   "Verb た-form / noun の + あげく = in the end, after much (often bad)",
   "Verb た-form / noun の + 末(に) = after a long process"
  ],
  "ex": [
   [
    "立ち上がったとたん、くらっとした。",
    "たちあがったとたん、くらっとした。",
    "The moment I stood up, I felt dizzy."
   ],
   [
    "さんざん迷ったあげく、結局何も買わずに帰ってきた。",
    "さんざんまよったあげく、けっきょくなにもかわずにかえってきた。",
    "After agonising for ages, I ended up coming home without buying anything."
   ],
   [
    "話し合いの末、引っ越すことに決めた。",
    "はなしあいのすえ、ひっこすことにきめた。",
    "After a long discussion, we decided to move."
   ]
  ],
  "mist": [
   "とたん is for something sudden and unexpected. Don't use it for your own planned next step."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ドアを開けた___、猫が飛び出してきた。",
    "a": "とたん",
    "o": [
     "とたん",
     "あげく",
     "末",
     "ところ"
    ],
    "en": "The moment I opened the door, a cat jumped out."
   },
   {
    "t": "choose",
    "en": "After a long argument, they broke up.",
    "a": "長い口げんかのあげく、二人は別れた。",
    "o": [
     "長い口げんかのあげく、二人は別れた。",
     "長い口げんかのとたん、二人は別れた。",
     "長い口げんかしたとたんで、二人は別れた。",
     "長い口げんかのかと思ったら、二人は別れた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "泣いていると",
     "思ったら",
     "もう笑っている"
    ],
    "en": "Just when I thought she was crying, she's already laughing."
   }
  ]
 },
 {
  "id": "g-n2-13",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜か〜ないかのうちに・〜に限り",
  "mean": "The moment; only (limited to)",
  "img": "station",
  "form": [
   "Verb dictionary / た-form + か + ない-form + かのうちに = almost at the same moment",
   "Noun + に限り／に限って = only for; 〜限り = as long as, within"
  ],
  "ex": [
   [
    "ベルが鳴るか鳴らないかのうちに、生徒たちは教室を飛び出した。",
    "ベルがなるかならないかのうちに、せいとたちはきょうしつをとびだした。",
    "The moment the bell rang, the students rushed out of the room."
   ],
   [
    "先着五十名様に限り、プレゼントがございます。",
    "せんちゃくごじゅうめいさまにかぎり、プレゼントがございます。",
    "Gifts for the first fifty customers only."
   ],
   [
    "私が知ってる限り、彼はうそをつくような人じゃないよ。",
    "わたしがしってるかぎり、かれはうそをつくようなひとじゃないよ。",
    "As far as I know, he's not the kind of person who lies."
   ]
  ],
  "mist": [
   "か〜ないかのうちに describes what already happened. Don't use it for plans or requests."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "本日___、全品二割引きです。",
    "a": "に限り",
    "o": [
     "に限り",
     "限らず",
     "のうちに",
     "に対して"
    ],
    "en": "Today only, everything is twenty percent off."
   },
   {
    "t": "choose",
    "en": "As soon as he lay down, he fell asleep.",
    "a": "横になるかならないかのうちに、彼は寝てしまった。",
    "o": [
     "横になるかならないかのうちに、彼は寝てしまった。",
     "横になったかならないかのうちに、彼は寝なさい。",
     "横になるかなるかのうちに、彼は寝てしまった。",
     "横になるならないうちに、彼は寝てしまった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "体力の",
     "続く限り",
     "走り続けたい"
    ],
    "en": "I want to keep running as long as my strength lasts."
   }
  ]
 },
 {
  "id": "g-n2-23",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜上で・〜上は",
  "mean": "After; when doing; now that",
  "img": "map",
  "form": [
   "Verb た-form / noun の + 上で = after doing (first do X)",
   "Dictionary form / noun の + 上で = in doing, for",
   "Noun + 上(は／では) = from the point of view of; 〜上は = now that"
  ],
  "ex": [
   [
    "よく考えた上で、お返事しますね。",
    "よくかんがえたうえで、おへんじしますね。",
    "I'll get back to you after I've thought it over properly."
   ],
   [
    "この本は日本の歴史を知る上で役に立つ。",
    "このほんはにほんのれきしをしるうえでやくにたつ。",
    "This book is useful for learning about Japanese history."
   ],
   [
    "地図の上では近いが、実際は坂が多くて大変だ。",
    "ちずのうえではちかいが、じっさいはさかがおおくてたいへんだ。",
    "It looks close on the map, but in reality it's a hard walk with lots of hills."
   ]
  ],
  "mist": [
   "た-form + 上で means first do X, then Y. Don't use it for something that just happened to come next."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "内容を確認した___、サインしてください。",
    "a": "上で",
    "o": [
     "上で",
     "上に",
     "上は",
     "上では"
    ],
    "en": "Please sign after checking the contents."
   },
   {
    "t": "choose",
    "en": "Now that I've accepted, I'll see it through.",
    "a": "引き受けた上は、最後までやります。",
    "o": [
     "引き受けた上は、最後までやります。",
     "引き受けた上に、最後までやります。",
     "引き受ける上では、最後までやります。",
     "引き受けた上も、最後までやります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "法律の上では",
     "問題ない",
     "ことになっている"
    ],
    "en": "Legally, it's considered no problem."
   }
  ]
 },
 {
  "id": "g-n2-24",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜向け・〜次第",
  "mean": "Aimed at; as soon as; depends on",
  "img": "package",
  "form": [
   "Noun + 向け = made for (a target group)",
   "Verb stem + 次第 = as soon as (formal)",
   "Noun + 次第で／次第だ = depending on"
  ],
  "ex": [
   [
    "これ、子ども向けのニュース番組なんだって。",
    "これ、こどもむけのニュースばんぐみなんだって。",
    "Apparently this is a news programme for kids."
   ],
   [
    "資料が届き次第、ご連絡いたします。",
    "しりょうがとどきしだい、ごれんらくいたします。",
    "I'll be in touch as soon as the documents arrive."
   ],
   [
    "旅行に行くかどうかは、天気次第だね。",
    "りょこうにいくかどうかは、てんきしだいだね。",
    "Whether we go on the trip depends on the weather."
   ]
  ],
  "mist": [
   "Verb stem + 次第 can't describe the past. Use it for plans and promises."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この料理教室は初心者___です。",
    "a": "向け",
    "o": [
     "向け",
     "向き",
     "次第",
     "限り"
    ],
    "en": "This cooking class is for beginners."
   },
   {
    "t": "choose",
    "en": "Whether you pass depends on your effort.",
    "a": "合格できるかどうかは努力次第だ。",
    "o": [
     "合格できるかどうかは努力次第だ。",
     "合格できるかどうかは努力向けだ。",
     "合格できるかどうかは努力し次第だ。",
     "合格できるかどうかは努力の次第に。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "準備が",
     "でき次第",
     "出発します"
    ],
    "en": "We'll leave as soon as we're ready."
   }
  ]
 },
 {
  "id": "g-n2-28",
  "lv": "n2",
  "unit": "Time and change",
  "pat": "〜にあたって・〜にわたって",
  "mean": "On the occasion of; throughout",
  "img": "calendar",
  "form": [
   "Noun / dictionary form + にあたって／にあたり = when starting something important",
   "Noun (period, area) + にわたって = over, across the whole",
   "Noun + に先立ち = before; に沿って = along, in line with"
  ],
  "ex": [
   [
    "新しい生活を始めるにあたって、家具をそろえた。",
    "あたらしいせいかつをはじめるにあたって、かぐをそろえた。",
    "When I started my new life, I got all the furniture together."
   ],
   [
    "工事は三か月にわたって行われる。",
    "こうじはさんかげつにわたっておこなわれる。",
    "The construction will go on for three months."
   ],
   [
    "川に沿って、桜の木が並んでいる。",
    "かわにそって、さくらのきがならんでいる。",
    "Cherry trees line the river."
   ]
  ],
  "mist": [
   "にあたって is formal and goes with a big step. Don't use it for small daily actions."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "会議は五時間___続いた。",
    "a": "にわたって",
    "o": [
     "にわたって",
     "にあたって",
     "に沿って",
     "に先立って"
    ],
    "en": "The meeting went on for five hours."
   },
   {
    "t": "choose",
    "en": "Before the opening, there was a ceremony.",
    "a": "開店に先立ち、式が行われた。",
    "o": [
     "開店に先立ち、式が行われた。",
     "開店にわたり、式が行われた。",
     "開店に沿い、式が行われた。",
     "開店を先立ち、式が行われた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "留学するに",
     "あたって",
     "たくさんの準備をした"
    ],
    "en": "I did a lot of preparation before studying abroad."
   }
  ]
 },
 {
  "id": "g-n2-15",
  "lv": "n2",
  "unit": "Conditions",
  "pat": "〜としたら・〜としても",
  "mean": "Supposing; even if",
  "img": "airport",
  "form": [
   "Plain form + としたら／とすれば = if we suppose",
   "Plain form + としても = even if (the result stays the same)",
   "Noun + にしたら = from X's point of view"
  ],
  "ex": [
   [
    "もし一か月休めるとしたら、どこ行きたい？",
    "もしいっかげつやすめるとしたら、どこいきたい？",
    "If you could take a whole month off, where would you go?"
   ],
   [
    "今から急いだとしても、もう間に合わないと思うよ。",
    "いまからいそいだとしても、もうまにあわないとおもうよ。",
    "Even if we hurried now, I don't think we'd make it."
   ],
   [
    "子どもにしたら、毎日の塾は大変だろう。",
    "こどもにしたら、まいにちのじゅくはたいへんだろう。",
    "From a child's point of view, cram school every day must be hard."
   ]
  ],
  "mist": [
   "としても does not change the result. If the result changes, use としたら."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "たとえ反対された___、私はこの仕事を続けます。",
    "a": "としても",
    "o": [
     "としても",
     "としたら",
     "にしたら",
     "として"
    ],
    "en": "Even if people are against it, I'll keep doing this job."
   },
   {
    "t": "choose",
    "en": "If you were to live abroad, which country would you choose?",
    "a": "海外に住むとしたら、どの国を選びますか。",
    "o": [
     "海外に住むとしたら、どの国を選びますか。",
     "海外に住むとしても、どの国を選びますか。",
     "海外に住むにしたら、どの国を選びますか。",
     "海外に住むとして、どの国を選びますか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "趣味を",
     "仕事として",
     "続けたい"
    ],
    "en": "I want to keep my hobby going as a job."
   }
  ]
 },
 {
  "id": "g-n2-35",
  "lv": "n2",
  "unit": "Conditions",
  "pat": "〜以上・〜からには",
  "mean": "Now that; since",
  "img": "study",
  "form": [
   "Plain form + 以上(は) = now that, since (so you must)",
   "Plain form + からには = once you've…, (you should go all the way)",
   "Verb て-form / noun + 以来 = ever since"
  ],
  "ex": [
   [
    "約束した以上、ちゃんと守らないとね。",
    "やくそくしたいじょう、ちゃんとまもらないとね。",
    "Now that you've promised, you've got to keep it."
   ],
   [
    "せっかく日本に来たからには、日本語をしっかり勉強したい。",
    "せっかくにほんにきたからには、にほんごをしっかりべんきょうしたい。",
    "Now that I've actually come to Japan, I want to study Japanese properly."
   ],
   [
    "大学を卒業して以来、彼とは一度も会ってないんだ。",
    "だいがくをそつぎょうしていらい、かれとはいちどもあってないんだ。",
    "I haven't seen him once since we graduated from uni."
   ]
  ],
  "mist": [
   "The second part of 以上 and からには is a duty, a will or advice, not a simple fact."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "引き受けた___、最後まで責任を持ちます。",
    "a": "からには",
    "o": [
     "からには",
     "以来",
     "うちに",
     "ものの"
    ],
    "en": "Having accepted it, I'll take responsibility to the end."
   },
   {
    "t": "choose",
    "en": "I've lived alone ever since I came to Tokyo.",
    "a": "東京に来て以来、一人暮らしをしている。",
    "o": [
     "東京に来て以来、一人暮らしをしている。",
     "東京に来た以上、一人暮らしをしている。",
     "東京に来るからには、一人暮らしをしている。",
     "東京に来る以来、一人暮らしをしている。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "お近くにお越しの",
     "折には",
     "ぜひお寄りください"
    ],
    "en": "Next time you're nearby, do drop in."
   }
  ]
 },
 {
  "id": "g-n2-42",
  "lv": "n2",
  "unit": "Conditions",
  "pat": "〜やら〜やら・〜にしろ",
  "mean": "Things like…; whether or",
  "img": "suitcase",
  "form": [
   "Noun / dictionary form + やら + … + やら = this and that (busy, mixed)",
   "Noun / plain form + にしろ／にせよ = even if, whether",
   "Noun + も + ば-form + noun + も = both … and"
  ],
  "ex": [
   [
    "引っ越しの準備やら手続きやらで、毎日バタバタだよ。",
    "ひっこしのじゅんびやらてつづきやらで、まいにちバタバタだよ。",
    "What with packing and paperwork for the move, I'm run off my feet every day."
   ],
   [
    "行くにしろ行かないにしろ、早めに連絡してね。",
    "いくにしろいかないにしろ、はやめにれんらくしてね。",
    "Whether you're coming or not, let me know soon."
   ],
   [
    "この町は海もあれば山もある。",
    "このまちはうみもあればやまもある。",
    "This town has both the sea and the mountains."
   ]
  ],
  "mist": [
   "やら〜やら often shows that things are busy or messy. For a calm list, use や or とか."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "どんな理由がある___、うそはよくない。",
    "a": "にしろ",
    "o": [
     "にしろ",
     "やら",
     "につけ",
     "ものか"
    ],
    "en": "Whatever the reason, lying is wrong."
   },
   {
    "t": "choose",
    "en": "This shop has both cheap things and pricey things.",
    "a": "この店は安い物もあれば高い物もある。",
    "o": [
     "この店は安い物もあれば高い物もある。",
     "この店は安い物やら高い物にしろある。",
     "この店は安い物もあれば高い物にもある。",
     "この店は安い物もあり高い物もあれば。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "うれしいやら",
     "恥ずかしいやら",
     "複雑な気持ちだ"
    ],
    "en": "I'm happy and embarrassed at once; it's complicated."
   }
  ]
 },
 {
  "id": "g-n2-45",
  "lv": "n2",
  "unit": "Conditions",
  "pat": "〜恐れがある・〜ものがある",
  "mean": "There is a risk of; there is something",
  "img": "rain",
  "form": [
   "Dictionary form / noun の + 恐れがある = there's a risk (formal, news)",
   "Plain form + ものがある = has something (moving, impressive)",
   "Plain form + というものでもない = it's not as if"
  ],
  "ex": [
   [
    "明日は大雨の恐れがありますので、十分ご注意ください。",
    "あしたはおおあめのおそれがありますので、じゅうぶんごちゅういください。",
    "There's a risk of heavy rain tomorrow, so please take care."
   ],
   [
    "彼女の歌には、人の心を動かす何かがあるよね。",
    "かのじょのうたには、ひとのこころをうごかすなにかがあるよね。",
    "There's something about her singing that really moves people."
   ],
   [
    "お金をかければいいってものでもないよ。",
    "おかねをかければいいってものでもないよ。",
    "It's not just about throwing money at it."
   ]
  ],
  "mist": [
   "恐れがある is formal and used for bad possibilities, often in news and warnings."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この地域は台風で川があふれる___。",
    "a": "恐れがある",
    "o": [
     "恐れがある",
     "ものがある",
     "ことがある",
     "わけがある"
    ],
    "en": "In this area, the river risks overflowing in a typhoon."
   },
   {
    "t": "choose",
    "en": "His speech had something powerful about it.",
    "a": "彼のスピーチには力強いものがあった。",
    "o": [
     "彼のスピーチには力強いものがあった。",
     "彼のスピーチには力強い恐れがあった。",
     "彼のスピーチには力強いというものでもない。",
     "彼のスピーチには力強いものかあった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "何か",
     "いい方法は",
     "ないものか"
    ],
    "en": "Isn't there some good way?"
   }
  ]
 },
 {
  "id": "g-n2-12",
  "lv": "n2",
  "unit": "Doing and finishing",
  "pat": "〜かける・〜切る・〜抜く",
  "mean": "Half-done; do completely; see it through",
  "img": "kitchen",
  "form": [
   "Verb stem + かける (started, not finished); かけの + noun",
   "Verb stem + 切る (finish completely; 使い切る)",
   "Verb stem + 抜く (do to the very end, despite difficulty)"
  ],
  "ex": [
   [
    "机の上に、読みかけの本が置いてあるよ。",
    "つくえのうえに、よみかけのほんがおいてあるよ。",
    "There's a half-read book on the desk."
   ],
   [
    "冷蔵庫の野菜、使い切ってから買い物に行こう。",
    "れいぞうこのやさい、つかいきってからかいものにいこう。",
    "Let's use up the veggies in the fridge before we go shopping."
   ],
   [
    "足が痛かったけど、最後まで走り抜いた！",
    "あしがいたかったけど、さいごまではしりぬいた！",
    "My legs hurt, but I ran all the way to the end!"
   ]
  ],
  "mist": [
   "かける shows something stopped partway. 食べかけ is food someone started eating."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "このペンはインクがなくなり___いる。",
    "a": "かけて",
    "o": [
     "かけて",
     "切って",
     "抜いて",
     "得て"
    ],
    "en": "This pen is starting to run out of ink."
   },
   {
    "t": "choose",
    "en": "She read the thick book in one day.",
    "a": "彼女は厚い本を一日で読み切った。",
    "o": [
     "彼女は厚い本を一日で読み切った。",
     "彼女は厚い本を一日で読みかけた。",
     "彼女は厚い本を一日で読み得た。",
     "彼女は厚い本を一日で読み切れた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "この計画は",
     "あり得ない",
     "話ではない"
    ],
    "en": "This plan is not impossible."
   }
  ]
 },
 {
  "id": "g-n2-11",
  "lv": "n2",
  "unit": "Doing and finishing",
  "pat": "〜かいがある・〜てまで",
  "mean": "Worth the effort; go as far as",
  "img": "mountain",
  "form": [
   "Verb た-form / noun の + かいがある (かいもなく = in vain)",
   "Verb stem + がい (生きがい, やりがい)",
   "て-form + まで = go so far as (to do something extreme)"
  ],
  "ex": [
   [
    "山頂からの景色、最高だったね。登ったかいがあった！",
    "さんちょうからのけしき、さいこうだったね。のぼったかいがあった！",
    "The view from the top was amazing. The climb was worth it!"
   ],
   [
    "看護師はやりがいのある仕事だと思う。",
    "かんごしはやりがいのあるしごとだとおもう。",
    "I think nursing is a rewarding job."
   ],
   [
    "借金してまで、新しい車を買いたくはないなあ。",
    "しゃっきんしてまで、あたらしいくるまをかいたくはないなあ。",
    "I don't want a new car so badly that I'd borrow money for it."
   ]
  ],
  "mist": [
   "かいがある needs a real effort before it. Use the た-form or a noun of effort like 努力."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "毎日練習した___があって、試合に勝てた。",
    "a": "かい",
    "o": [
     "かい",
     "がい",
     "まで",
     "もの"
    ],
    "en": "All that daily practice paid off and we won the match."
   },
   {
    "t": "choose",
    "en": "He went as far as lying to protect his friend.",
    "a": "彼は友達を守るために、うそをついてまでかばった。",
    "o": [
     "彼は友達を守るために、うそをついてまでかばった。",
     "彼は友達を守るために、うそをつくまでかばった。",
     "彼は友達を守るために、うそをついたかいでかばった。",
     "彼は友達を守るために、うそがいでかばった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "徹夜で準備した",
     "かいもなく",
     "失敗した"
    ],
    "en": "Despite preparing all night, it failed."
   }
  ]
 },
 {
  "id": "g-n2-17",
  "lv": "n2",
  "unit": "Doing and finishing",
  "pat": "〜とおり・〜あまり",
  "mean": "Just as; so much that",
  "img": "weather",
  "form": [
   "Verb / noun の + とおり; noun + どおり = exactly as",
   "Verb / noun の + あまり = so much that (an extreme result)",
   "Plain form + ことに = what's (surprising) is…"
  ],
  "ex": [
   [
    "天気予報どおり、午後から雨が降り出したね。",
    "てんきよほうどおり、ごごからあめがふりだしたね。",
    "It started raining in the afternoon, just like the forecast said."
   ],
   [
    "緊張のあまり、言いたいことを全部忘れちゃった。",
    "きんちょうのあまり、いいたいことをぜんぶわすれちゃった。",
    "I was so nervous I forgot everything I wanted to say."
   ],
   [
    "驚いたことに、彼女はもう結婚してたんだって。",
    "おどろいたことに、かのじょはもうけっこんしてたんだって。",
    "To my surprise, apparently she was already married."
   ]
  ],
  "mist": [
   "あまり shows a result that is too much, often a bad one. Don't use it for a calm, planned result."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "説明書に書いてある___に組み立ててください。",
    "a": "とおり",
    "o": [
     "とおり",
     "あまり",
     "ことに",
     "まま"
    ],
    "en": "Please put it together just as the manual says."
   },
   {
    "t": "choose",
    "en": "He was so happy that he jumped up.",
    "a": "彼はうれしさのあまり、飛び上がった。",
    "o": [
     "彼はうれしさのあまり、飛び上がった。",
     "彼はうれしさのとおり、飛び上がった。",
     "彼はうれしいあまりに飛び上がるつもりだ。",
     "彼はうれしさどおり、飛び上がった。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "残念な",
     "ことに",
     "旅行は中止になった"
    ],
    "en": "Unfortunately, the trip was cancelled."
   }
  ]
 },
 {
  "id": "g-n2-21",
  "lv": "n2",
  "unit": "Doing and finishing",
  "pat": "〜だらけ・〜っぱなし",
  "mean": "Covered in; left (as it is)",
  "img": "kitchen",
  "form": [
   "Noun + だらけ = full of, covered with (unwanted things)",
   "Verb stem + っぱなし = left in that state; keeps on",
   "Verb た-form + きり = since then (nothing more)"
  ],
  "ex": [
   [
    "子どもたち、泥だらけで帰ってきたよ。",
    "こどもたち、どろだらけでかえってきたよ。",
    "The kids came home covered in mud."
   ],
   [
    "しまった、窓開けっぱなしで出てきちゃった。",
    "しまった、まどあけっぱなしででてきちゃった。",
    "Oh no, I left the window open when I went out."
   ],
   [
    "彼とは三年前に会ったきり、連絡していない。",
    "かれとはさんねんまえにあったきり、れんらくしていない。",
    "I haven't contacted him since we met three years ago."
   ]
  ],
  "mist": [
   "だらけ is for unpleasant things. For something good, use いっぱい."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この作文はまちがい___だ。",
    "a": "だらけ",
    "o": [
     "だらけ",
     "っぱなし",
     "きり",
     "ずくめ"
    ],
    "en": "This essay is full of mistakes."
   },
   {
    "t": "choose",
    "en": "I left the TV on all night.",
    "a": "テレビを一晩中つけっぱなしにした。",
    "o": [
     "テレビを一晩中つけっぱなしにした。",
     "テレビを一晩中つけだらけにした。",
     "テレビを一晩中つけたきりにした。",
     "テレビを一晩中つけるっぱなしにした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "祖母は",
     "寝たきりの",
     "生活をしている"
    ],
    "en": "My grandmother is bedridden."
   }
  ]
 },
 {
  "id": "g-n2-43",
  "lv": "n2",
  "unit": "Doing and finishing",
  "pat": "〜ものだ・〜ものか",
  "mean": "Naturally; used to; no way",
  "img": "teacher",
  "form": [
   "Dictionary form + ものだ = it's natural to, people should",
   "た-form + ものだ = used to (looking back)",
   "Plain form + ものか／もんか = no way will I (strong refusal)",
   "Noun + というものだ = that's what … is"
  ],
  "ex": [
   [
    "若いころは、よく夜遅くまで友達としゃべったものだ。",
    "わかいころは、よくよるおそくまでともだちとしゃべったものだ。",
    "When I was young, I used to talk with my friends until late at night."
   ],
   [
    "人の話は最後まで聞くものだよ。",
    "ひとのはなしはさいごまできくものだよ。",
    "You should hear people out until they've finished."
   ],
   [
    "あんなまずい店、二度と行くもんか！",
    "あんなまずいみせ、にどといくもんか！",
    "As if I'd ever go back to that awful place!"
   ]
  ],
  "mist": [
   "ものか is a strong spoken refusal. It isn't a real question."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "子どものころは、この川でよく泳いだ___。",
    "a": "ものだ",
    "o": [
     "ものだ",
     "ものか",
     "ものではない",
     "ものがある"
    ],
    "en": "As a kid, I used to swim in this river a lot."
   },
   {
    "t": "choose",
    "en": "You shouldn't talk about people behind their backs.",
    "a": "人の悪口を言うものではない。",
    "o": [
     "人の悪口を言うものではない。",
     "人の悪口を言うものか。",
     "人の悪口を言ったものだ。",
     "人の悪口を言うものがある。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "それが",
     "人生という",
     "ものだ"
    ],
    "en": "That's what life is."
   }
  ]
 },
 {
  "id": "g-n2-25",
  "lv": "n2",
  "unit": "Formal links",
  "pat": "〜にこたえて・〜により",
  "mean": "In response to; by, due to",
  "img": "hotel",
  "form": [
   "Noun + にこたえて／にこたえ = in response to (wishes, requests)",
   "Noun + により／によって = by means of; because of; depending on",
   "Noun + にかかわる = related to, affecting (serious matters)"
  ],
  "ex": [
   [
    "お客様の声にこたえて、営業時間を延長しました！",
    "おきゃくさまのこえにこたえて、えいぎょうじかんをえんちょうしました！",
    "In response to customer feedback, we've extended our opening hours!"
   ],
   [
    "大雪により、電車が運休しています。",
    "おおゆきにより、でんしゃがうんきゅうしています。",
    "Trains are not running because of heavy snow."
   ],
   [
    "これは命にかかわる問題だ。",
    "これはいのちにかかわるもんだいだ。",
    "This is a matter of life and death."
   ]
  ],
  "mist": [
   "にこたえて goes with words like 期待, 要望 and 声. It doesn't take a question."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "ファンの期待___、彼は見事なゴールを決めた。",
    "a": "にこたえて",
    "o": [
     "にこたえて",
     "に対して",
     "によって",
     "にかかわって"
    ],
    "en": "Living up to his fans' hopes, he scored a superb goal."
   },
   {
    "t": "choose",
    "en": "Prices differ depending on the season.",
    "a": "料金は季節によって違います。",
    "o": [
     "料金は季節によって違います。",
     "料金は季節にこたえて違います。",
     "料金は季節にかかわって違います。",
     "料金は季節にとって違います。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "台風に",
     "より",
     "試合は中止になった"
    ],
    "en": "The match was cancelled because of the typhoon."
   }
  ]
 },
 {
  "id": "g-n2-34",
  "lv": "n2",
  "unit": "Formal links",
  "pat": "〜に基づいて・〜に応じて",
  "mean": "Based on; according to",
  "img": "classroom",
  "form": [
   "Noun + に基づいて／に基づく = based on (facts, data, rules)",
   "Noun + に応じて = in line with, matching (changes with it)",
   "Noun + に際して = on the occasion of; の下で = under"
  ],
  "ex": [
   [
    "この映画は実際の事件に基づいて作られた。",
    "このえいがはじっさいのじけんにもとづいてつくられた。",
    "This film was made based on a real incident."
   ],
   [
    "年齢に応じて、運動の量を変えるといいですよ。",
    "ねんれいにおうじて、うんどうのりょうをかえるといいですよ。",
    "It's a good idea to adjust how much you exercise to your age."
   ],
   [
    "先生の指導の下で、研究を進めています。",
    "せんせいのしどうのもとで、けんきゅうをすすめています。",
    "I'm carrying out my research under my teacher's guidance."
   ]
  ],
  "mist": [
   "に応じて means it changes to match. に基づいて means it's built on something fixed."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "アンケートの結果___、新しい商品を考えた。",
    "a": "に基づいて",
    "o": [
     "に基づいて",
     "に応じて",
     "に際して",
     "の下で"
    ],
    "en": "We came up with a new product based on the survey results."
   },
   {
    "t": "choose",
    "en": "Pay changes depending on experience.",
    "a": "経験に応じて給料が変わります。",
    "o": [
     "経験に応じて給料が変わります。",
     "経験に基づいて給料が変わります。",
     "経験に際して給料が変わります。",
     "経験を応じて給料が変わります。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "ご利用に",
     "際して",
     "注意事項をお読みください"
    ],
    "en": "Before use, please read the precautions."
   }
  ]
 },
 {
  "id": "g-n2-40",
  "lv": "n2",
  "unit": "Formal links",
  "pat": "〜をめぐって・〜において",
  "mean": "Over (a dispute); in, at",
  "img": "tv",
  "form": [
   "Noun + をめぐって = surrounding, over (debate or conflict)",
   "Noun + において = in, at (formal で)",
   "Noun + をはじめ = starting with, including",
   "Noun + にて = at, by (formal notices)"
  ],
  "ex": [
   [
    "新しい空港の建設をめぐって、住民の意見が分かれている。",
    "あたらしいくうこうのけんせつをめぐって、じゅうみんのいけんがわかれている。",
    "Residents are divided over the building of the new airport."
   ],
   [
    "この分野において、彼女は第一人者だ。",
    "このぶんやにおいて、かのじょはだいいちにんしゃだ。",
    "She is the leading figure in this field."
   ],
   [
    "京都をはじめ、日本には古い町がたくさんある。",
    "きょうとをはじめ、にほんにはふるいまちがたくさんある。",
    "Japan has many old towns, starting with Kyoto."
   ]
  ],
  "mist": [
   "をめぐって goes with arguing, discussing or competing, not with simple facts."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "遺産___、兄弟がけんかをしている。",
    "a": "をめぐって",
    "o": [
     "をめぐって",
     "において",
     "をはじめ",
     "にて"
    ],
    "en": "The brothers are fighting over the inheritance."
   },
   {
    "t": "choose",
    "en": "The ceremony will be held in the main hall.",
    "a": "式は大ホールにおいて行われます。",
    "o": [
     "式は大ホールにおいて行われます。",
     "式は大ホールをめぐって行われます。",
     "式は大ホールをはじめ行われます。",
     "式は大ホールにおけて行われます。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "結果は",
     "メールにて",
     "お知らせします"
    ],
    "en": "We will let you know the results by email."
   }
  ]
 },
 {
  "id": "g-n2-44",
  "lv": "n2",
  "unit": "Formal links",
  "pat": "〜を中心に・〜を通じて",
  "mean": "Centred on; through",
  "img": "map",
  "form": [
   "Noun + を中心に = centred on, mainly",
   "Noun + を通じて／を通して = through (a medium); throughout (a period)",
   "Noun + をこめて = with (feeling); を頼りに = relying on"
  ],
  "ex": [
   [
    "この祭りは若者を中心に人気がある。",
    "このまつりはわかものをちゅうしんににんきがある。",
    "This festival is popular, mainly with young people."
   ],
   [
    "友達を通じて、今の仕事を紹介してもらったんだ。",
    "ともだちをつうじて、いまのしごとをしょうかいしてもらったんだ。",
    "I got my current job through a friend."
   ],
   [
    "感謝の気持ちをこめて、手紙を書いた。",
    "かんしゃのきもちをこめて、てがみをかいた。",
    "I wrote a letter with heartfelt thanks."
   ]
  ],
  "mist": [
   "を通じて can mean through a person or medium, or throughout a period like 一年を通じて."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この地域は一年___暖かい。",
    "a": "を通じて",
    "o": [
     "を通じて",
     "を中心に",
     "をこめて",
     "を頼りに"
    ],
    "en": "This region is warm all year round."
   },
   {
    "t": "choose",
    "en": "I walked relying on the map on my phone.",
    "a": "スマホの地図を頼りに歩いた。",
    "o": [
     "スマホの地図を頼りに歩いた。",
     "スマホの地図をこめて歩いた。",
     "スマホの地図を中心に歩いた。",
     "スマホの地図に頼りを歩いた。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "駅を",
     "中心に",
     "町が広がっている"
    ],
    "en": "The town spreads out around the station."
   }
  ]
 },
 {
  "id": "g-n2-46",
  "lv": "n2",
  "unit": "Formal links",
  "pat": "〜をもとに・〜をきっかけに",
  "mean": "Based on; triggered by",
  "img": "student",
  "form": [
   "Noun + をもとに(して) = using as a base or source",
   "Noun + をきっかけに = starting from (an event)",
   "Noun + につき = per; because of (notices)"
  ],
  "ex": [
   [
    "祖母から聞いた話をもとに、小説を書いてみた。",
    "そぼからきいたはなしをもとに、しょうせつをかいてみた。",
    "I tried writing a novel based on stories my grandmother told me."
   ],
   [
    "留学をきっかけに、料理にハマったんだ。",
    "りゅうがくをきっかけに、りょうりにハマったんだ。",
    "Studying abroad got me hooked on cooking."
   ],
   [
    "本日は定休日につき、お休みです。",
    "ほんじつはていきゅうびにつき、おやすみです。",
    "We are closed today as it is our regular day off."
   ]
  ],
  "mist": [
   "をきっかけに marks the moment something started, not the reason it continues."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "アニメ___、日本語を勉強し始めた。",
    "a": "をきっかけに",
    "o": [
     "をきっかけに",
     "をもとに",
     "につき",
     "に際して"
    ],
    "en": "Anime got me started studying Japanese."
   },
   {
    "t": "choose",
    "en": "The fee is 500 yen per person.",
    "a": "料金はお一人様につき五百円です。",
    "o": [
     "料金はお一人様につき五百円です。",
     "料金はお一人様をもとに五百円です。",
     "料金はお一人様をきっかけに五百円です。",
     "料金はお一人様につけ五百円です。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "実際の調査を",
     "もとに",
     "報告書を作った"
    ],
    "en": "I wrote the report based on real research."
   }
  ]
 },
 {
  "id": "g-n2-47",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "それなのに・それなら",
  "mean": "Even so; in that case",
  "img": "calendar",
  "form": [
   "それなのに = and yet (surprise or complaint)",
   "それでも = even so (still)",
   "それなら = in that case (a reply to what you heard)",
   "それで = and so; and then"
  ],
  "ex": [
   [
    "一生懸命準備した。それなのに、発表は大失敗だった。",
    "いっしょうけんめいじゅんびした。それなのに、はっぴょうはだいしっぱいだった。",
    "I prepared so hard. And yet the presentation was a total flop."
   ],
   [
    "「明日は雨らしいよ。」「それなら、映画にしよう。」",
    "「あしたはあめらしいよ。」「それなら、えいがにしよう。」",
    "\"I hear it's going to rain tomorrow.\" \"In that case, let's see a film.\""
   ],
   [
    "熱があった。それでも、彼は会社に行った。",
    "ねつがあった。それでも、かれはかいしゃにいった。",
    "He had a fever. Even so, he went to work."
   ]
  ],
  "mist": [
   "それなら answers what someone else just said. Don't use it to link your own two facts."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "「この店、今日は休みだって。」「___、隣の店に入ろう。」",
    "a": "それなら",
    "o": [
     "それなら",
     "それなのに",
     "それでも",
     "それで"
    ],
    "en": "\"Apparently this place is closed today.\" \"In that case, let's try next door.\""
   },
   {
    "t": "choose",
    "en": "I set an alarm. Even so, I overslept.",
    "a": "目覚ましをかけた。それでも、寝坊した。",
    "o": [
     "目覚ましをかけた。それでも、寝坊した。",
     "目覚ましをかけた。それなら、寝坊した。",
     "目覚ましをかけた。それで、寝坊しなかった。",
     "目覚ましをかけた。それなら、寝坊しよう。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "電車が遅れた。",
     "それで",
     "遅刻した"
    ],
    "en": "The train was late, and so I was late."
   }
  ]
 },
 {
  "id": "g-n2-48",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "そこで・それはそうと",
  "mean": "So (then); by the way",
  "img": "office",
  "form": [
   "そこで = so, therefore (an action to solve a problem)",
   "そういえば = that reminds me",
   "それはそうと = anyway, changing the subject",
   "それが = well, actually (unexpected answer)"
  ],
  "ex": [
   [
    "会議室が足りない。そこで、オンライン会議を増やすことにした。",
    "かいぎしつがたりない。そこで、オンラインかいぎをふやすことにした。",
    "We're short of meeting rooms. So we decided to hold more online meetings."
   ],
   [
    "そういえば、田中さんってもう帰国したのかな。",
    "そういえば、たなかさんってもうきこくしたのかな。",
    "Come to think of it, I wonder if Tanaka-san's gone home already."
   ],
   [
    "「試験、どうだった？」「それが、寝坊して受けられなかったんだ。」",
    "「しけん、どうだった？」「それが、ねぼうしてうけられなかったんだ。」",
    "\"How was the exam?\" \"Well, actually, I overslept and missed it.\""
   ]
  ],
  "mist": [
   "そこで is followed by an action someone took. For a natural result, use それで or だから."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "道が分からなくなった。___、近くの人に聞いてみた。",
    "a": "そこで",
    "o": [
     "そこで",
     "それが",
     "そういえば",
     "それはそうと"
    ],
    "en": "I got lost. So I asked someone nearby."
   },
   {
    "t": "choose",
    "en": "Anyway, have you eaten lunch yet?",
    "a": "それはそうと、もう昼ご飯食べた？",
    "o": [
     "それはそうと、もう昼ご飯食べた？",
     "そこで、もう昼ご飯食べた？",
     "それが、もう昼ご飯食べた？",
     "それなのに、もう昼ご飯食べた？"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "そういえば",
     "来週は",
     "祝日だね"
    ],
    "en": "That reminds me, next week has a holiday."
   }
  ]
 },
 {
  "id": "g-n2-49",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "すなわち・だって",
  "mean": "In other words; but (because)",
  "img": "classroom",
  "form": [
   "すなわち = that is to say (formal)",
   "あるいは = or (formal)",
   "だが = but (written)",
   "だって = because, but (casual, giving your reason)"
  ],
  "ex": [
   [
    "日本の首都、すなわち東京には、多くの人が住んでいる。",
    "にほんのしゅと、すなわちとうきょうには、おおくのひとがすんでいる。",
    "Many people live in Japan's capital, that is, Tokyo."
   ],
   [
    "申し込みは電話あるいはメールでお願いします。",
    "もうしこみはでんわあるいはメールでおねがいします。",
    "Please apply by phone or by email."
   ],
   [
    "「どうして食べないの？」「だって、もうおなかがいっぱいなんだもん。」",
    "「どうしてたべないの？」「だって、もうおなかがいっぱいなんだもん。」",
    "\"Why aren't you eating?\" \"Because I'm already full.\""
   ]
  ],
  "mist": [
   "だって is casual and can sound childish. Don't use it at work."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "集合は駅の東口、___中央改札の反対側です。",
    "a": "すなわち",
    "o": [
     "すなわち",
     "だって",
     "あるいは",
     "だが"
    ],
    "en": "We'll meet at the east exit of the station, that is, opposite the central gates."
   },
   {
    "t": "choose",
    "en": "You can pay in cash or by card.",
    "a": "お支払いは現金あるいはカードでどうぞ。",
    "o": [
     "お支払いは現金あるいはカードでどうぞ。",
     "お支払いは現金だってカードでどうぞ。",
     "お支払いは現金すなわちカードでどうぞ。",
     "お支払いは現金だがカードでどうぞ。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "計画は良かった。",
     "だが",
     "結果は悪かった"
    ],
    "en": "The plan was good. But the result was bad."
   }
  ]
 },
 {
  "id": "g-n2-50",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "ということは・ただし",
  "mean": "Which means; however (condition)",
  "img": "card",
  "form": [
   "ということは = so that means",
   "というのは = the reason is; what that means is",
   "したがって = therefore (formal)",
   "ただし = however (an exception or condition)"
  ],
  "ex": [
   [
    "「明日は全員休みです。」「ということは、会議もないんですね？」",
    "「あしたはぜんいんやすみです。」「ということは、かいぎもないんですね？」",
    "\"Everyone's off tomorrow.\" \"So that means there's no meeting either?\""
   ],
   [
    "入場は無料です。ただし、予約が必要です。",
    "にゅうじょうはむりょうです。ただし、よやくがひつようです。",
    "Entry is free. However, you need to book."
   ],
   [
    "雪で道路が閉鎖された。したがって、配達が遅れる見込みだ。",
    "ゆきでどうろがへいさされた。したがって、はいたつがおくれるみこみだ。",
    "The roads were closed by snow. Therefore, deliveries are expected to be late."
   ]
  ],
  "mist": [
   "ただし adds a condition to what you just said. Don't use it as a simple しかし."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "このチケットは何回でも使えます。___、今月末までです。",
    "a": "ただし",
    "o": [
     "ただし",
     "したがって",
     "ということは",
     "というのは"
    ],
    "en": "You can use this ticket any number of times. However, only until the end of the month."
   },
   {
    "t": "choose",
    "en": "\"The shop closes at six.\" \"So that means we have to hurry.\"",
    "a": "「店は六時に閉まるよ。」「ということは、急がないと。」",
    "o": [
     "「店は六時に閉まるよ。」「ということは、急がないと。」",
     "「店は六時に閉まるよ。」「ただし、急がないと。」",
     "「店は六時に閉まるよ。」「したがって、急がないと。」",
     "「店は六時に閉まるよ。」「というのは、急がないと。」"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "彼は来ない。",
     "というのは",
     "熱があるからだ"
    ],
    "en": "He isn't coming. The reason is he has a fever."
   }
  ]
 },
 {
  "id": "g-n2-51",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "もっとも・なお・さて",
  "mean": "Mind you; also; well then",
  "img": "clock",
  "form": [
   "もっとも = mind you, although (adds a limit)",
   "なお = also, in addition (notices)",
   "さて = well then, now (new topic)",
   "すると = and then (what happened next)"
  ],
  "ex": [
   [
    "この店のラーメンは日本一だ。もっとも、私の意見だけどね。",
    "このみせのラーメンはにほんいちだ。もっとも、わたしのいけんだけどね。",
    "This place's ramen is the best in Japan. Mind you, that's just my opinion."
   ],
   [
    "会議は十時からです。なお、資料は各自お持ちください。",
    "かいぎはじゅうじからです。なお、しりょうはかくじおもちください。",
    "The meeting starts at ten. Also, please bring your own copy of the materials."
   ],
   [
    "ボタンを押した。すると、ドアが開いた。",
    "ボタンをおした。すると、ドアがあいた。",
    "I pressed the button. And then the door opened."
   ]
  ],
  "mist": [
   "すると shows what happened right after, often a surprise. It isn't for your own plans."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "___、次の話題に移りましょう。",
    "a": "さて",
    "o": [
     "さて",
     "なお",
     "もっとも",
     "すると"
    ],
    "en": "Well then, let's move on to the next topic."
   },
   {
    "t": "choose",
    "en": "The party is on Saturday. Also, parking is not available.",
    "a": "パーティーは土曜日です。なお、駐車場はありません。",
    "o": [
     "パーティーは土曜日です。なお、駐車場はありません。",
     "パーティーは土曜日です。すると、駐車場はありません。",
     "パーティーは土曜日です。さて、駐車場はありません。",
     "パーティーは土曜日です。もっとも、駐車場がありますか。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "窓を開けた。",
     "すると",
     "鳥が入ってきた"
    ],
    "en": "I opened the window, and then a bird flew in."
   }
  ]
 },
 {
  "id": "g-n2-52",
  "lv": "n2",
  "unit": "Linking words",
  "pat": "しかも・おまけに・要するに",
  "mean": "What's more; on top of that; in short",
  "img": "eat",
  "form": [
   "しかも = and what's more",
   "おまけに = on top of that (casual, often bad things piling up)",
   "要するに = in short, basically",
   "ちなみに = by the way (extra detail)"
  ],
  "ex": [
   [
    "この部屋、広くて、しかも駅から近いんだよ。",
    "このへや、ひろくて、しかもえきからちかいんだよ。",
    "This place is spacious, and on top of that it's close to the station."
   ],
   [
    "道に迷った。おまけに、雨まで降ってきた。",
    "みちにまよった。おまけに、あめまでふってきた。",
    "I got lost. And to top it off, it started raining."
   ],
   [
    "要するに、もっと練習しろってことでしょ？",
    "ようするに、もっとれんしゅうしろってことでしょ？",
    "So basically, you're saying I need to practise more?"
   ]
  ],
  "mist": [
   "要するに sums up what came before. Don't use it to add a new point."
  ],
  "drills": [
   {
    "t": "fill",
    "q": "この店は安くて、___おいしい。",
    "a": "しかも",
    "o": [
     "しかも",
     "要するに",
     "ちなみに",
     "ただし"
    ],
    "en": "This place is cheap, and what's more it's tasty."
   },
   {
    "t": "choose",
    "en": "By the way, this cake is homemade.",
    "a": "ちなみに、このケーキは手作りです。",
    "o": [
     "ちなみに、このケーキは手作りです。",
     "要するに、このケーキは手作りです。",
     "おまけに、このケーキは手作りですか。",
     "しかも、このケーキは手作りでした。"
    ]
   },
   {
    "t": "order",
    "tiles": [
     "寝坊した。",
     "おまけに",
     "財布も忘れた"
    ],
    "en": "I overslept. On top of that, I forgot my wallet."
   }
  ]
 }
];
