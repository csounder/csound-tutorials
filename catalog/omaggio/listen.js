/* How Csound listens to a voice: eight measurements every hundredth of a second, and what they say about the sounds of speech. Dr.B & Dr.C, December 2026 */
import{readWav,writeWav,render}from'./space.js';
const r3=x=>+x.toFixed(3);
export const EARS=d=>`<CsoundSynthesizer>
; Csound listens to "voice.wav" and writes down what it hears, one hundred times a second.
; The file that it writes is no music: in each block, the first eight samples are eight measurements.
<CsOptions>
-o ears.wav -W --format=24bit
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 441                 ; one hundredth of a second
nchnls = 1
0dbfs  = 1

instr 1
ain    diskin2   "voice.wav", 1
aout   init      0
krms   rms       ain, 60                  ; how loud?
alow   butterlp  ain, 700
amid   butterbp  ain, 1700, 2000
ahigh  butterhp  ain, 3800
ahigh  butterhp  ahigh, 3800
klow   rms       alow, 60                 ; how much below 700 Hz: the vocal cords
kmid   rms       amid, 60                 ; how much in the middle: the mouth
khigh  rms       ahigh, 60                ; how much above 3800 Hz: the hiss
fvox   pvsanal   ain, 1024, 128, 1024, 1
kcen   pvscent   fvox                     ; where is the middle of the spectrum? s is high, m is low
fone   pvsbandp  fvox, 180, 230, 900, 1050
kone   pvscent   fone                     ; near the first formant: is the mouth open?
ftwo   pvsbandp  fvox, 900, 1000, 2700, 3000
ktwo   pvscent   ftwo                     ; near the second formant: oo is dark, ee is bright
kcps, kdb ptrack ain, 1024                ; the melody of the voice
       vaset     krms, 0, aout
       vaset     klow, 1, aout
       vaset     kmid, 2, aout
       vaset     khigh, 3, aout
       vaset     kcen/22050, 4, aout
       vaset     kone/2000, 5, aout
       vaset     ktwo/4000, 6, aout
       vaset     kcps/2000, 7, aout
       out       aout
endin
</CsInstruments>
<CsScore>
i 1 0 ${d.toFixed(2)}
e
</CsScore>
</CsoundSynthesizer>`;
const U=[1,1,1,1,22050,2000,4000,2000];
export const frames=u=>{const x=readWav(u).ch[0],n=Math.floor(x.length/441);return[...Array(n)].map((_,i)=>U.map((k,j)=>x[i*441+j]*k))};
export async function hear(x){const[[,u]]=await render(EARS(x.length/44100));return frames(u)}
/* what kind of sound is each hundredth? S silence, V vowel, H hum (m n l), Z hiss (s f sh), K click (t k p) */
export const KIND={V:['vowel','#d63b2f'],Z:['hiss','#1f8fb8'],K:['click','#14162a'],H:['hum','#7a3fb0']};
export function sounds(F){const n=F.length;if(n<8)return[];const med=l=>{l=l.sort((a,b)=>a-b);return l[l.length>>1]||0},pk=F.map(f=>f[0]).sort((a,b)=>a-b)[Math.floor(n*.95)],th=Math.max(.0015,pk*.017),voiced=F.filter(f=>f[0]>pk*.25&&f[1]>f[3]*2),cen=med(voiced.map(f=>f[4]))||700,mid=med(voiced.map(f=>f[2]/f[1]));
 let k=F.map(f=>f[0]<th?'S':(f[3]*1.15+f[2]*.35>f[1]&&f[4]>2200)?'Z':(f[4]<cen*.76&&f[2]/f[1]<mid*.95)?'H':'V');
 /* no sound of a single hundredth */const runs=()=>{const o=[];k.forEach((c,i)=>{const l=o.at(-1);if(l&&l[0]===c)l[2]=i+1;else o.push([c,i,i+1])});return o};for(const lim of[2,3,4]){const R=runs();R.forEach((r,j)=>{const L=r[2]-r[1],a=R[j-1],b=R[j+1];if(L>=lim||r[0]==='Z'&&L>1)return;if(r[0]==='S'&&L>1)return;const t=!a?b:!b?a:a[0]==='S'?b:b[0]==='S'?a:a[2]-a[1]>=b[2]-b[1]?a:b;if(t)for(let i=r[1];i<r[2];i++)k[i]=t[0]})}
 let R=runs(),o=[];const sum=(a,b,j)=>{let s=0,w=0;for(let i=a;i<b;i++){s+=F[i][j]*F[i][0];w+=F[i][0]}return s/(w||1)},mx=(a,b)=>{let m=0;for(let i=a;i<b;i++)m=Math.max(m,F[i][0]);return m};
 R.forEach((r,j)=>{let[c,a,b]=r;if(c==='S')return;const L=b-a,p=R[j-1];if(c==='Z'&&L<=6&&(!p||p[0]==='S'))c='K';else if(c==='H'&&L<5||c==='V'&&L<4){if(mx(a,b)<pk*.12)c='K'}
  /* a long vowel is cut where it gets softer or where the mouth moves */if(c==='V'&&L>13){let i0=a;for(let i=a+6;i<b-6;i++){const m=F[i][0],l=mx(i0,i),q=mx(i,b),near=[-3,-2,-1,1,2,3].every(d=>F[i+d][0]>=m);if(near&&m<.74*Math.min(l,q)||Math.abs(sum(i0,i,6)-sum(i,Math.min(b,i+7),6))>430&&i-i0>7){o.push(['V',i0,i]);i0=i;i+=5}}o.push(['V',i0,b]);return}o.push([c,a,b])});
 const out=o.filter(q=>q[2]-q[1]>=2).map(([c,a,b])=>{const w=[];for(let i=a;i<b;i++)if(F[i][0]>pk*.12&&F[i][7]>60&&F[i][7]<700)w.push(F[i][7]);const p=med(w);return{k:c,a:r3(Math.max(0,a-1)*.01),b:r3(b*.01),l:r3(mx(a,b)/pk),c:Math.round(sum(a,b,4)),f1:Math.round(sum(a,b,5)),f2:Math.round(sum(a,b,6)),p:p?r3(69+12*Math.log2(p/440)):0}});
 return label(out)}
