/* The electronic part of Csound Synchronisms: six ways to be together with a soloist, and nine kinds of sound. After the Synchronisms of Mario Davidovsky. Dr.B & Dr.C, December 2026 */
import{clamp,r3,rnd,OUT}from'./core.js';import*as Y from'./solo.js';import*as K from'./keys.js';
export const TY={pick:['Pick it up','A tone of the player dies away. The electronics take it over, it grows, and it lands on the next one.'],color:['Color it','At the same moment as the player, on the same tone, but with another skin.'],answer:['Answer','A fragment of the solo comes back: moved, turned over, faster or slower.'],pull:['Pull','An upbeat that gets closer and closer, and lands exactly on the tone of the player.'],hold:['Hold','A field of sound lies under the player, made of the tones of this place.'],alone:['Alone','The player waits, and the electronics have the stage.']},TK=Object.keys(TY),HUE={pick:'#d98200',color:'#d63b2f',answer:'#1f5fd6',pull:'#7a3fb0',hold:'#0f8f3b',alone:'#14162a'};
/* the sounds: [name, instrument, level] */
export const TI={sine:['Pure tones',81,1],ring:['Ring modulator',82,1],noise:['Noise through a filter',83,1],splice:['Very small pieces of tape',84,1],metal:['Metal, FM',85,1],bell:['Glass bells',86,1],solo:['The soloist, transformed',87,1],ens:['An ensemble',88,1],lib:['From the Library, or my own CSD',0,1]};
export const NP=17,ENV={perc:x=>Math.exp(-5*x)*(1-x*.05),swell:x=>x<.82?(x/.82)**1.7:Math.max(0,1-(x-.82)/.18),rise:x=>x**2.6,flat:x=>x<.25?x*4:x>.7?Math.max(0,(1-x)/.3):1,arch:x=>Math.sin(x*Math.PI)};const EN={pick:'swell',color:'perc',answer:'perc',pull:'rise',hold:'flat',alone:'perc'};
export const env=n=>[...Array(NP)].map((_,i)=>r3(ENV[n](i/(NP-1))));
/* an object: {id, ty, n: the note of the solo to which it belongs, off, d, tim, vol, tr: transposition, z, pan, e: its own envelope, on, lk} -> its tones. SN: the solo with its times, F(i): the tones around note i */
export function tones(o,SN,F){const r=rnd(o.z),n=SN[Math.min(o.n,SN.length-1)],R=[];if(!n)return R;const f=F(o.n),near=k=>f.reduce((a,b)=>Math.abs(b-k)<Math.abs(a-k)?b:a,f[0]),w=r3(clamp(.5+o.pan*.45,.03,.97)),put=(s,d,k,z,k2=k,w2=w)=>{k=clamp(k+o.tr,20,112);R.push({s:r3(Math.max(0,s)),d:r3(Math.max(.04,d)),k,k2:clamp(k2+o.tr,20,112),z:r3(clamp(z*o.vol,.02,1)),w,w2:r3(clamp(w2,.03,.97))})},t0=n.s+o.off;
 switch(o.ty){case'pick':put(t0,o.d,n.k,.62,r()<.25?near(n.k+(r()<.5?3:-4)):n.k,1-w);if(r()<.4)put(t0+o.d*.25,o.d*.75,n.k+12,.26,n.k+12,1-w);break;
 case'color':{const m=1+Math.floor(r()*3);put(t0,o.d,n.k,.7);for(let i=1;i<m;i++)put(t0+.004*i,o.d*(.5+r()*.6),n.k+[12,13,-11,7,19,6][Math.floor(r()*6)],.42);break}
 case'answer':{const m=3+Math.floor(r()*6),a=Math.max(0,o.n-m+1),l=SN.slice(a,o.n+1),s0=l[0].s,L=Math.max(.2,l.at(-1).s-s0+.12),q=o.d/L,mir=r()<.45,tp=[0,0,5,-7,12,-12,7][Math.floor(r()*7)];for(const x of l){let k=mir?2*l[0].k-x.k+tp:x.k+tp;const c=near(k);if(Math.abs(c-k)<3)k=c;while(k>100)k-=12;while(k<32)k+=12;const v=(x.s-s0)*q;put(t0+v,Math.min(1.2,Math.max(.09,x.dd*q)),k,.3+.55*x.z,k,w+(.5-w)*v/o.d)}break}
 case'pull':{const m=5+Math.floor(r()*7),g=.78+r()*.1;let s=0,x=1;const T=[];for(let i=0;i<m;i++){T.push(s);s+=x;x*=g}const u=r()<.5?1:-1;put(t0,o.d,n.k-(u*(5+Math.floor(r()*8))),.5,n.k,w);T.forEach((v,i)=>{const p=i/(m-1);put(t0+v/s*o.d,Math.max(.05,.16*(1-p)),near(n.k-u*Math.round((1-p)*(10+r()*9))),.2+.5*p*p)});break}
 case'hold':{const m=2+Math.floor(r()*4),l=f.map(k=>[r(),k]).sort((a,b)=>a[0]-b[0]).slice(0,m);l.forEach(([,k],i)=>{while(k>88)k-=12;put(t0+i*.12*r(),o.d*(.85+.15*r()),k,.34,k,1-w)});break}
 default:{let s=0,k=near(60+Math.floor(r()*24));const T=[];while(s<o.d-.15){const run=r()<.45,m=run?4+Math.floor(r()*8):1+Math.floor(r()*2),g=run?.06+r()*.08:.25+r()*.7;for(let i=0;i<m&&s<o.d-.1;i++){k=near(k+(r()<.5?-1:1)*(1+Math.floor(r()*(run?6:17))));while(k>98)k-=12;while(k<30)k+=12;T.push([s,run?g*1.4:g*1.5,k]);s+=g*(run?.93+.1*r():1)}s+=r()*.5}for(const[v,d,q]of T)put(t0+v,Math.min(d,o.d-v),q,.35+.5*r(),q,r());if(r()<.7)put(t0+o.d*.45,o.d*.55,near(38),.42,near(44))}}
 return R}
