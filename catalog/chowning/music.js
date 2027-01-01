/* Csound Modulations: two sines, eight recipes, a bell that begins to sing, sounds that fly, and an octave that is not an octave. After ideas of John Chowning, all notes are our own. Dr.B & Dr.C, December 31, 2026 */
import{clamp,r3,rnd}from'./core.js';import{F,MI,cutter}from'./shop.js';
export const D=(d,c)=>r3(Math.max(.03,d-c)),PHI=(1+Math.sqrt(5))/2;
const evt=(s,i,hz,d,z,pan,x='',tab)=>({s:r3(s),d:r3(d),hz,i,tab,row:(a,c)=>`i ${i} ${r3(a)} ${D(d,c)} ${r3(c)} ${r3(z)} ${r3(clamp(pan,.03,.97))} ${r3(hz)} ${r3(d)}${x?' '+x:''}`});
/* Bessel functions: how strong is each partial */
export const bess=(n,x)=>{n=Math.abs(n);let s=0;const N=60;for(let k=0;k<=N;k++){const t=Math.PI*k/N,w=k===0||k===N?.5:1;s+=w*Math.cos(n*t-x*Math.sin(t))}return s/N};
export const spectrum=(fc,fm,ix)=>{const m=new Map,N=Math.min(60,Math.ceil(ix)+4);for(let n=-N;n<=N;n++){let f=fc+n*fm,a=bess(n,ix)*(n<0&&n%2?-1:1);if(f<0){f=-f;a=-a}const k=Math.round(f*2)/2;m.set(k,(m.get(k)||0)+a)}return[...m].map(([f,a])=>[f,Math.abs(a)]).filter(q=>q[1]>.004&&q[0]<16000).sort((a,b)=>a[0]-b[0])};
/* recipes: name, carrier, modulator, seconds, loudness at five points, index at five points, a word */
export const RE={
 brass:['Brass',1,1,1.1,[0,.9,1,.85,0],[0,3.6,5,3.4,0],'The brighter, the louder. Both curves are the same. This was the discovery that made it a trumpet.'],
 clar:['A clarinet',3,2,1.2,[0,.9,1,.9,0],[4,2.2,2,2,2],'Three to two. Only every second partial is there, and at the beginning it is bright.'],
 bass:['A bassoon',5,1,.9,[0,1,.9,.8,0],[0,1.5,1.5,1.4,0],'The carrier is five times higher than the tone that you hear. So there is a hill in the spectrum, as from a wooden tube.'],
 bell:['A bell',1,1.4,7,[1,.8,.45,.12,0],[8,6.5,4,1.2,0],'One to 1.4 does not fit together. This is why it is metal. The brightness dies with the loudness.'],
 wood:['A wood drum',1,.6875,.24,[.9,1,.55,.1,0],[20,6,.6,0,0],'The index falls within a few hundredths of a second. What is left is a skin.'],
 string:['A plucked string',1,3,2.6,[1,.75,.4,.12,0],[3.2,2,.9,.3,0],'One to three, and quickly darker.'],
 glass:['Glass',1,3.53,4.5,[1,.7,.35,.1,0],[2.2,1.2,.5,.1,0],'A small index and an odd ratio: a rim, and somebody has touched it.'],
 gong:['Something that grows',1,1.618,6,[.2,.4,1,.7,0],[0,1,4,7,0],'The other way round: it begins as a sine, and opens. No instrument of the world does this.']};
