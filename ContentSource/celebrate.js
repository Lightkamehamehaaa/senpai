// Original celebration art for this app: "Mochi", a round rice-cake cat mascot in a red headband,
// and confetti pieces (sakura petals, gold leaf, chiyogami paper squares and tiny paper cranes).
const CELEBRATE=(()=>{
// Mascot parts carry ids so CSS (demo) or SwiftUI can move the paws, blink and bounce.
const mochi=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 190">
<ellipse cx="100" cy="178" rx="58" ry="8" fill="#000" opacity=".12"/>
<g id="body">
<path d="M40 60 52 22 78 46Z" fill="#fffaf3" stroke="#3a2e2a" stroke-width="3" stroke-linejoin="round"/>
<path d="M160 60 148 22 122 46Z" fill="#fffaf3" stroke="#3a2e2a" stroke-width="3" stroke-linejoin="round"/>
<path d="M53 32 60 46 70 44Z" fill="#f7b6c2"/><path d="M147 32 140 46 130 44Z" fill="#f7b6c2"/>
<ellipse cx="100" cy="112" rx="70" ry="62" fill="#fffaf3" stroke="#3a2e2a" stroke-width="3"/>
<path d="M33 86C60 70 140 70 167 86L165 99C140 86 60 86 35 99Z" fill="#e5402f"/>
<path d="M160 90 182 80 178 96 186 104 166 98Z" fill="#e5402f"/>
<circle cx="100" cy="84" r="7" fill="#fff" opacity=".95"/><circle cx="100" cy="84" r="3.5" fill="#e5402f"/>
<g id="eyes"><path d="M66 116Q74 106 82 116" fill="none" stroke="#3a2e2a" stroke-width="4" stroke-linecap="round"/>
<path d="M118 116Q126 106 134 116" fill="none" stroke="#3a2e2a" stroke-width="4" stroke-linecap="round"/></g>
<ellipse cx="62" cy="130" rx="10" ry="6" fill="#f7a9b8" opacity=".8"/><ellipse cx="138" cy="130" rx="10" ry="6" fill="#f7a9b8" opacity=".8"/>
<path d="M92 126Q96 132 100 126Q104 132 108 126" fill="none" stroke="#3a2e2a" stroke-width="3" stroke-linecap="round"/>
<path d="M93 133Q100 146 107 133Z" fill="#e86a6a"/>
</g>
<g id="pawL"><ellipse cx="38" cy="138" rx="14" ry="12" fill="#fffaf3" stroke="#3a2e2a" stroke-width="3"/></g>
<g id="pawR"><ellipse cx="162" cy="138" rx="14" ry="12" fill="#fffaf3" stroke="#3a2e2a" stroke-width="3"/></g>
</svg>`;
// Hanko-style stamp: red circle with the word drawn as text by the app (合格 for a pass, 練習 for practice)
const stamp=(word)=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="44" fill="none" stroke="#d9362b" stroke-width="6"/><circle cx="50" cy="50" r="36" fill="none" stroke="#d9362b" stroke-width="2"/><text x="50" y="62" text-anchor="middle" font-size="30" font-weight="700" fill="#d9362b" font-family="'Hiragino Mincho ProN','Noto Serif JP','Yu Mincho',serif">${word}</text></svg>`;
// Confetti shapes, each drawn in a 24 x 24 box
const pieces={
 petal:c=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M12 22C4 16 4 7 9 2L12 5 15 2C20 7 20 16 12 22Z" fill="${c}"/></svg>`,
 leaf:c=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M3 9 19 4 21 15 6 20Z" fill="${c}"/></svg>`,
 paper:c=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><rect x="3" y="3" width="18" height="18" rx="1.5" fill="${c}"/><circle cx="9" cy="9" r="2.4" fill="#fff" opacity=".7"/><circle cx="16" cy="15" r="2.4" fill="#fff" opacity=".7"/></svg>`,
 crane:c=>`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M1 13 7 12 5 3 12 12 19 3 17 12 23 10 18 15 12 18 6 15Z" fill="${c}"/><path d="M12 12 19 3 17 12 12 18Z" fill="#000" opacity=".15"/></svg>`
};
const colors={petal:['#f7b6c2','#f29bb0','#fbd3dc'],leaf:['#e8b64a','#f2cf6f','#d9a13a'],paper:['#e5402f','#2c40a0','#2c9a6a','#e08a1e'],crane:['#e5402f','#2c40a0','#f7b6c2']};
return {mochi,stamp,pieces,colors,
  cheer:{pass:['やったね！','yatta ne','You did it!'],ok:['いい感じ！','ii kanji','Nice going!'],low:['ドンマイ！次いこう','donmai! tsugi ikō','No worries, on to the next one']},
  lesson:['おめでとう！','omedetō','Lesson complete!']};
})();