/* which sound belongs to which job, when the machine chooses */
const LIKE={pick:['sine','ring','solo','sine'],color:['metal','noise','bell','splice','ens'],answer:['splice','metal','solo','bell','ring'],pull:['noise','splice','ring','sine'],hold:['sine','bell','ring','ens','noise'],alone:['splice','metal','ring','bell']};
let nid=1;export const fresh=(ty,n,z,x={})=>({id:'o'+Date.now().toString(36)+(nid++),ty,n,off:0,d:1,tim:LIKE[ty][z%LIKE[ty].length],vol:.8,tr:0,z,pan:r3(Math.sin(z*1.7)*.8),e:null,on:1,lk:0,g:'slow',q:{k:'marimba'},...x});
/* a new object of a kind, at a note: where it begins and how long it is */
export function shape(o,SN,ends){const r=rnd(o.z+3),n=SN[o.n],nx=SN.slice(o.n+1).find(q=>q.s>n.s+Math.max(.7,n.dd*.6)),pv=SN[o.n-1];if(o.ty==='pick'){o.off=r3(n.dd*.35);const t=n.s+o.off;const g=SN.slice(o.n+1).filter(q=>q.s-t>.8&&q.s-t<5.5);const x=g.length?g[Math.floor(r()*Math.min(3,g.length))]:null;o.d=r3(x?x.s-t:2.5)}else if(o.ty==='color'){o.off=0;o.d=r3(clamp(n.dd*(1+r()),.25,2))}else if(o.ty==='answer'){o.off=r3(n.dd+.08+r()*.5);o.d=r3(.7+r()*2.2)}else if(o.ty==='pull'){o.d=r3(clamp(pv?(n.s-pv.s)*.9+r():1.2,.7,3));o.off=-o.d}else if(o.ty==='hold'){o.off=r3(-.3*r());o.d=r3(4+r()*6)}else{o.off=r3(Math.max(.12,n.dd*.9));o.d=r3(3.5+r()*5)}return o}
/* the machine proposes: W together or against, D how much */
export function propose(S,SN,ends,cur){const r=rnd(S.pz),o=[],T=SN.at(-1).s;let busy=0,la=-9,lh=-9;ends=new Set(ends);SN.forEach((n,i)=>{if(i<1||i>SN.length-2)return;const u=n.s/T,w=cur(S.W,u),d=cur(S.D,u);if(d<.03)return;const nx=SN[i+1],gap=nx.s-n.s,add=ty=>{o.push(shape(fresh(ty,i,1+Math.floor(r()*9999)),SN,ends));return o.at(-1)};
  if(ends.has(n.id)&&w>.3&&n.s-la>22-9*d&&u>.12&&u<.93&&r()<w*d*1.3){const x=add('alone');x.d=r3(2.5+4.5*w*r()+1.5);la=n.s;busy=n.s;return}
  if(n.s-lh>9-4*d&&r()<d*.5){const x=add('hold');lh=n.s+x.d*.6}
  if(n.s<busy)return;if(r()>d*(n.dd>.6||n.dy>=4?1.15:.42))return;const p={pick:(1.1-w)*(n.dd>.55?2.2:.1),color:(1.05-w)*(n.dy>=3?1.4:.5),answer:.25+w*1.6,pull:(.35+.5*w)*(n.dy>=3&&gap>.1?1.3:.4)};let s=Object.values(p).reduce((a,b)=>a+b,0)*r(),ty='color';for(const k in p){s-=p[k];if(s<=0){ty=k;break}}const x=add(ty);busy=n.s+(ty==='color'?.25:x.d*(1.05-d*.8))});return o}
