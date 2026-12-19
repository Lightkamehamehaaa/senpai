// Writes the lesson text as one JSON file for ruby.py to read. Run: node ContentSource/dump.js
const fs=require('fs');const R=f=>fs.readFileSync(__dirname+'/'+f,'utf8');
const D=new Function(R('vocab.js')+';return DATA')();
const G=new Function(R('grammar.js')+';return GRAMMAR')();
const K=new Function(R('kana.js')+';return KANA')();
const RD=new Function(R('reading.js')+';return READING')();
const MK=new Function(R('mock.js')+';return MOCK')();
const ST=new Function(R('stories.js')+';return STORIES')();
const CH=new Function(R('chats.js')+';return CHATS')();
fs.writeFileSync(__dirname+'/.content.json',JSON.stringify({D,G,K,RD,MK,ST,CH}));
