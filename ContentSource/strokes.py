"""Builds strokes.js from KanjiVG SVG files.
Usage: python3 -I ContentSource/strokes.py <folder of KanjiVG kanji SVGs> ContentSource/strokes.js
Get the files from https://github.com/KanjiVG/kanjivg (kanji/<5-digit hex code>.svg) for each character the lessons use."""
import re,json,os,sys
src=sys.argv[1];out={}
D=re.compile(r'^[MmCcSsLlHhVvZzQqTtAa0-9.,\- ]+$')
for f in sorted(os.listdir(src)):
  s=open(os.path.join(src,f),encoding='utf-8').read()
  ch=chr(int(f[:5],16))
  paths=re.findall(r'<path id="kvg:%s-s(\d+)"[^>]*?\sd="([^"]+)"'%f[:5],s)
  paths=sorted(paths,key=lambda x:int(x[0]))
  assert [int(a) for a,_ in paths]==list(range(1,len(paths)+1)),f
  for _,d in paths: assert D.match(d),(f,d)
  nums=re.findall(r'<text transform="matrix\(1 0 0 1 ([\d.]+) ([\d.]+)\)">(\d+)</text>',s)
  nums=sorted(nums,key=lambda x:int(x[2]))
  assert len(nums)==len(paths),f
  out[ch]={'p':[d for _,d in paths],'n':[[float(x),float(y)] for x,y,_ in nums]}
print(len(out),'kanji',sum(len(v['p']) for v in out.values()),'strokes',file=sys.stderr)
hdr=('// Kanji stroke order data from KanjiVG (https://kanjivg.tagaini.net), copyright Ulrich Apel,\n'
 '// used under the Creative Commons Attribution-Share Alike 3.0 licence (https://creativecommons.org/licenses/by-sa/3.0/).\n'
 '// Only the stroke paths and stroke-number positions were kept, in stroke order. For kanji whose source file had no stroke numbers, each number was placed next to the start of its stroke. This file stays under CC BY-SA 3.0.\n'
 '// Entry: kanji -> {p: SVG path per stroke in a 109 x 109 box, n: [x, y] of each stroke number}.\n')
open(sys.argv[2],'w',encoding='utf-8').write(hdr+'const STROKES='+json.dumps(out,ensure_ascii=False,separators=(',',':'))+';\n')
