/* The throat: words become speech sounds, speech sounds become shapes of a tube, and Csound blows through the tube. After John L. Kelly and Carol C. Lochbaum, 1962. Dr.B & Dr.C, December 31, 2026 */
export const SHAPES={"IY":[0.9,1.1,1.3,1.31,1.29,1.26,1.2,1.11,0.98,0.81,0.62,0.42,0.5,0.39,0.34,0.37,0.48,0.63,0.79,1.31,1.66,1.66],"IH":[0.9,1.1,1.3,1.66,1.66,1.66,1.65,1.63,1.6,1.56,1.51,1.44,0.82,0.79,0.81,0.87,0.97,1.09,1.22,1.43,1.53,1.53],"EH":[0.9,1.1,1.3,1.26,1.26,1.26,1.26,1.26,1.26,1.26,1.21,1.01,0.86,0.78,1.08,1.33,1.4,1.39,1.37,1.81,2.27,2.27],"AE":[0.9,1.1,1.3,1.33,1.15,1.32,1.73,2.13,2.39,2.51,2.55,2.56,2.54,2.54,2.54,2.54,2.54,2.55,2.55,2.47,2.39,2.39],"AA":[0.9,1.1,1.3,0.64,0.55,0.62,0.8,0.99,1.12,1.18,1.21,1.21,2.48,2.48,2.44,2.37,2.27,2.15,1.99,2.01,2.2,2.2],"AO":[0.9,1.1,1.3,0.68,0.49,0.44,0.53,0.75,1.02,1.28,1.49,1.64,2.0,2.04,2.05,2.05,2.03,2.0,1.97,1.48,1.02,1.02],"UH":[0.9,1.1,1.3,0.87,0.74,0.66,0.65,0.72,0.85,1.0,1.16,1.29,1.16,1.23,1.28,1.31,1.34,1.37,1.4,1.01,0.58,0.58],"UW":[0.9,1.1,1.3,1.5,1.34,1.16,1.0,0.91,0.92,1.03,1.21,1.39,0.94,1.04,1.12,1.18,1.24,1.3,1.38,0.94,0.42,0.42],"AH":[0.9,1.1,1.3,0.72,0.69,0.72,0.8,0.91,1.05,1.2,1.33,1.44,1.54,1.59,1.63,1.66,1.67,1.68,1.68,1.51,1.34,1.34],"ER":[0.9,1.1,1.3,0.98,0.56,0.94,1.63,2.03,2.14,2.15,2.15,2.15,1.61,1.61,1.62,1.65,1.69,1.75,1.82,1.51,1.12,1.12],"EY":[0.9,1.1,1.3,1.93,1.93,1.93,1.93,1.92,1.91,1.88,1.81,1.71,1.04,0.98,1.03,1.15,1.31,1.45,1.56,1.99,2.33,2.33],"OW":[0.9,1.1,1.3,1.21,1.21,1.21,1.21,1.21,1.21,1.18,0.97,0.46,0.98,1.38,1.83,1.95,1.9,1.82,1.72,1.29,0.96,0.96]};
export const PH='AA AE AH AO AW AY B CH D DH EH ER EY F G HH IH IY JH K L M N NG OW OY P R S SH T TH UH UW V W Y Z ZH'.split(' '),CODE='abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLM';
export const NAME={AA:'father',AE:'cat',AH:'cut',AO:'law',EH:'bed',ER:'bird',EY:'day',IH:'sit',IY:'see',OW:'go',UH:'book',UW:'you'};
const DIPH={AY:['AA','IY',.62],AW:['AA','UH',.6],OY:['AO','IY',.55],EY:['EY','IY',.6],OW:['OW','UW',.62]};
export const vowel=p=>!!SHAPES[p]||!!DIPH[p];
/* the consonants. at: which pieces of the tube get narrow, and how narrow. v voice, h breath, n noise, w where the noise arises (0 lips, 1 teeth, 2 behind the teeth, 3 palate), o through the nose, s seconds, b: a stop, which opens with a puff */
const cap=(...l)=>{const a=Array(22).fill(3.5);for(const[i,x]of l)a[i]=x;return a},TIP=x=>cap([17,x*1.6+.2],[18,x],[19,x*1.5+.1]),LIP=x=>cap([20,x*1.4],[21,x]),BACK=x=>cap([11,.9],[12,x*1.6+.1],[13,x],[14,x*1.5+.1],[15,.9]),SHH=x=>cap([15,.9],[16,x*1.3+.1],[17,x],[18,x*1.4+.1]);
export const CON={B:{c:LIP(.02),v:.5,s:.065,b:1},D:{c:TIP(.02),v:.5,s:.055,b:1},G:{c:BACK(.02),v:.5,s:.065,b:1},P:{c:LIP(.02),v:0,s:.085,b:1,q:.05},T:{c:TIP(.02),v:0,s:.08,b:1,q:.05},K:{c:BACK(.02),v:0,s:.085,b:1,q:.055},
 F:{c:LIP(.3),v:0,n:.35,w:0,s:.11},V:{c:LIP(.35),v:.6,n:.1,w:0,s:.075},TH:{c:cap([18,.5],[19,.35],[20,.6]),v:0,n:.28,w:0,s:.1},DH:{c:cap([18,.55],[19,.4],[20,.7]),v:.6,n:.05,w:0,s:.055},S:{c:TIP(.3),v:0,n:.34,w:1,s:.12},Z:{c:TIP(.32),v:.5,n:.2,w:1,s:.09},SH:{c:SHH(.34),like:'IH',v:0,n:.42,w:1,s:.12},ZH:{c:SHH(.36),like:'IH',v:.5,n:.22,w:1,s:.09},
 HH:{c:cap(),v:0,h:.5,s:.075},M:{c:LIP(.02),v:.8,o:1,s:.085},N:{c:TIP(.02),v:.8,o:.9,s:.075},NG:{c:BACK(.02),v:.8,o:.8,s:.085},L:{c:TIP(.62),v:.8,s:.075},R:{c:cap([20,.75],[21,.6]),like:'ER',v:.85,s:.08},W:{c:cap([20,.4],[21,.32]),like:'UW',v:.8,s:.08},Y:{c:cap(),like:'IY',v:.85,s:.075},
 _:{c:cap(),v:0,s:.05}};
