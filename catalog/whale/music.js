/* Csound Whale: units, phrases, themes and songs, how a song changes from year to year, and music for people who lie in the water. All calls are our own. Dr.B & Dr.C, December 31, 2026 */
import{clamp,r3,rnd}from'./core.js';import{F,MI,cutter}from'./shop.js';
export const D=(d,c)=>r3(Math.max(.03,d-c));
const evt=(s,i,hz,d,z,pan,x='')=>({s:r3(s),d:r3(d),hz,i,row:(a,c)=>`i ${i} ${r3(a)} ${D(d,c)} ${r3(c)} ${r3(z)} ${r3(clamp(pan,.03,.97))} ${r3(hz)} ${r3(d)}${x?' '+x:''}`});
/* name, Hz, seconds, pitch in half-tones at five places, roughness, pulses from, to, color */
export const U={
 low:['a long, low moan',82,2.6,[-1,1,2,1,-2],.12,0,0,'#5fa8ff'],
 up:['a moan that rises',130,1.7,[-3,-1,2,6,11],.1,0,0,'#7fe0d0'],
 down:['a moan that falls',260,1.8,[5,4,1,-4,-9],.08,0,0,'#9fc5ff'],
 bow:['a bow, up and down',210,2,[-4,2,6,3,-5],.05,0,0,'#a5e887'],
 cry:['a high cry',620,1.5,[-6,3,5,4,-2],.03,0,0,'#ffd21f'],
 fiddle:['like a violin',940,1.9,[0,1,.5,1.5,0],.02,0,0,'#ffe9a0'],
 chirp:['a chirp',900,.32,[-7,-2,3,9,14],0,0,0,'#ffb35c'],
 whoop:['a whoop',150,.62,[-6,-4,0,9,17],.15,0,0,'#ff8f6b'],
 growl:['a growl',95,1.6,[0,1,0,-1,-3],.8,26,17,'#c77dff'],
 door:['a creaking door',330,1.9,[-2,0,3,5,8],.45,9,34,'#ff9fd0'],
 knock:['knocking',140,1.5,[0,0,-1,-1,-2],.5,5,11,'#d9a066'],
 sigh:['a sigh',420,1.3,[2,1,-3,-8,-14],.3,0,0,'#cfd8dc']};
export const UK=Object.keys(U);
/* ---- one call, with its echoes from the bottom ---- */
export const call=(u,o)=>{const[,hz,d,c,ro,p0,p1]=U[u],sp=o.sp||1,f=hz*2**((o.tr||0)/12)*sp,L=d*(o.st||1)/sp,v=o.v||0,R=o.R||(()=>.5),k=c.map(x=>r3(x*(1+v*(R()-.5)*1.2)+v*(R()-.5)*3)),far=o.far||0,lp=r3(clamp(9000*2**(-far*4.6),260,9000)*Math.min(1,sp**.4)),E=[evt(o.s,1,r3(f),L*(1+v*(R()-.5)*.5),o.z*(1-.55*far),o.pan,`${k.join(' ')} ${r3(clamp(ro+(o.ro||0),0,1))} ${r3(p0*sp)} ${r3(p1*sp)} ${lp}`)];
 if(o.ec>0)[[.34,.42,.72],[.81,.23,.3],[1.45,.12,.62]].forEach(([t,z,p],i)=>{if(o.ec*z>.05)E.push(evt(o.s+t*(1+far*.6)/Math.min(sp,2),1,r3(f),L,o.z*z*o.ec*(1-.4*far),.5+(o.pan-.5)*.3+(p-.5)*.5,`${k.join(' ')} ${r3(clamp(ro+(o.ro||0),0,1))} ${r3(p0*sp)} ${r3(p1*sp)} ${r3(lp*(.5-.12*i))}`))});return E};
