import json,re,sys
from fugashi import Tagger
T=Tagger()
import os,subprocess
HERE=os.path.dirname(os.path.abspath(__file__))
subprocess.run(['node',os.path.join(HERE,'dump.js')],check=True)
C=json.load(open(os.path.join(HERE,'.content.json')))
def k2h(s): return ''.join(chr(ord(c)-0x60) if 'ァ'<=c<='ヶ' else c for c in s)
KAN=re.compile(r'[\u4e00-\u9fff々ヶ]')
JP=re.compile(r'[\u3040-\u30ff\u4e00-\u9fff々ヶ〜～。、？！「」『』・／（）_ー]')
M={'あ':'a','い':'i','う':'u','え':'e','お':'o','か':'ka','き':'ki','く':'ku','け':'ke','こ':'ko','が':'ga','ぎ':'gi','ぐ':'gu','げ':'ge','ご':'go','さ':'sa','し':'shi','す':'su','せ':'se','そ':'so','ざ':'za','じ':'ji','ず':'zu','ぜ':'ze','ぞ':'zo','た':'ta','ち':'chi','つ':'tsu','て':'te','と':'to','だ':'da','ぢ':'ji','づ':'zu','で':'de','ど':'do','な':'na','に':'ni','ぬ':'nu','ね':'ne','の':'no','は':'ha','ひ':'hi','ふ':'fu','へ':'he','ほ':'ho','ば':'ba','び':'bi','ぶ':'bu','べ':'be','ぼ':'bo','ぱ':'pa','ぴ':'pi','ぷ':'pu','ぺ':'pe','ぽ':'po','ま':'ma','み':'mi','む':'mu','め':'me','も':'mo','や':'ya','ゆ':'yu','よ':'yo','ら':'ra','り':'ri','る':'ru','れ':'re','ろ':'ro','わ':'wa','を':'o','ん':'N','ゔ':'vu','ぁ':'a','ぃ':'i','ぅ':'u','ぇ':'e','ぉ':'o'}
PUN={'。':'.','、':',','？':'?','！':'!','「':'"','」':'"','『':'"','』':'"','・':' ','／':' / ','（':'(','）':')','〜':'~','～':'~','_':'_',' ':' ','　':' '}
MAC={'a':'ā','i':'ī','u':'ū','e':'ē','o':'ō'}
def roma(s0):
  s=k2h(s0);o='';i=0
  while i<len(s):
    c=s[i];nx=s[i+1] if i+1<len(s) else ''
    if c=='|': o+='|';i+=1;continue
    if c=='っ':
      r=roma(s[i+1:i+3]).lstrip('|')
      o+=('t' if r.startswith('ch') else (r[:1] if r[:1].isalpha() else 'Q'));i+=1;continue
    if c=='ー':
      v=o[-1:];o=o[:-1]+MAC.get(v,v);i+=1;continue
    if c in PUN: o+=PUN[c];i+=1;continue
    r=M.get(c)
    if r is None: o+=c;i+=1;continue
    if nx in 'ゃゅょ' and nx:
      v={'ゃ':'a','ゅ':'u','ょ':'o'}[nx]
      r=r[:-1]+v if r in('shi','chi','ji') else r[:-1]+'y'+v;i+=2
    elif nx in 'ぁぃぅぇぉ' and nx and r in('fu','te','de','chi','shi','ji','u','vu'):
      base={'fu':'f','te':'t','de':'d','chi':'ch','shi':'sh','ji':'j','u':'w','vu':'v'}[r]
      r=base+M[nx]
      if r[0]=='t' and r=='ti':pass
      i+=2
    else: i+=1
    o+=r
  o=re.sub(r'ou','ō',o);o=re.sub(r'oo','ō',o);o=re.sub(r'uu','ū',o);
  o=re.sub(r"N(?=[aiueoy])","n'",o).replace('N','n').replace('|','')
  return o