const TWO={CH:['T','SH'],JH:['D','ZH']};
export const LIST=[...Object.keys(SHAPES),...Object.keys(CON)],NO=p=>LIST.indexOf(p);
/* ---- from words to syllables ---- */
let DICT=null;export const loadWords=async u=>{if(DICT)return;const t=await(await fetch(u)).text();DICT=new Map(t.split('\n').map(l=>{const i=l.indexOf(' ');return[l.slice(0,i),l.slice(i+1)]}))};
export const setWords=t=>{DICT=new Map(t.split('\n').map(l=>{const i=l.indexOf(' ');return[l.slice(0,i),l.slice(i+1)]}))};
const KNOWN={days:"D EY Z",daisy:"D EY Z IY",give:"G IH V",me:"M IY",your:"Y AO R",answer:"AE N S ER",do:"D UW","i'm":"AY M",half:"HH AE F",crazy:"K R EY Z IY",all:"AO L",for:"F AO R",the:"DH AH",love:"L AH V",of:"AH V",you:"Y UW",it:"IH T","won't":"W OW N T",be:"B IY",a:"AH",stylish:"S T AY L IH SH",marriage:"M EH R IH JH",i:"AY","can't":"K AE N T",afford:"AH F AO R D",carriage:"K EH R IH JH",but:"B AH T","you'll":"Y UW L",look:"L UH K",sweet:"S W IY T",upon:"AH P AO N",seat:"S IY T",bicycle:"B AY S IH K AH L",built:"B IH L T",two:"T UW",should:"SH UH D",auld:"OW L D",acquaintance:"AH K W EY N T AH N S",forgot:"F ER G AA T",and:"AE N D",never:"N EH V ER",brought:"B R AO T",to:"T UW",mind:"M AY N D",lang:"L AE NG",syne:"S AY N",my:"M AY",dear:"D IY R","we'll":"W IY L",take:"T EY K",cup:"K AH P",kindness:"K AY N D N AH S",yet:"Y EH T",csound:"S IY S AW N D",happy:"HH AE P IY",new:"N UW",year:"Y IY R",thank:"TH AE NG K",hello:"HH AH L OW",world:"W ER L D",sing:"S IH NG",sings:"S IH NG Z",la:"L AA",ah:"AA",oh:"OW",ooh:"UW",hal:"HH AE L",can:"K AE N"};
/* a word that no dictionary knows: letters, read as well as one can */
const RULE=[[/^tion/,'SH AH N'],[/^igh/,'AY'],[/^eigh/,'EY'],[/^ough/,'AO'],[/^tch/,'CH'],[/^sch/,'SH'],[/^ch/,'CH'],[/^sh/,'SH'],[/^th/,'TH'],[/^ph/,'F'],[/^wh/,'W'],[/^ck/,'K'],[/^ng/,'NG'],[/^qu/,'K W'],[/^ee|^ea|^ie/,'IY'],[/^oo/,'UW'],[/^ou|^ow/,'AW'],[/^oi|^oy/,'OY'],[/^ai|^ay|^ei|^ey/,'EY'],[/^au|^aw/,'AO'],[/^oa/,'OW'],[/^ar/,'AA R'],[/^or/,'AO R'],[/^er|^ir|^ur/,'ER'],[/^a(?=[^aeiou]e\b)/,'EY'],[/^i(?=[^aeiou]e\b)/,'AY'],[/^o(?=[^aeiou]e\b)/,'OW'],[/^u(?=[^aeiou]e\b)/,'UW'],[/^e$/,''],[/^y$/,'IY'],[/^y/,'Y'],[/^o$/,'OW'],[/^a$/,'AH'],[/^i$/,'IY'],[/^u$/,'UW'],[/^x/,'K S'],[/^c(?=[eiy])/,'S'],[/^g(?=[eiy])/,'JH'],[/^([bcdfghjklmnpqrstvwxz])\1/,0]];
const ONE={a:'AE',b:'B',c:'K',d:'D',e:'EH',f:'F',g:'G',h:'HH',i:'IH',j:'JH',k:'K',l:'L',m:'M',n:'N',o:'AA',p:'P',q:'K',r:'R',s:'S',t:'T',u:'AH',v:'V',w:'W',x:'K S',z:'Z'};
const guess=w=>{let s=w.replace(/[^a-z]/g,''),o=[];while(s){let hit=0;for(const[r,p]of RULE){const m=s.match(r);if(!m)continue;if(p===0){s=s.slice(1)}else{if(p)o.push(...p.split(' '));s=s.slice(m[0].length)}hit=1;break}if(!hit){const p=ONE[s[0]];if(p)o.push(...p.split(' '));s=s.slice(1)}}if(!o.some(vowel))o.push('AH');return o};
export function sounds(w){w=w.toLowerCase().replace(/[’`]/g,"'").replace(/^'+|'+$/g,'');if(KNOWN[w])return{p:KNOWN[w].split(' '),k:1};const d=DICT?.get(w);if(d)return{p:[...d.replace(/'/g,'')].map(c=>PH[CODE.indexOf(c)]),k:1};return{p:guess(w),k:0}}
/* which consonants can begin a syllable together */
const ON=new Set('P L|P R|B L|B R|T R|D R|K L|K R|G L|G R|F L|F R|TH R|SH R|S P|S T|S K|S M|S N|S L|S W|T W|K W|D W|HH W|S P R|S T R|S K R|S P L|S K W|P Y|B Y|F Y|K Y|M Y|HH Y'.split('|'));
export function syllables(p){const V=p.map((x,i)=>vowel(x)?i:-1).filter(i=>i>=0),O=[];let a=0;V.forEach((v,j)=>{const nx=V[j+1];let e=p.length;if(nx!=null){const n=nx-v-1;let k=Math.min(n,3);while(k>1&&!ON.has(p.slice(nx-k,nx).join(' ')))k--;if(k===1&&p[nx-1]==='NG')k=0;e=nx-k}O.push({on:p.slice(a,v),v:p[v],off:p.slice(v+1,e)});a=e});return O}
/* a text -> syllables, each with the letters that belong to it */
export function text(t){const O=[];for(const w of t.split(/\s+/)){const c=w.replace(/[^\p{L}'’-]/gu,'');for(const q of c.split('-')){if(!/\p{L}/u.test(q))continue;const s=sounds(q.normalize('NFD').replace(/[\u0300-\u036f]/g,'')),l=syllables(s.p);cut(q,l.length).forEach((x,i)=>O.push({t:x,...l[i],w:q,first:!i,last:i===l.length-1,k:s.k,e:i===l.length-1&&q===c.split('-').at(-1)&&(w.match(/[,.!?;:]/)||[''])[0]}))}}return O}
const SPLIT={daisy:'Dai-sy',crazy:'cra-zy',answer:'an-swer',stylish:'sty-lish',marriage:'mar-riage',afford:'af-ford',carriage:'car-riage',upon:'up-on',bicycle:'bi-cy-cle',acquaintance:'ac-quain-tance',forgot:'for-got',never:'nev-er',kindness:'kind-ness',csound:'C-sound',happy:'hap-py',hello:'hel-lo'};
function cut(w,n){const s=SPLIT[w.toLowerCase()];if(s&&s.split('-').length===n){const o=[];let i=0;for(const x of s.split('-')){o.push(w.slice(i,i+x.length));i+=x.length}return o}if(n<2)return[w];/* cut before the consonant that precedes a group of vowels */const g=[...w.matchAll(/[aeiouy]+/gi)].map(m=>m.index).filter((x,i,a)=>!(i===a.length-1&&/e$/i.test(w)&&x===w.length-1&&a.length>n));const c=[0];for(let i=1;i<n;i++){const v=g[i]??Math.round(w.length*i/n);c.push(Math.max(c.at(-1)+1,v>0&&!/[aeiouy]/i.test(w[v-1])?v-1:v))}c.push(w.length);return c.slice(0,-1).map((a,i)=>w.slice(a,c[i+1]))}
/* ---- from syllables to movements of the mouth ----
   notes: [{s begins, d lasts, k key, y syllable or null (the last one goes on), z loudness}] -> {M: movements [s, d, consonant or vowel, vowel around it], P: tones [s, d, key, loudness, new word?]} */
export function mouth(notes,o={}){const M=[],P=[],qk=o.speed||1,put=(s,d,p,v)=>{if(d>.004)M.push([s,d,p,v])};
 const flat=l=>l.flatMap(x=>TWO[x]||[x]);
 for(let i=0;i<notes.length;i++){const n=notes[i];if(!n.y)continue;/* how many notes does this syllable have? */let j=i+1;while(j<notes.length&&!notes[j].y&&!notes[j].rest&&Math.abs(notes[j].s-(notes[j-1].s+notes[j-1].d))<.02)j++;
  const nx=notes[j],end=notes[j-1].s+notes[j-1].d,y=n.y,on=flat(y.on),off=flat(y.off),v=y.v,V0=DIPH[v]?DIPH[v][0]:v,V1=DIPH[v]?DIPH[v][1]:v;
  const len=p=>(CON[p].s+(CON[p].b?.012+(CON[p].q||0):0))/qk;
  const prev=notes[i-1],free=n.s-(prev?prev.s+prev.d:-9),glue=free<.03;
  let t=n.s-on.reduce((a,p)=>a+len(p),0);const t0=t;
  if(!glue||!prev)put(Math.max(0,t-.12),.12,'_',V0);
  on.forEach((p,q)=>{const c=CON[p],L=len(p),vv=c.like||V0;if(c.b){const cl=c.s/qk,next=on[q+1],aft=next&&!CON[next].b?next:null;put(t,cl,p,vv);put(t+cl,.012,p+'!',vv);if(c.q)put(t+cl+.012,L-cl-.012,on[q-1]==='S'?(aft||V0):'HH',CON[aft]?.like||V0)}else put(t,L,p,vv);t+=L});
  /* the end: consonants before the next syllable begins, or into the pause */
  const no=nx&&nx.y&&nx.s-end<.03?flat(nx.y.on).reduce((a,p)=>a+len(p),0):0,le=off.reduce((a,p)=>a+len(p)*.9,0),stop=Math.max(n.s+.06,nx&&nx.s-end<.03?end-no-le:end-Math.min(.09,(end-n.s)*.15)-(le?.02:0)),dv=stop-n.s;
  if(DIPH[v]){const a=dv*DIPH[v][2]+(dv>.6?dv*.2:0);put(n.s,a,V0,V0);put(n.s+a,dv-a,V1,V1)}else put(n.s,dv,V0,V0);
  t=stop;off.forEach((p,q)=>{const c=CON[p],L=len(p)*.9,vv=c.like||V1;if(c.b){const cl=c.s/qk;put(t,cl,p,vv);put(t+cl,.014,p+'!',vv);if(c.q)put(t+cl+.014,Math.max(.01,L-cl-.014),'HH',vv)}else put(t,L,p,vv);t+=L});
  if(!(nx&&nx.y&&nx.s-end<.03))put(t,.25,'_',V1);
  for(let q=i;q<j;q++){const a=q===i?Math.max(0,t0):notes[q].s;P.push([a,(q===j-1?Math.max(t,end):notes[q].s+notes[q].d)-a,notes[q].k,notes[q].z??.8,glue&&q===i||q>i?0:1])}}
 M.sort((a,b)=>a[0]-b[0]);for(let i=0;i<M.length-1;i++)M[i][1]=Math.min(M[i][1],Math.max(.004,M[i+1][0]-M[i][0]));return{M,P}}
/* ---- Csound ---- */
export const num=p=>p.endsWith('!')?NO(p.slice(0,-1))+.5:NO(p);
const row=p=>{const c=CON[p];if(!c)return[...SHAPES[p],1,.012,0,0,0,0];return[...c.c,c.v,c.h||0,c.n||0,c.w??1,c.o||0,p in{B:1,D:1,G:1}?1:0]};
export const TABLES=()=>LIST.map((p,i)=>`gi${p==='_'?'pause':p.toLowerCase().padEnd(2)} ftgen ${300+i}, 0, -28, -2, ${row(p).join(', ')}`).join('\n');
export const SIZES=[[22,'A man, 17 cm'],[18,'A woman, 14 cm'],[14,'A child, 11 cm']];
const TUBE=N=>{const W=[21,19,17,14].map(x=>Math.round(x*(N-1)/21));return`opcode Tube${N}, a, ak[]kkkk               ; the tube of 1962: ${N} pieces, from the vocal folds to the lips
asrc, krf[], kn0, kn1, kn2, kn3 xin
       setksmps 1                          ; in here, Csound works sample by sample
ks     downsamp asrc
kz     = rnd31:k(1, 0)                     ; noise, for the places where the tube gets narrow
${Array.from({length:N-1},(_,i)=>`k${i+1} = krf[${i+1}]`).join('\n')}
${Array.from({length:N},(_,i)=>`kR${i} init 0\nkL${i} init 0`).join('\n')}
; at every border, a part of the wave goes on, and a part comes back
kA0 = ks+.75*kL0
${Array.from({length:N-1},(_,q)=>{const i=q+1;return`kw = k${i}*(kR${i-1}+kL${i})\nkA${i} = kR${i-1}-kw${W.includes(i)?`+kz*kn${W.indexOf(i)}`:''}\nkL${i-1} = (kL${i}+kw)*.999`}).join('\n')}
kL${N-1} = -.85*kR${N-1}                          ; the lips are open: most of it comes back
kout = kR${N-1}
${Array.from({length:N},(_,i)=>`kR${i} = kA${i}*.999`).join('\n')}
aout   upsamp kout
       xout aout
endop`};
export const ORC=(l=[22])=>`giFolds ftgen 299, 0, 16384, 7, 0, 3277, .5, 2621, .15, 1100, -1, 120, 0, 9266, 0   ; one opening and closing of the vocal folds, as a wave
; the shapes. 22 numbers for the tube, then: voice, breath, noise, where the noise is, nose, behind closed doors
${TABLES()}
gkT[]  init 22
gkV    init 0
gkH    init 0
gkN    init 0
gkW    init 1
gkO    init 0
gkB    init 0
gkKey  init 48
gkLev  init 0
gkNew  init 0
gkFree init 0
giHand ftgen 298, 0, -22, -2, ${SHAPES.AA.join(', ')}

${l.map(TUBE).join('\n\n')}

instr 10                             ; the mouth takes a shape. p4 which sound, p5 the vowel around it
kdone  init 0
if kdone == 0 then
 kn    = 0
 while kn < 22 do
  gkT[kn] = min(table:k(kn, 300+int(p5)), table:k(kn, 300+int(p4)))
  kn   += 1
 od
 gkV   = table:k(22, 300+int(p4))
 gkH   = table:k(23, 300+int(p4))
 gkN   = table:k(24, 300+int(p4))
 gkW   = table:k(25, 300+int(p4))
 gkO   = table:k(26, 300+int(p4))
 gkB   = table:k(27, 300+int(p4))
 if frac(p4) > .1 then               ; a stop opens: a small puff of noise
  gkN  = .4
  gkV  = 0
  gkB  = 0
 endif
 kdone = 1
endif
endin

instr 23                             ; a hand changes the tube. p4 which piece, p5 how wide
       tablew p5, p4, 298
endin

instr 11                             ; a tone. p4 key, p5 loudness, p6 = 1: a new breath
gkKey  = p4
gkLev  = p5
kfirst init 1
if kfirst == 1 then
 gkNew = (p6 > 0 ? 0 : gkNew)
 kfirst = 0
endif
if release:k() == 1 then
 gkLev = 0
endif
       xtratim .01
endin

${l.map(SINGER).join('\n\n')}`;
const SINGER=N=>`instr ${{22:20,18:21,14:22}[N]}                             ; the singer. p4 loudness, p5 = 1: free
gkFree = p5                          ; 1: the shape comes from a hand, not from the score
kD[]   init 22
kRf[]  init ${N+1}
kold   init 0
gkNew  += ksmps/sr
if gkKey != kold then
 gkNew = min(gkNew, .15)
 kold  = gkKey
endif
; the muscles need time: every piece of the tube follows its number a little later
kfast  = (gkO+gkB > 0 || gkN > .3 || gkV < .7 ? .45 : .13)
kn     = 0
while kn < 22 do
 kto   = (gkFree > 0 ? table:k(kn, 298) : gkT[kn])
 kD[kn] = kD[kn]+(kto-kD[kn])*kfast*ksmps/64
 kn   += 1
od
kn     = 1
while kn < ${N} do                     ; how much comes back where two pieces of different width meet
${N===22?` ka    = kD[kn-1]*kD[kn-1]+.0004
 kb    = kD[kn]*kD[kn]+.0004`:` ka    = kD[int((kn-1)*21/${N-1}+.5)]
 kb    = kD[int(kn*21/${N-1}+.5)]
 ka    = ka*ka+.0004
 kb    = kb*kb+.0004`}
 kRf[kn] = (ka-kb)/(ka+kb)
 kn   += 1
od
kvib   = limit((gkNew-.25)*2.5, 0, 1)*gkVib
kpit   portk gkKey, .028, 48
kwob   jitter .12, 2, 6
kcps   = cpsmidinn(limit(kpit+gkUp+kvib*gkVib*oscili:k(.45, 5.4)+kwob*gkVib, 12, 120))
klev   portk gkLev, .03
kv     portk gkV, .012
kh     portk gkH, .012
kns    portk gkN, .008
ko     portk gkO, .015
kb1    portk gkB, .01
asrc   oscili a(kv*klev), kcps, giFolds
asrc   tone asrc, 2500+6500*klev
abr    rand .5
abr    butterhp abr, 500
abr    tone abr, 3200
asrc   += abr*(a(kh*klev)*.55+a(kv*klev)*.012*(1+gkAir*6))
knz    = kns*klev*.32
aout   Tube${N} asrc, kRf, (gkW == 0 ? knz*.8 : 0), (gkW == 1 ? knz : 0), (gkW == 2 ? knz : 0), 0
anose  butterlp asrc, 420                ; closed lips, open nose
anose2 butterbp asrc, 1100, 300
abar   butterlp asrc, 260                ; a voice behind closed lips
asig   = aout*.9+(anose*.75+anose2*.35)*a(ko)+abar*a(kb1)*.7
asig   dcblock2 asig
asig   butterlp asig, 9000
kon    linsegr 1, .05, 0
asig   = asig*p4*.56*kon
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