/* the wheel: from the darkest vowel to the brightest, then the hisses, the clicks, the hums, and back again */
export function label(l){const rank=(s,f)=>{const v=[...new Set(s.map(f))].sort((a,b)=>a-b);return x=>v.length<2?.5:v.indexOf(f(x))/(v.length-1)},A=l.filter(s=>s.k==='V'),Q=(a,q)=>{a=[...a].sort((x,y)=>x-y);return a[Math.floor((a.length-1)*q)]||0},h1=Q(A.map(s=>s.f1),.66),a2=Q(A.map(s=>s.f2),.22),b2=Q(A.map(s=>s.f2),.5),c2=Q(A.map(s=>s.f2),.78),arc={V:[.02,.44],Z:[.5,.68],K:[.73,.84],H:[.88,.98]},of={V:s=>s.f2,Z:s=>s.c,K:s=>s.c,H:s=>s.f2};for(const k in arc){const g=l.filter(s=>s.k===k),r=rank(g,of[k]);for(const s of g){s.w=r3(arc[k][0]+(arc[k][1]-arc[k][0])*r(s));s.n=k==='V'?(s.f2<a2?(s.f1<h1?'oo':'oh'):s.f2<b2?(s.f1<h1?'uh':'ah'):s.f2<c2?(s.f1<h1?'ih':'eh'):'ee'):k==='Z'?(s.l<.09?'f':s.c>4900?'s':'sh'):k==='K'?(s.c>3600?'t':'k'):'m'}}return l}
/* phrases: everything between two breaths. Syllables: a vowel with what stands around it */
export function phrases(l){let o;for(const g of[.13,.08,.05,.03]){o=cut1(l,g);if(o.every(([a,b])=>l[b].b-l[a].a<6))break}return o.flatMap(([a,b])=>{const n=Math.ceil((l[b].b-l[a].a)/6);if(n<2||b-a<8)return[[a,b]];const w=Math.ceil((b-a+1)/n),q=[];for(let i=a;i<=b;i+=w)q.push([i,Math.min(b,i+w-1)]);return q})}
function cut1(l,gap){const o=[];l.forEach((s,i)=>{const p=o.at(-1);if(p&&s.a-l[i-1].b<gap)p[1]=i;else o.push([i,i])});return o}
export function sylls(l,ph){const o=[];for(const[a,b]of ph){let st=a;for(let i=a;i<=b;i++){if(l[i].k!=='V')continue;let j=i+1;while(j<=b&&l[j].k!=='V')j++;const c=j-i-1,e=j>b?b:i+Math.floor(c/2);o.push([st,e]);st=e+1}if(st<=b)o.length&&o.at(-1)[1]>=a?o.at(-1)[1]=b:o.push([st,b])}return o}