def align(jp,kana,hint=None):
  segs=[];groups=[]
  for m in re.finditer(r'[\u4e00-\u9fff々ヶ]+|.',jp,flags=re.S):
    t=m.group()
    if KAN.match(t): segs.append(('K',m.start(),m.end()))
    else: segs.append(('L',k2h(t)))
  K=k2h(kana);best=[None,-1]
  def rec(i,p,acc,score):
    if i==len(segs):
      if p==len(K) and score>best[1]: best[0]=dict(acc);best[1]=score
      return
    sg=segs[i]
    if sg[0]=='L':
      if K.startswith(sg[1],p): rec(i+1,p+len(sg[1]),acc,score)
      return
    for q in range(p+1,min(len(K),p+4*(sg[2]-sg[1])+1)+1):
      rd=K[p:q];acc[(sg[1],sg[2])]=rd
      rec(i+1,q,acc,score+(1 if hint and hint.get((sg[1],sg[2]))==rd else 0))
      del acc[(sg[1],sg[2])]
  rec(0,0,{},0)
  return best[0]
def align_old(jp,kana):
  pat='';groups=[]
  for m in re.finditer(r'[\u4e00-\u9fff々ヶ]+|.',jp,flags=re.S):
    t=m.group()
    if KAN.match(t): pat+='(.+?)';groups.append((m.start(),m.end()))
    else: pat+=re.escape(k2h(t))
  mm=re.fullmatch(pat,k2h(kana))
  if not mm: return None
  return {g:mm.group(i+1) for i,g in enumerate(groups)}
OVR={'私':'わたし','何':'なに','言う':'いう','言':'い'}
GOVR={'七時':'しちじ'}
DICT={}
unverified={}
def toks(jp):
  out=[]
  for w in T(jp):
    f=w.feature
    rd=k2h(f.kana) if f.kana and f.kana!='*' else w.surface
    if out and w.surface[:1] in 'ゃゅょャュョぁぃぅぇぉァィゥェォ':
      out[-1]['s']+=w.surface;out[-1]['rd']+=rd;continue
    out.append(dict(s=w.surface,rd=rd,p1=f.pos1,p2=f.pos2,lem=f.lemma or ''))
  for i in range(len(out)-1):
    if out[i]['s']=='七' and out[i+1]['s']=='時': out[i]['rd']='しち'
  return out
def fuga_runs(jp,ts,quiet=False):
  runs={}
  # group tokens so no kanji run crosses a group edge
  groups=[[ts[0]]] if ts else []
  for t in ts[1:]:
    j=t['a']
    if KAN.match(jp[j-1]) and KAN.match(jp[j]): groups[-1].append(t)
    else: groups.append([t])
  for gr in groups:
    w=''.join(t['s'] for t in gr)
    if not KAN.search(w): continue
    rr=''
    for t in gr:
      if t['s'] in OVR: t['rd']=OVR[t['s']]
      elif t['s'] in DICT: t['rd']=DICT[t['s']]
      elif KAN.search(t['s']): (lambda *a:None if quiet else unverified.setdefault(*a))(t['s'],t['rd'])
      rr+=t['rd']
    if w in GOVR: rr=GOVR[w]
    al=align(w,rr)
    if al is None:
      quiet or print('NO READING',jp,w,rr,file=sys.stderr);continue
    base=gr[0]['a']
    for (x,y),rd in al.items(): runs[(base+x,base+y)]=rd
  return runs
def annotate(jp,kana=None,rom=None):
  ts=toks(jp)
  # char-level reading for kanji runs
  pos=0
  for t in ts: t['a']=pos;pos+=len(t['s']);t['b']=pos
  runs=None
  if kana:
    hint=fuga_runs(jp,ts,quiet=True)
    runs=align(jp,kana,hint)
  if kana and runs is None: print('ALIGN FAIL',jp,kana,file=sys.stderr)
  if runs is None:
    runs=fuga_runs(jp,ts)
  else:
    # learn verified readings for single-run tokens
    for (a,b),rd in runs.items():
      for t in ts:
        if t['a']==a and t['b']==b: DICT[t['s']]=rd
  # parts
  parts=[];i=0
  for (a,b),rd in sorted(runs.items()):
    if a>i: parts.append([jp[i:a]])
    parts.append([jp[a:b],rd]);i=b
  if i<len(jp): parts.append([jp[i:]])
  # token readings from runs
  for t in ts: t['r']=None
  j=0
  for (a,b),rd in sorted(runs.items()):
    cover=[t for t in ts if t['a']<b and t['b']>a]
    if len(cover)>1:
      fr=''.join(t['rd'] for t in cover)
      full=jp[cover[0]['a']:cover[-1]['b']]
      pre=k2h(full[:a-cover[0]['a']]);post=k2h(full[b-cover[0]['a']:])
      if fr==pre+rd+post:
        for t in cover: t['r']=t['rd']
  for t in ts:
    if t['r'] is not None: continue
    r='';j=t['a']
    while j<t['b']:
      hit=[(a,b) for (a,b) in runs if a<=j<b]
      if hit:
        a,b=hit[0]
        if a==j: r+=runs[(a,b)]
        j=min(b,t['b'])
      else: r+=k2h(jp[j]);j+=1
    t['r']=r
  if rom is None: rom=romanize(ts)
  return {'p':parts,'r':rom}