/* ---- a song: themes, each one a phrase that comes several times ---- */
export const SONGS={one:['a song of our own, from the deep to the light',[['low','low','up'],['up','bow','cry'],['chirp','chirp','chirp','cry'],['growl','low']]],two:['a rough one, with doors and knocks',[['door','sigh'],['knock','knock','whoop'],['growl','up','down']]],three:['high, slow and bright',[['fiddle','bow'],['cry','cry','sigh'],['fiddle','chirp','down']]],four:['a conversation of low voices',[['low','down'],['whoop','whoop','low'],['growl','sigh','low']]]};
export const songOf=o=>o.so==='my'?(o.my?.length?o.my:[['low']]):SONGS[o.so][1];
export const songEv=o=>{const T=songOf(o),R=rnd(o.sd*31+7),out=[];let t=0,n=0;for(let guard=0;guard<40&&t<o.d;guard++)for(let h=0;h<T.length&&t<o.d;h++){const reps=Math.max(1,Math.round(o.rep*(1+o.v*(R()-.5))));for(let r=0;r<reps&&t<o.d;r++){T[h].forEach((u,i)=>{if(t>=o.d)return;const L=U[u][2]*o.st/o.sp;out.push({s:t,u,h,r,i,n:n++,d:L});t+=L+(o.ga*(.6+.8*R()*(.3+o.v))+(i===T[h].length-1?o.ga*1.2:0))/o.sp})}}return out};
export const songParts=o=>{const R=rnd(o.sd*77+3);return songEv(o).filter(e=>e.s+e.d*.5<o.d).flatMap(e=>call(e.u,{s:e.s,z:o.z,tr:MI(o.hz)-60,sp:o.sp,st:o.st,v:o.v*.5,R,far:o.far,ec:o.ec,pan:o.pan}))};
/* ---- what you have sung with your hand: strokes [begin, length, Hz, five places, roughness, pulses from, to] ---- */
export const handParts=o=>(o.st||[]).filter(q=>q[0]/o.sp<o.d).flatMap(([s,d,hz,c,ro,p0,p1])=>{const f=hz*o.hz/F(60)*o.sp,lp=9000*2**(-o.far*4.6),mk=(s,z,l,p)=>evt(s/o.sp,1,r3(f),Math.max(.05,d/o.sp),z,p,`${c.join(' ')} ${ro} ${r3(p0*o.sp)} ${r3(p1*o.sp)} ${r3(clamp(l,260,9000))}`);const E=[mk(s,o.z*(1-.55*o.far),lp,o.pan)];if(o.ec>.05)E.push(mk(s+.4*o.sp,o.z*.4*o.ec,lp*.5,.7),mk(s+.95*o.sp,o.z*.2*o.ec,lp*.35,.25));return E});
/* ---- several whales, each one in another place ---- */
export const choirParts=o=>{const out=[];for(let i=0;i<o.n;i++){const R=rnd(o.sd*13+i*5),q={...o,so:o.so,rep:2,sd:o.sd+i*9,sp:1,st:1.1,ga:.9,v:.4,d:o.d-i*o.la,z:o.z/Math.sqrt(o.n)*1.15,hz:o.hz*2**((R()-.5)*o.di/12),far:clamp(.1+.75*R(),0,1),ec:.7,pan:.08+.84*((i*.618+.2)%1)};if(q.d>2)songParts(q).forEach(e=>{const s=i*o.la+e.s;out.push({...e,s:r3(s)})})}return out};
/* ---- a concert for people who lie in the water ---- */
export const PMODE={five:['five tones',[0,2,4,7,9]],lyd:['bright, with a raised fourth',[0,2,4,6,7,9,11]],harm:['the overtones of one low tone',[0,7,12,16,19,22,24,26,28,30]],min:['dark',[0,2,3,7,8]]};
export const PLAYERS={glass:'glass',gull:'the gull on the cello',flute:'a flute that sings',bub:'bubbles'};
export const deg=(m,k)=>{const l=PMODE[m][1],w=l[l.length-1]>12?36:12;return l[((k%l.length)+l.length)%l.length]+w*Math.floor(k/l.length)};
export const tone=(w,s,hz,z,pan,o={})=>w==='glass'?evt(s,2,hz,o.d||9,z,pan,r3(o.ri||2.6)):w==='gull'?evt(s,3,hz*.28,o.d||4.6,z*.8,pan):w==='flute'?evt(s,4,hz,o.d||3.6,z*.75,pan,r3(o.vo??.45)):evt(s,6,hz*1.4,.5,z*.9,pan);
export const poolParts=o=>{const R=rnd(o.sd*19+5),out=[];let t=0,k=Math.floor(R()*4);const w=o.w==='all'?['glass','glass','flute','glass','gull','glass','bub']:[o.w];while(t<o.d-.5){k=clamp(k+Math.floor(R()*5)-2,-3,8);const p=w[Math.floor(R()*w.length)],hz=o.hz*2**(deg(o.mo,k)/12);if(p==='bub')for(let i=0,b=t;i<9;i++,b+=.05+R()*.16)out.push(tone('bub',b,hz*(1+R()*2.4),o.z*(.4+.5*R()),o.pan+(R()-.5)*.8));else out.push(tone(p,t,p==='flute'&&hz>900?hz/2:hz,o.z*(.6+.4*R()),o.pan+(R()-.5)*.8,{ri:o.ri,d:p==='glass'?Math.min(14,o.ri*3.4):0}));t+=o.ga*(.4+1.2*R())}return out.filter(e=>e.s<o.d)};
export const seaParts=o=>[evt(0,5,o.br,o.d,o.z*.5,.5,r3(o.wa))];
/* ---- how a song changes ---- */
export const drift=(T,R,k=.35)=>{T=T.map(p=>[...p]);if(R()<k*1.6){const p=T[Math.floor(R()*T.length)],i=Math.floor(R()*p.length),a=UK.indexOf(p[i]),q=R();if(q<.5)p[i]=UK[(a+(R()<.5?1:UK.length-1))%UK.length];else if(q<.75&&p.length<5)p.splice(i,0,p[i]);else if(p.length>1)p.splice(i,1);else p[i]=UK[(a+2)%UK.length]}return T};
export const newSong=R=>Array.from({length:3},()=>Array.from({length:2+Math.floor(R()*3)},()=>UK[Math.floor(R()*UK.length)]));
export const same=(A,B)=>{const a=A.flat(),b=B.flat(),n=Math.max(a.length,b.length);let k=0;for(let i=0;i<n;i++)if(a[i]===b[i])k++;return k/n};
const pc=['%'],S5=[['sd','Another way to sing it',1,99,1]];
export const K={
 song:{t:'A whale sings',c:'#5fa8ff',f:()=>({hz:F(60),d:48,z:.7,so:'one',rep:3,v:.35,ga:.7,st:1,sp:1,far:.15,ec:.6,sd:1}),s:[['d','Length',2,240,1,'s'],['rep','How often a phrase comes',1,8,1],['v','How free the whale is',0,1,.02,'%'],['ga','Silence between the calls',.05,4,.05,'s'],['st','How long the calls are',.4,3,.05,'times'],['sp','Speed of the tape',.125,16,.125,'times'],['far','How far away',0,1,.02,'%'],['ec','Echo from the bottom',0,1,.02,'%'],...S5],m:[['so','The song',[...Object.entries(SONGS).map(([k,v])=>[k,v[0]]),['my','the one that you have built']]]]},
 hand:{t:'My own whale',c:'#ff9fd0',f:()=>({hz:F(60),d:8,z:.7,sp:1,far:.1,ec:.5,st:[[0,2,140,[0,2,5,3,-4],.1,0,0],[2.6,1.4,420,[-6,2,5,3,-8],.05,0,0]]}),s:[['d','Length',1,180,.1,'s'],['sp','Speed of the tape',.125,16,.125,'times'],['far','How far away',0,1,.02,'%'],['ec','Echo from the bottom',0,1,.02,'%']],m:[]},
 choir:{t:'Several whales',c:'#7fe0d0',f:()=>({hz:F(60),d:60,z:.65,so:'one',n:5,la:4,di:5,sd:1}),s:[['d','Length',6,240,1,'s'],['n','How many',1,9,1],['la','The next one begins after',0,20,.5,'s'],['di','How different their voices are',0,14,.5,'half-tones'],...S5],m:[['so','The song',[...Object.entries(SONGS).map(([k,v])=>[k,v[0]]),['my','the one that you have built']]]]},
 pool:{t:'The underwater concert',c:'#ffd21f',f:()=>({hz:F(62),d:40,z:.6,w:'all',mo:'lyd',ga:1.5,ri:2.8,sd:1}),s:[['d','Length',3,180,1,'s'],['ga','Time between the tones',.15,6,.05,'s'],['ri','How long the glass rings',.3,7,.1,'s'],...S5],m:[['w','Who plays',[['all','all of them'],...Object.entries(PLAYERS)]],['mo','The tones',Object.entries(PMODE).map(([k,v])=>[k,v[0]])]]},
 sea:{t:'The sea',c:'#8aa0b8',f:()=>({hz:F(48),d:60,z:.5,br:500,wa:.7}),s:[['d','Length',3,300,1,'s'],['br','From the depth up to the surface',80,4000,10,'Hz'],['wa','How high the waves are',0,1,.02,'%']]}};