/* ---- Csound ---- */
export const ORC=`; p4 key, p5 loudness, p6 place, p7 the key at the end, p8 the table of the envelope, p9 the place at the end, p10 where in the envelope it begins, p11 which instrument of the bank
opcode Shape, a, ii                    ; the envelope that you have drawn, and no clicks
ienv, ifrom xin
aph    line    ifrom, p3, 1
aenv   tablei  aph*${NP-1}, ienv
       xout    aenv*linseg:a(0, min(.004, p3*.2), 1, max(p3-min(.012, p3*.5), .0001), 1, min(.008, p3*.3), 0)
endop

opcode Gone, 0, a                      ; two places, and into the room
asig xin
kw     line    p6, p3, p9
aL, aR pan2    asig, kw
gaL    = gaL+aL
gaR    = gaR+aR
endop`;
const PT='ihz    = cpsmidinn(p4)\niend   = cpsmidinn(p7)\nkhz    linseg ihz, p3*.45, ihz, p3*.5, iend, p3*.05, iend\naenv   Shape p8, p10\n',INS={
81:['pure tones, as from the sine oscillators of a tape studio','a1     poscil .6, khz\na2     poscil .22, khz*2.003\na3     poscil .1, khz*3.01\nasig   = (a1+a2+a3)*(1+.06*poscil:a(1, 5.1))'],
82:['a ring modulator: two tones, and only their sum and their difference remain','a1     vco2 .6, khz, 12\na2     poscil 1, khz*1.417\na3     poscil .35, khz\nasig   = a1*a2+a3\nasig   tone asig, 6500'],
83:['noise through a narrow filter','anz    rand .5, 2, 1\na1     butterbp anz, khz, khz*.045\na1     butterbp a1, khz, khz*.09\na2     butterbp anz, limit(khz*3, 40, 15000), khz*.3\nasig   = a1*8+a2*.18'],
84:['very small pieces of tape, glued together: every few hundredths of a second another sound','krt    = 17+14*p5\nkn     randh .5, krt, 2, 0, .5\na1     vco2 .5, khz, 10\na2     poscil .7, khz*2.01\na3     rand .5, 2, 1\na3     butterbp a3, khz*2, khz*.4\nk1     = (kn < .34 ? 1 : 0)\nk2     = (kn >= .34 && kn < .7 ? 1 : 0)\nk3     = (kn >= .7 ? 1 : 0)\nk1     portk k1, .002\nk2     portk k2, .002\nk3     portk k3, .002\nasig   = a1*k1+a2*k2+a3*k3*2.4\nasig   tone asig, 9000'],
85:['metal: frequency modulation with a ratio that does not fit','kix    = 1+5*p5*k(aenv)\nasig   foscil .7, khz, 1, 1.4142, kix'],
86:['glass bells','a1     poscil .5, khz\na2     poscil .28, khz*2.756\na3     poscil .2, khz*5.404\na4     poscil .2, khz*1.004\nasig   = a1+a2*expsega:a(1, .7, .2, 3, .05)+a3*expsega:a(1, .25, .1, 3, .02)+a4'],
87:['the soloist, but the tape runs differently and somebody turns the ring modulator','ik     = int(p4+.5)\naL, aR sfplay3 100, ik, 1, khz/cpsmidinn(ik), int(p11), 0, 0\nain    = (aL+aR)/32768\namod   poscil 1, khz*.503+2\nadl    vdelay3 ain, 30+18*poscil:a(1, .7), 200\nasig   = (ain*.5+ain*amod*1.1+adl*.5)*2'],
88:['an ensemble from the bank','ik     = int(p4+.5)\naL, aR sfplay3 100, ik, 1, khz/cpsmidinn(ik), int(p11), 0, 0\nasig   = (aL+aR)/32768*2']};
const LVL={81:.54,82:.72,83:3.1,84:.58,85:.45,86:.68,87:1.4,88:1.45};
export const NUM=Object.keys(INS).map(Number),orc=l=>(l||NUM).map(n=>`instr ${n}                             ; ${INS[n][0]}\n${PT}${INS[n][1]}\n       Gone asig*aenv*p5*${LVL[n]}\nendin`).join('\n\n');
export const envs=`${Object.keys(ENV).map((k,i)=>`gi${k[0].toUpperCase()+k.slice(1)} ftgen ${301+i}, 0, -${NP}, -2, ${env(k).join(', ')}   ; ${k}`).join('\n')}`;const EI=k=>301+Object.keys(ENV).indexOf(k);
/* the line of the score for one tone of an object. no: a number for its own envelope */
export function row(o,e,no,inst,at,cut=0){const d=r3(Math.max(.04,e.d-cut)),z=e.z;if(o.tim==='lib')return K.row(o.q,at,d,e.k,z,e.w);const f=r3(cut/e.d),big=e.d>o.d*.45||o.ty==='color',tb=o.e&&(big||o.ty==='answer'||o.ty==='alone')?no:EI(o.ty==='pull'&&!big?'perc':o.ty==='alone'&&e.d>o.d*.45?'arch':EN[o.ty]);return`${o.e&&tb===no?`f ${no} 0 -${NP} -2 ${o.e.join(' ')}\n`:''}i ${TI[o.tim][1]} ${r3(at)} ${d} ${e.k} ${z} ${e.w} ${o.tim==='solo'&&'wbk'.includes(Y.IN[inst][6])&&inst!=='trb'?e.k:e.k2} ${tb} ${e.w2} ${f} ${o.tim==='ens'?Y.EN[o.g]?.[1]??48:Y.IN[inst][3]}`}
export const envOf=o=>o.e||env(EN[o.ty]);