export const RK=Object.keys(RE);
export const toneRow=(r,o={})=>{const[,c,m,,a,i]=r,b=o.b??1;return`${c} ${r3(m)} ${a.map(r3).join(' ')} ${i.map(x=>r3(x*b)).join(' ')}`};
export const recOf=o=>o.re==='my'?(o.my||RE.bell):RE[o.re];
export const tone=(r,s,hz,z,pan,o={})=>evt(s,1,hz,o.d||r[3],z,pan,toneRow(r,o));
const TUN={call:[0,7,12,14,7,16],walk:[0,3,5,7,10,7,5,3],wide:[0,11,-2,13,4,18,-5],bells:[0,12,5,19,10,17],one:[0]};
export const TUNES={call:'a call',walk:'a walk',wide:'wide leaps',bells:'bells',one:'only one tone, again and again',my:'as it was played'};
export const tuneParts=o=>{const r=recOf(o),R=rnd(o.sd*17+3),out=[],b=MI(o.hz);if(o.tu==='my')return(o.no||[]).filter(n=>n[0]<o.d).map(([s,m,z])=>tone(r,s,F(m+b-60),z*o.z,o.pan+(R()-.5)*.4,{b:o.br*(.35+.8*z),d:r[3]*o.le}));const l=TUN[o.tu];let t=0,k=0;while(t<o.d-.05){const m=b+l[k%l.length]+(k>=l.length&&R()<.2?12:0),z=.6+.4*R();out.push(tone(r,t,F(m),z*o.z,o.pan+(R()-.5)*.5,{b:o.br*(.5+.7*z),d:r[3]*o.le}));t+=o.st*(R()<.25?2:R()<.15?.5:1);k++}return out};
/* from a bell to a voice */
export const CHO={fifth:[0,7,12,16],near:[0,2,7,9],dark:[0,3,10,14],one:[0],wide:[-12,0,7,16]};
export const voiceParts=o=>{const b=MI(o.hz),l=o.ch==='my'?(o.no||[0]):CHO[o.ch],n=Math.max(1,Math.round(o.n)),out=[],S=o.d/n;for(let k=0;k<n;k++)l.forEach((x,i)=>{const u=n===1?[o.u0,o.u1]:[o.u0+(o.u1-o.u0)*k/n,o.u0+(o.u1-o.u0)*(k+1)/n];const m=b+x+(n>1?[0,2,-3,-1][k%4]:0);if(m<30||m>84)return;out.push(evt(k*S+i*o.sp,2,F(m),Math.max(.6,S*1.12-i*o.sp),o.z*1.15/Math.sqrt(l.length),o.pan+(l.length>1?(i/(l.length-1)-.5)*.8:0),`${r3(u[0])} ${r3(u[1])} ${r3(o.v0)} ${r3(o.v1)}`))});return out.filter(e=>e.s<o.d)};
/* flights: 65 places, seen from above. You sit at 0, 0, and look up (toward y) */
export const PATHS={by:['it passes by',u=>[-4+8*u,.55]],round:['around you',u=>[1.5*Math.sin(u*Math.PI*4),1.5*Math.cos(u*Math.PI*4)]],loop:['a loop with a knot',u=>[2.6*Math.sin(u*Math.PI*4+.4),2*Math.sin(u*Math.PI*6)]],insect:['an insect',u=>[1.9*Math.sin(u*Math.PI*10)*Math.cos(u*7)+.5*Math.sin(u*61),1.7*Math.cos(u*Math.PI*8+1)*Math.sin(u*5+1)+.4*Math.cos(u*53)]],spiral:['from far away, to you',u=>[4.2*(1-u)*Math.sin(u*Math.PI*7),4.2*(1-u)*Math.cos(u*Math.PI*7)]],still:['it stands still, far away',()=>[1.5,3.8]]};
export const pathOf=o=>o.pa==='my'?(o.pt||[[0,1],[1,0]]):Array.from({length:65},(_,k)=>PATHS[o.pa][1](k/64).map(r3));
const samp=p=>p.length===65?p:Array.from({length:65},(_,k)=>{const u=k/64*(p.length-1),i=Math.min(p.length-2,Math.floor(u)),f=u-i;return p.length<2?p[0]:[r3(p[i][0]+(p[i+1][0]-p[i][0])*f),r3(p[i][1]+(p[i+1][1]-p[i][1])*f)]});
const hash=s=>{let h=7;for(const c of s)h=(h*31+c.charCodeAt(0))%89989;return 1000+h};
export const SRC={hum:['a humming tone',1,1,1.6,0,F(50)],tick:['something that ticks',1,1.4,5,9,F(69)],bee:['a bee',1,.5,3,0,F(56)],glass:['glass beads',1,3.53,2,13,F(81)],drum:['a wooden drum',1,.6875,8,6,F(55)]};
export const flyParts=o=>{const p=samp(pathOf(o)),nums=[...p.map(q=>q[0]),...p.map(q=>q[1])],n=hash(nums.join()+o.pa),S=SRC[o.so],L=o.d/o.n,out=[];for(let k=0;k<o.n;k++)out.push(evt(k*L,3,S[5]*2**((MI(o.hz)-60)/12),L,o.z*(o.so==='bee'||o.so==='hum'?1.3:2.3),.5,`${n} ${S[1]} ${S[2]} ${S[3]} ${S[4]} ${o.ro}`,`f ${n} 0 -130 -2 ${nums.join(' ')}`));return out};
/* the number that takes the place of the octave */
export const gHz=(b,r,k,n=9)=>b*r**(k/n);
export const goldParts=o=>{const R=rnd(o.sd*29+1),out=[],n=Math.round(o.n),b=o.hz,g=1/PHI;for(let k=0;k<n;k++){const u=(k*g+.13*o.sd)%1,a=k/n,arch=1-Math.abs(a-g)/(a<g?g:1-g),st=o.d*.82*a**.9,L=clamp(o.d*(.16+.3*u),2,o.d-st),oc=Math.floor(R()*(1+o.oc*(.4+.6*arch)))-(R()<.3?1:0),s=[0,2,5,7,3,8,4][Math.floor(R()*7)];const hz=gHz(b,o.ra,oc*9+s);if(hz>50&&hz<5200)out.push(evt(st,4,hz,L,o.z*(.42+.5*arch)*(hz>1800?.55:1)*(hz<140?1.3:1),.08+.84*((k*g)%1),`${r3(o.sr||o.ra)} ${r3(o.ix*(.3+arch))} ${r3(.15+.6*u)}`))}return out.map(e=>e)};
const S5=[['sd','Another way to play it',1,99,1]];
export const K={
 tone:{t:'Two sines',c:'#ffd21f',f:()=>({hz:F(60),d:12,z:.6,re:'bell',tu:'call',st:.5,le:1,br:1,sd:1}),s:[['d','Length',1,180,.5,'s'],['st','From one tone to the next',.08,4,.02,'s'],['le','How long a tone lasts',.2,3,.05,'times'],['br','Brightness (the index)',0,3,.05,'times'],...S5],m:[['re','The recipe',[...RK.map(k=>[k,RE[k][0]]),['my','the one that I have built']]],['tu','What it plays',Object.entries(TUNES)]]},
 voice:{t:'From a bell to a voice',c:'#ff9fd0',f:()=>({hz:F(55),d:16,z:.6,ch:'fifth',u0:0,u1:1,v0:.6,v1:2.2,sp:.12,n:1}),s:[['d','Length',2,90,.5,'s'],['u0','Begins as: 0 bell, 1 voice',0,1,.01],['u1','Ends as: 0 bell, 1 voice',0,1,.01],['v0','Vowel at the beginning',0,4,.1,v=>['oo','oh','ah','eh','ee'][Math.round(v)]],['v1','Vowel at the end',0,4,.1,v=>['oo','oh','ah','eh','ee'][Math.round(v)]],['sp','One after the other',0,2,.02,'s'],['n','So many chords',1,12,1]],m:[['ch','The tones',[['fifth','fifths and a third'],['near','close together'],['dark','dark'],['wide','wide'],['one','only one'],['my','as it was played']]]]},
 fly:{t:'A flight',c:'#7fe0d0',f:()=>({hz:F(60),d:9,z:.6,pa:'loop',so:'tick',n:1,ro:1}),s:[['d','Length',1,60,.5,'s'],['n','How often it flies there',1,12,1]],m:[['pa','The path',[...Object.entries(PATHS).map(([k,v])=>[k,v[0]]),['my','the one that I have drawn']]],['so','What flies',Object.entries(SRC).map(([k,v])=>[k,v[0]])],['ro','Distance',[[1,'with the room around it'],[0,'only softer']]]]},
 gold:{t:'Out of one number',c:'#ffb35c',f:()=>({hz:220,d:50,z:.6,ra:r3(PHI),n:22,oc:5,ix:1.4,sd:1}),s:[['d','Length',6,240,1,'s'],['ra','The number',1.3,2.4,.001],['n','How many tones',3,60,1],['oc','How high it climbs',1,8,1],['ix','Brightness (the index)',0,4,.05],...S5],m:[]}};
