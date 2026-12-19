// Turns the content files in this folder into the app's JSON and picture assets.
// Run with Node: node ContentSource/generate.js
const fs=require('fs');
const DATA=new Function(fs.readFileSync(__dirname+'/vocab.js','utf8')+';return DATA')();
const GRAMMAR=new Function(fs.readFileSync(__dirname+'/grammar.js','utf8')+';return GRAMMAR')();
const A=new Function(fs.readFileSync(__dirname+'/art.js','utf8')+';return {ART,VOCAB_ART}')();
const vocab=[];
for(const lv of ['n5','n4','n3','n2'])DATA[lv].items.forEach((it,i)=>{const id=it[8]||lv+'-'+String(i+1).padStart(2,'0');
 const v={id,level:lv,word:it[0],kana:it[1],romaji:it[2],meaning:it[3],example:{jp:it[4],kana:it[5],en:it[6]}};if(it[7])v.unit=it[7];if(A.VOCAB_ART[id])v.image=A.VOCAB_ART[id];vocab.push(v)});
const grammar=GRAMMAR.map(g=>Object.assign({id:g.id,level:g.lv},g.unit?{unit:g.unit}:{},{pattern:g.pat,meaning:g.mean,image:g.img,formation:g.form,
 examples:g.ex.map(e=>{const o={jp:e[0],kana:e[1],en:e[2]};if(e[3])o.image=e[3];return o}),mistakes:g.mist,
 drills:g.drills.map(d=>d.t==='fill'?{type:'fill',prompt:d.q,answer:d.a,options:d.o,english:d.en}:d.t==='choose'?{type:'choose',english:d.en,answer:d.a,options:d.o}:Object.assign({type:'order',tiles:d.tiles,english:d.en},d.alts?{alternatives:d.alts}:{}))}));
const levels=['n5','n4','n3','n2'].map(l=>({id:l,name:DATA[l].name,title:DATA[l].title}));
const R=__dirname+'/../JapaneseApp/Resources/';
fs.writeFileSync(R+'vocab.json',JSON.stringify(vocab,null,1));fs.writeFileSync(R+'grammar.json',JSON.stringify(grammar,null,1));fs.writeFileSync(R+'levels.json',JSON.stringify(levels,null,1));
// assets
const AS=__dirname+'/../JapaneseApp/Assets.xcassets/';
fs.rmSync(AS+'Art',{recursive:true,force:true});fs.mkdirSync(AS+'Art',{recursive:true});
const info={author:'xcode',version:1};
fs.writeFileSync(AS+'Contents.json',JSON.stringify({info},null,2));
fs.writeFileSync(AS+'Art/Contents.json',JSON.stringify({info,properties:{'provides-namespace':false}},null,2));
for(const k of A.ART.keys){const d=AS+'Art/'+k+'.imageset/';fs.mkdirSync(d,{recursive:true});fs.writeFileSync(d+k+'.svg',A.ART.svg(k));
 fs.writeFileSync(d+'Contents.json',JSON.stringify({images:[{filename:k+'.svg',idiom:'universal'}],info,properties:{'preserves-vector-representation':true}},null,2))}
if(!fs.existsSync(AS+'AccentColor.colorset')){fs.mkdirSync(AS+'AccentColor.colorset');fs.writeFileSync(AS+'AccentColor.colorset/Contents.json',JSON.stringify({colors:[{color:{'color-space':'srgb',components:{red:'0.173',green:'0.251',blue:'0.627',alpha:'1.000'}},idiom:'universal'},{appearances:[{appearance:'luminosity',value:'dark'}],color:{'color-space':'srgb',components:{red:'0.498',green:'0.584',blue:'1.000',alpha:'1.000'}},idiom:'universal'}],info},null,2))}
if(!fs.existsSync(AS+'AppIcon.appiconset')){fs.mkdirSync(AS+'AppIcon.appiconset');fs.writeFileSync(AS+'AppIcon.appiconset/Contents.json',JSON.stringify({images:[{filename:'AppIcon.png',idiom:'universal',platform:'ios',size:'1024x1024'}],info},null,2))}
console.log(vocab.length,grammar.length,A.ART.keys.length, new Set(grammar.flatMap(g=>[g.image,...g.examples.map(e=>e.image).filter(Boolean)])).size);