ATT_AUX_AFTER={'動詞','形容詞','助動詞'}
SUFFIX_HY={'さん','くん','ちゃん'}
def romanize(ts):
  words=[]
  for k,t in enumerate(ts):
    prev=ts[k-1] if k else None
    r=t['r']
    if t['p1']=='補助記号' or t['s'] in PUN or t['s']=='___' or set(t['s'])<={'_'}:
      txt=roma(t['s'])
      if set(t['s'])<={'_'}: words.append(txt)
      elif words and t['s'] not in '「（': words[-1]+=txt
      else: words.append(txt)
      continue
    if t['p1']=='助詞' and t['s']=='は': piece='wa'
    elif t['p1']=='助詞' and t['s']=='へ': piece='e'
    elif t['s']=='を': piece='o'
    else:
      kana=(r[:-1]+'|う') if t['p1']=='動詞' and r.endswith('う') else r
      piece=roma(kana)
      if t['p1']=='感動詞' and t['s'].endswith('は'): piece=piece[:-2]+'wa'
    attach=False;hy=False
    if prev and prev['p1']=='接頭辞' and words:
      words[-1]+=piece;continue
    if prev and prev['p1']!='補助記号':
      if t['p1']=='助動詞' and prev['p1'] in ATT_AUX_AFTER and t['lem'] not in('です','だ') and not t['s'].startswith(('です','でし','だ','じゃ')): attach=True
      elif t['p1']=='助詞' and t['p2']=='接続助詞' and t['s'] in('て','で','ば','ちゃ','じゃ','たら') : attach=True
      elif prev['p2']=='数詞' and (t['p2']=='数詞' or t['s'] in ('時','分','円','年','月','日','人','回','泊','階','歳','本','枚','個','時間')): attach=True
      elif t['p1']=='接尾辞':
        attach=True;hy=t['s'] in SUFFIX_HY
      elif t['p1']=='動詞' and t['p2']=='非自立可能' and prev['s'] in('て','で') and False: attach=True
    if attach and words: words[-1]+=('-' if hy else '')+piece
    else: words.append(piece)
  out=' '.join(w for w in words if w)
  out=re.sub(r' ([.,?!)])',r'\1',out);out=re.sub(r'\( ','(',out)
  out=re.sub(r'Q ?(ch|[bcdfghjkmprstvwz])',lambda m:('t' if m.group(1)=='ch' else m.group(1)[0])+m.group(1),out).replace('Q','')
  out=re.sub(r'\s+',' ',out).strip()
  out=re.sub(r'" (.*?) "',r'"\1"',out)
  return out
def segments(s):
  # split mixed text into Japanese runs and other text
  if not JP.search(s): return None
  segs=[];buf='';mode=None
  for ch in s:
    j=bool(JP.match(ch))
    if mode is None: mode=j
    if j!=mode:
      segs.append((mode,buf));buf='';mode=j
    buf+=ch
  if buf: segs.append((mode,buf))
  return segs
RUBY={}
def add(s,kana=None,rom=None):
  if not s or s in RUBY and kana is None and rom is None: return
  segs=segments(s)
  if segs is None: return
  if len(segs)==1:
    RUBY[s]=[annotate(s,kana,rom)]
  else:
    out=[]
    for j,txt in segs:
      if j:
        lead=re.match(r'^[。、？！／（）]+',txt)
        out.append(annotate(txt))
      else: out.append(txt)
    RUBY[s]=out
