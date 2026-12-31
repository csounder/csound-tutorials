/* Harmonic vocabularies for all composing systems: which chords a language has, how one chord follows another, how a progression travels, and how the tones are spread over the hands. Rules of our own, written after reading about each practice; no measure is taken from anybody's music. Dr.B & Dr.C, December 31, 2026
   A chord: {r: root 0-11, q: quality, b: bass 0-11, f: its Roman numeral or name, t: tonic of its key, p: pitch classes if it has no quality, v: exact keys if the register belongs to the idea, w: a remark} */
import{mod,rng,pick,form as jazz}from'./harmony.js';export{mod,rng,pick};
const Z=(t,q,d,n,s)=>({t,q,d:d.split(' '),n,s}),MA=[0,2,4,5,7,9,11],LY=[0,2,4,6,7,9,11],MI=[0,2,3,5,7,8,10],DO=[0,2,3,5,7,9,10],MX=[0,2,4,5,7,9,10],OC=[0,1,3,4,6,7,9,10],WT=[0,2,4,6,8,10],LO=[0,1,3,5,6,8,10],MM=[0,2,3,5,7,9,11],AL=[0,1,3,4,6,8,10],LD=[0,2,4,6,7,9,10];
/* q: semitones above the root, d: the steps they are written on, n: in words, s: the scale around it */
export const Q={M:Z('',[0,4,7],'1 3 5','major',MA),m:Z('m',[0,3,7],'1 3 5','minor',MI),o:Z('dim',[0,3,6],'1 3 5','diminished',LO),'+':Z('aug',[0,4,8],'1 3 5','augmented: three equal thirds, and no root that anybody could prove',WT),
7:Z('7',[0,4,7,10],'1 3 5 7','a dominant seventh chord',MX),M7:Z('maj7',[0,4,7,11],'1 3 5 7','major with a major seventh',MA),m7:Z('m7',[0,3,7,10],'1 3 5 7','minor with a seventh',DO),h:Z('m7(b5)',[0,3,6,10],'1 3 5 7','half diminished',LO),o7:Z('dim7',[0,3,6,9],'1 3 5 7','diminished with a seventh: four equal thirds, so each of its tones can lead somewhere else',OC),mM:Z('m(maj7)',[0,3,7,11],'1 3 5 7','minor with a major seventh',MM),
6:Z('6',[0,4,7,9],'1 3 5 6','major with the sixth',MA),m6:Z('m6',[0,3,7,9],'1 3 5 6','minor with the sixth',MM),69:Z('6/9',[0,4,7,9,14],'1 3 5 6 9','major with sixth and ninth, without a leading tone',MA),m69:Z('m6/9',[0,3,7,9,14],'1 3 5 6 9','minor with sixth and ninth',MM),a9:Z('add9',[0,4,7,14],'1 3 5 9','a triad with a ninth beside the root',MA),ma9:Z('m(add9)',[0,3,7,14],'1 3 5 9','a minor triad with a ninth beside the root',MI),
9:Z('9',[0,4,7,10,14],'1 3 5 7 9','a dominant with a ninth',MX),M9:Z('maj9',[0,4,7,11,14],'1 3 5 7 9','major with seventh and ninth',MA),m9:Z('m9',[0,3,7,10,14],'1 3 5 7 9','minor with seventh and ninth',DO),m11:Z('m11',[0,3,7,10,14,17],'1 3 5 7 9 11','minor up to the eleventh, open like fourths',DO),13:Z('13',[0,4,10,14,21],'1 3 7 9 13','a dominant with ninth and thirteenth',MX),
b9:Z('7(b9)',[0,4,7,10,13],'1 3 5 7 9','a dominant with a flat ninth',OC),alt:Z('7alt',[0,4,8,10,15],'1 3 6 7 9','a dominant with its fifth and ninth bent',AL),L:Z('7(#11)',[0,4,7,10,14,18],'1 3 5 7 9 11','a dominant with a raised eleventh',LD),LM:Z('maj7(#11)',[0,4,7,11,18],'1 3 5 7 11','major with a raised fourth: Lydian',LY),s9:Z('7(#9)',[0,4,7,10,15],'1 3 5 7 9','major and minor in one chord, with a seventh',OC),
s:Z('sus4',[0,5,7],'1 4 5','the fourth in place of the third',MX),s2:Z('sus2',[0,2,7],'1 2 5','the second in place of the third',MA),'7s':Z('7sus4',[0,5,7,10],'1 4 5 7','a dominant that holds its fourth',MX),S:Z('9sus4',[0,5,7,10,14],'1 4 5 7 9','a dominant with fourth and ninth, which asks for nothing',MX),Sb:Z('7sus(b9)',[0,5,7,10,13],'1 4 5 7 9','a suspended dominant with a flat ninth: Phrygian',[0,1,4,5,7,8,10]),
W:Z('9(#5)',[0,4,8,10,14],'1 3 5 7 9','five tones of the whole-tone scale',WT),G:Z(' (German 6th)',[0,4,7,10],'1 3 5 *6','a German augmented sixth chord. It sounds like a dominant seventh chord, but it is written differently and goes somewhere else',LD),I:Z(' (Italian 6th)',[0,4,10],'1 3 *6','an Italian augmented sixth chord',LD),F:Z(' (French 6th)',[0,4,6,10],'1 3 *4 *6','a French augmented sixth chord, with two tritones inside',LD),
X:Z(' maj/min',[0,4,7,15],'1 3 5 10','major and minor at the same time',OC),q3:Z(' fourths',[0,5,10],'1 4 7','three tones in fourths',DO),q4:Z(' fourths4',[0,5,10,15],'1 4 7 10','four tones in fourths',DO),q5:Z(' fourths5',[0,5,10,15,20],'1 4 7 10 13','five tones in fourths',MI),f3:Z('5add9',[0,7,14],'1 5 9','two fifths on top of each other',MA),f4:Z(' fifths',[0,7,14,21],'1 5 9 13','four tones in fifths',MA),f5:Z(' fifths5',[0,7,14,21,28],'1 5 9 13 3','five tones in fifths, together a pentatonic scale',MA),5:Z('5',[0,7],'1 5','a bare fifth',MI),
Y:Z(' mystic',[0,6,10,16,21,26],'1 *4 7 10 13 16','six tones in different fourths: the “mystic chord” of Scriabin',LD),A6:Z('6(#4)',[0,4,6,7,9],'1 3 *4 5 6','major with an added sixth and a raised fourth',LY),
O:{...Z(' otonality',[0,4,7,10,14,18],'1 3 5 7 9 11','the harmonics 1, 3, 5, 7, 9 and 11 of one tone, in pure tuning',LD),c:{0:0,4:-13.7,7:2,10:-31.2,2:3.9,6:-48.7}},U:{...Z(' utonality',[0,2,5,6,8,10],'1 2 4 5 6 7','the same six ratios turned upside down',LO),c:{0:0,8:13.7,5:-2,2:31.2,10:-3.9,6:48.7}}};
/* tunings of their own: how many cents a tone lies beside the piano */
const JUST=[0,11.7,3.9,15.6,-13.7,-2,-9.8,2,13.7,-15.6,17.6,-11.7];export const cents=(k,c)=>{const pc=mod(k,12);if(!c)return 0;let x=0;if(c.q&&Q[c.q].c)x=(Q[c.q].c[mod(pc-c.r,12)]||0)+(c.j||0);else if(c.tn==='pyth')x=1.955*[0,-5,2,-3,4,-1,6,1,-4,3,-2,5][mod(pc-c.t,12)];else if(c.tn==='just')x=JUST[mod(pc-c.t,12)];return x};export const tuned=c=>!!(c.tn||c.q&&Q[c.q].c);
/* the names of tones: written as steps above the tonic, so that a flat sixth is a flat */
const LT='CDEFGAB',SE=[0,2,4,5,7,9,11],BYF=[0,-5,2,-3,4,-1,6,1,-4,3,-2,5],TON=(k,mi)=>{const f=mi?BYF[mod(k+3,12)]:BYF[mod(k,12)];return mi&&f===6?-6:f};export const fif=TON;
const FIF=['F','C','G','D','A','E','B'],byFifth=n=>{const i=mod(n+1,7),a=Math.floor((n+1)/7);return[LT.indexOf(FIF[i]),a]};/* n = fifths above C */
const REL=[0,-5,2,-3,4,-1,6,1,-4,3,-2,5];
export function rootName(pc,key,minor){const base=TON(key,minor)+(minor?3:0);let n=base+REL[mod(pc-key,12)];let x=byFifth(n);if(Math.abs(x[1])>1||(x[1]&&[0,2,4,5,7,9,11].includes(mod(pc,12))&&Math.abs(base)<7)){for(const m of[n-12,n+12]){const y=byFifth(m);if(Math.abs(y[1])<Math.abs(x[1])||(Math.abs(y[1])===0))x=y}}return x}
export const nm=x=>LT[x[0]]+(x[1]<0?'b'.repeat(-x[1]):'#'.repeat(x[1])),pr=s=>String(s).replace(/([A-G]|\(|\/|\d|^)b(?=[\d)A-GIV]|$|[^a-z])/g,'$1♭').replace(/#/g,'♯');
const spellQ=(c,key,mi)=>{const R=rootName(c.r,key,mi),M={},q=Q[c.q];if(!q)return[R,M];q.q.forEach((s,i)=>{const d=q.d[i],n=+d.replace('*',''),st=mod(R[0]+n-1,7),pc=mod(c.r+s,12);M[pc]=[st,mod(pc-SE[st]+6,12)-6]});return[R,M]};
/* one key as [octave, step, alter] for the score */
export function spell(k,c,key,mi){const pc=mod(k,12);let x=null;if(c&&c.q&&Q[c.q]){const M=spellQ(c,key,mi)[1];x=M[pc]}if(!x&&c?.b===pc)x=rootName(pc,key,mi);if(!x||Math.abs(x[1])>1)x=rootName(pc,c?.t??key,mi);if(Math.abs(x[1])>1){const y=[[0,0],[1,-1],[1,0],[2,-1],[2,0],[3,0],[3,1],[4,0],[5,-1],[5,0],[6,-1],[6,0]][pc];x=y}return[(k-SE[x[0]]-x[1])/12-1,x[0],x[1]]}
export const pcs=c=>c.p||Q[c.q].q.map(x=>mod(c.r+x,12)),bass=c=>c.b??(c.r??null);
export const sym=(c,key,mi)=>c.q?nm(rootName(c.r,key,mi))+Q[c.q].t+(c.b!=null&&c.b!==c.r?'/'+nm(rootName(c.b,key,mi)):''):c.s||'';
/* the smallest form of a set of tones, as Forte and others count them */
export function prime(p){const s=[...new Set(p.map(x=>mod(x,12)))].sort((a,b)=>a-b),n=s.length,best=l=>{let B=null;for(let i=0;i<n;i++){const r=l.map((_,j)=>mod(l[(i+j)%n]-l[i],12));if(!B||r[n-1]<B[n-1]||r[n-1]===B[n-1]&&r.join()<B.join())B=r}return B};if(n<2)return'0';const a=best(s),b=best(s.map(x=>mod(-x,12)).sort((x,y)=>x-y));const w=a.at(-1)<b.at(-1)||a.at(-1)===b.at(-1)&&a.map(x=>x.toString(16)).join('')<=b.map(x=>x.toString(16)).join('')?a:b;return w.map(x=>x<10?x:x===10?'t':'e').join('')}
/* ---- Roman numerals ---- flats and sharps count from the major scale: bVI, #iv. Inversions 6 64 65 43 42, after ^ a quality from the table, after @ another bass, after / the key that is meant */
const NUM={i:0,ii:2,iii:4,iv:5,v:7,vi:9,vii:11};
export function rom(t,k=0){let s=t,b=null,o=0;if(s.includes('@')){let y;[s,y]=s.split('@');b=mod(k+deg(y),12)}if(/\/[b#]?[ivIV]+$/.test(s)){const i=s.lastIndexOf('/');o=deg(s.slice(i+1));s=s.slice(0,i)}const K=mod(k+o,12);if(/^(Ger|It|Fr)6$/.test(s))return{r:mod(K+8,12),q:{G:'G',I:'I',F:'F'}[s[0]],f:show(t),t:k};if(s==='N6')return{r:mod(K+1,12),q:'M',b:mod(K+5,12),f:'♭II⁶',t:k};
 const m=/^([b#]?)([ivIV]+)(o|ø|\+)?(\^\w+|M7|7|65|64|43|42|6)?$/.exec(s);if(!m)throw Error('?'+t);const r=mod(K+NUM[m[2].toLowerCase()]+(m[1]==='b'?-1:m[1]==='#'?1:0),12),up=m[2]===m[2].toUpperCase();let q=m[3]==='+'?'+':m[3]==='o'?'o':up?'M':'m',iv=0;const f=m[4]||'';
 if(f[0]==='^')q=f.slice(1);else if(f==='M7')q=up?'M7':'mM';else if(/^(7|65|43|42)$/.test(f)){q=m[3]==='o'?'o7':m[3]==='ø'?'h':up?'7':'m7';iv={7:0,65:1,43:2,42:3}[f]}else if(f==='6')iv=1;else if(f==='64')iv=2;if(iv)b=mod(r+Q[q].q[iv],12);return{r,q,...(b!=null&&b!==r?{b}:{}),f:show(t),t:k}}
const deg=x=>{const m=/^([b#]?)([ivIV]+)$/.exec(x);return NUM[m[2].toLowerCase()]+(m[1]==='b'?-1:m[1]==='#'?1:0)},UPS={0:'⁰',1:'¹',2:'²',3:'³',4:'⁴',5:'⁵',6:'⁶',7:'⁷',9:'⁹'},show=t=>t.replace(/@.*/,'').replace(/(Ger|It|Fr)6/,'$1.⁶').replace(/\^(\w+)/,(_,q)=>({M7:'maj⁷',m7:'⁷',M9:'maj⁹',m9:'⁹',7:'⁷',9:'⁹',13:'¹³',alt:'⁷alt',b9:'⁷♭⁹',L:'⁷♯¹¹',LM:'maj⁷♯¹¹',S:'⁹sus',s:'sus','7s':'⁷sus',69:'⁶/⁹',m69:'⁶/⁹',a9:'add⁹',ma9:'add⁹',h:'ø⁷',6:' ⁶',m6:' ⁶',m11:'¹¹',Sb:'sus♭⁹',s9:'⁷♯⁹',s2:'sus²',X:'maj/min',f3:'5+9',W:'⁹♯⁵'})[q]??'').replace(/o7/,'°⁷').replace(/o(?=$|\/|6)/,'°').replace(/ø7/,'ø⁷').replace(/M7/,'maj⁷').replace(/([^⁰-⁹]|^)(65|64|43|42|6|7)(?=$|\/)/,(_,a,d)=>a+[...d].map(x=>UPS[x]).join('')).replace(/^b|\/b/g,x=>x.replace('b','♭')).replace(/#/g,'♯');
/* ---- the grammars. After each chord, what may come next, and how often ---- */
const P=t=>Object.fromEntries(t.trim().split('\n').map(l=>{const[a,b]=l.split(':');return[a.trim(),b.trim().split(/\s+/).map(x=>{const m=/^(.*?)(?:\*(\d))?$/.exec(x);return[m[1],+(m[2]||1)]})]}));
const PIS=P(`I: IV*5 V*5 vi*2 ii iii
ii: V*6 IV*2 vi*2 I iii
iii: vi*6 IV*2 I ii V
IV: V*6 I*2 ii*2 iii vi
V: I*6 IV*2 vi*2 iii ii
V7: I*6 vi*2
vi: ii*4 V*4 iii*2 IV*2 I
viio: iii*3 I*2`),Pis=P(`i: iv*5 V*5 bVI*2 iio6 bIII
iio6: V*6 iv*2 bVI
bIII: bVI*6 iv*2 i
iv: V*6 i*2 iio6*2 bVI
V: i*6 bVI*2 iv
V7: i*6 bVI*2
bVI: iio6*4 V*4 bIII*2 iv
bVII: bIII`),RM=P(`I: IV^6*3 vi7*2 V7*2 IVM7
IVM7: viio7*2 ii7
viio7: iii7 I
iii7: vi7*3
vi7: ii7*3 II7
II7: V7
ii7: V7*3
IV^6: V7*2 I V
V: I
V7: I*3 vi`),Rm=P(`i: iv^m6*3 iv^m7*2 V7 bVI^M7
iv^m7: bVII7*3
bVII7: bIII^M7
bIII^M7: bVI^M7
bVI^M7: iiø7*2
iiø7: V7*3
iv^m6: V7*2 V i
V: i
V7: i*3 bVI`),BR=P(`I: IV@I*2 vi*2 V7/ii ii65 I6 iii bVI
IV@I: I iv@I*2
iv@I: I
I6: IV*2 ii65 V7/IV@V
V7/IV@V: IV
vi: V7/vi iv*2 ii65*2 IV
V7/vi: vi*2
V7/ii: ii*2 ii65
ii: V7 iiø65*2
ii65: V7*2 I64 iv
iii: vi*2 IV
IV: iv*2 I64 I iiø65
iv: I*2 V7 I64
iiø65: I64*2 V7 I
bVI: iv iiø65 Ger6
Ger6: I64
I64: V7*3
V: I vi V7
V7: I*2 vi IV`),Br=P(`i: iv@I*2 bVI*2 V7/iv i6 iiø65 v bIII
iv@I: i
i6: iv iiø65
bIII: bVI iv bVII
bVI: iv*2 iiø65*2 Ger6 bII6
bVII: bIII
v: iv bVI
V7/iv: iv*3
iiø65: V*2 i64 V7
iv: i64*2 V7 I V bII6
bII6: V7 i64
Ger6: i64
i64: V7*3
V: i bVI
V7: i*3 bVI I
I: iv`);
const TM=P(`I: ii6*3 IV*3 vi*2 V6*2 I6*2 iii viio6
I6: IV*3 ii6 V43 viio6 ii
ii: V*2 V7*3
ii6: V*3 V7*3 I64
iii: vi*3 IV
IV: V*3 V7*2 ii I viio6
vi: ii*2 IV*3 ii6*3 iii
V: vi*2 I*3 V42
V6: I*3 vi
V7: I*3 vi*2
V42: I6
V43: I I6*2
viio6: I I6*2
I64: V7*3 V`),Tm=P(`i: iv*3 iio6*3 bVI*2 V6*2 bVII bIII i6*2
i6: iv*2 iio6*2 V43
iv: V*3 V7*2 iio6 i bVII
iio6: V*2 V7*3 i64
bIII: bVI*2 iv
bVI: iv*2 iio6*3 bIII
bVII: bIII*3 bVI
V: i*3 bVI*2 V42
V6: i
V7: i*3 bVI*2
V42: i6
V43: i i6
i64: V7*3 V`);
const ZM=P(`I: V65*3 ii6*2 V43*2 IV V7/IV viio7/V V7/vi I6*2 vi
I6: IV*2 ii6*2 V43 viio7/V
IV: I64*2 ii6 V7 I6 It6 viio7/V
ii6: V7*3 I64*3 V viio7/V
V65: I*4
V43: I6*2 I
V7: I*4 vi*2
V: I*3 V42 V7
V42: I6
vi: ii6*3 IV*2 Ger6 V7/V
V7/vi: vi
V7/IV: IV
V7/V: V*2 I64 V7
viio7/V: V*2 I64*2
It6: V
Ger6: I64
I64: V7*4 V`),Zm=P(`i: V65*3 iio6*2 V43*2 iv viio7 bVI N6 i6
i6: iv*2 iio6*2 viio7/V
iv: V*2 i64 V7 iio6 Ger6
iio6: V7*3 i64*2 V
V65: i
V43: i6*2 i
V7: i*4 bVI*2
V: i*3 V42 V7
V42: i6
bVI: Ger6 iv N6*2 iio6
viio7: i*3
viio7/V: V*2 i64
N6: V7*2 i64 viio7/V V42
Ger6: i64*2 V
i64: V7*4 V`);
const CM=P(`I: #io7*2 V7/IV V43 biiio7 vii^h I+ V7/ii iv6
#io7: ii ii7*2
ii: #iio7 V7
ii7: #iio7 V7 V43 bII7
biiio7: ii7*2
#iio7: iii I6*2
iii: vi biiio7 IV
I6: IV biiio7
I+: IV*2 vi
V7/IV: IV*2 iv
IV: #ivo7*2 iv*2
iv: I64 I6 V7 bVII7
iv6: V7 I64
#ivo7: I64*2 V7
bII7: I
bVII7: I bIII
bIII: iv bII
bII: V7
V43: I
V7: I*2 vi #vo7
#vo7: vi
vi: V7/V bVI vi7
vi7: V7/V
bVI: Ger6 V7 iv6
Ger6: I64
vii^h: V7/vi
V7/vi: vi*2 IV
V7/V: V7*2 ii7 iv6
V7/ii: ii ii7
I64: V7`),Cm=P(`i: iM7 v6 i42 viio7/iv bII
iM7: i42
i42: ivo7 iv6 #vio7
v6: iv6 vio7
#vio7: bVI iv6
vio7: iv6 bVI
iv6: V7*2 Ger6 V
viio7/iv: iv*2
ivo7: V7
iv: #ivo7 V7 bII6 i64
#ivo7: V i64*2
bII: V7 iv6 bII6
bII6: V7*2 i64
bVI: Ger6*2 iv bII
Ger6: i64 V
V: i #vo7
#vo7: v6 bVI
V7: i*2 bVI
i64: V7`);
const BM=P(`I^M7: vi^m7*2 ii^m7*3 iii^m7 IV^M7*2 #i^o7 V^m7 VI^b9 bIII^M7
I^69: ii^m9 vi^m7 iv^m69
#i^o7: ii^m7
ii^m7: V^13*3 V^b9 bII^L*2 V^S
ii^m9: V^13*2 bII^L V^alt
iii^m7: VI^alt*2 bIII^o7 vi^m7
bIII^o7: ii^m7
IV^M7: iv^m69*2 #iv^h iii^m7 V^S
iv^m69: bVII^L*2 I^M7 iii^m7
#iv^h: iv^m69 VII^alt
VII^alt: iii^m7
bVII^L: I^M7*2 iii^m7
bIII^M7: bVI^M7*2 ii^m7
bVI^M7: bII^M7 V^alt ii^h
bII^M7: I^69
ii^h: V^alt
V^m7: I^13
I^13: IV^M7
vi^m7: ii^m7*2 II^13 V^S
II^13: ii^m7*2 bII^L
VI^b9: ii^m9*2 ii^m7
VI^alt: ii^m9*2
V^13: I^M7*3 I^69 iii^m7
V^b9: I^69 I^M7
V^alt: I^69 I^M7
V^S: V^13 I^M7 bVI^M7
bII^L: I^M7*2 I^69`),Bm=P(`i^m69: ii^h*3 iv^m9 bVI^M7 bIII^M7 V^alt
i^m9: ii^h*2 iv^m9*2 bVII^13 i^mM
i^mM: i^m9 iv^m9
iv^m9: bVII^13*2 V^alt ii^h bII^L
bVII^13: bIII^M9*2 bVI^M7
bIII^M7: bVI^M7 ii^h iv^m9
bIII^M9: bVI^M7*2 vi^h
vi^h: bVI^L ii^h
bVI^M7: ii^h*2 bII^M7 V^alt
bVI^L: V^alt
bII^M7: V^alt i^m9
bII^L: i^m69*2 i^m9
ii^h: V^alt*3 V^b9 bII^L
V^b9: i^m69
V^alt: i^m69*2 i^m9`);
const PM=P(`I: V*2 vi*2 IV*3 iii V@VII I^M7 I@III
I^M7: IV^M7 vi^m7
I@III: IV*2
V@VII: vi*2 I
V: vi*2 IV*2 I ii
vi: IV*3 V ii iii I@V
vi^m7: IV^a9 ii^m7
I@V: IV V
iii: IV*2 vi
ii: V IV V^7s
ii^m7: V^7s*2 IV
IV: I*2 V*2 iv I@III vi
IV^a9: I V vi
IV^M7: iii iv
iv: I*2
V^7s: I V
bVII: IV*2
I^s: I`),Pm=P(`i: bVI*2 bVII*2 iv bIII v
i^m7: bVI^M7 iv^m7
bVII: bVI*2 i bIII IV
bVI: bVII*2 bIII*2 iv i
bVI^M7: bVII*2 iv^m7
bIII: bVII*2 bVI iv
iv: i bVII V
iv^m7: v i^m7
v: bVI iv i
IV: i bVI
V: i bVI`);
const MT=P(`I^a9: IV@I*2 V@I bVII@I iii^m7 I@III
I: V@IV IV^M7 I@III*2 bVI^M7 IV@V
IV@I: I^a9*2 bVII@I
V@I: IV@I I^a9
bVII@I: I^a9 IV^a9 bVI^M7
I@III: IV^a9*3 IV^M7
IV^a9: V@IV IV@V*2 I@III ii^m9
IV^M7: V@IV*2 iii^m7 I@III
V@IV: I@III*2 iii^m7
IV@V: I^a9*2 I vi^m9 bVI^M7
iii^m7: vi^m9 IV^M7*2
vi^m9: IV^M7 II^s ii^m9 I@III
II^s: IV@V IV^a9
ii^m9: IV@V*2 I@III
bVI^M7: bVII^a9*2 bIII^M7 IV@V
bVII^a9: I^a9*2 IV^M7
bIII^M7: IV@V bVI^M7 bVII@I`),Mt=P(`i^m9: bVI^M7*2 bVII@I IV@I bIII^M7 iv^m9
bVII@I: i^m9 IV@I bVI@I
IV@I: i^m9 bVII@I bVI^M7
bVI@I: bVII@I*2 v^m7
bVI^M7: bVII^a9*2 bIII^M7 iv^m9
bVII^a9: i^m9 bIII@V bIII^M7
bIII@V: bVI^M7*2
bIII^M7: bVII@III iv^m9 bVI^M7
bVII@III: bIII^M7 iv^m9
iv^m9: v^m7 bVI^M7 bIII@V bVII^7s
v^m7: bVI^M7*2 i^m9
bVII^7s: i^m9 bIII^M7`);
/* a way of exactly n steps through a grammar, from one chord to the end that was chosen */
function walk(G,from,end,n,r,avoid=[]){const seen=new Map;let best=null,left=900;const go=(a,l)=>{if(left--<0||best)return;if(l.length===n-end.length){if((G[a]||[]).some(x=>x[0]===end[0]))best=l;return}const o=(G[a]||[]).map(x=>[x[0],Math.pow(r(),1/x[1])*(l.slice(-4).includes(x[0])?.35:1)*(avoid.includes(x[0])?.5:1)]).sort((x,y)=>y[1]-x[1]);for(const[x]of o){if(!G[x])continue;go(x,[...l,x]);if(best)return}};if(n<=end.length)return end.slice(-n);go(from,[from]);return best?[...best,...end]:[from,...Array(Math.max(0,n-1-end.length)).fill(from),...end]}
const gram=(maj,min,o)=>({maj,min,fun:1,...o,gen(k,mi,n,r,c={}){const G=mi?min:maj,st=o.start[mi?1:0],E=c.open?o.half[mi?1:0]:o.full[mi?1:0],e=pick(E.filter(x=>x.split(' ').length<n)||E,r)||E[0];return walk(G,c.from&&G[c.from]?c.from:pick(st.split(' '),r),e.split(' '),n,r).map(t=>rom(t,k))}});
const ch=(r,q,f,t,x={})=>({r:mod(r,12),q,f,t,...x});
const pent=[0,2,4,7,9];
/* the rows of the box: id, name, group, one line, the grammar, and the outline that a reader needs */
export const V={
pyth:{n:'Pythagoras',g:'Number',l:'Octave, fifth and fourth: the numbers 1, 2, 3 and 4',vo:'wide',co:'keep',tx:'long',bpm:52,mi:0,tn:1,
 o:['Octaves, fifths and fourths, 2:1, 3:2 and 4:3. In between the whole tone, 9:8, as the difference between a fifth and a fourth.','Each root is found by another fifth. After twelve of them one is almost at home again, but not quite: the Pythagorean comma is left over.','Fifths and fourths share one tone, and it rings through.','The third. In this tuning it is 81:64, wider than a pure one, and for a long time it was a dissonance.'],
 gen(k,mi,n,r,c={}){const S=[0,7,2,9,4,-1,-2],o=[];let x=0;for(let i=0;i<n;i++){o.push(ch(k+S[x],pick(['f3','5','s','s2','f3'],r),['the first tone','one fifth up','two fifths','three fifths','four fifths','','a fifth down'][x]||'a fourth',k,{tn:'pyth',w:'only ratios out of 1, 2, 3 and 4'}));x=x===0?pick([1,1,6],r):x===6?0:Math.max(0,Math.min(4,x+pick([1,-1,-1,1],r)))}o[n-1]=ch(k,c.open?'s':'5','home',k,{tn:'pyth'});return o}},
plato:{n:'Plato',g:'Number',l:'The soul of the world is a scale',vo:'wide',co:'keep',tx:'arp',bpm:60,mi:0,tn:1,
 o:['In the <i>Timaeus</i> a craftsman divides the soul of the world by the numbers 1, 2, 3, 4, 9, 8 and 27. Between them he sets two middles, and they give 6:8:9:12, which is a fourth, a whole tone and a fourth.','The gaps are filled with whole tones of 9:8. A small rest remains, 256:243. This is the half step.','The outer tones of the octave stand still, and the inner ones move, as on a lyre.','Chance. But nobody in the dialogue plays or sings: it is a harmony for the mind. The chords here are our reading of it.'],
 gen(k,mi,n,r,c={}){const N=[[1,0],[2,0],[3,7],[4,0],[9,2],[8,0],[27,9]],o=[],z=r()<.5;for(let i=0;i<n;i++){const[a,b]=N[z?6-i%7:i%7];o.push(ch(k+b,i%2?'s2':'s',`the number ${a}`,k,{tn:'pyth',w:`the number ${a} of the row 1, 2, 3, 4, 9, 8, 27, and over it a fourth, a whole tone and a fourth`}))}o[n-1]=ch(k,'s','the number 1',k,{tn:'pyth'});return o}},
kepler:{n:'Johannes Kepler',g:'Number',l:'Six planets sing, and the Earth has only mi, fa, mi',vo:'wide',co:'keep',tx:'long',bpm:44,mi:0,tn:1,
 o:['Pure thirds and sixths, 5:4 and 6:5, besides the fifths. Kepler found them in the regular polygons, and then in the speeds of the planets.','Each planet has a range of its own, from its slowest to its fastest day: Saturn a major third, Jupiter a minor third, Mars a fifth, the Earth only a half step, and Venus almost nothing.','The Earth goes back and forth between two neighboring tones, mi and fa. All chords have to agree with one of the two.','Long dissonances. But he knew that all six planets are in tune only very rarely, perhaps once since the creation.'],
 gen(k,mi,n,r,c={}){const A=[[0,'M'],[9,'m'],[4,'m'],[9,'M'],[0,'M']],B=[[5,'M'],[2,'m'],[10,'M'],[5,'m'],[1,'M']],o=[];let l=null;for(let i=0;i<n;i++){let x;do x=pick(i%2?B:A,r);while(l&&x[0]===l[0]&&x[1]===l[1]);if(i===0||i===n-1&&!c.open)x=A[0];l=x;o.push(ch(k+x[0],x[1],i%2?'the Earth sings fa':'the Earth sings mi',k,{tn:'just',w:`the Earth sings ${i%2?'fa':'mi'}, and the other planets agree with it in pure ratios`}))}if(!(n%2)&&!c.open){o[n-2]=ch(k+5,'M','the Earth sings fa',k,{tn:'just'});o[n-1]=ch(k,'M','the Earth sings mi',k,{tn:'just'})}return o}},
gesu:{n:'Carlo Gesualdo',g:'Tonal',l:'Pure triads, and between them an abyss',vo:'satb',co:'keep',tx:'block',bpm:50,mi:1,
 o:['Only major and minor triads, in root position or with the third below. Each one is simple for itself.','Their roots are a third or a half step apart, and so two or three voices slip by half steps at the same moment. Major can become minor on the same root.','Often one tone stays, and changes its meaning completely.','A key that lasts for more than a sentence. On words like death and pain, nothing is where it was.'],
 gen(k,mi,n,r,c={}){const o=[];let x=mod(k,12),m=mi?1:0;for(let i=0;i<n;i++){o.push(ch(x,m?'m':'M','',k,{w:i?'a triad that everybody knows, reached by a step that nobody expects':'a plain beginning',...(m===0&&i&&r()<.3?{b:mod(x+4,12)}:{})}));const T=m?[[4,0],[8,0],[11,0],[9,0],[0,0],[7,0]]:[[4,0],[8,0],[9,0],[3,1],[1,1],[4,1],[0,1],[11,0]],t=pick(T,r);x=mod(x+t[0],12);m=t[1]}o[n-2]=ch(k+7,'M','V',k);o[n-1]=ch(k,'M','I',k,{w:'the end is a major triad, also in minor'});return o}},
rameau:{n:'Jean-Philippe Rameau',g:'Tonal',l:'Under every chord walks a bass that nobody plays',vo:'close',co:'keep',tx:'block',bpm:76,mi:0,
 o:['Triads and seventh chords, built in thirds. An inversion is the same chord as its root position. This was new in 1722.','He hears a fundamental bass under the music. It goes by fifths, and sometimes by thirds. Each seventh pushes to the next chord, in long chains.','The seventh was already there as a tone of the chord before. It stays, becomes a dissonance, and falls by a step.','The subdominant without its sixth. For Rameau, the added sixth is what makes it go somewhere.'],
 ...gram(RM,Rm,{start:['I','i'],full:[['ii7 V7 I','IV^6 V7 I'],['iiø7 V7 i','iv^m6 V7 i']],half:[['IV^6 V','ii7 V7'],['iv^m6 V','iiø7 V7']]})},
trad:{n:'Traditional harmony',g:'Tonal',l:'Tonic, subdominant, dominant, and home again',vo:'satb',co:'keep',tx:'block',bpm:72,
 o:['The seven triads of the key, some of them with a seventh, in three positions.','Home, away, tension, home. The bass likes fourths, fifths and steps.','A tone that both chords have stays in the same voice. The others go to the nearest place. Where no tone is shared, the upper voices move against the bass.','Parallel fifths and octaves, a doubled leading tone, and a dominant that goes back to the subdominant.'],
 ...gram(TM,Tm,{start:['I','i'],full:[['V7 I','ii6 V7 I','IV V7 I','ii6 I64 V7 I','V I'],['V7 i','iio6 V7 i','iv V7 i','iio6 i64 V7 i']],half:[['V','ii6 V','IV V'],['V','iv V','iio6 V']]})},
mozart:{n:'Mozart',g:'Tonal',l:'Few chords, clear cadences, and one dark moment',vo:'close',co:'keep',tx:'alberti',bpm:116,mi:0,
 o:['Mostly tonic and dominant, the dominant in all its inversions, and the chord on the second step with its third in the bass.','Two measures ask, two measures answer. Before the end stands the six-four chord on the fifth step, and then the dominant.','The upper voices hardly move, so that the melody is free. The accompaniment breaks each chord into small notes.','Too many chords. A diminished seventh chord, an augmented sixth or the Neapolitan comes once, and exactly for this reason one hears it.'],
 ...gram(ZM,Zm,{start:['I','i'],full:[['I64 V7 I','ii6 I64 V7 I','V7 I','Ger6 I64 V7 I'],['i64 V7 i','iio6 i64 V7 i','N6 V7 i','Ger6 i64 V7 i']],half:[['V','viio7/V V','ii6 V'],['V','Ger6 V','iv V']]})},
brahms:{n:'Johannes Brahms',g:'Tonal',l:'The subdominant glows, and the bass takes the third',vo:'spread',co:'keep',tx:'waltz',bpm:80,mi:0,num:3,
 o:['The full sound of thirds and sixths, chords from minor inside of major, seventh chords on the second step, and a low tone that holds everything.','He likes the side of the subdominant. IV becomes minor, and then it goes home, without a dominant. Thirds connect distant keys.','An inner voice holds a tone, and the melody grows out of it.','The easy cadence at the easy place. The harmony goes across the bar line, and one counts again.'],
 ...gram(BR,Br,{start:['I','i'],full:[['iv I','I64 V7 I','iiø65 I64 V7 I','iv@I I'],['iv I','i64 V7 i','bII6 V7 i','iiø65 V7 i']],half:[['iiø65 V','ii65 V7'],['iv V','iiø65 V']]})},
chrom:{n:'Chromatic writing',g:'Tonal',l:'Half steps slip between the chords',vo:'satb',co:'keep',tx:'block',bpm:63,
 o:['The chords of the key, and between them diminished chords, borrowed chords from minor, dominants of other steps, and augmented sixths.','One voice climbs or falls by half steps, very often the bass, and the harmony follows it.','As many tones as possible stay. The fewer voices move, the farther away one can go.','Leaps in the chromatic voice. As soon as it jumps, the thread is cut.'],
 ...gram(CM,Cm,{start:['I','i'],full:[['I64 V7 I','V7 I','#ivo7 I64 V7 I','iv V7 I'],['V7 i','i64 V7 i','bII6 V7 i','iv6 V7 i']],half:[['V7/V V7','iv6 V7'],['iv6 V','Ger6 V']]})},
wagner:{n:'Wagner',g:'Tonal',l:'The dominant that does not arrive',vo:'satb',co:'keep',tx:'long',bpm:50,mi:1,
 o:['Half-diminished chords, dominants with seventh and ninth, and triads that are a third apart.','A tension is answered by another tension. The same step is repeated higher and higher, often by minor thirds.','Two voices stay or move by half steps. Because of that, the ear believes even the farthest chord.','The simple cadence. When it finally comes, after a very long time, it is an event.'],
 gen(k,mi,n,r,c={}){const o=[];let x=mod(k+pick([5,8,2],r),12);const s=pick([3,3,4,-4],r);while(o.length<n){const u=o.length+2<=n?pick([0,0,1,2,3],r):4;if(u===0){o.push(ch(x,'h','ø⁷',k,{w:'a half-diminished chord that wants something'}),ch(x-1,pick(['7','9'],r),'V⁷ of nowhere',k,{w:'a half step down: the answer is a dominant, so it is a new question'}));x=mod(x+s,12)}else if(u===1){o.push(ch(x-1+5,pick(['M','m'],r),'',k),ch(x-1+5+pick([3,-4,4],r),'M','a third away',k));x=mod(x+s,12)}else if(u===2){o.push(ch(x+4,'7','V⁷',k),ch(x+5,'M','♭VI',k,{w:'the bass goes up by a half step, and not home'}));x=mod(x+2,12)}else if(u===3){o.push(ch(x+1,'o7','°⁷',k),ch(x+2,'9','V⁹',k));x=mod(x+s,12)}else{o.push(ch(x+7,'9','V⁹',k))}}if(!c.open&&n>3){o[n-2]=ch(k+7,'9','V⁹',k);o[n-1]=r()<.6?ch(k+8,'M','♭VI',k,{w:'the dominant of home is there at last, and then it turns away'}):ch(k,mi?'m':'M','I',k)}return o}},
mahler:{n:'Gustav Mahler',g:'Tonal',l:'Major turns into minor, and somebody says farewell',vo:'wide',co:'keep',tx:'long',bpm:46,mi:0,
 o:['Plain triads, and beside them the most painful suspensions. The added sixth, which does not want to end.','A major chord turns into minor on the same root, and only one tone has moved. A chord of another world, a half step or a third away, opens without a warning.','Long pedal tones, like a landscape. Over it the voices go their own ways, and sometimes they do not wait for each other.','The conclusion. Many of his pieces end in another key than the one in which they began.'],
 gen(k,mi,n,r,c={}){const o=[];let x=mod(k,12);while(o.length<n){const u=o.length+1<n?pick([0,1,2,3,4],r):5;if(u===0)o.push(ch(x,'M','',k),ch(x,'m','the same root, in minor',k,{w:'only the third has moved, by a half step'}));else if(u===1)o.push(ch(x+5,'M','IV',k,{b:x}),ch(x,'6','I, with the sixth',k,{w:'the added sixth, a tone that does not want to leave'}));else if(u===2){o.push(ch(x+8,'M','♭VI',k),ch(x+7,'7','V⁷',k))}else if(u===3){const d=pick([1,4,9,8],r);o.push(ch(x+d,'M','from another world',k,{w:'no preparation. A door is open'}),ch(x+5,'m','iv',k))}else o.push(ch(x+2,'h','iiø⁷',k,{b:x}),ch(x,'M','I',k));if(u===5)o.push(ch(x+5,'m','iv',k))}o.length=n;o[n-1]=c.open?ch(k+7,'7','V⁷',k):ch(k,pick(['6','M','a9'],r),'I',k,{w:'home, or a place that resembles it'});return o}},
piston:{n:'Walter Piston',g:'Tonal',l:'A table: what usually comes next, sometimes, or rarely',vo:'satb',co:'keep',tx:'block',bpm:84,mi:0,
 o:['The triads of the key. His textbook <i>Harmony</i> of 1941 describes what composers of two centuries have really done, and it does not invent any laws.','It contains a famous table of root progressions. After I usually comes IV or V, sometimes VI, more rarely II or III. The program throws its dice with these weights.','If two triads have a tone in common, it is kept in the same voice.','Rules without music. In his own pieces he took more freedom than in his book.'],
 ...gram(PIS,Pis,{start:['I','i'],full:[['IV V I','ii V I','V7 I'],['iv V i','iio6 V i','V7 i']],half:[['V','IV V'],['V','iv V']]})},
rimsky:{n:'Nikolai Rimsky-Korsakov',g:'Color',l:'People sing in keys, and magic turns in circles',vo:'close',co:'keep',tx:'syn',bpm:92,mi:0,
 o:['For the human world: triads and modes, as in folk songs. For the sorcerers: chords from a scale that alternates half and whole steps, which in Russia is called by his name.','The enchanted chords have their roots a minor third apart, or a major third. After four or three steps the circle is closed, and nobody knows where it began.','Two triads a minor third apart have a tone in common. It is the axis on which everything turns.','Mixing the two worlds. The borderline between them is the story.'],
 gen(k,mi,n,r,c={}){const o=[];for(let z=0;o.length<n;z++){const M=(z+(n<=4?1:0))%2,m=Math.min(4,n-o.length);if(!M){const L=mi?[[0,'m'],[10,'M'],[5,'M'],[0,'m']]:pick([[[0,'M'],[7,'m'],[5,'M'],[0,'M']],[[0,'M'],[9,'m'],[2,'m'],[5,'M']]],r);for(let i=0;i<m;i++)o.push(ch(k+L[i][0],L[i][1],'the human world',k))}else{const st=pick([3,-3,3,4],r),q=pick(['7','M','7'],r),b=k+pick([0,7],r);for(let i=0;i<m;i++)o.push(ch(b+st*i,q,'enchanted',k,{w:`the roots go round in ${Math.abs(st)===3?'minor thirds: four steps, and the circle is closed':'major thirds: three steps, and the circle is closed'}`}))}}if(!c.open)o[n-1]=ch(k,mi?'m':'M','home',k);return o}},
debussy:{n:'Debussy',g:'Color',l:'Chords that move like one brush',vo:'close',co:'slide',tx:'long',bpm:58,mi:0,
 o:['Triads, seventh and ninth chords, whole tones, open fifths, and the pentatonic scale.','A chord is a color, not a duty. It is moved up and down as a whole, so that all its voices run in parallel. A low tone may lie under it for a long time.','Nothing has to stay. The shape of the hand stays, and that is the connection.','The leading tone, and the cadence that explains everything.'],
 gen(k,mi,n,r){const o=[],sc=mi?DO:MX;while(o.length<n){const u=pick([0,1,2,3,4],r),m=Math.min(4,n-o.length);if(u===0){const q=pick(['9','M','M'],r),st=pick([[0,-2,-4,-2],[0,2,4,2],[0,3,2,-1],[0,-3,-2,3]],r),b=k+pick([0,5,10,3],r);for(let i=0;i<m;i++)o.push(ch(b+st[i],q,'the same shape',k,{w:'the same chord, moved as a whole'}))}else if(u===1){const b=k+pick([0,2],r);for(let i=0;i<m;i++)o.push(ch(b+2*pick([i,-i],r),'W','whole tones',k,{w:'whole tones: no half step anywhere, so nothing leads'}))}else if(u===2){const p=pick([[0,1,2,1],[2,1,0,1],[0,2,4,3],[4,3,2,0]],r);for(let i=0;i<m;i++){const d=sc[p[i]%7],t3=sc[(p[i]+2)%7],mj=mod(t3-d,12)===4,f5=mod(sc[(p[i]+4)%7]-d,12);o.push(ch(k+d,f5===6?'m7':mj?'M':'m','over a pedal',k,{b:mod(k,12),w:'the chords walk, and the lowest tone does not move'}))}}else if(u===3){const p=pick([[0,3,1,0],[0,2,3,4],[4,2,1,0]],r);for(let i=0;i<m;i++)o.push(ch(k+pent[p[i]],'f3','open fifths',k,{w:'open fifths on the tones of a pentatonic scale'}))}else{const a=pick([[0,'M9'],[0,'69'],[5,'9'],[10,'M9']],r),b=pick([[8,'9'],[3,'M9'],[6,'9'],[2,'m9']],r);for(let i=0;i<m;i++)o.push(ch(k+(i%4<2?a:b)[0],(i%4<2?a:b)[1],'a color that stays',k))}}if(n>3)o[n-1]=ch(k,mi?'m7':pick(['69','a9','M'],r),'I',k);return o}},
scriabin:{n:'Alexander Scriabin',g:'Color',l:'One chord is melody and harmony, question and answer',vo:'quart',co:'slide',tx:'arp',bpm:58,mi:0,
 o:['A chord of six tones in different fourths, later called the mystic chord. It is close to a dominant with a raised eleventh, but it does not want to resolve.','The same chord moves, mostly by a tritone or by a minor third. It never goes anywhere, it only shows another side.','When it moves by a tritone, four of the six tones stay. This is why it can hover.','The tonic. In his late works one waits for the light, and it is the waiting that glows.'],
 gen(k,mi,n,r,c={}){const o=[];let x=mod(k,12);const S=pick([[6,3,6,9],[3,3,6,3],[6,1,6,2],[9,6,9,6]],r);for(let i=0;i<n;i++){o.push(ch(x,pick(['Y','Y','L','Y'],r),'',k,{w:'the chord hovers. It has the tension of a dominant, and no address'}));x=mod(x+S[i%4],12)}if(!c.open&&r()<.4)o[n-1]=ch(k,'69','light',k);return o}},
messi:{n:'Olivier Messiaen',g:'Color',l:'Stained glass: chords from scales that soon bite their own tail',vo:'close',co:'slide',tx:'block',bpm:48,mi:0,
 o:['Major chords with an added sixth and a raised fourth, chords in fourths, and chords that take all their tones from one of his modes.','His modes of limited transposition can be moved only two, three or a few times, then the same tones return. So a chord can wander through the mode, and the color stays.','Inside of a mode almost everything stays, although every voice moves.','The way from tension to rest. He called this the charm of impossibilities: the ear is caught in something that has no exit, and it is happy there.'],
 gen(k,mi,n,r,c={}){const o=[],b=k+pick([0,3,6],r),M2=[0,3,6,9],W=pick([[0,1,2,3],[0,2,1,3],[0,3,1,2],[0,2,0,1]],r);for(let i=0;i<n;i++){const z=Math.floor(i/4)%3;if(z<2)o.push(ch(b+M2[W[i%4]]+(z?1:0)*0,pick(['A6','6','A6','7'],r),'the second mode',k,{w:'all its tones belong to the second mode: half step, whole step, and so on'}));else{const S3=[0,2,3,4,6,7,8,10,11],a=[0,4,8][i%3]+pick([0,3],r),p=[0,2,4,6].map(j=>mod(k+S3[(Math.max(0,S3.indexOf(mod(a,12)))+j)%9],12));o.push({p:[...new Set(p)],s:'the third mode',f:'',t:mod(k,12),b:null,w:'tones of the third mode: a whole step and two half steps, three times'})}}o[n-1]=ch(k,c.open?'A6':pick(['A6','6'],r),'light',k,{w:'a major chord with an added sixth. For him this was rest, and joy'});return o}},
ravel:{n:'Ravel',g:'Color',l:'Sevenths and ninths as rest, and very exact edges',vo:'spread',co:'keep',tx:'arp',bpm:66,mi:1,
 o:['Major sevenths, minor ninths, elevenths, and often a church mode. A sharp little tone sits beside a tone of the chord and does not resolve.','The bass still likes fifths, so a tonal plan shines through. Above it, the chords have two or three tones more than they need.','Common tones stay on top like a bell while the ground changes.','Fog. The colors are rich, but every edge is drawn with a fine pen. Leading tones are rare.'],
 gen(k,mi,n,r,c={}){const T=pick([[[0,'m9'],[5,'9'],[0,'m9'],[7,'m7'],[3,'M9'],[8,'M7'],[5,'m9'],[7,'m7']],[[0,'M7'],[9,'m9'],[2,'m9'],[7,'m9'],[5,'M9'],[4,'m7'],[9,'9'],[2,'m11']],[[0,'M9'],[7,'m9'],[0,'9'],[5,'M9'],[10,'L'],[3,'M9'],[8,'LM'],[7,'m7']],[[0,'m7'],[10,'M'],[8,'M7'],[7,'m7'],[5,'m9'],[3,'LM'],[2,'h'],[1,'LM']]],r),q=n<8&&r()<.5?4:0,o=[];for(let i=0;i<n;i++){const[a,b]=T[(i+q)%8];o.push(ch(k+a+(i>=8?pick([0,0,3],r):0),b,'',k))}if(r()<.4)for(let i=0;i<Math.min(4,n);i++)o[i].b=mod(k,12);o[n-1]=c.open?ch(k+7,'m9','v⁹',k,{w:'a dominant without a leading tone'}):ch(k,mi?'m9':'M9','I⁹',k,{w:'the end is a ninth chord, and it is at rest'});return o}},
strav:{n:'Igor Stravinsky',g:'New order',l:'Two chords at once, and they stay like a wall',vo:'as',co:'keep',tx:'pulse',bpm:108,mi:0,
 o:['Simple chords on top of each other that do not belong together: a triad above, a seventh chord below, a half step, a tritone or a third apart.','They do not go on, they stand. Then another block is set beside them, with a cut. Later the first one returns, a little longer or shorter.','Within a block everything stays. At the cut everything changes.','Transitions. The music is made as if with scissors, and the accents tell you where you are, not the harmony.'],
 gen(k,mi,n,r,c={}){const mk=(a,qa,b,qb,x)=>{const lo=Q[qa].q.map(y=>43+mod(a-7,12)+y).filter((y,i,l)=>i<4),hi=Q[qb].q.map(y=>60+mod(b,12)+y),A=[...new Set([...lo,...hi])].sort((p,q)=>p-q);return{v:A,p:[...new Set(A.map(y=>mod(y,12)))],s:`${nm(rootName(mod(b,12),k,0))}${Q[qb].t} + ${nm(rootName(mod(a,12),k,0))}${Q[qa].t}`,f:x,t:mod(k,12),b:null,w:'two chords at the same time. Each of them is simple'}},B=[mk(k+pick([0,4],r),'M',k+pick([1,3,6,11],r),pick(['7','M'],r),'block 1'),mk(k+pick([5,8,2],r),'m',k+pick([4,6,10],r),pick(['M','m'],r),'block 2'),mk(k+7,'M',k+pick([8,1,3],r),'M','block 3')],o=[];let z=0;while(o.length<n){const l=pick([1,2,2,3],r);for(let i=0;i<l&&o.length<n;i++)o.push({...B[z]});z=z?pick([0,0,3-z],r):pick([1,1,2],r)}o[n-1]={...B[0]};return o}},
bartok:{n:'Bartók',g:'New order',l:'Poles instead of fifths, major and minor in one chord',vo:'wide',co:'move',tx:'pulse',bpm:104,mi:0,
 o:['A chord with the major and the minor third together, fourths on top of each other, and scales of alternating half and whole steps.','After Ernő Lendvai, C, E flat, F sharp and A can stand for each other, and all four are home. The same holds for the two other groups of four. Not everybody agrees that Bartók thought like this, but it is a wonderful tool.','The voices love contrary motion, as in a mirror. Tones that stay are rather a drone.','The leading tone cadence of the nineteenth century, and sweetness.'],
 gen(k,mi,n,r,c={}){const F=[[0,'home'],[5,'the subdominant side'],[7,'the dominant side']],o=[],pl=pick([[0,0,1,2],[0,1,2,0],[0,2,1,2],[0,1,0,2]],r);let last=-1;for(let i=0;i<n;i++){let f=pl[i%4];if(i===n-1)f=c.open?2:0;if(i===n-2&&!c.open)f=2;let x;do x=mod(k+F[f][0]+3*Math.floor(r()*4),12);while(x===last);if(i===0||i===n-1&&!c.open)x=mod(k,12);last=x;const q=i===n-1?'X':pick(['X','X','q4','M','m','X','q3'],r);o.push(ch(x,q,F[f][1],k,{w:`${F[f][1]}: ${['its four poles are','its four poles are','its four poles are'][f]} three half steps apart from each other`}))}return o}},
schoen:{n:'Schoenberg',g:'New order',l:'Small sets of tones, and in the end all twelve',vo:'wide',co:'move',tx:'comp',bpm:80,mi:0,atonal:1,
 o:['Fourths on top of each other, triads with a foreign tone, and small groups of tones that are used like a motive. Later, a row of all twelve tones.','What comes next is decided by the family. The same set returns transposed, upside down, or as a melody.','No tone is repeated too early. When a new chord comes, it brings the tones that have not been heard.','Octaves, and everything that sounds like a key by accident. But his own Theory of Harmony is one of the best books on tonal harmony.'],
 gen(k,mi,n,r){const o=[];if(r()<.3){const b=k+pick([2,4,0],r);for(let i=0;i<n;i++)o.push(ch(b+pick([0,1,-1,6,5,-4],r)+(i?0:0),pick(['q4','q5','q4'],r),'fourths',k,{w:'only fourths, so no tone is the root'}))}else{const S=pick([[0,1,4],[0,1,6],[0,1,5],[0,2,6],[0,3,4]],r);/* a row: four groups of three, as many of the same family as possible */let row=null;for(let t=0;t<400&&!row;t++){const free=new Set(Array.from({length:12},(_,i)=>i)),g=[];for(let j=0;j<4;j++){let ok=null;const st=Array.from({length:24},(_,i)=>i).sort(()=>r()-.5);for(const z of st){const p=S.map(x=>mod(z<12?z+x:z-x,12));if(p.every(x=>free.has(x))){ok=p;break}}if(!ok)break;ok.forEach(x=>free.delete(x));g.push(ok)}if(g.length===4)row=g}if(!row){const a=Array.from({length:12},(_,i)=>i).sort(()=>r()-.5);row=[0,3,6,9].map(i=>a.slice(i,i+3))}for(let i=0;i<n;i++){const z=Math.floor(i/4),tr=[0,5,7,2,9,1,6,3][z%8],inv=z%2,g=row[inv?3-i%4:i%4].map(x=>mod(inv?-x+tr:x+tr,12)),nx=row[inv?3-(i+1)%4:(i+1)%4].map(x=>mod(inv?-x+tr:x+tr,12)),p=i%2||r()<.6?g:[...g,nx[0]];o.push({p,s:`(${prime(p)})`,f:'',t:k,b:null,w:`the family ${prime(g)}${i%4===3?'. With it, all twelve tones have been heard':''}`})}}return o}},
hinde:{n:'Paul Hindemith',g:'New order',l:'He weighs the chords, and draws a line of tension',vo:'open',co:'move',tx:'block',bpm:76,mi:0,
 o:['Every chord is allowed. In <i>The Craft of Musical Composition</i> he puts them into groups: without and with seconds, without and with a tritone.','The composer plans how the tension rises and falls. He called it harmonic fluctuation. The roots follow a series that he derived from the overtones: the fifth is the closest relative, the tritone the farthest.','Two good outer voices are more important than connecting tones.','Beginning and ending without a clear, open sound. After all the tension stands a triad or a bare fifth.'],
 gen(k,mi,n,r,c={}){const G=[['M','m','5'],['f3','s','q3','s2'],['M9','m9','a9','q4','69'],['L','mM','h','9'],['b9','X','alt','LM']],S=[7,5,9,4,3,8,2,10],o=[];let x=mod(k,12);const top=.55+r()*.25;for(let i=0;i<n;i++){const u=i/(n-1||1),t=u<top?u/top:(1-u)/(1-top),g=Math.min(4,Math.round(t*4)),q=pick(G[g],r);o.push(ch(x,q,`tension ${g+1} of 5`,k,{w:`tension ${g+1} of 5 in the plan`}));x=mod(x+S[Math.min(7,Math.floor(r()*r()*3+t*5))],12)}o[0]=ch(k,mi?'m':'f3','tension 1 of 5',k);o[n-1]=c.open?ch(k+7,'s','tension 2 of 5',k):ch(k,'M','tension 1 of 5',k,{w:'the end is a major triad, clear and at rest'});return o}},
varese:{n:'Edgard Varèse',g:'New order',l:'Masses of sound that hang in space',vo:'as',co:'move',tx:'syn',bpm:66,mi:0,atonal:1,
 o:['Great sevenths, minor ninths and tritones, spread over many octaves. Not a chord for the ear that looks for roots, but a body with height, weight and edges.','A mass stands still and is hammered, again and again. Then it collides with another one, or it grows outwards from the middle, up and down at the same time.','In one mass nothing moves. Between two masses nothing stays.','The octave, and everything that leads. He spoke of planes, projection and attraction, as an engineer or an astronomer does.'],
 gen(k,mi,n,r,c={}){const o=[];let m=58+mod(k,12)-5;while(o.length<n){const I=pick([[11,13],[13,11],[6,11],[11,6],[13,6]],r);let lo=m,hi=m+pick([1,6,11],r);const V0=[[lo,hi]],g=pick([2,3,2],r);for(let i=1;i<=g;i++){const a=[...V0[i-1]];lo-=I[i%2];hi+=I[(i+1)%2];if(lo>=28)a.unshift(lo);if(hi<=98)a.push(hi);V0.push(a)}const rep=pick([0,1,2],r),L=r()<.6?V0:[V0.at(-1),V0.at(-1),...(rep?[V0.at(-1)]:[])];for(const v of L)if(o.length<n)o.push({v:[...v],p:[...new Set(v.map(x=>mod(x,12)))],s:`${v.length} tones, ${Math.round((v.at(-1)-v[0])/1.2)/10} octaves`,f:L===V0?'it grows':'it stands',t:mod(k,12),b:null,w:L===V0?'the mass grows, below and above by great sevenths, minor ninths and tritones':'the same mass, once more. In between, only the loudness changes'});m=48+Math.floor(r()*22)}return o}},
xen:{n:'Iannis Xenakis',g:'New order',l:'A sieve lets some tones through, and they become a scale without octaves',vo:'as',co:'keep',tx:'comp',bpm:88,mi:0,atonal:1,
 o:['Tones that a sieve has let through. A sieve is a rule such as: every third key, and also every fourth one that begins at two. The result is a scale that does not repeat at the octave, so each register has a character of its own.','A chord is a handful of neighbors in the sieve. It climbs, sinks, opens and closes, and it is played as a block.','The sieve stays. Because of it, everything sounds related, although nothing returns.','The octave as the measure of all things, and every quotation of a key.'],
 gen(k,mi,n,r,c={}){const A=pick([[[5,0],[7,3],[11,1]],[[4,1],[7,0],[9,4]],[[5,2],[8,0],[8,7]],[[6,0],[7,2],[11,5]]],r),off=mod(k,12),S=[];for(let x=34;x<92;x++)if(A.some(([m,q])=>mod(x-off,m)===q))S.push(x);const o=[];let i=Math.floor(S.length*.35),w=4;for(let j=0;j<n;j++){const v=S.slice(i,i+w);o.push({v,p:[...new Set(v.map(x=>mod(x,12)))],s:`${w} from the sieve`,f:'',t:off,b:null,w:`${w} neighbors in the sieve ${A.map(([m,q])=>`${m} at ${q}`).join(', ')}`});i=Math.max(0,Math.min(S.length-7,i+pick([-4,-2,-1,1,2,3,5],r)));w=Math.max(3,Math.min(7,w+pick([-1,0,1,1],r)))}return o}},
schill:{n:'Joseph Schillinger',g:'New order',l:'Divide the octave evenly, and let one structure travel',vo:'spread',co:'keep',tx:'syn',bpm:100,mi:0,
 o:['Any structure, planned like a machine part: a triad, a seventh chord, or layers of several structures, which he called strata.','Inside of a key, the roots move in three cycles: by thirds, by fifths and by sevenths, that is, by steps, and the composer decides on the pattern of the three. Outside of a key, they divide the octave into two, three, four, six or twelve equal parts.','The voices exchange their functions like a clock: the root becomes the third, the third the fifth, the fifth the root. Then they hardly have to move.','Inspiration as an excuse. The pattern comes first, and the ear chooses among the results. Berklee began as Schillinger House.'],
 gen(k,mi,n,r,c={}){const o=[];if(r()<.5){const d=pick([6,4,3,2,8,9],r),q=pick(['M','m','9','M7','m7','X','69'],r),q2=r()<.4?pick(['m9','7s','S'],r):q;for(let i=0;i<n;i++)o.push(ch(k+d*i+(Math.floor(i*Math.min(d,12-d)/12)%2?1:0)*(n>8?1:0),i%2?q2:q,`${12/Math.min(d,12-d)} equal parts`,k,{w:`the octave in ${12/Math.min(d,12-d)} equal parts, and the structure travels from one to the next`}))}else{const sc=mi?MI:MA,C={C3:-2,C5:-4,C7:-6},L=pick([['C5','C5','C3'],['C3','C5','C7'],['C5','C7','C3','C5'],['C3','C3','C5']],r);let x=0;for(let i=0;i<n;i++){const d=sc[mod(x,7)],t=mod(sc[mod(x+2,7)]-d,12)===4,f=mod(sc[mod(x+4,7)]-d,12),s7=mod(sc[mod(x+6,7)]-d,12);o.push(ch(k+d,f===6?'h':t?(s7===11?'M7':'7'):'m7',L[i%L.length]==='C5'?'then a fifth':L[i%L.length]==='C3'?'then a third':'then a step',k,{w:`the pattern of the cycles is ${L.join(', ')}`}));x+=C[L[i%L.length]]}}if(!c.open)o[n-1]=ch(k,mi?'m9':'69','home',k);return o}},
partch:{n:'Harry Partch',g:'Number',l:'Harmonics up to eleven, and the same thing upside down',vo:'close',co:'keep',tx:'strum',bpm:84,mi:0,tn:1,
 o:['Two families of six tones, in pure ratios up to the number eleven. An otonality is built upwards from one tone, as in the overtones. A utonality is its mirror image.','Each tone belongs to several of these chords. One goes from chord to chord over such a common tone, and the diamond of all ratios is the map.','One tone stays exactly, to the last cent. The others slip by intervals that no piano has.','Equal temperament. He built his own instruments, because no existing one could play this. The score shows the nearest keys, and Csound plays the real pitches.'],
 gen(k,mi,n,r,c={}){const E=[[0,0],[7,2],[4,-13.7],[10,-31.2],[5,-2],[8,13.7]],o=[];let u=0,e=0;for(let i=0;i<n;i++){const[x,j]=E[e];o.push(ch(k+x,u?'U':'O',u?'utonality':'otonality',k,{j,w:u?'six ratios with a common tone above them, the mirror of the overtones':'the harmonics 1, 3, 5, 7, 9 and 11 above one tone'}));if(r()<.55)u=1-u;e=pick([0,1,2,3,4,5],r)}o[0]=ch(k,'O','otonality',k,{j:0});o[n-1]=ch(k,'O','otonality',k,{j:0,w:'home, and in pure tuning a seventh chord can be a place of rest'});return o}},
pend:{n:'Penderecki',g:'New order',l:'Bands of half steps, a sigh, a tritone, and once a pure chord',vo:'as',co:'move',tx:'long',bpm:46,mi:0,atonal:1,
 o:['In the early works, all half steps between two tones at once: a cluster, a band of sound. Since the middle of the seventies, melodies and chords out of half steps and tritones, close to late romantic music.','A band grows wider, gets narrow, moves to another place, or stops. Later the music sinks by half steps, slowly, as if it carried something.','In a cluster nobody can hear a single voice. What stays is the place and the width.','Everything ordinary, until the last moment. <i>Polymorphia</i> ends with a chord of C major, and after all those bands it sounds like nothing that you have ever heard.'],
 gen(k,mi,n,r,c={}){const o=[],late=r()<.45;let m=mod(k,12)+pick([48,60],r);if(late){let x=k;for(let i=0;i<n;i++){const u=pick([0,1,2],r);o.push(u===0?ch(x,'mM','',k,{w:'a minor chord with a sharp half step in it'}):u===1?{p:[x,x+1,x+6].map(y=>mod(y,12)),b:mod(x,12),s:`${nm(rootName(x,k,1))} (016)`,t:k,f:'half step and tritone',w:'a half step and a tritone'}:ch(x,'m','',k));x+=pick([-1,-1,6,5],r)}}else for(let i=0;i<n;i++){const w=pick([3,4,5,6,7],r),g=pick([1,1,1,2],r);m=Math.max(38,Math.min(74,m+pick([-11,-5,-1,0,1,6,13],r)));const v=[];for(let j=0;j<Math.min(7,w);j++)v.push(m+j*g);if(r()<.35)v.push(m+24+pick([0,1],r),m+25+pick([0,1],r));o.push({v:[...new Set(v)].sort((a,b)=>a-b),p:v.map(x=>mod(x,12)),s:g===1?`${v.length} half steps`:'whole steps',f:'a band',t:k,b:null,w:g===1?'a cluster: every key between its two ends':'a band of whole steps, a little lighter'})}if(!c.open)o[n-1]=ch(k,'M','the pure chord',k,{w:'and then a triad, as if somebody had opened a window'});return o}},
ligeti:{n:'Ligeti',g:'New order',l:'A cloud with one clear interval in it, or triads that lead nowhere',vo:'as',co:'keep',tx:'long',bpm:54,mi:0,atonal:1,
 o:['Two worlds. In the sixties a dense net of voices, in which now and then a simple interval lights up. In the eighties major and minor triads, seventh chords and fifths, but without a key.','In the net, one voice after the other moves by a single step, and nobody notices the change. In the late pieces a chord goes to a neighbor that shares two or three tones with it.','Almost all tones stay. One moves. This is the secret of both worlds.','Cadences. If two chords sound like dominant and tonic, the next one takes it back.'],
 gen(k,mi,n,r,c={}){const o=[];if(r()<.5){let v=pick([[0,1,2,3,5],[0,1,3,4,5],[2,3,4,5,6],[0,2,3,4,5]],r).map(x=>x+60+mod(k,12)-(k>6?12:0)),goal=pick([[-3,0,2,7,9],[-5,0,2,3,7],[-7,0,5,7,12]],r).map(x=>x+60+mod(k,12)-(k>6?12:0));for(let i=0;i<n;i++){o.push({v:[...v],p:v.map(x=>mod(x,12)),s:`(${prime(v)})`,f:'the net',t:k,b:null,w:i?'one or two voices have moved, all others wait':'a dense beginning'});for(let z=0;z<Math.max(1,Math.ceil(12/n));z++){const D=v.map((x,j)=>goal[j]-x),j=D.map(Math.abs).indexOf(Math.max(...D.map(Math.abs)));if(D[j])v[j]+=Math.sign(D[j])*Math.min(2,Math.abs(D[j]));else if(i<n-1&&z===0){const q=Math.floor(r()*5);v[q]+=pick([-1,1],r)}}v=[...v].sort((a,b)=>a-b)}o[n-1].w='the net has opened, and a simple interval stands in the light';return o}
 let x=mod(k,12),m=0;const q=pick([['M','m'],['M7','m7']],r);for(let i=0;i<n;i++){o.push(ch(x,q[m],'no function',k,{w:'a chord that everybody knows, in a sentence that nobody knows'}));const mv=pick(m?[[8,0],[3,0],[0,0],[1,0]]:[[4,1],[9,1],[0,1],[11,1]],r);x=mod(x+mv[0],12);m=mv[1]}return o}},
reich:{n:'Steve Reich',g:'Pulse',l:'One chord stays, and the ground under it changes',vo:'close',co:'keep',tx:'pulse',bpm:192,mi:0,
 o:['Chords out of stacked fifths and fourths: ninths, elevenths, six tones of one scale. Dominants with a leading tone are rare.','A chord can stay for minutes. Then the bass moves, and the same upper tones suddenly belong to another key. <i>Music for 18 Musicians</i> stands on a cycle of eleven chords.','In the upper voices almost everything stays. A new key signature comes with one single new tone.','The clear answer to the question which tone is the root.'],
 gen(k,mi,n,r){const o=[];let x=mod(k+(mi?3:0),12);const off=[[0,'f5'],[-7,'f5'],[-3,'f5'],[-10,'f5']];while(o.length<n){const B=[0,...[5,9,2].sort(()=>r()-.5)],h=pick([2,2,1],r);for(let j=0;j<pick([2,3],r)&&o.length<n;j++)for(let z=0;z<h&&o.length<n;z++){const b=mod(x+B[j],12);o.push({r:x,q:'f5',b,f:z?'the same again':j?'the same tones, a new ground':'fifths',t:mod(k,12),w:j?'above, nothing has changed. Only the bass has moved':'five tones in fifths'})}x=mod(x+pick([7,5,7,2],r),12)}return o}},
glass:{n:'Philip Glass',g:'Pulse',l:'Simple triads, a turn of a half step, and again from the beginning',vo:'close',co:'keep',tx:'glass',bpm:112,mi:1,
 o:['Triads and seventh chords, the simplest words that harmony has.','A short circle of three to five chords that is repeated many times. In the famous one from <i>Einstein on the Beach</i>, one chord belongs to two keys, and with it the music slips from F minor to E major.','Of three tones, one or two stay, and the others move by a step. The arpeggio makes this audible.','Surprise by density. What changes is the length, by one more figure or one less.'],
 gen(k,mi,n,r){const L=n%5===0?5:n%3===0?3:4,o=[ch(k,mi?'m':'M','the first chord',k)];let x=mod(k,12),m=mi?1:0;for(let i=1;i<L;i++){const T=(m?[[8,0,'a major third down'],[3,0,'a minor third up'],[5,1,'a fourth up'],[10,0,'a whole step down'],[7,1,'a fifth up']]:[[9,1,'a minor third down'],[4,1,'a major third up'],[5,0,'a fourth up'],[7,0,'a fifth up'],[2,1,'a whole step up'],[8,0,'a major third down']]).filter(t=>{const y=mod(x+t[0],12);return!o.some(c=>c.r===y)&&(i<L-1||[1,11,7,5,10,8].includes(mod(y-k,12)))}),t=pick(T.length?T:[[7,0,'a fifth up']],r);x=mod(x+t[0],12);m=t[1];const half=[1,11].includes(mod(x-k,12));o.push(ch(x,m?'m':'M',t[2],k,{w:i===L-1?(half?'the last chord of the circle lies a half step beside the first one, and so the return is a small shock':'the last chord of the circle leads back to the first one'):`${t[2]}, and at least one tone stays`}))}return Array.from({length:n},(_,i)=>({...o[i%L]}))}},
berklee:{n:'Berklee: jazz harmony',g:'Jazz',l:'Two, five, one, and all the side roads',vo:'d2',co:'keep',tx:'comp',bpm:132,mi:0,
 o:['Seventh chords with tensions. Each has a function in the key, and a scale of its own.','II, V, I. The dominant may be replaced by the one a tritone away, each step may have its own dominant, and from the parallel minor key one borrows IV minor, ♭VII and ♭VI.','The third and the seventh are the guide tones. When the root falls by a fifth, one of them stays, and the other one falls by a step.','Tensions that hide the guide tones, and close intervals that lie too low.'],
 ...gram(BM,Bm,{start:['I^M7 I^M7 I^69 ii^m9','i^m69 i^m9'],full:[['ii^m9 V^13 I^M7','ii^m7 bII^L I^69','iv^m69 bVII^L I^M7','ii^m9 V^alt I^69'],['ii^h V^alt i^m69','bVI^M7 V^alt i^m9','iv^m9 bII^L i^m69']],half:[['ii^m7 V^13','II^13','ii^m9 V^alt'],['ii^h V^alt','bVI^L V^alt']]})},
hancock:{n:'Herbie Hancock',g:'Jazz',l:'Colors that stay, then the whole room is moved',vo:'d24',co:'slide',tx:'syn',bpm:112,mi:1,
 o:['Suspended ninth chords, minor elevenths, Lydian chords. Chords on a bass that is not their root.','A color stays for two or four measures. Then it is moved as a whole, often by a minor third or a whole step. There is no dominant that asks for it.','The shape of the hand stays the same, as in Debussy, and the top voice makes a small melody out of it.','The explanation. If one could guess the next chord, it is not the right one yet.'],
 gen:(k,mi,n,r)=>fromJazz('herbie',k,mi,n,r)},
corea:{n:'Chick Corea',g:'Jazz',l:'Fourths, quick feet, and the sun of Spain',vo:'quart',co:'move',tx:'syn',bpm:152,mi:1,
 o:['Voicings in fourths, minor elevenths, Lydian chords, and suspended chords with a flat ninth.','The Phrygian step: a chord a half step above home. The cadence that runs down in minor, i, ♭VII, ♭VI, V. In between a quick two, five, one.','The hands jump, so nothing has to stay. The rhythm holds everything together.','Heavy chords. There is always air between the tones.'],
 gen:(k,mi,n,r)=>fromJazz('chick',k,mi,n,r)},
coltrane:{n:'John Coltrane',g:'Jazz',l:'Three keys at the corners of a triangle',vo:'rootl',co:'keep',tx:'comp',bpm:176,mi:0,
 o:['Major seventh chords and the dominants that lead to them, each one only for half a measure or a measure.','Three keys, a major third apart, divide the octave into equal parts. Between two of them stands the dominant of the next one. So the way from two to one becomes a journey through all three.','The step from a tonic to the next dominant is a minor third up, and at least one tone stays. The fast fingers follow them.','Rest. Later he went the other way, to one chord that lasts for half an hour.'],
 gen(k,mi,n,r,c={}){const T=pick([[0,8,4],[0,4,8]],r),o=[];let i=0;const st=pick([0,1,2],r);while(o.length<n){const a=T[(st+i)%3];if(r()<.25&&o.length+3<=n)o.push(ch(k+a+2,'m7','ii⁷',mod(k+a,12)));if(o.length<n)o.push(ch(k+a+7,'13','V',mod(k+a,12),{w:'the dominant of one of the three keys'}));if(o.length<n)o.push(ch(k+a,pick(['M7','M9'],r),'I',mod(k+a,12),{w:'one corner of the triangle. The next one is a major third away'}));i++}if(!c.open){o[n-3]&&(o[n-3]=ch(k+2,mi?'h':'m9','ii',k));o[n-2]=ch(k+7,'13','V',k);o[n-1]=ch(k,mi?'m9':'M9','I',k)}return o}},
metheny:{n:'Pat Metheny',g:'Jazz',l:'Plain triads over another bass, and a wide sky',vo:'open',co:'keep',tx:'strum',bpm:138,mi:0,
 o:['Major triads, most of them over a bass that is not their root. Ninths beside the root, suspended chords, and major sevenths.','The bass walks its own way under chords that hardly change. From the parallel minor key come ♭VI and ♭VII, and with them the horizon opens.','One tone rings through all the chords, like an open string of the guitar.','The blues cadence and the thick chord. Most of it can be sung.'],
 ...gram(MT,Mt,{start:['I^a9 I','i^m9'],full:[['IV@V I^a9','bVI^M7 bVII^a9 I^a9','ii^m9 IV@V I','IV^a9 IV@V I^a9'],['bVI^M7 bVII^a9 i^m9','iv^m9 bVII^7s i^m9','iv^m9 v^m7 i^m9']],half:[['IV@V','I@III IV^a9','IV^a9 V@IV'],['iv^m9','bVI^M7 bVII^a9','bIII@V bVI^M7']]})},
mclaugh:{n:'John McLaughlin',g:'Jazz',l:'Bright triads over a foreign bass, and odd numbers',vo:'open',co:'move',tx:'arp',bpm:150,mi:1,num:5,
 o:['Triads and arpeggios over a bass that does not belong to them, chords with a raised ninth, drones, and scales that he calls synthetic.','A figure of the guitar turns in five, seven, ten or nineteen. The chord is moved by a minor third, a half step or a tritone, and the figure stays the same.','The figure is the connection. Inside of it, an open string often goes on ringing.','The simple meter, and harmony that rests. Rest comes from the other side, from the raga, when one tone is held for minutes.'],
 gen(k,mi,n,r,c={}){const o=[],S=pick([[0,3,6,9],[0,1,0,10],[0,6,1,7],[0,3,1,10],[0,8,6,5]],r),B=pick([[0,2],[1,0],[6,0],[4,10]],r);for(let i=0;i<n;i++){const z=Math.floor(i/2)%4,x=k+S[z],u=pick([0,0,1,2,3],r);if(i%8===7&&!c.open||u===3&&i%4===0)o.push(ch(k,'s9','the drone',k,{w:'major and minor third together, over the low string'}));else if(u===2)o.push(ch(x,mi?'mM':'LM','',k));else o.push(ch(x+B[i%2],'M','a triad over a foreign bass',k,{b:mod(x+(i%2?0:B[1]),12),w:'above a plain triad, below a tone that contradicts it'}))}o[n-1]=c.open?ch(k+1,'M','♭II over home',k,{b:mod(k,12)}):ch(k,mi?'m11':'s9','home',k);return o}},
pop:{n:'Song and film loops',g:'Song',l:'Four chords, and everybody sings along',vo:'close',co:'keep',tx:'strum',bpm:96,mi:0,
 o:['The triads of the key, IV minor and ♭VII as borrowed light, and inversions that let the bass walk.','Four chords in a circle, which can begin at any place. IV goes straight home, without a dominant. In minor, ♭VI and ♭VII lift everything.','The right hand stays in one place, and one or two tones ring through all four chords.','The leading tone in minor, which sounds like church.'],
 gen(k,mi,n,r,c={}){const L=pick(mi?['i bVI bIII bVII','i bVII bVI bVII','i iv bVI v','i bIII bVII IV','bVI bVII i i']:['I V vi IV','vi IV I V','I iii IV iv','I V@VII vi I@V','IV I@III ii^m7 V^7s','I bVII IV I'],r).split(' ');const o=Array.from({length:n},(_,i)=>rom(L[i%4],k));if(n>=8&&!mi&&r()<.4)o[n-2]=rom('iv',k);if(!c.open)o[n-1]=rom(mi?'i':'I',k);return o}}};
const HQ={maj9:'M9',69:'69',lyd:'LM',m9:'m9',m11:'m11',m6:'m69',13:'13','7b9':'b9',alt:'alt',lydom:'L',sus:'S',susb9:'Sb',hd:'h',dim:'o7'};
const fromJazz=(w,k,mi,n,r)=>{const F=jazz(w,mod(k,12),!!mi,'AB',Math.floor(r()*1e5)+1).map(b=>b[0]),a=n<=4?Math.floor(r()*3)*4:0;return Array.from({length:n},(_,i)=>{const c=F[(a+i)%16],o={r:mod(c.r,12),q:HQ[c.q],f:'',t:mod(k,12)};if(c.b!=null)o.b=mod(c.b,12);return o})};
export const IDS=Object.keys(V);
/* what can stand in a vocabulary at all: for the melody, and for "another chord" */
export function words(id,k,mi){const v=V[id],o=new Map,add=c=>{const x=(c.q||'')+c.r+'/'+(c.b??'');if(c.q&&!o.has(x))o.set(x,c)};if(v.maj)for(const t of Object.keys(mi?v.min:v.maj))add(rom(t,k));else for(let s=0;s<14;s++)v.gen(k,mi,8,rng(id,s,'words')).forEach(add);return[...o.values()]}
/* how one chord goes to the next, as a number and as a sentence */
export const common=(a,b)=>{const B=pcs(b);return[...new Set(pcs(a))].filter(x=>B.includes(x))};
const ORD=['','a half step up','a whole step up','a minor third up','a major third up','a fourth up','a tritone','a fifth up','a major third down','a minor third down','a whole step down','a half step down'];
export const move=(a,b)=>a.r!=null&&b.r!=null&&a.q&&b.q?ORD[mod(b.r-a.r,12)]:'';
/* ---- how a progression travels ---- */
export const PATH={stay:['It stays in its key','One home from the first chord to the last.'],pivot:['It modulates with a common chord','In the middle, a chord appears that lives in both keys. When it goes on, one is already somewhere else.'],third:['It steps to a key a third away','No preparation. The new key shares one or two tones with the old one, and the light changes.'],enh:['It turns on a chord with two meanings','A diminished seventh chord or an augmented sixth sounds the same in several keys. One hears it in the old key, and it answers in the new one.'],wander:['It wanders','Vagrant harmonies: chords that belong to nobody lead from one place to the next, and there is no way back.'],morph:['It turns into another vocabulary','It begins in the first language and ends in the second one. In between, both speak, and the common tones hold them together.']};
export function compose(o){/* {v,v2,key,mi,n,path,seed} */const r=rng(o.seed,o.v,o.key,o.mi,o.path,'c'),n=o.n,A=V[o.v],k=o.key,mi=o.mi?1:0;if(o.path==='morph'&&o.v2&&o.v2!==o.v)return morph(o,r);if(o.path==='stay'||n<8||A.atonal)return phrase(A,k,mi,n,r);
 const S=n/4,T=[];let t=k,m=mi;for(let i=0;i<S;i++)T.push([k,mi]);if(o.path==='wander'){for(let i=1;i<S;i++){t=mod(t+pick([1,3,4,6,8,9,11,2],r),12);if(r()<.35)m=1-m;T[i]=[t,m]}}else{const near=mi?[[3,0],[7,1],[5,1]]:[[7,0],[9,1],[5,0]],[d,q]=o.path==='pivot'?pick(near,r):o.path==='third'?[pick([3,4,8,9],r),mi]:[pick([1,3,6,11,4],r),mi],from=S>2?1:1,to=S>2?S-1:S;for(let i=from;i<to;i++)T[i]=[mod(k+d,12),q]}
 const out=[];for(let i=0;i<S;i++){const[a,b]=T[i],nx=T[i+1],turn=nx&&(nx[0]!==a||nx[1]!==b),P=A.gen(a,b,4,r,{open:i<S-1&&!turn});P.forEach(c=>c.t=a);if(turn)P.splice(2,2,...link(o.path,a,b,nx[0],nx[1],r,A,P[1]));if(i&&(T[i-1][0]!==a||T[i-1][1]!==b)){P[0].key=[a,b]}out.push(...P)}return out}
const phrase=(A,k,mi,n,r)=>{if(n<=8||!A.fun)return A.gen(k,mi,n,r);const o=[];for(let i=0;i<n;i+=8)o.push(...A.gen(k,mi,8,r,{open:i+8<n&&(i/8)%2===0}));return o};
const TRI={M:1,m:1,7:1,M7:1,m7:1};
function link(path,a,mi,b,mj,r,A,was){const V7=x=>A.g==='Jazz'?ch(x+7,'S','V⁹sus',x):ch(x+7,'7','V⁷',x);if(path==='pivot'){const D=(k,m)=>(m?[[0,'m'],[3,'M'],[5,'m'],[7,'m'],[8,'M'],[10,'M']]:[[0,'M'],[2,'m'],[4,'m'],[5,'M'],[7,'M'],[9,'m']]).map(([d,q])=>mod(k+d,12)+q),both=D(a,mi).filter(x=>D(b,mj).includes(x)),good=both.map(x=>({r:parseInt(x),q:x.replace(/\d+/,'')})).filter(c=>[2,5,9].includes(mod(c.r-b,12))||both.length<3),c=pick(good.length?good:both.map(x=>({r:parseInt(x),q:x.replace(/\d+/,'')})),r);return[ch(c.r,c.q,'in both keys',a,{w:`the common chord: it lives in the old key and in the new one`,turn:1}),{...V7(b),w:'the dominant of the new key. Now it is decided'}]}
 if(path==='third')return[ch(a+(mi?8:5),'M',mi?'♭VI':'IV',a),ch(a,mi?'m':'M','I',a,{w:'home, and in the next measure home is somewhere else',turn:1})];
 const u=path==='wander'?pick(['o7','+','G','h'],r):pick(['o7','G'],r);if(u==='G')return[ch(b+8,'G','V⁷, or a German sixth',b,{w:'it sounds like a dominant seventh chord of one key, and it goes on as an augmented sixth chord of another one',turn:1}),ch(b,mj?'m':'M','I⁶₄',b,{b:mod(b+7,12),w:'the new home, still standing on its fifth'})];if(u==='+')return[ch(b+7,'+','a vagrant chord',b,{w:'three equal thirds. Each of its tones could be the root, so three keys are open',turn:1}),ch(b+7,'7','V⁷',b)];if(u==='h')return[ch(b+2,'h','a vagrant chord',b,{w:'half diminished: the second step of one key, and an accident in every other one',turn:1}),ch(b+7,'7','V⁷',b)];return[ch(b+11,'o7','°⁷ with two meanings',b,{w:'four equal thirds. Any of the four tones can be the leading tone, and here it is another one than you thought',turn:1}),ch(b+7,'7','V⁷',b)]}
function morph(o,r){const n=o.n,A=V[o.v].gen(o.key,o.mi?1:0,n,r,{open:1}),B=V[o.v2].gen(o.key,o.mi?1:0,n,r),out=[];let last=null;for(let i=0;i<n;i++){const x=i/(n-1),p=x<.22?0:x>.78?1:(x-.22)/.56,t=(i*.618+.31)%1;let c=t<p?{...B[i],from:1}:{...A[i],from:0};if(last&&p>0&&p<1&&!common(last,c).length){const l=(c.from?B:A).filter(y=>common(last,y).length);if(l.length)c={...l[Math.floor(r()*l.length)],from:c.from}}out.push(c);last=c}return out}
/* one chord is exchanged, and its neighbors stay. It prefers relatives: two common tones, one new color */
export function mutate(L,o,seed){const r=rng(seed,'mut'),n=L.length,i=n<3?0:1+Math.floor(r()*(n-2)),a=L[i],W=words(o.v2&&r()<.5?o.v2:o.v,a.t??o.key,o.mi),R=others(L,i,W,o).slice(0,6);if(!R.length)return[i,a];return[i,{...pick(R,r),t:a.t,mut:1}]}
/* which other chords could stand here: judged by the tones they share with both neighbors, and by the bass */
export function others(L,i,W,o){const a=L[i-1],z=L[i+1],me=L[i],id=c=>(c.q||c.s)+c.r+'/'+(c.b??''),sc=c=>{let s=common(me,c).length*.9;for(const x of[a,z])if(x){s+=Math.min(2,common(x,c).length)*.7;const d=mod((bass(c)??0)-(bass(x)??0),12);if([1,2,10,11,5,7].includes(d))s+=.6;if(id(x)===id(c))s-=3}return s};return W.filter(c=>id(c)!==id(me)).map(c=>[sc(c),c]).sort((x,y)=>y[0]-x[0]).map(x=>x[1])}
/* chords under a melody. bars: [[key, weight]] for each place; the vocabulary decides what it may use, and what follows what */
export function under(bars,o){const v=V[o.v],k=o.key,mi=o.mi?1:0,r=rng(o.seed,o.v,'under'),W=words(o.v,k,mi),out=[];const nm_=c=>c.f,G=v.maj?(mi?v.min:v.maj):null,R=new Map;if(G)for(const t in G)R.set(show(t)+rom(t,k).r,t);let last=null,lt=null;bars.forEach((N,i)=>{let B=null,bs=-1e9;for(const c of W){const p=pcs(c),S=Q[c.q].s.map(x=>mod(x+c.r,12));let s=r()*.8;for(const[x,w]of N){const q=mod(x,12);s+=w*(p.includes(q)?1.5:S.includes(q)?.25:-1.7)}const t=R.get(c.f+c.r);if(G&&lt){const e=(G[lt]||[]).find(x=>x[0]===t);s+=e?.9+.2*e[1]:-1.1}else if(last){s+=Math.min(2,common(last,c).length)*.45;if(last.r===c.r&&last.q===c.q)s-=v.g==='Pulse'?-.4:1.1}if(!i&&c.r===mod(k,12))s+=1.6;if(i===bars.length-1)s+=(c.r===mod(k,12)?2.4:0)-(c.b!=null?3:0);if(i===bars.length-2&&v.fun&&mod(c.r-k,12)===7)s+=1.2;if(s>bs){bs=s;B=[c,t]}}last=B[0];lt=B[1];out.push({...B[0]})});return out}
/* ---- voicings. Lowest first. From the close position, a tone is dropped by an octave: the second from above, the third, or two of them ---- */
export const VOX={satb:['Four voices','Soprano, alto, tenor and bass, as a choir sings it and as it is taught in harmony class. The program looks for the way without parallel fifths and octaves.'],close:['Close','All tones as near to each other as possible, inside of one octave.'],open:['Open','Every second tone of the close position moves by an octave. A triad then reaches over more than an octave, and gets air.'],d2:['Drop 2','Take the close position. The second voice from the top drops by an octave. This is the voicing of saxophone sections and of the guitar.'],d3:['Drop 3','The third voice from the top drops by an octave. There is a gap above the lowest tone.'],d24:['Drop 2 and 4','The second and the fourth voice drop. Wide, and very even.'],spread:['Spread','Root and seventh or fifth below in the left hand, the color above in the right hand.'],shell:['Guide tones','Only the third and the seventh over the bass. Two tones say everything.'],rootl:['Without the root','The bass has the root. The hand plays third, fifth or thirteenth, seventh and ninth.'],quart:['In fourths','The tones of the chord and its scale, piled up in fourths.'],clus:['Cluster','Seconds from the scale around the top tone, and it glitters.'],lock:['Locked hands','Four tones close together, and the melody once more an octave lower. Both hands move as one.'],upper:['Upper structure','Below the guide tones, above a simple triad that contains the tensions.'],wide:['Wide','The tones are far away from each other, so that each one is heard alone.'],as:['As it was thought','Where the register belongs to the idea, as in a cluster, the tones stay where they are. Everything else is spread wide.']};
const LIL={1:52,2:51,3:48,4:46,5:46,6:46,7:34,8:41,9:41,10:41,11:41};/* the usual low limits, about. Charts differ from book to book */
const uniq=a=>[...new Set(a)];
function four(c){/* four tones for the voicings of the band: tensions take the place of root and fifth */if(!c.q)return uniq(pcs(c)).slice(0,4);const q=Q[c.q],P=q.q.map(x=>mod(c.r+x,12)),D=q.d.map(x=>+x.replace('*',''));if(P.length<=4)return P;const o=[...P.keys()].sort((a,b)=>({3:9,4:9,7:8,9:6,10:6,11:5,13:7,6:5,5:2,1:1}[D[b]]||0)-({3:9,4:9,7:8,9:6,10:6,11:5,13:7,6:5,5:2,1:1}[D[a]]||0)).slice(0,4);return o.map(i=>P[i])}
const closeAll=(P,lo,hi)=>{const s=uniq(P).sort((a,b)=>a-b),n=s.length,o=[];for(let i=0;i<n;i++)for(let k=0;k<9;k++){const v=[s[i]+12*k];for(let j=1;j<n;j++){let x=s[(i+j)%n]+12*k;while(x<=v[j-1])x+=12;v.push(x)}if(v[0]>=lo&&v.at(-1)<=hi)o.push(v)}return o};
const drop=(v,L)=>{const a=[...v];for(const i of L)if(a.length-i>=0)a[a.length-i]-=12;return a.sort((x,y)=>x-y)};
/* candidates for the upper voices; the bass is separate */
function cand(c,st){const all=uniq(pcs(c)),f=four(c),R=48,T=88;let o=[];const tri=a=>a.length===3?closeAll(a,R-8,T).map(v=>[...v,v[0]+12]):closeAll(a,R-8,T);
 if(st==='close')o=closeAll(all.length>5?f:all.length>4?all.filter(x=>x!==c.r):all,R,81);else if(st==='open')o=all.length<4?closeAll(all,R,T).map(v=>drop(v,[2])):closeAll(f,R,T).map(v=>drop(v,[2,4]));else if(st==='d2')o=tri(f).map(v=>drop(v,[2]));else if(st==='d3')o=tri(f).map(v=>drop(v,[3]));else if(st==='d24')o=tri(f).map(v=>drop(v,[2,4]));else if(st==='lock')o=tri(f).map(v=>[v.at(-1)-12,...v]).map(uniq).map(v=>v.sort((a,b)=>a-b));else if(st==='rootl')o=closeAll(f.length>3&&c.r!=null?uniq([...f.filter(x=>x!==c.r),...(f.includes(c.r)&&c.q&&!Q[c.q].q.some(x=>x===14||x===13||x===15)?[mod(c.r+2,12)]:[])]):all,46,76);
 else if(st==='shell'){if(c.q&&all.length>3){const q=Q[c.q],g=q.q.filter((x,i)=>/^[3467]$/.test(q.d[i].replace('*',''))).map(x=>mod(c.r+x,12));o=closeAll(g.slice(0,2),46,72)}else o=closeAll(all.filter(x=>x!==(c.b??c.r)),46,72)}
 else if(st==='spread'||st==='wide'||st==='as')o=wide(c,all,st);
 else if(st==='quart'){const S=c.q?Q[c.q].s.map(x=>mod(x+c.r,12)):all;const H=c.q?Q[c.q].q.map(x=>mod(x+c.r,12)):all;for(let a=46;a<70;a++){if(!S.includes(mod(a,12)))continue;const v=[a];while(v.length<4){const y=[5,6,4].map(d=>v.at(-1)+d).find(z=>S.includes(mod(z,12)));if(y==null)break;v.push(y)}if(v.length===4&&v.filter(x=>H.includes(mod(x,12))).length>=2)o.push(v)}}
 else if(st==='clus'){const S=c.q?Q[c.q].s.map(x=>mod(x+c.r,12)):all,H=all;for(let a=58;a<80;a++){if(!H.includes(mod(a,12)))continue;const v=[a];let y=a-1;while(v.length<4&&y>a-10){if(S.includes(mod(y,12)))v.unshift(y);y--}o.push(v)}}
 else if(st==='upper'){if(c.q&&all.length>3){const q=Q[c.q],g=q.q.filter((x,i)=>/^[3467]$/.test(q.d[i].replace('*',''))).map(x=>mod(c.r+x,12)).slice(0,2),S=q.s.map(x=>mod(x+c.r,12));for(let t=0;t<12;t++)for(const Y of[[0,4,7],[0,3,7]]){const p=Y.map(x=>mod(t+x,12));if(!p.every(x=>S.includes(x))||t===c.r||p.filter(x=>!g.includes(x)&&x!==c.r&&x!==mod(c.r+7,12)).length<1)continue;for(const l of closeAll(g,48,62))for(const u of closeAll(p,l.at(-1)+2,82))o.push(uniq([...l,...u]).sort((a,b)=>a-b))}}else o=closeAll(all,55,81)}
 if(!o.length)o=closeAll(all,46,84);return o}
function wide(c,all,st){const o=[],P=all.length>5?uniq([...four(c),...all]).slice(0,5):all,R=(a,i)=>{};if(st==='spread'){for(const l of closeAll([c.r??P[0],mod((c.r??P[0])+(c.q&&Q[c.q].q.includes(10)?10:c.q&&Q[c.q].q.includes(11)?11:7),12)],40,60)){if(l[1]-l[0]<7&&l[0]<48)continue;const rest=P.filter(x=>!l.some(y=>mod(y,12)===x));for(const u of closeAll(rest.length?rest.length<2?[...rest,mod((c.r??P[0])+7,12)]:rest:P,Math.max(57,l[1]+3),82))o.push([...l,...u])}return o}
 /* wide: a tone every 4 to 11 half steps */const go=(v,left)=>{if(!left.length){o.push(v);return}if(o.length>260)return;for(const x of left){const a=v.at(-1);let y=a+mod(x-a,12);if(y-a<4)y+=12;if(y>86||y-a>13)continue;go([...v,y],left.filter(z=>z!==x))}};for(const s of P)for(const k of[36,48])if(s+k>=43&&s+k<=58)go([s+k],P.filter(z=>z!==s));return o}
const mud=v=>{let s=0;for(let i=1;i<v.length;i++){const d=v[i]-v[i-1],l=LIL[d];if(l&&v[i]<l)s+=l-v[i]}return s};
export const parallels=(a,b)=>{let n=0;const L=Math.min(a.length,b.length);for(let i=0;i<L;i++)for(let j=i+1;j<L;j++){const x=mod(a[j]-a[i],12),y=mod(b[j]-b[i],12);if(x===y&&(x===7||x===0)&&a[i]!==b[i]&&a[j]!==b[j]&&Math.sign(b[i]-a[i])===Math.sign(b[j]-a[j]))n++}return n};
/* pair the voices of two chords by place from the top */
const dist=(a,b)=>{const A=[...a].reverse(),B=[...b].reverse(),n=Math.max(A.length,B.length);let s=0;for(let i=0;i<n;i++)s+=Math.abs((A[i]??A.at(-1))-(B[i]??B.at(-1)));return s/n*4};
/* L: chords; o: {st, co: keep|move|slide, tops: [key or null], bass: 1, mid} -> [{u: upper voices, b: bass key}] */
export function voicings(L,o){const out=[];let p=null,pb=null,pc=null;const mid=o.mid||66;L.forEach((c,i)=>{const top=o.tops?.[i];if(o.st==='satb'&&!c.v){const x=satb(c,p&&pb!=null?[pb,...p]:null,pc,o,top);out.push({b:x[0],u:x.slice(1)});pb=x[0];p=x.slice(1);pc=c;return}
 let C=c.v?[c.v]:cand(c,o.st);if(top!=null){const x=C.filter(v=>v.at(-1)===top);if(x.length)C=x;else C=C.map(v=>[...v.filter(y=>y<top-1),top])}let B=null,bs=1e9;const d=pc&&c.r!=null&&pc.r!=null?mod(c.r-pc.r+5,12)-5:0;for(const v of C){let s=Math.abs(v.at(-1)-(mid+7))*.12+mud(v)*1.2;if(v[0]<46&&o.bass)s+=(46-v[0])*.5;if(p){const m=dist(p,v),st=v.filter(x=>p.includes(x)).length;if(o.co==='slide'&&pc?.q&&c.q){const e=pc.q===c.q?0:1,w=v.length===p.length&&[d,d+12,d-12].map(y=>Math.max(...v.map((x,j)=>Math.abs(x-p[j]-y))));/* the same shape; between major and minor a voice may be a half step off */s+=w&&Math.min(...w)<=e?0:9;s+=m*.12}else if(o.co==='move'){s+=m*.42+st*5;const up=Math.sign((c.b??c.r??0)-(pc?.b??pc?.r??0));if(Math.sign(v.at(-1)-p.at(-1))===up&&up)s+=1}else s+=m*1.05-st*1.5;s+=Math.max(0,Math.abs(v.at(-1)-p.at(-1))-(o.co==='move'?7:5))*.8}if(s<bs){bs=s;B=v}}
 let b=null;if(o.bass!==0&&!c.v){const x=c.b??c.r??null;if(x!=null){const g=[24,36,48].map(k=>k+x).filter(y=>y>=30&&y<=52&&y<=B[0]);b=g.length?g.sort((y,z)=>Math.abs(y-(pb??40))-Math.abs(z-(pb??40)))[0]:null;if(b!=null&&B[0]===b)B=B.slice(1)}}out.push({u:B,b});p=B;pb=b??pb;pc=c});return out}
/* four voices, all possibilities, and the marks of a strict teacher */
function satb(c,p,pc,o,top){const all=uniq(pcs(c)),bs=c.b??c.r??all[0],inv=c.r!=null&&bs!==c.r,need=all.length>3?(all.length>4?four(c).filter(x=>x!==bs):all.filter(x=>x!==bs||0)):all.filter(x=>x!==bs);const LTn=mod((c.t??0)+11,12),third=c.q&&all.length===3?all[1]:null;let best=null,bv=1e9;for(const b of[24,36,48].map(k=>k+bs).filter(x=>x>=38&&x<=58)){const TT=[],AA=[],SS=[];for(let x=48;x<=81;x++)if(all.includes(mod(x,12))){if(x<=67)TT.push(x);if(x>=54&&x<=74)AA.push(x);if(x>=59)SS.push(x)}for(const t of TT){if(t<b)continue;for(const a of AA){if(a<t||a-t>12)continue;for(const s of SS){if(s<a||s-a>12||top!=null&&s!==top)continue;const v=[b,t,a,s],P=v.map(x=>mod(x,12));let z=0;for(const x of need)if(!P.includes(x))z+=x===mod((c.r??0)+7,12)?2.5:12;const n1=P.filter(x=>x===LTn).length;if(n1>1&&c.q&&/^(M|7|o|o7|h)$/.test(c.q))z+=9;if(third!=null&&P.filter(x=>x===third).length>1&&c.q==='M')z+=inv?2:3.5;if(all.length>3&&P.filter(x=>x===all[3]).length>1)z+=8;if(a===t||s===a)z+=1.5;z+=mud(v)*.5+Math.abs(s-71)*.12+(b<41?.5:0);if(p){z+=parallels(p,v)*22;const mv=v.map((x,j)=>Math.abs(x-p[j]));z+=(mv[1]+mv[2]+mv[3])*(o.co==='move'?.35:.55)+Math.max(0,mv[0]-7)*.8+mv.slice(1).filter(x=>x>(o.co==='move'?7:5)).length*3;const st=[1,2,3].filter(j=>mv[j]===0).length;z+=o.co==='keep'?-st*1.3:o.co==='move'?st*7:0;/* the seventh falls, the leading tone rises */if(pc?.q){const q=Q[pc.q].q;for(let j=1;j<4;j++){const y=mod(p[j]-pc.r,12);if(q.length>3&&(y===10||y===9&&pc.q==='o7')&&all.includes(mod(p[j]-1,12))+all.includes(mod(p[j]-2,12))&&!(v[j]<=p[j]&&p[j]-v[j]<=2))z+=2.5;if(mod(p[j],12)===mod((pc.t??0)+11,12)&&/^(M|7|o7|o)$/.test(pc.q)&&all.includes(mod(p[j]+1,12))&&v[j]!==p[j]+1&&j===3)z+=3}}if(v.slice(1).every((x,j)=>x>p[j+1])&&v[0]>p[0]||v.slice(1).every((x,j)=>x<p[j+1])&&v[0]<p[0])z+=3}if(z<bv){bv=z;best=v}}}}}if(best)return best;const v=wide(c,all,'wide')[0]||closeAll(all,48,80)[0];return[bs+36,...v.slice(-3)]}
/* reads chord symbols: Dm9 | G13 | C/E Am7 | F#dim7 | Bbmaj7#11 */
const LET={C:0,D:2,E:4,F:5,G:7,A:9,B:11};
export function read(t){t=t.trim().replace(/♭/g,'b').replace(/♯/g,'#').replace(/[Δ∆]/g,'maj7').replace(/[øØ]7?/g,'m7b5').replace(/°/g,'dim').replace(/−/g,'-');if(/maj\/min/.test(t)){const x=read(t.replace('maj/min',''));return{...x,q:'X'}}const m=/^([A-G])(b|#)?(.*?)(?:\/([A-G])(b|#)?)?$/.exec(t.replace('6/9','69'));if(!m)throw Error(`I do not understand the chord “${t}”. A chord looks like this: Am, Dm7, G13, F#dim7, Cmaj7#11, C/E.`);const ac=x=>x==='b'?-1:x==='#'?1:0,s=m[3].replace(/[()\s,]/g,''),r=mod(LET[m[1]]+ac(m[2]),12);const T=[[/^$/,'M'],[/^German/,'G'],[/^Italian/,'I'],[/^French/,'F'],[/^fourths5/,'q5'],[/^fourths4/,'q4'],[/^fourths/,'q3'],[/^fifths5/,'f5'],[/^fifths/,'f4'],[/^5add9/,'f3'],[/^(m|-|min)$/,'m'],[/^(dim|o)$/,'o'],[/^(dim7|o7)$/,'o7'],[/^(aug|\+|#5)$/,'+'],[/^(maj7|M7|ma7|j7|maj)$/,'M7'],[/^(maj9|M9|ma9|maj7\/9)$/,'M9'],[/^(maj|M|ma)\d*#11|^lyd/,'LM'],[/^(m|-|min)(maj7|M7)/,'mM'],[/^(m|-|min)7?b5|^(m|-|min)7-5/,'h'],[/^(m|-|min)7$/,'m7'],[/^(m|-|min)(9)$/,'m9'],[/^(m|-|min)(7?\/?11|7?add11)$/,'m11'],[/^(m|-|min)6$/,'m6'],[/^(m|-|min)69$/,'m69'],[/^(m|-|min)(add9|2)$/,'ma9'],[/^6$/,'6'],[/^69$/,'69'],[/^(add9|2|add2)$/,'a9'],[/^(7|9)?sus(b9)$|^7susb9$|^phr/,'Sb'],[/^(9|13)sus4?$/,'S'],[/^7sus4?$/,'7s'],[/^sus2$/,'s2'],[/^sus4?$/,'s'],[/^7(#9|b10)$/,'s9'],[/^7?alt|^7(#5#9|b9b13|#5b9)/,'alt'],[/^9#5|^9\+|^7#5|^7\+|^\+7/,'W'],[/^(7|9|13)(#11|b5)$/,'L'],[/^7b9|^13b9/,'b9'],[/^13$/,'13'],[/^9$/,'9'],[/^7$/,'7'],[/^5$/,'5'],[/^mystic/,'Y'],[/^6#4/,'A6'],[/^otonality/,'O'],[/^utonality/,'U']],q=(T.find(([x])=>x.test(s))||[])[1];if(!q)throw Error(`I do not know the ending “${m[3]}” in “${t}”.`);const b=m[4]?mod(LET[m[4]]+ac(m[5]),12):null;return{r,q,...(b!=null&&b!==r?{b}:{})}}
export const changes=t=>{const o=[];t=t.replace(/ \((German|Italian|French) 6th\)/g,'$1').replace(/ (maj\/min|fourths|fifths|mystic|otonality|utonality)/g,'$1');for(const b of t.split(/[|\n]/).map(x=>x.trim()).filter(Boolean)){if(/^[%\/]$/.test(b)){if(o.length)o.push({...o.at(-1)});continue}for(const x of b.split(/[\s,]+/).filter(Boolean))o.push(read(x))}return o};