// ---- Kana, reading help, stroke order, backgrounds and celebration art ----
const load=(f,name)=>new Function(fs.readFileSync(__dirname+'/'+f,'utf8')+';return '+name)();
const KANA=load('kana.js','KANA'), RUBY=load('ruby.js','RUBY'), STROKES=load('strokes.js','STROKES');
const BGART=load('backgrounds.js','BG'), CEL=load('celebrate.js','CELEBRATE');
const kana={groups:KANA.groups,items:KANA.items.map(k=>{const o={id:k.id,script:k.script,group:k.group,kana:k.kana,romaji:k.r};
 if(k.ex){o.example=k.ex;o.exampleRomaji=k.exr;o.exampleMeaning=k.exm}if(k.tip)o.tip=k.tip;if(k.img)o.image=k.img;return o})};
fs.writeFileSync(R+'kana.json',JSON.stringify(kana,null,1));
// Reading help: text -> segments. A segment is {plain} (English or punctuation) or {parts:[{text,reading?}], romaji}.
const ruby={};for(const [t,segs] of Object.entries(RUBY))ruby[t]=segs.map(s=>typeof s==='string'?{plain:s}:
 {parts:s.p.map(([text,reading])=>reading?{text,reading}:{text}),romaji:s.r});
fs.writeFileSync(R+'ruby.json',JSON.stringify(ruby));
// Stroke order (KanjiVG, CC BY-SA 3.0): kept as its own resource file so it stays under that licence.
const strokes={};for(const [c,v] of Object.entries(STROKES))strokes[c]={paths:v.p,numbers:v.n};
fs.writeFileSync(R+'strokes.json',JSON.stringify({source:'KanjiVG (https://kanjivg.tagaini.net), copyright Ulrich Apel, CC BY-SA 3.0',characters:strokes}));
function imageset(folder,name,svg){const d=AS+folder+'/'+name+'.imageset/';fs.mkdirSync(d,{recursive:true});fs.writeFileSync(d+name+'.svg',svg);
 fs.writeFileSync(d+'Contents.json',JSON.stringify({images:[{filename:name+'.svg',idiom:'universal'}],info,properties:{'preserves-vector-representation':true}},null,2))}
function folder(name){fs.rmSync(AS+name,{recursive:true,force:true});fs.mkdirSync(AS+name,{recursive:true});
 fs.writeFileSync(AS+name+'/Contents.json',JSON.stringify({info,properties:{'provides-namespace':false}},null,2))}
folder('Backgrounds');for(const k of BGART.keys)imageset('Backgrounds','bg-'+k,BGART.svg(k));
// The celebration mascot is the study deer, kept as PNG poses in Assets.xcassets/Deer.
// Kanji for N5 to N2: units in Senpai's own lesson and day order, each kanji with its on and kun readings (each with an example word where one fits), meaning and two example words.
const KANJI=load('kanji.js','KANJI');
const kanji={units:KANJI.units.map(u=>Object.assign({id:u.id,level:u.lv,week:u.week,day:u.day,name:u.name,weekName:u.weekName},u.lesson?{lesson:u.lesson}:{})),
 items:KANJI.items.map(k=>({id:k.id,kanji:k.k,unit:k.unit,onyomi:k.on,kunyomi:k.kun,meaning:k.m,words:k.w.map(([word,kana,en])=>({word,kana,meaning:en})),
  readings:k.rd.map(r=>Object.assign({type:r.t,reading:r.r},r.ex?{example:{word:r.ex,kana:r.exk,meaning:r.exm}}:{}))}))};