# 1 verified first, so DICT has the readings
vocab=[]
for lv,v in C['D'].items():
  for it in v['items']:
    add(it[0],it[1],it[2]);add(it[1],None,it[2]);add(it[4],it[5])
for g in C['G']:
  for e in g['ex']: add(e[0],e[1])
for it in C['K']['items']:
  add(it['kana'],None,it['r'])
  if it['ex']: add(it['ex'],None,it['exr'])
LAT=re.compile(r'[A-Za-z0-9]')
def add_rd(s,kana):
  # Reading passages and notices: lines may hold ①, ※ or wide spaces, so keep them whole when they have no Latin letters.
  if not s or not KAN.search(s) and not re.search(r'[\u3040-\u30ff]',s): return
  if LAT.search(s):
    segs=segments(s)
    m=re.fullmatch(''.join('(.+?)' if j else re.escape(t) for j,t in segs),kana)
    if not m: add(s);print('RD SPLIT FAIL',s,file=sys.stderr);return
    ks=iter(m.groups());RUBY[s]=[annotate(t,next(ks)) if j else t for j,t in segs];return
  RUBY[s]=[annotate(s,kana)]
for pt in C['RD']['parts']: add_rd(pt['jp'],pt['jpKana'])
for it in C['RD']['items']:
  add_rd(it['jp'],it['jpKana'])
  for para in it['sentences']:
    for s,k in para: add_rd(s,k)
  for q in it['qs']:
    add_rd(q['q'],q['qKana'])
    for x,k in zip(q['o'],q['oKana']): add_rd(x,k)
  if it.get('chart'):
    add_rd(it['chart']['title'],it['chart']['titleKana'])
    for r,k in zip(it['chart']['rows'],it['chart']['rowsKana']): add_rd(r[0],k)
for s_,k_ in C['MK']['ruby']: add_rd(s_,k_)
def add_st(s_,k_):
  if s_ not in RUBY: add_rd(s_,k_)
for st in C['ST']:
  add_st(st['jp'],st['jpKana'])
  for pa in st['paras']:
    for s_,k_ in pa['sentences']: add_st(s_,k_)
  for q in st['qs']:
    add_st(q['q'],q['qKana'])
    for x,k in zip(q['o'],q['oKana']): add_st(x,k)
for ch in C['CH']:
  add_st(ch['jp'],ch['jpKana'])
  for t in ch['turns']:
    add_st(t['deer'][0],t['deer'][1])
    for x in t['opts']: add_st(x['t'],x['k'])
  add_st(ch['end'][0],ch['end'][1])
# 2 unverified
for it in C['RD']['items']:
  add(it['tip'])
  for q in it['qs']: add(q['why'])
for g in C['G']:
  add(g['pat'])
  for x in g['form']+g['mist']: add(x)
  for d in g['drills']:
    for x in [d.get('q'),d.get('a')]+(d.get('o') or [])+(d.get('tiles') or []): add(x)
    for alt in d.get('alts') or []:
      for x in alt: add(x)
bad=0
for lv,v in C['D'].items():
  for it in v['items']:
    g=annotate(it[0],it[1])['r']
    if g.replace(' ','').replace("'",'')!=it[2].replace(' ','').replace("'",''): print('ROMA',it[0],it[2],'gen',g,file=sys.stderr);bad+=1
for it in C['K']['items']:
  if it['ex']:
    g=annotate(it['ex'])['r']
    if g.replace(' ','').replace("'",'')!=it['exr'].replace(' ','').replace("'",''): print('KROMA',it['ex'],it['exr'],'gen',g,file=sys.stderr);bad+=1
print('romaji mismatches',bad,file=sys.stderr)
open(os.path.join(HERE,'ruby.js'),'w').write('// Furigana and romaji for every Japanese line on a lesson screen. Generated by ruby.py; readings of vocab and example sentences come from the checked kana.\n// Entry: list of segments; a segment is plain text or {p:[[text, reading?]...], r: romaji}.\nconst RUBY='+json.dumps(RUBY,ensure_ascii=False,separators=(',',':'))+';\n')
print('entries',len(RUBY),file=sys.stderr)
print(len(unverified),'readings came from the dictionary only; check them by eye')
print('unverified',len(unverified),file=sys.stderr)

os.remove(os.path.join(HERE,'.content.json'))
