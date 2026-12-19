// Hiragana and katakana lessons. Each group is one lesson.
// Item: [kana, romaji, example word, example romaji, example meaning, tip]
// An empty example means the sound is rare and has no common everyday word.
const KANA=(()=>{
const groups=[
 {id:'vowels',name:'Vowels',h:[
  ['あ','a','あめ','ame','rain'],['い','i','いぬ','inu','dog'],['う','u','うみ','umi','sea'],['え','e','えき','eki','station'],['お','o','おかし','okashi','sweets','Looks a little like あ, but お has a separate dot at the top right.']],
  k:[
  ['ア','a','アイス','aisu','ice cream','Looks like マ, but ア has a short stroke reaching down on the left.'],['イ','i','イギリス','igirisu','Britain'],['ウ','u','ウール','ūru','wool'],['エ','e','エレベーター','erebētā','lift, elevator'],['オ','o','オレンジ','orenji','orange']]},
 {id:'k',name:'K row',h:[
  ['か','ka','かさ','kasa','umbrella'],['き','ki','きって','kitte','postage stamp'],['く','ku','くつ','kutsu','shoes'],['け','ke','けむり','kemuri','smoke'],['こ','ko','こども','kodomo','child']],
  k:[
  ['カ','ka','カメラ','kamera','camera'],['キ','ki','キロ','kiro','kilo'],['ク','ku','クラス','kurasu','class'],['ケ','ke','ケーキ','kēki','cake'],['コ','ko','コーヒー','kōhī','coffee']]},
 {id:'s',name:'S row',h:[
  ['さ','sa','さかな','sakana','fish','Don\'t mix it up with ち, which faces the other way.'],['し','shi','しお','shio','salt'],['す','su','すし','sushi','sushi'],['せ','se','せかい','sekai','world'],['そ','so','そら','sora','sky']],
  k:[
  ['サ','sa','サラダ','sarada','salad'],['シ','shi','シャツ','shatsu','shirt','シ and ツ look alike: the strokes of シ point up from the left, those of ツ come down from the top.'],['ス','su','スプーン','supūn','spoon'],['セ','se','セーター','sētā','sweater, jumper'],['ソ','so','ソファ','sofa','sofa','ソ and ン look alike: the long stroke of ソ comes down from the top, the one of ン goes up from the bottom.']]},
 {id:'t',name:'T row',h:[
  ['た','ta','たまご','tamago','egg'],['ち','chi','ちず','chizu','map'],['つ','tsu','つき','tsuki','moon'],['て','te','てがみ','tegami','letter'],['と','to','とり','tori','bird']],
  k:[
  ['タ','ta','タクシー','takushī','taxi'],['チ','chi','チーズ','chīzu','cheese'],['ツ','tsu','ツアー','tsuā','tour','Compare with シ: the strokes of ツ come down from the top.'],['テ','te','テレビ','terebi','TV'],['ト','to','トマト','tomato','tomato']]},
 {id:'n',name:'N row',h:[
  ['な','na','なつ','natsu','summer'],['に','ni','にく','niku','meat'],['ぬ','nu','ぬいぐるみ','nuigurumi','soft toy','ぬ has a loop at the end; め does not.'],['ね','ne','ねこ','neko','cat','ね ends in a loop; compare with れ and わ.'],['の','no','のり','nori','seaweed']],
  k:[
  ['ナ','na','ナイフ','naifu','knife'],['ニ','ni','テニス','tenisu','tennis'],['ヌ','nu','カヌー','kanū','canoe','Looks like ス, but ヌ has an extra short stroke.'],['ネ','ne','ネクタイ','nekutai','necktie'],['ノ','no','ノート','nōto','notebook']]},
 {id:'h',name:'H row',h:[
  ['は','ha','はな','hana','flower','As the topic particle, は is read wa.'],['ひ','hi','ひと','hito','person'],['ふ','fu','ふね','fune','boat'],['へ','he','へや','heya','room','As the direction particle, へ is read e.'],['ほ','ho','ほん','hon','book']],
  k:[
  ['ハ','ha','ハンバーガー','hanbāgā','hamburger'],['ヒ','hi','ヒーター','hītā','heater'],['フ','fu','フォーク','fōku','fork'],['ヘ','he','ヘリコプター','herikoputā','helicopter','ヘ looks almost the same in hiragana and katakana.'],['ホ','ho','ホテル','hoteru','hotel']]},
 {id:'m',name:'M row',h:[
  ['ま','ma','まど','mado','window'],['み','mi','みみ','mimi','ear'],['む','mu','むし','mushi','insect'],['め','me','めがね','megane','glasses','め has no loop; ぬ does.'],['も','mo','もも','momo','peach']],
  k:[
  ['マ','ma','マスク','masuku','face mask'],['ミ','mi','ミルク','miruku','milk'],['ム','mu','ゲーム','gēmu','game'],['メ','me','メール','mēru','email'],['モ','mo','メモ','memo','memo, note']]},
 {id:'y',name:'Y row',h:[
  ['や','ya','やま','yama','mountain'],['ゆ','yu','ゆき','yuki','snow'],['よ','yo','よる','yoru','night']],
  k:[
  ['ヤ','ya','タイヤ','taiya','tyre'],['ユ','yu','ユニフォーム','yunifōmu','uniform'],['ヨ','yo','ヨーグルト','yōguruto','yoghurt']]},
 {id:'r',name:'R row',h:[
  ['ら','ra','らいねん','rainen','next year'],['り','ri','りんご','ringo','apple'],['る','ru','るす','rusu','not at home','る ends in a loop; ろ does not.'],['れ','re','れきし','rekishi','history'],['ろ','ro','ろうそく','rōsoku','candle']],
  k:[
  ['ラ','ra','ラジオ','rajio','radio'],['リ','ri','リボン','ribon','ribbon'],['ル','ru','ルール','rūru','rule'],['レ','re','レモン','remon','lemon'],['ロ','ro','ロボット','robotto','robot']]},
 {id:'w',name:'W row and n',h:[
  ['わ','wa','わたし','watashi','I, me','わ ends in a curve; れ ends in a flick and ね in a loop.'],['を','o','ほんをよむ','hon o yomu','read a book','Used only as the object particle. Some people say wo.'],['ん','n','みかん','mikan','mandarin orange','ん never starts a word.']],
  k:[
  ['ワ','wa','ワイン','wain','wine'],['ヲ','o','','','','Almost never used. Words are written with オ instead.'],['ン','n','パン','pan','bread','Compare with ソ: the long stroke of ン goes up from the bottom.']]},
 {id:'g',name:'G row',h:[
  ['が','ga','がっこう','gakkō','school','The two small marks (dakuten) turn k sounds into g sounds.'],['ぎ','gi','ぎんこう','ginkō','bank'],['ぐ','gu','かぐ','kagu','furniture'],['げ','ge','げんき','genki','well, healthy'],['ご','go','ごはん','gohan','rice, a meal']],
  k:[
  ['ガ','ga','ガム','gamu','chewing gum'],['ギ','gi','ギター','gitā','guitar'],['グ','gu','グラス','gurasu','glass'],['ゲ','ge','ゲスト','gesuto','guest'],['ゴ','go','ゴルフ','gorufu','golf']]},
 {id:'z',name:'Z row',h:[
  ['ざ','za','ざっし','zasshi','magazine'],['じ','ji','じかん','jikan','time'],['ず','zu','みず','mizu','water'],['ぜ','ze','かぜ','kaze','wind; a cold'],['ぞ','zo','ぞう','zō','elephant']],
  k:[
  ['ザ','za','ピザ','piza','pizza'],['ジ','ji','ジム','jimu','gym'],['ズ','zu','ズボン','zubon','trousers'],['ゼ','ze','ゼロ','zero','zero'],['ゾ','zo','ゾーン','zōn','zone']]},
 {id:'d',name:'D row',h:[
  ['だ','da','だいがく','daigaku','university'],['ぢ','ji','はなぢ','hanaji','nosebleed','Rare. Sounds the same as じ.'],['づ','zu','つづく','tsuzuku','to continue','Rare. Sounds the same as ず.'],['で','de','でんわ','denwa','telephone'],['ど','do','どこ','doko','where']],
  k:[
  ['ダ','da','ダンス','dansu','dance'],['ヂ','ji','','','','Almost never used in katakana.'],['ヅ','zu','','','','Almost never used in katakana.'],['デ','de','デパート','depāto','department store'],['ド','do','ドア','doa','door']]},
 {id:'b',name:'B row',h:[
  ['ば','ba','ばら','bara','rose'],['び','bi','えび','ebi','prawn'],['ぶ','bu','ぶた','buta','pig'],['べ','be','べんとう','bentō','boxed lunch'],['ぼ','bo','ぼうし','bōshi','hat']],
  k:[
  ['バ','ba','バス','basu','bus'],['ビ','bi','ビル','biru','building'],['ブ','bu','ブラシ','burashi','brush'],['ベ','be','ベッド','beddo','bed'],['ボ','bo','ボール','bōru','ball']]},
 {id:'p',name:'P row',h:[
  ['ぱ','pa','かんぱい','kanpai','cheers','The small circle (handakuten) turns h sounds into p sounds.'],['ぴ','pi','えんぴつ','enpitsu','pencil'],['ぷ','pu','てんぷら','tenpura','tempura'],['ぺ','pe','ぺらぺら','perapera','fluent'],['ぽ','po','さんぽ','sanpo','a walk']],
  k:[
  ['パ','pa','パスポート','pasupōto','passport'],['ピ','pi','ピアノ','piano','piano'],['プ','pu','プール','pūru','swimming pool'],['ペ','pe','ペン','pen','pen'],['ポ','po','ポスト','posuto','postbox']]},
 {id:'y1',name:'Kya and sha',h:[
  ['きゃ','kya','きゃく','kyaku','guest','A small ゃ, ゅ or ょ joins with the kana before it to make one sound.'],['きゅ','kyu','きゅうり','kyūri','cucumber'],['きょ','kyo','きょう','kyō','today'],['しゃ','sha','しゃしん','shashin','photo'],['しゅ','shu','しゅくだい','shukudai','homework'],['しょ','sho','しょくどう','shokudō','cafeteria']],
  k:[
  ['キャ','kya','キャンプ','kyanpu','camping','A small ャ, ュ or ョ joins with the kana before it to make one sound.'],['キュ','kyu','キューブ','kyūbu','cube'],['キョ','kyo','キョロキョロ','kyorokyoro','looking around'],['シャ','sha','シャツ','shatsu','shirt'],['シュ','shu','シューズ','shūzu','shoes'],['ショ','sho','ショッピング','shoppingu','shopping']]},
 {id:'y2',name:'Cha, nya and hya',h:[
  ['ちゃ','cha','おちゃ','ocha','tea'],['ちゅ','chu','ちゅうい','chūi','caution'],['ちょ','cho','ちょっと','chotto','a little'],['にゃ','nya','こんにゃく','konnyaku','konjac'],['にゅ','nyu','ぎゅうにゅう','gyūnyū','milk'],['にょ','nyo','にょろにょろ','nyoronyoro','wriggling'],['ひゃ','hya','ひゃく','hyaku','hundred'],['ひゅ','hyu','ひゅうひゅう','hyūhyū','whistling (of wind)'],['ひょ','hyo','ひょうし','hyōshi','cover of a book']],
  k:[
  ['チャ','cha','チャンス','chansu','chance'],['チュ','chu','チューリップ','chūrippu','tulip'],['チョ','cho','チョコレート','chokorēto','chocolate'],['ニャ','nya','ニャー','nyā','meow'],['ニュ','nyu','ニュース','nyūsu','news'],['ニョ','nyo','','',''],['ヒャ','hya','','',''],['ヒュ','hyu','ヒューズ','hyūzu','fuse'],['ヒョ','hyo','','','']]},
 {id:'y3',name:'Mya and rya',h:[
  ['みゃ','mya','みゃく','myaku','pulse'],['みゅ','myu','','',''],['みょ','myo','みょうじ','myōji','family name'],['りゃ','rya','りゃくご','ryakugo','abbreviation'],['りゅ','ryu','りゅう','ryū','dragon'],['りょ','ryo','りょこう','ryokō','travel']],
  k:[
  ['ミャ','mya','ミャンマー','myanmā','Myanmar'],['ミュ','myu','ミュージック','myūjikku','music'],['ミョ','myo','','',''],['リャ','rya','','',''],['リュ','ryu','リュック','ryukku','backpack'],['リョ','ryo','','','']]},
 {id:'y4',name:'Gya and ja',h:[
  ['ぎゃ','gya','ぎゃく','gyaku','opposite'],['ぎゅ','gyu','ぎゅうにく','gyūniku','beef'],['ぎょ','gyo','きんぎょ','kingyo','goldfish'],['じゃ','ja','じゃま','jama','in the way'],['じゅ','ju','じゅぎょう','jugyō','class, lesson'],['じょ','jo','じょうず','jōzu','skilful']],
  k:[
  ['ギャ','gya','ギャラリー','gyararī','gallery'],['ギュ','gyu','','',''],['ギョ','gyo','','',''],['ジャ','ja','ジャム','jamu','jam'],['ジュ','ju','ジュース','jūsu','juice'],['ジョ','jo','ジョギング','jogingu','jogging']]},
 {id:'y5',name:'Bya and pya',h:[
  ['びゃ','bya','さんびゃく','sanbyaku','three hundred'],['びゅ','byu','','',''],['びょ','byo','びょういん','byōin','hospital'],['ぴゃ','pya','はっぴゃく','happyaku','eight hundred'],['ぴゅ','pyu','','',''],['ぴょ','pyo','ぴょんぴょん','pyonpyon','hopping']],
  k:[
  ['ビャ','bya','','',''],['ビュ','byu','ビュッフェ','byuffe','buffet'],['ビョ','byo','','',''],['ピャ','pya','','',''],['ピュ','pyu','ピューレ','pyūre','purée'],['ピョ','pyo','','','']]}
];
const romajiOf={};
const pics={'あめ':'rain','えき':'station','ちず':'map','やま':'mountain','みず':'water','がっこう':'school','ホテル':'hotel','テレビ':'tv','りょこう':'suitcase','じかん':'clock','おちゃ':'drink','ごはん':'eat','コーヒー':'cafe','きょう':'calendar','タクシー':'car','くつ':'','ともだち':'friends'};
const items=[];
for(const g of groups)for(const s of ['h','k'])g[s].forEach((it,i)=>{
  const id=(s==='h'?'h-':'k-')+g.id+'-'+(i+1);
  items.push({id,script:s==='h'?'hiragana':'katakana',group:g.id,kana:it[0],r:it[1],ex:it[2]||'',exr:it[3]||'',exm:it[4]||'',tip:it[5]||'',img:pics[it[2]]||''});
});
return {groups:groups.map(g=>({id:g.id,name:g.name})),items};
})();
