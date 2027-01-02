/* One player, several voices: the engine that writes a solo, and the instruments that play it. After the Sequenzas of Luciano Berio. Used by Sequenza and by Csound Synchronisms. Dr.B & Dr.C, December 2026 */
import{clamp,r3,rnd}from'./core.js';
/* key: [name, lowest, highest, program in the General MIDI bank, clef, octave shift on paper, family] */
export const IN={flute:['Flute',60,96,73,'G',0,'w'],oboe:['Oboe',58,89,68,'G',0,'w'],clar:['Clarinet',50,91,71,'G',0,'w'],bsn:['Bassoon',34,72,70,'F',0,'w'],sax:['Alto saxophone',49,81,65,'G',0,'w'],trp:['Trumpet',54,84,56,'G',0,'b'],trb:['Trombone',40,72,57,'F',0,'b'],vln:['Violin',55,98,40,'G',0,'s'],vla:['Viola',48,88,41,'G',0,'s'],vc:['Cello',36,76,42,'F',0,'s'],gtr:['Guitar',40,83,24,'G',1,'p'],harp:['Harp',28,96,46,'',0,'p'],pno:['Piano',24,104,0,'',0,'k'],acc:['Accordion',44,92,21,'G',0,'k'],vib:['Vibraphone',53,89,11,'G',0,'p'],vox:['A voice that sings “oo”',53,81,53,'G',0,'v']};
/* what one can do with an instrument beyond playing it: number, and its name in each family */
export const TE=[null,{w:'flz.',b:'flz.',s:'trem.',p:'trem.',k:'trem.',v:'tremble'},{w:'harm.',b:'mute',s:'flag.',p:'harm.',k:'harm.',v:'head voice'},{w:'key clicks',b:'valves',s:'pizz.',p:'damped',k:'muted',v:'tongue click'},{w:'gliss.',b:'gliss.',s:'gliss.',p:'bend',k:'cluster',v:'gliss.'},{w:'trill',b:'trill',s:'trill',p:'trill',k:'trill',v:'trill'},{w:'air',b:'air',s:'on the bridge',p:'nails',k:'inside',v:'whisper'},{w:'multiph.',b:'sing and play',s:'double stop',p:'buzz',k:'resonance',v:'two voices'}];
export const TNAME=['ordinary','trembling','a harmonic, or muted','a dry click, or pizzicato','sliding','a trill','mostly noise','two sounds at once'];
/* the characters: [name, what it does, color] */
export const CH={sing:['The one who sings','long tones, with room around them','#1f5fd6'],run:['The one who runs','very fast figures through the whole field','#d63b2f'],spike:['The one who interrupts','single, short, loud tones out of nowhere','#14162a'],pivot:['The one who insists','always returns to the same tone','#0f8f3b'],whisper:['The one who whispers','hardly any tone, only breath and clicks','#8a8776'],leap:['The one who leaps','from the bottom to the top and back','#7a3fb0']};
export const CK=Object.keys(CH),DYN=['ppp','pp','p','mf','f','ff'],DV=[.13,.23,.36,.53,.74,.96];
const cur=(c,u)=>{const p=clamp(u,0,1)*(c.length-1),i=Math.min(c.length-2,Math.floor(p));return c[i]+(c[i+1]-c[i])*(p-i)};
const PC={c:0,d:2,e:4,f:5,g:7,a:9,b:11};export const tones=t=>(String(t||'').match(/[A-Ga-g][#b♯♭]?/g)||[]).map(x=>(PC[x[0].toLowerCase()]+(/[#♯]/.test(x[1]||'')?1:/[b♭]/.test(x[1]||'')?11:0))%12);
/* the row: the student's motive, and then the tones that are still missing */
export const row=(S,r)=>{const m=[...new Set(tones(S.motive))],o=[...m],l=[0,1,2,3,4,5,6,7,8,9,10,11].filter(x=>!m.includes(x));while(l.length)o.push(l.splice(Math.floor(r()*l.length),1)[0]);return o};
/* a harmonic field: some tones of the row, and each has its place in one octave only */
export function fields(S){const r=rnd(S.z*3+7),R=row(S,r),[,lo,hi]=IN[S.inst],o=[];for(let i=0;i<S.nf;i++){const n=5+Math.floor(r()*3),pcs=[...Array(n)].map((_,j)=>R[(i*5+j)%12]),F=pcs.map((pc,j)=>{const at=lo+(hi-lo)*((j*2+1)%n+r()*.8)/n;let k=Math.round((at-pc)/12)*12+pc;while(k<lo)k+=12;while(k>hi)k-=12;return k});o.push([...new Set(F)].sort((a,b)=>a-b))}return o}
/* S: inst, len (quarter notes), nf, T P D M (four curves), ch (how much of each character), sw (how quickly they change), motive, z */
export function compose(S){const r=rnd(S.z),F=fields(S),N=[],LEN=S.len*48,[,lo,hi]=IN[S.inst];let t=0,last=F[0][Math.floor(F[0].length/2)],was='',id=0;const piv=F[0][Math.floor(F[0].length*.5)],seg=[];
 const M=tones(S.motive);if(M.length>1){/* the motive speaks first, and alone */let k=last;seg.push([0,'sing']);M.slice(0,8).forEach((pc,i)=>{let q=Math.round((k-pc)/12)*12+pc;if(i&&r()<.35)q+=r()<.5?12:-12;while(q<lo)q+=12;while(q>hi)q-=12;const d=[48,24,72,36][Math.floor(r()*4)];N.push({t,d,k:q,dy:i===M.length-1?4:3,te:0,c:'sing',id:id++,m:1});t+=d;k=q});t+=36;last=k}
 while(t<LEN){const u=t/LEN,a=cur(S.T,u),p=cur(S.P,u),d=cur(S.D,u),m=cur(S.M,u),f=F[Math.min(F.length-1,Math.floor(u*F.length))],w={sing:1.25-a,run:.15+1.3*a,spike:.1+.8*d*d+.3*a,pivot:.6,whisper:.12+.9*m*(1-d*.6),leap:.1+1.1*p};let s=0;for(const c of CK)s+=w[c]*S.ch[c]*(c===was?S.sw>.5?.15:1.6:1);let x=r()*s,c='sing';for(const q of CK){x-=w[q]*S.ch[q]*(q===was?S.sw>.5?.15:1.6:1);if(x<=0){c=q;break}}if(s<=0)c='sing';was=c;seg.push([t,c]);
  const at=()=>f.reduce((b,k,i)=>Math.abs(k-last)<Math.abs(f[b]-last)?i:b,0),step=(n)=>{let i=at()+(r()<.5?-1:1)*n;if(i<0)i=-i;if(i>=f.length)i=2*(f.length-1)-i;return f[clamp(i,0,f.length-1)]},lv=b=>clamp(Math.round(b+(d-.5)*3+(r()-.5)*4*d*d),0,5),te=l=>r()<m*.85?l[Math.floor(r()*l.length)]:0,put=(k,dd,dy,q=0,to=0)=>{N.push({t,d:dd,k,dy,te:q,to,c,id:id++});t+=dd;last=k};
  const long=S.sw>.75?.5:S.sw>.4?1:1.8,cnt=(x,y)=>Math.max(1,Math.round((x+r()*(y-x))*long));
  if(c==='sing'){const n=cnt(1,2.6);for(let i=0;i<n;i++){const q=te([1,2,4,5,7]),k=step(1+Math.floor(r()*(1+2*p)));put(k,[72,96,120,144,192][Math.floor(r()*(2+3*(1-a)))],lv(2.2),q,q===4?step(1):q===5?k+1+Math.floor(r()*2):0)}}
  else if(c==='run'){const n=cnt(5,11),dd=a>.55?6:r()<.5?12:6;let dir=r()<.5?1:-1;const dy=lv(2.6);for(let i=0;i<n;i++){let j=at()+dir*(1+(r()<p*.6?1+Math.floor(r()*2):0));if(j<0||j>=f.length){dir=-dir;j=clamp(at()+dir,0,f.length-1)}put(f[j],dd,clamp(dy+(i===n-1?1:0),0,5),i===n-1?te([1,4]):0,f[j]);if(N.at(-1).te===4)N.at(-1).te=0;if(r()<.2)dir=-dir}}
  else if(c==='spike'){const n=cnt(1,2.4);for(let i=0;i<n;i++){put(r()<.5?f[Math.floor(r()*2)]:f[f.length-1-Math.floor(r()*2)],12,clamp(lv(4.4),3,5),te([3,1,7]));t+=12*Math.floor(1+r()*3*(1.4-a))}}
  else if(c==='pivot'){const n=cnt(2,6),dy=lv(2.4);for(let i=0;i<n;i++){const g=r()<.35+a*.3;if(g){const k=step(1);put(k,6,clamp(dy-1,0,5))}put(piv,[12,18,24,36][Math.floor(r()*4)],clamp(dy+(i%3===0?1:0),0,5),te([1,2,3,7]))}}
  else if(c==='whisper'){const n=cnt(2,5);for(let i=0;i<n;i++)put(step(1+Math.floor(r()*2)),[12,24,24,48][Math.floor(r()*4)],Math.floor(r()*2),r()<.35+m*.65?[6,3,2,6][Math.floor(r()*4)]:0)}
  else{const n=cnt(3,6),dd=a>.5?12:24,dy=lv(3);let up=r()<.5;for(let i=0;i<n;i++){const h=Math.max(1,Math.round(f.length*(.5-.35*p)));put(up?f[f.length-1-Math.floor(r()*h)]:f[Math.floor(r()*h)],dd,clamp(dy+(r()<d*.4?2:0),0,5),te([1,4,7]),0);if(N.at(-1).te===4){const L=N.at(-1),x='wb'.includes(IN[S.inst][6])?12:99,g=(up?f:[...f].reverse()).filter(k=>k!==L.k&&Math.abs(k-L.k)<=x);L.to=g[0]??(up?f[0]:f.at(-1))}up=!up}}
  const rest=(1-a)*r()*(c==='run'?1:2)*60;t+=Math.round(rest/12)*12;if(r()<.12*(1.3-a))t+=48}
 /* quick notes keep the loudness of the one before, except for real accents */for(let i=1;i<N.length;i++){const a=N[i-1],b=N[i];if(b.t-a.t<36&&b.c===a.c&&Math.abs(b.dy-a.dy)<3)b.dy=a.dy}
 const l=N.at(-1);if(l){l.d=Math.max(l.d,192);l.dy=0;l.te=0;t=l.t+l.d}return{N,F,piv,seg,len:t,row:row(S,rnd(S.z*3+7))}}
/* the solo as a printed score: no bar lines that count, only dotted ones where a thought ends */
const SPE=[[0,0],[0,1],[1,0],[2,-1],[2,0],[3,0],[3,1],[4,0],[5,-1],[5,0],[6,-1],[6,0]],sp=k=>{const[s,a]=SPE[((k%12)+12)%12];return[Math.floor(k/12)-1,s,a]};
export function toQ(C,S,meta){const I=IN[S.inst],two=!I[4],oc=I[5]*12,bars=[],ends=[];let cuts=[0];const at=new Set(C.N.map(n=>n.t));for(const[t]of C.seg)if(t-cuts.at(-1)>=168&&(at.has(t)||!C.N.some(n=>n.t<t&&n.t+n.d>t)))cuts.push(t);if(C.len-cuts.at(-1)<60&&cuts.length>1)cuts.pop();cuts.push(C.len);let dy=-1,dt=-99,te=0;
 for(let b=0;b<cuts.length-1;b++){const a=cuts[b],z=cuts[b+1],V=two?[[],[]]:[[]],p=two?[a,a]:[a];for(const n of C.N){if(n.t<a||n.t>=z)continue;const h=two&&n.k<60?1:0;if(n.t>p[h])V[h].push({d:n.t-p[h],p:[]});const pv=V[h].at(-1);if(pv&&pv.t0===n.t){pv.p.push(sp(n.k+oc));pv.p.sort((x,y)=>x[0]*12+x[1]*1.7-y[0]*12-y[1]*1.7);(pv.refs||=[]).push(n.id);continue}if(n.t<p[h]){const l=V[h].at(-1),cutd=n.t-(p[h]-l.d);if(l.p.length&&cutd>=3){l.d=cutd;p[h]=n.t}else continue}const e={d:Math.min(n.d,z-n.t),p:[sp(n.k+oc)],ref:n.id,t0:n.t};if(n.te===5)e.tr='trill';if(n.te===4&&n.to)e.gl=1;if(n.te!==te&&n.te!==5&&te!==5||n.te&&n.te!==5&&te===5)e.tx=n.te?TE[n.te][I[6]]:[1,2,6].includes(te)?'ord.':'';te=n.te;if(n.dy!==dy&&(n.t-dt>=42||Math.abs(n.dy-dy)>2)){e.dyn=DYN[n.dy];dy=n.dy;dt=n.t}if(n.c==='spike')e.ac=1;V[h].push(e);p[h]=n.t+e.d}V.forEach((v,h)=>{if(p[h]<z)v.push({d:z-p[h],p:[]})});bars.push({s:V.map(v=>[v]),len:z-a});const la=C.N.findLast(n=>n.t<z&&n.t>=a);if(la){ends.push(la.id);const w=meta.al?.[la.id];if(w){const m=Math.max(4,Math.ceil(w*2.4));bars.push({s:(two?[0,1]:[0]).map(()=>[[...Array(m)].map(()=>({d:24,p:[],x:1}))]),len:m*24,tx:`electronics alone, ${Math.round(w)}″`})}}}
 return{t:meta.t,by:meta.by,free:1,dash:1,one:two?null:I[4],fifths:0,num:4,den:4,bpm:S.bpm,mark:`${I[0]}, quarter = ${S.bpm}`,bars,ends}}
/* ---- the instrument: a sampled player, and seven ways to go beyond ---- */
export const GM='sf_GMbank.sf2',N0=60,ORC=`giGM   sfload "${GM}"                ; 128 instruments
gindx  = 0
while gindx < 128 do
 gip   sfpreset gindx, 0, giGM, gindx
 gindx = gindx+1
od`,BODY=`; p4 key, p5 loudness, p6 place, p7 which instrument, p8 what is done to it, p9 the goal of a slide or a trill
; p8: 1 flutter, 2 harmonic, 3 click, 4 a small bend, 5 trill, 6 noise, 7 two sounds, 8 a glissando with the fingers, 9 a real slide, 10 a cluster
; 8, 9 and 10 play nothing themselves: they call this instrument again, once for each piece (p8 = 11 first, 12 between, 13 last)
ihz    = cpsmidinn(p4)
ipart  = (p8 >= 11 ? 1 : 0)
iwait  = p(11)                           ; a piece waits until it is its turn
imany  = (p8 >= 8 && p8 <= 10 ? 1 : 0)
if p8 == 10 then                         ; five keys at once
 indx  = -2
 while indx <= 2 do
  schedule p1, 0, p3, p4+indx, p5, p6, p7, 0, p4, p10*.5, 0
  indx = indx+1
 od
elseif imany == 1 then
 iway  = abs(p9-p4)
 idir  = signum(p9-p4)
 ilast = max(.1, p3*.2)                  ; how long the goal stays
 ilast = min(ilast, p3*.4)
 if p8 == 8 then                         ; every key has its own tone, and the hand gets faster
  irun  = min(p3*.5, iway*.068)
  istep = max(1, ceil(iway/min(16, max(1, irun*19))))
  imax  = ceil(iway/istep)
  iov   = .018
 else                                    ; the finger stays on the string: pieces of two semitones, one into the other
  irun  = min(p3*.55, .12+iway*.09)
  istep = 2
  imax  = ceil(iway/istep)
  iov   = .04
 endif
 ibeg  = p3-ilast-irun
 ione  = (p8 == 8 ? ibeg+irun*(1/imax)^.8 : ibeg)
 schedule p1, 0, ione+iov, p4, p5, p6, p7, 11, p4, p10, 0
 indx  = 0
 while indx < imax do
  if p8 == 8 then
   iat  = ibeg+irun*(indx/imax)^.8
   ito  = ibeg+irun*((indx+1)/imax)^.8
   if indx > 0 then
    ik1 = p4+idir*istep*indx
    schedule p1, 0, ito+iov, ik1, p5*.92, p6, p7, 12, ik1, p10, iat
   endif
  else
   iat  = ibeg+irun*indx/imax
   irat = iway/irun*idir
   ik1  = p4+(p9-p4)*indx/imax
   ik2  = p4+(p9-p4)*(indx+1)/imax
   schedule p1, 0, ibeg+irun*(indx+1)/imax+iov, ik1, p5*.95, p6, p7, 12, ik2+irat*iov, p10, iat
  endif
  indx = indx+1
 od
 schedule p1, 0, p3, p9, p5, p6, p7, 13, p9, p10, ibeg+irun
endif
if imany == 1 then
 turnoff
endif
ilen   = p3-iwait
irise  = (p8 >= 12 ? .018 : .005)
irel   = (p8 == 11 || p8 == 12 ? .022 : min(.09, ilen*.3))
aenv   linseg 0, iwait+.0001, 0, irise, 1, max(ilen-irel-irise-.0001, .001), 1, irel, 0
kfr    init 1
if p8 == 4 then                          ; the lip or the finger bends the tone
 kfr   linseg 1, p3*.35, 1, p3*.4, cpsmidinn(p9)/ihz, p3*.25, cpsmidinn(p9)/ihz
elseif p8 == 12 then                     ; one piece of a slide
 kfr   expseg 1, iwait+.0001, 1, max(ilen-.0001, .001), cpsmidinn(p9)/ihz
elseif p8 == 5 then                      ; a trill
 ktr   lfo 1, 9.5, 3
 kfr   = 1+ktr*(cpsmidinn(p9)/ihz-1)
endif
ikey   = (p8 == 2 ? p4+12 : p4)
ik     = int((p8 == 12 ? (p4+p9)/2 : ikey)+.5)
aL, aR sfplay3 30+90*p5, ik, 1, kfr*cpsmidinn(ikey)/cpsmidinn(ik)*(p8 == 2 ? .5 : 1)*(p8 == 2 ? 2 : 1), int(p7), 0, 0
asig   = (aL+aR)/32768
asig   tone asig, limit(ihz*(3+14*p5*p5), 900, 15000)
if p8 == 1 then                          ; a fluttering tongue, or a tremolo of the bow
 atr   lfo .5, 23, 1
 anz   rand .02*p5, 2, 1
 asig  = asig*(.85+atr*1.2)+anz*(.5+atr)
elseif p8 == 2 then                      ; a harmonic: only the lowest partials
 asig  tone asig, ihz*2.6
 asig  = asig*1.3
elseif p8 == 3 then                      ; hardly begun, already over
 anz   rand .6, 2, 1
 anz   butterbp anz, limit(ihz*2.2, 300, 5000), 900
 asig  = (asig+anz*.25)*expseg:a(1, .055, .03, 1, .0001)*6
elseif p8 == 6 then                      ; mostly noise
 anz   rand 1, 2, 1
 a1    butterbp anz, ihz, ihz*.06
 a2    butterbp anz, limit(ihz*3, 20, 14000), ihz*.3
 asig  = asig*.12+a1*2.2+a2*.3
elseif p8 == 7 then                      ; two sounds at once, and what they make of one another
 aL2, aR2 sfplay3 80, ik+6, .7, 1.018, int(p7), 0, 0
 am    = (aL2+aR2)/32768
 asig  = (asig*.75+am+asig*am*5)*.8
endif
asig   = asig*aenv*p5*p10*(1-imany)`;
/* levels, so that a flute is as loud as a piano */
export const LV={flute:1.567,oboe:1.0,clar:1.841,bsn:3.162,sax:3.388,trp:3.055,trb:3.802,vln:1.531,vla:1.995,vc:2.089,gtr:2.213,harp:1.396,pno:2.884,acc:3.802,vib:1.718,vox:3.981};
/* a glissando is something else on every instrument: keys on a flute, a real slide on a string, a small bend on a guitar, a cluster on a piano */
export const how=(inst,n)=>{const f=IN[inst][6],to=n.to||n.k,w=Math.abs(to-n.k);if(n.te!==4)return[n.te||0,to];if(f==='k')return[10,n.k];if(!w)return[0,n.k];if(f==='p')return[4,n.k+clamp(to-n.k,-2,2)];if(w<=1)return[4,to];return[f==='s'||f==='v'||inst==='trb'?9:8,to]};
export const soloRow=(inst,s,d,n,z,pan)=>{const[a,to]=how(inst,n);return`i ${N0} ${r3(s)} ${r3(Math.max(.05,d))} ${n.k} ${r3(z)} ${r3(pan)} ${IN[inst][3]} ${a} ${to} ${LV[inst]} 0`};
/* the ensemble around: [name, program, level] */
export const EN={str:['Strings',48,1.514],slow:['Slow strings',49,1.462],trem:['Strings, tremolo',44,2.399],pizz:['Strings, pizzicato',45,2.239],choir:['A choir',52,2.265],horn:['Horns',60,1.23],clar:['Clarinets',71,1.549],flute:['Flutes',73,1.514],vib:['Vibraphone',11,1.38],mar:['Marimba',12,2.723],harp:['Harp',46,1.023],cel:['Celesta',8,3.936],bell:['Tubular bells',14,2.317],pno:['Piano',0,2.723],glass:['Bowed glass',92,1.862],org:['A small organ',19,3.89]};
export const ensRow=(e,s,d,k,z,pan)=>`i ${N0} ${r3(s)} ${r3(Math.max(.05,d))} ${k} ${r3(z)} ${r3(pan)} ${EN[e][1]} 0 ${k} ${EN[e][2]} 0`;