export const mk=(k,o={})=>({k,s:0,pan:.5,...K[k].f(),...o});
const PF={song:songParts,hand:handParts,choir:choirParts,pool:poolParts,sea:seaParts},cache=new Map;const parts0=o=>{const q=JSON.stringify({...o,s:0});if(!cache.has(q)){if(cache.size>50)cache.clear();cache.set(q,PF[o.k](o))}return cache.get(q)};
const offs=e=>e.i===1?e.row(0,0).split(' ').slice(8,13).map(Number):[0,0,0,0,0];
export const curve=(g,x,w,Y,hz,of,lw)=>{g.lineWidth=lw;g.lineCap='round';g.lineJoin='round';g.beginPath();for(let i=0;i<5;i++){const X=x+w*i/4,yy=Y(hz*2**(of[i]/12));i?g.lineTo(X,yy):g.moveTo(X,yy)}g.stroke()};
export function ink(g,o,x,y,t){const X=x(o.s),px=x(1)-x(0),on=t!=null&&t>=o.s&&t<o.s+o.d+3;if(o.k==='sea'){g.globalAlpha=.25;g.fillStyle=K.sea.c;const w=o.d*px;for(let i=0;i<4;i++)g.fillRect(X,y(60*2**i)-3,w,6);g.globalAlpha=1;return}for(const e of parts(o)){const now=on&&t-o.s>=e.s&&t-o.s<e.s+Math.min(e.d,3),z=+e.row(0,0).split(' ')[5];g.globalAlpha=now?1:clamp(.18+z*1.1,.15,.8);g.strokeStyle=now?'#fff':K[o.k].c;curve(g,X+e.s*px,Math.max(2,Math.min(e.d,e.i===2?3:9)*px),y,e.hz,offs(e),e.i===1?1+3.4*z:2)}g.globalAlpha=1}
const N=(k,s,o)=>mk(k,{s,...o});
export const PIECES={
 suite:['A Night on the Reef',()=>[N('sea',0,{d:196,br:420,z:.42}),N('song',6,{d:46,far:.75,ec:.8,z:.6}),N('pool',34,{d:50,w:'glass',mo:'lyd',ga:2.4,hz:F(62),z:.4}),N('song',48,{d:56,far:.1,z:.75,rep:2}),N('pool',74,{d:44,w:'flute',mo:'lyd',ga:4.4,hz:F(62),z:.42}),N('choir',100,{d:62,n:6,so:'three',z:.7}),N('pool',128,{d:48,w:'gull',ga:5.5,mo:'five',hz:F(74),z:.4}),N('pool',150,{d:34,w:'glass',mo:'harm',hz:F(38),ga:1.4,ri:4,z:.42}),N('song',166,{d:24,so:'four',far:.85,ec:1,z:.6})]],
 song:['The Song from the Deep',()=>[N('sea',0,{d:62,br:260,z:.35}),N('song',2,{d:56})]],
 choir:['Five Voices, One Song',()=>[N('choir',0,{d:60})]],
 lens:['Whale, Seal, Blackbird',()=>[N('song',0,{d:15,so:'three',ec:.5,v:.2}),N('song',17,{d:11,so:'three',sp:3,ec:.3,v:.2,rep:3,z:.55}),N('song',30,{d:11,so:'three',sp:7,ec:0,v:.2,rep:3,ga:1.6,z:.45}),N('song',43,{d:18,so:'three',ec:.6,v:.2})]],
 pool:['Floating',()=>[N('sea',0,{d:56,br:900,wa:.9,z:.3}),N('pool',2,{d:50})]],
 sea:['From the Bottom to the Light',()=>[N('sea',0,{d:20,br:110,z:.6}),N('sea',16,{d:20,br:480,z:.45}),N('sea',32,{d:22,br:2400,wa:.95,z:.4}),N('song',4,{d:22,so:'four',far:.8,ec:1}),N('pool',34,{d:18,w:'bub',ga:1.2,z:.5})]]};
/* a frame or a lasso may take only a part of a sound */
export const parts=cutter(parts0);
