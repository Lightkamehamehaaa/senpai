// Original Japanese-style background art, drawn in code for this app (no outside artwork).
// Patterns: seigaiha (waves), asanoha (hemp leaf), sakura, plum, bamboo, moon and susuki grass.
// Kept pale in the middle so kanji and text stay easy to read.
const BG=(()=>{
const f=n=>+n.toFixed(1);
function seigaiha(x0,y0,w,h,r,col,op,sw){let s=`<g fill="none" stroke="${col}" stroke-width="${sw||1.4}" opacity="${op}">`;
  for(let row=0,y=y0;y<=y0+h+r;row++,y+=r/2){const off=row%2?r:0;
    for(let x=x0-r*2+off;x<=x0+w+r;x+=r*2){for(let k=1;k<=4;k++){const rr=r*k/4;s+=`<path d="M${f(x-rr)} ${f(y)}A${f(rr)} ${f(rr)} 0 0 1 ${f(x+rr)} ${f(y)}"/>`}}}
  return s+'</g>'}
function seigaihaFill(x0,y0,w,h,r,c1,c2){let s='';for(let row=0,y=y0;y<=y0+h+r;row++,y+=r/2){const off=row%2?r:0;
  for(let x=x0-r*2+off;x<=x0+w+r;x+=r*2){s+=`<circle cx="${f(x)}" cy="${f(y)}" r="${f(r)}" fill="${c1}"/>`;for(let k=3;k>=1;k--)s+=`<circle cx="${f(x)}" cy="${f(y)}" r="${f(r*k/4)}" fill="none" stroke="${c2}" stroke-width="1.3"/>`}}return s}
function asanoha(w,h,a,col,op){const hh=a*Math.sqrt(3)/2;let s=`<g fill="none" stroke="${col}" stroke-width="0.9" opacity="${op}">`;
  for(let j=-1,y=0;y<h+hh*2;j++,y=j*hh*2)for(let i=-1;i*a<w+a;i++){const x=i*a+(j%2?a/2:0);
    // a hexagon star around (x,y)
    for(let k=0;k<6;k++){const an=Math.PI/3*k;s+=`<path d="M${f(x)} ${f(y)}L${f(x+Math.cos(an)*a/Math.sqrt(3))} ${f(y+Math.sin(an)*a/Math.sqrt(3))}"/>`;
      const an2=an+Math.PI/6;s+=`<path d="M${f(x)} ${f(y)}L${f(x+Math.cos(an2)*a/2)} ${f(y+Math.sin(an2)*a/2)}"/>`}}
  return s+'</g>'}
function blossom(x,y,r,c,ctr,rot){let s=`<g transform="translate(${f(x)} ${f(y)}) rotate(${rot||0})">`;
  for(let k=0;k<5;k++)s+=`<path transform="rotate(${k*72})" d="M0 0C${f(-r*.55)} ${f(-r*.35)} ${f(-r*.5)} ${f(-r*1.05)} ${f(-r*.12)} ${f(-r)}L0 ${f(-r*.85)}L${f(r*.12)} ${f(-r)}C${f(r*.5)} ${f(-r*1.05)} ${f(r*.55)} ${f(-r*.35)} 0 0Z" fill="${c}"/>`;
  return s+`<circle r="${f(r*.22)}" fill="${ctr}"/></g>`}
function plum(x,y,r,c,ctr){let s=`<g transform="translate(${f(x)} ${f(y)})">`;for(let k=0;k<5;k++){const an=k*72*Math.PI/180;s+=`<circle cx="${f(Math.sin(an)*r*.55)}" cy="${f(-Math.cos(an)*r*.55)}" r="${f(r*.5)}" fill="${c}"/>`}return s+`<circle r="${f(r*.25)}" fill="${ctr}"/></g>`}
function petal(x,y,s,rot,c,op){return `<path transform="translate(${f(x)} ${f(y)}) rotate(${rot}) scale(${s})" d="M0 0C-5 -4 -5 -11 0 -13L1.5 -11L3 -13C7 -10 6 -4 0 0Z" fill="${c}" opacity="${op}"/>`}
function cloud(x,y,w,c,op){const h=w*.18;return `<g fill="${c}" opacity="${op}"><rect x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(h)}" rx="${f(h/2)}"/><rect x="${f(x+w*.18)}" y="${f(y-h*.9)}" width="${f(w*.5)}" height="${f(h)}" rx="${f(h/2)}"/><rect x="${f(x+w*.45)}" y="${f(y+h*.9)}" width="${f(w*.45)}" height="${f(h)}" rx="${f(h/2)}"/></g>`}
const fadeMask=(id,y0,h,up)=>`<linearGradient id="${id}g" x1="0" y1="${y0}" x2="0" y2="${y0+h}" gradientUnits="userSpaceOnUse"><stop offset="0" stop-color="#fff" stop-opacity="${up?1:0}"/><stop offset="${up?0.6:0.4}" stop-color="#fff" stop-opacity="${up?1:1}"/><stop offset="1" stop-color="#fff" stop-opacity="${up?0:1}"/></linearGradient><mask id="${id}"><rect x="-50" y="${y0}" width="600" height="${h}" fill="url(#${id}g)"/></mask>`;
function torii(x,y,s,c){return `<g transform="translate(${x} ${y}) scale(${s})" fill="${c}"><path d="M-62 -4C-30 2 30 2 62 -4L58 8C30 12 -30 12 -58 8Z"/><rect x="-48" y="16" width="96" height="8"/><rect x="-40" y="8" width="9" height="92"/><rect x="31" y="8" width="9" height="92"/><rect x="-4" y="8" width="8" height="10"/></g>`}
const paper=(id,a,b)=>`<linearGradient id="${id}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="${a}"/><stop offset="1" stop-color="${b}"/></linearGradient>`;
const svg=(w,h,body,defs)=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${w} ${h}" preserveAspectRatio="xMidYMid slice">${defs?`<defs>${defs}</defs>`:''}${body}</svg>`;
const A={};
// Flashcard front: washi paper, pale sun, sakura branch, seigaiha band
A.cardFront=()=>{const W=330,H=560;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/><circle cx="165" cy="250" r="118" fill="#f7e4dc" opacity=".55"/>`;
  b+=`<g mask="url(#mb)">${seigaihaFill(0,H-110,W,120,26,'#e9eef7','#c9d4ea')}</g>`;
  b+=`<path d="M${W+10} 20C280 34 250 58 214 66M262 44C258 62 262 78 270 92M238 60C226 54 214 56 204 50" fill="none" stroke="#6b4a3a" stroke-width="5" stroke-linecap="round" opacity=".85"/>`;
  b+=[[214,66,13],[270,94,11],[204,48,10],[300,30,12],[246,40,9],[286,62,8]].map(([x,y,r],i)=>blossom(x,y,r,i%2?'#f6c9d3':'#f2b5c4','#d9637a',i*17)).join('');
  b+=[[60,90,1.1,30],[110,150,.8,-20],[40,210,.9,60],[290,190,.7,10],[250,340,.8,-40],[70,360,.7,20]].map(([x,y,s,r])=>petal(x,y,s,r,'#f2b5c4',.75)).join('');
  return svg(W,H,b,paper('p','#fffdf8','#fbf5ea')+`<linearGradient id="fade" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fbf5ea" stop-opacity="0"/><stop offset="1" stop-color="#eef2f9"/></linearGradient><linearGradient id="fade2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fbf5ea"/><stop offset="1" stop-color="#fbf5ea" stop-opacity="0"/></linearGradient>`+fadeMask('mb',H-112,112))};
// Flashcard back: paper, faint asanoha, plum sprig, small wave corner
A.cardBack=()=>{const W=330,H=560;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/>${asanoha(W,H,34,'#b9a37f',.12)}`;
  b+=`<rect width="${W}" height="${H}" fill="url(#mid)"/>`;
  b+=`<path d="M${W} 70C300 70 276 54 262 30M286 64C292 46 290 30 282 18" fill="none" stroke="#5b4636" stroke-width="3.5" stroke-linecap="round" opacity=".8"/>`;
  b+=[[262,30,9],[282,18,7],[300,52,8],[276,48,6]].map(([x,y,r])=>plum(x,y,r,'#e46b78','#f8d37a')).join('');
  b+=`<g clip-path="url(#c)">${seigaihaFill(-10,H-70,140,80,18,'#e9eef7','#c3cfe8')}</g>`;
  return svg(W,H,b,paper('p','#fffdf8','#fbf6ec')+`<radialGradient id="mid" cx=".5" cy=".5" r=".55"><stop offset=".55" stop-color="#fffdf8" stop-opacity=".92"/><stop offset="1" stop-color="#fffdf8" stop-opacity="0"/></radialGradient><clipPath id="c"><path d="M0 ${H-70}C40 ${H-80} 90 ${H-56} 130 ${H}L0 ${H}Z"/></clipPath>`)};
// Home: dawn sky, red sun, mountain, cloud bands, then paper
A.home=()=>{const W=390,H=844;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/><rect width="${W}" height="380" fill="url(#sky)"/>`;
  b+=`<circle cx="290" cy="150" r="54" fill="#e8503a" opacity=".9"/>`;
  b+=cloud(200,124,140,'#fff',.6)+cloud(-20,80,160,'#fff',.45);
  let m=`<path d="M0 300L70 250 120 262 190 170 214 182 236 168 330 262 390 236V420H0Z" fill="#5d6fa8" opacity=".55"/><path d="M180 180 190 170 214 182 236 168 248 180 230 194 214 186 198 196Z" fill="#fff" opacity=".85"/>`;
  m+=`<path d="M0 320L90 286 160 304 260 270 390 300V420H0Z" fill="#3f4f86" opacity=".35"/>`;
  m+=[[40,300,9],[64,292,7],[350,286,8],[330,296,6]].map(([x,y,r],i)=>blossom(x,y,r,'#f6c9d3','#d9637a',i*20)).join('');
  b+=`<g mask="url(#mm)">${m}</g>`;
  b+=`<g mask="url(#mb)">${seigaihaFill(0,H-140,W,150,30,'#eef1f8','#d3dbee')}</g>`;
  return svg(W,H,b,paper('p','#fbf6ec','#f7f1e6')+paper('sky','#f9c9a3','#fbf6ec')+fadeMask('mm',0,420,true)+fadeMask('mb',H-150,150))};
// Lessons (flashcards, quizzes, exercises): indigo dusk with seigaiha and petals
A.lesson=()=>{const W=390,H=844;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/>`;
  b+=`<g mask="url(#mt)">${seigaihaFill(0,-20,W,150,28,'#e3e8f5','#c3cde7')}</g><g mask="url(#mb)">${seigaihaFill(0,H-150,W,160,28,'#e3e8f5','#c3cde7')}</g>`;
  b+=[[40,170,1.2,30],[350,300,1,-20],[24,520,1.1,60],[360,620,.9,10],[90,680,1,-40],[300,220,.8,20],[200,90,.9,70]].map(([x,y,s,r])=>petal(x,y,s,r,'#f2b5c4',.6)).join('');
  return svg(W,H,b,paper('p','#f7f3ea','#f3efe6')+fadeMask('mt',-20,150,true)+fadeMask('mb',H-150,150))};
// Grammar: bamboo along the edges on pale green paper
A.grammar=()=>{const W=390,H=844;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/>`;
  const stalk=(x,w,op)=>{let s=`<g opacity="${op}"><rect x="${x}" y="0" width="${w}" height="${H}" fill="#7fa36b"/>`;for(let y=60+(x%50);y<H;y+=130)s+=`<rect x="${x-1}" y="${y}" width="${w+2}" height="4" rx="2" fill="#5d8150"/>`;return s+'</g>'};
  const leaf=(x,y,rot,s,op)=>`<path transform="translate(${x} ${y}) rotate(${rot}) scale(${s})" d="M0 0C14 -6 40 -6 60 0C40 6 14 6 0 0Z" fill="#6e9a5c" opacity="${op}"/>`;
  b+=stalk(8,12,.35)+stalk(30,9,.22)+stalk(356,14,.32)+stalk(338,8,.2);
  b+=[[20,140,-30,1,.35],[20,150,10,.8,.3],[360,260,200,1,.33],[360,270,160,.9,.28],[36,520,-20,.9,.3],[350,700,190,1,.3],[18,760,20,.8,.28]].map(a=>leaf(...a)).join('');
  b+=`<rect x="60" width="270" height="${H}" fill="#f6f8f1" opacity=".55"/>`;
  return svg(W,H,b,paper('p','#f3f6ec','#eef2e4'))};
// Kana: seigaiha sea with the sun rising behind a torii, low on the page so no text sits on it
A.kana=()=>{const W=390,H=844;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/><circle cx="270" cy="${H-318}" r="38" fill="#e8503a" opacity=".45"/>`;
  b+=torii(318,H-300,.62,'#d8553f')+`<rect x="250" y="${H-240}" width="140" height="6" rx="3" fill="#b9a37f" opacity=".5"/>`;
  b+=`<g mask="url(#ms)">${seigaihaFill(0,H-240,W,250,32,'#e6ecf7','#c7d2ea')}</g>`;
  b+=cloud(240,40,130,'#fff',.7);
  return svg(W,H,b,paper('p','#fbf6ec','#f6f0e4')+fadeMask('ms',H-240,240))};
// Review: full moon, clouds and susuki grass
A.review=()=>{const W=390,H=844;let b=`<rect width="${W}" height="${H}" fill="url(#p)"/><circle cx="300" cy="120" r="58" fill="#f3e3b3" opacity=".85"/>`;
  b+=cloud(210,150,150,'#fbf6ec',.85)+cloud(-30,60,150,'#fff',.4);
  b+=[[214,40],[236,54],[256,44]].map(([x,y])=>`<path d="M${x-9} ${y}Q${x-4} ${y-5} ${x} ${y}Q${x+4} ${y-5} ${x+9} ${y}" fill="none" stroke="#5b6275" stroke-width="1.6" opacity=".5"/>`).join('');
  let g='<g stroke="#b59a6a" stroke-width="2.2" fill="none" stroke-linecap="round" opacity=".6">';
  for(let i=0;i<11;i++){const x=10+i*14,top=H-160-((i*37)%70);g+=`<path d="M${x} ${H}C${x+4} ${H-60} ${x+10} ${top+40} ${x+22} ${top}"/>`}
  for(let i=0;i<8;i++){const x=300+i*12,top=H-130-((i*29)%60);g+=`<path d="M${x} ${H}C${x-2} ${H-60} ${x-6} ${top+40} ${x-16} ${top}"/>`}
  b+=g+'</g>';
  return svg(W,H,b,paper('p','#eef0f6','#f6f1e7'))};
// Settings: quiet asanoha on paper
A.settings=()=>{const W=390,H=844;return svg(W,H,`<rect width="${W}" height="${H}" fill="url(#p)"/>${asanoha(W,H,40,'#a88f6a',.1)}`,paper('p','#fbf7ef','#f5efe3'))};
const keys=Object.keys(A);const cache={};
return {keys,svg:k=>cache[k]||(cache[k]=A[k]())};
})();