fs.writeFileSync(R+'kanji.json',JSON.stringify(kanji,null,1));
console.log('kanji',kanji.items.length,'units',kanji.units.length);
console.log('kana',kana.items.length,'ruby',Object.keys(ruby).length,'strokes',Object.keys(strokes).length,'backgrounds',BGART.keys.length);
// N3 reading: four parts; each passage is paragraphs of sentences (with checked kana for the reading help) and questions.
const READING=load('reading.js','READING');
const reading={parts:READING.parts.map(p=>({id:p.id,title:p.title,japanese:p.jp,summary:p.en})),
 passages:READING.items.map(i=>Object.assign({id:i.id,part:i.part,kind:i.kind,title:i.title,japanese:i.jp,tip:i.tip,
  paragraphs:i.sentences.map(p=>p.map(([s])=>s)),
  questions:i.qs.map(q=>({prompt:q.q,options:q.o,answer:q.a,explanation:q.why}))},
  i.chart?{chart:{title:i.chart.title,unit:i.chart.unit,rows:i.chart.rows.map(([label,value])=>({label,value}))}}:{}))};
fs.writeFileSync(R+'reading.json',JSON.stringify(reading,null,1));
console.log('reading',reading.passages.length,'questions',reading.passages.reduce((a,p)=>a+p.questions.length,0));
// Mock tests in the JLPT layout (no listening): sections, then parts; each part has optional passages and its questions.
const MOCK=load('mock.js','MOCK');
const mock={tests:MOCK.tests.map(t=>({id:t.id,level:t.level,title:t.title,
 sections:t.sections.map(s=>({id:s.id,title:s.title,japanese:s.jp,minutes:s.minutes})),
 parts:t.parts.map(p=>({id:p.id,section:p.sec,number:p.no,kind:p.kind,instructions:p.jp,english:p.en,
  passages:p.passages.map(x=>({title:x.title,notice:x.notice,paragraphs:x.text})),
  questions:p.qs.map(q=>Object.assign({prompt:q.prompt.map(([text,u])=>({text,underlined:!!u})),options:q.o,answer:q.a,explanation:q.why,
   promptHelp:q.helpUnder,optionHelp:q.helpOpts},q.passage===null?{}:{passage:q.passage}))}))}))};
fs.writeFileSync(R+'mock.json',JSON.stringify(mock,null,1));
console.log('mock tests',mock.tests.length,'questions',mock.tests.reduce((a,t)=>a+t.parts.reduce((b,p)=>b+p.questions.length,0),0));
// Illustrated stories, N5 to N2: each paragraph has its own picture (an Art imageset) and an English version.
const STORIES=load('stories.js','STORIES');
const stories={stories:STORIES.map(s=>({id:s.id,level:s.lv,title:s.title,japanese:s.jp,summary:s.blurb,
 paragraphs:s.paras.map(p=>({art:p.art,sentences:p.sentences.map(([t])=>t),english:p.en})),
 questions:s.qs.map(q=>({prompt:q.q,options:q.o,answer:q.a,explanation:q.why}))}))};
fs.writeFileSync(R+'stories.json',JSON.stringify(stories,null,1));
console.log('stories',stories.stories.length,'questions',stories.stories.reduce((a,s)=>a+s.questions.length,0));
// Guided chats with the study deer: the version every phone gets when on-device AI isn't available.
const CHATS=load('chats.js','CHATS');
const line=x=>({jp:x[0],kana:x[1],en:x[2]});
const chats={chats:CHATS.map(c=>({id:c.id,level:c.lv,title:c.title,japanese:c.jp,summary:c.blurb,
 turns:c.turns.map(t=>({deer:line(t.deer),replies:t.opts.map(o=>({jp:o.t,kana:o.k,en:o.en,score:o.ok,why:o.why}))})),ending:line(c.end)}))};
fs.writeFileSync(R+'chats.json',JSON.stringify(chats,null,1));
console.log('chats',chats.chats.length);