export const mk=(k,o={})=>({k,s:0,pan:.5,...K[k].f(),...o});
const PF={tone:tuneParts,voice:voiceParts,fly:flyParts,gold:goldParts},cache=new Map;const parts0=o=>{const q=JSON.stringify({...o,s:0});if(!cache.has(q)){if(cache.size>50)cache.clear();cache.set(q,PF[o.k](o))}return cache.get(q)};
export function ink(g,o,x,y,t){const X=x(o.s),px=x(1)-x(0),on=t!=null&&t>=o.s&&t<o.s+o.d+3;for(const e of parts(o)){const now=on&&t-o.s>=e.s&&t-o.s<e.s+e.d,a=X+e.s*px,w=Math.max(2,e.d*px),c=now?'#fff':K[o.k].c;if(o.k==='fly'){g.strokeStyle=c;g.lineWidth=2.5;g.globalAlpha=now?1:.8;g.beginPath();samp(pathOf(o)).forEach((p,k)=>{const xx=a+w*k/64,yy=y(e.hz)-p[0]*14;k?g.lineTo(xx,yy):g.moveTo(xx,yy)});g.stroke()}else{const G=g.createLinearGradient(a,0,a+w,0);const up=o.k==='gold';G.addColorStop(0,up?'#00000000':c);G.addColorStop(up?.45:.1,c);G.addColorStop(1,'#00000000');g.fillStyle=G;g.globalAlpha=now?1:.7;const r=e.row(0,0).split(' '),h=o.k==='voice'?6:4;g.fillRect(a,y(e.hz)-h/2,w,h);if(o.k!=='voice'){const q=o.k==='tone'?+r[10]:+r[9];g.globalAlpha*=.35;for(let n=1;n<4;n++){const f=e.hz*(1+n*q);if(f<9000)g.fillRect(a,y(f)-1,w*(.8-.2*n),2)}}}}g.globalAlpha=1}
const N=(k,s,o)=>mk(k,{s,...o});
export const PIECES={
 suite:['One Shakes the Other',()=>[N('gold',0,{d:44,n:14,oc:3,z:.5}),N('fly',20,{d:9,pa:'spiral',so:'tick',z:.55}),N('fly',34,{d:8,pa:'loop',so:'drum',z:.55}),N('fly',41,{d:10,pa:'insect',so:'glass',z:.45}),N('tone',50,{d:20,re:'bell',tu:'wide',st:1.6,hz:F(57),z:.42}),N('tone',58,{d:14,re:'wood',tu:'walk',st:.24,hz:F(55),z:.42}),N('voice',70,{d:26,ch:'fifth',hz:F(52),z:.6}),N('tone',90,{d:16,re:'gong',tu:'wide',st:3.4,hz:F(45),z:.4}),N('voice',94,{d:30,ch:'near',hz:F(57),u0:1,u1:0,v0:2,v1:.4,n:3,z:.55}),N('fly',118,{d:9,pa:'by',so:'bee',z:.5}),N('gold',120,{d:42,n:16,oc:4,sd:5,z:.5})]],
 tone:['Eight Recipes',()=>RK.map((k,i)=>N('tone',i*4.4,{d:k==='bell'||k==='gong'?3:3.6,re:k,tu:k==='bell'||k==='gong'?'bells':'walk',st:k==='bell'||k==='gong'?1.4:k==='wood'?.22:.5,hz:F(k==='bass'||k==='gong'?43:k==='glass'?72:60),z:.55}))],
 voice:['Somebody Steps Out of the Bell',()=>[N('voice',0,{d:20,ch:'fifth',hz:F(53)}),N('voice',19,{d:18,ch:'dark',hz:F(55),u0:1,u1:1,n:3,v0:2.4,v1:.8}),N('voice',37,{d:14,ch:'wide',hz:F(57),u0:1,u1:0,v0:1,v1:0})]],
 fly:['Four Flights',()=>[N('fly',0,{d:7,pa:'by',so:'bee'}),N('fly',7.5,{d:9,pa:'loop',so:'tick'}),N('fly',17,{d:10,pa:'insect',so:'glass',z:.5}),N('fly',27.5,{d:10,pa:'spiral',so:'drum'})]],
 gold:['An Octave That Is Not One',()=>[N('gold',0,{d:64,n:30})]]};
/* a frame or a lasso may take only a part of a sound */
export const parts=cutter(parts0);
