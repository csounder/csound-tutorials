/* The Well-Tuned Csound: clouds over a piano tuned in fifths and sevenths, a room full of standing tones, a tune that goes through the history of tuning, steps without an octave, and overtones of overtones. After ideas of La Monte Young, Ben Johnston, Wendy Carlos and Kyle Gann, all tunes, chords and sounds are our own. Dr.B & Dr.C, December 31, 2026 */
import{clamp,r3,rnd}from'./core.js';import{F,MI,cutter}from'./shop.js';
export const D=(d,c)=>r3(Math.max(.02,d-c));
export const evt=(s,i,hz,d,z,pan,x='',c='#ffd21f')=>({s:r3(s),d:r3(d),hz,i,c,row:(a,q)=>`i ${i} ${r3(a)} ${D(d,q)} ${r3(q)} ${r3(z)} ${r3(clamp(pan,.03,.97))} ${(+hz).toFixed(4)} ${r3(d)}${x!==''?' '+x:''}`});
const pick=(R,l)=>l[Math.floor(R()*l.length)],C=x=>1200*Math.log2(x),fold=x=>{while(x>=2)x/=2;while(x<1)x*=2;return x};export const cents=C,octave=fold;
/* ---- 1. twelve strings: fifths to the right, sevenths upward. [threes, sevens] */
export const GRID=[[0,0],[1,0],[2,0],[0,1],[1,1],[2,1],[3,1],[4,1],[0,2],[1,2],[2,2],[3,2]];
const gcd=(a,b)=>b?gcd(b,a%b):a;export const ratio=([a,b])=>{let n=3**a*7**b,d=1;while(n/d>=2)d*=2;return[n,d]};
export const gval=k=>{const[n,d]=ratio(GRID[k]);return n/d};export const geq=k=>2**(Math.round(12*Math.log2(gval(k)))/12);
export const CHO={fifth:['A fifth that glows',[0,1]],open:['Two fifths and a seventh',[0,1,3]],moon:['The small third 7 to 6',[1,3,4]],high:['Only sevenths',[3,8,4,9]],near:['Two neighbors',[0,5,4]],all:['The large harbor',[0,1,2,3,4]]};
/* who is struck next, and where */
export const cloud=(R,G,eq,x)=>{const k=pick(R,G),o=pick(R,x>.6?[0,1,1,2,2,3]:[0,1,1,2]);return{k,r:(eq?geq(k):gval(k))*2**o,o}};
const cloudP=o=>{const R=rnd(o.sd*7+3),out=[];let t=0,n=0;const G=o.G.length?o.G:[0];while(t<o.d-.05&&n++<2600){const u=t/o.d,v=o.n0*(o.n1/o.n0)**u,x=clamp(Math.log2(v)/5,0,1),q=cloud(R,G,o.eq==='1',x);out.push(evt(t,1,o.hz*q.r,Math.min(4,2.2+3/v),o.z*(.2+.55*R())/Math.max(1,v**.42),.25+.5*((q.o*.31+q.k*.17)%1),r3(clamp(.15+.4*R()+.3*x,0,1)),`hsl(${q.k*30} 85% 70%)`));t+=(.35+1.3*R())/v}return out};
/* ---- 2. the room of standing tones: whole numbers over one deep tone that nobody plays */
export const SETS=[['calm',[4,6,8,9,12,16]],['with a seventh',[4,6,7,8,12,14,16]],['higher',[8,9,12,14,16,18,21,24]],['neighbors',[28,31,32,42,49,56,62,64]],['a swarm',[56,57,59,61,62,63,64,112]]];export const SBASE=20;
const standP=o=>{const S=SETS[+o.S][1],b=o.hz/F(52)*SBASE;return S.map((n,i)=>evt(0,2,b*n,o.d,o.z*.62/Math.sqrt(S.length/4),.5,`${r3(o.x0)} ${r3(o.y0)} ${r3(o.x1)} ${r3(o.y1)}`,`hsl(${200+i*18} 80% 72%)`))};
/* ---- 3. a tune of our own, through five ways of tuning. degrees 0 to 6 */
export const TUN=[['The piano',[1,2**(2/12),2**(4/12),2**(5/12),2**(7/12),2**(9/12),2**(10/12)],['1','2','3','4','5','6','7']],['Only fifths',[1,9/8,81/64,4/3,3/2,27/16,16/9],['1/1','9/8','81/64','4/3','3/2','27/16','16/9']],['Pure thirds',[1,9/8,5/4,4/3,3/2,5/3,9/5],['1/1','9/8','5/4','4/3','3/2','5/3','9/5']],['The seventh partial',[1,9/8,5/4,4/3,3/2,5/3,7/4],['1/1','9/8','5/4','4/3','3/2','5/3','7/4']],['Up to thirteen',[1,9/8,5/4,11/8,3/2,13/8,7/4],['1/1','9/8','5/4','11/8','3/2','13/8','7/4']]];
/* [degree, octave, length], and under it [three more voices] */
export const SONG=[[[4,-1],1,[[0,-1],[2,-1],[4,-1]]],[[0,0],2,[[0,-1],[4,-1],[2,-1]]],[[1,0],1,[[0,-1],[4,-1],[2,-1]]],[[2,0],2,[[5,-2],[0,-1],[4,-1]]],[[1,0],1,[[5,-2],[0,-1],[4,-1]]],[[4,0],2,[[0,-1],[2,-1],[0,0]]],[[2,0],1,[[0,-1],[6,-1],[4,-1]]],[[5,0],3,[[3,-2],[0,-1],[3,-1]]],[[4,0],1,[[0,-1],[4,-1],[0,0]]],[[2,0],1,[[0,-1],[4,-1],[6,-1]]],[[0,0],1,[[3,-2],[5,-1],[3,-1]]],[[1,0],3,[[4,-2],[1,-1],[6,-1]]],[[4,-1],1,[[4,-2],[3,-1],[1,-1]]],[[2,0],2,[[0,-1],[4,-1],[6,-1]]],[[6,-1],1,[[0,-1],[4,-1],[2,-1]]],[[5,-1],2,[[3,-2],[0,-1],[3,-1]]],[[6,-1],1,[[3,-2],[0,-1],[5,-1]]],[[0,0],4,[[0,-2],[4,-1],[2,-1]]]];
export const deg=(st,[d,o])=>TUN[st][1][d]*2**o;const VC=['#ffd21f','#ff8f5a','#ff9fd0','#7fe0d0'];
export const verse=(st,hz,z,at,tp)=>{const out=[];let t=at;SONG.forEach(([m,l,h],i)=>{const L=l*tp;out.push(evt(t,3,hz*2*deg(st,m),L*1.04,z*.5,.62,'',VC[0]));h.forEach((q,k)=>{const f=hz*2*deg(st,q),lone=st<3||l<2;if(lone){const same=i&&SONG[i-1][2][k][0]===q[0]&&SONG[i-1][2][k][1]===q[1];out.push(evt(t,3,f,L*1.03,z*(k?.27:.36),[.3,.42,.78][k],'',VC[k+1]))}else{/* the interval also becomes a rhythm: as many strokes as the ratio says */const n=clamp(Math.round(L/.42*[1,1.5,1.25][k]*(st===4?1.17:1)),1,12);for(let j=0;j<n;j++)out.push(evt(t+j*L/n,3,f,L/n*.82,z*(k?.27:.36)*(j?.8:1.1),[.3,.42,.78][k],'',VC[k+1]))}});t+=L});return[out,t-at]};
export const SLEN=SONG.reduce((s,q)=>s+q[1],0);const hymnP=o=>{const n=Math.round(o.n),tp=o.d/n/(SLEN+.6),out=[];for(let k=0;k<n;k++){const st=clamp(Math.round(+o.a+(+o.b-+o.a)*(n>1?k/(n-1):0)),0,4);out.push(...verse(st,o.hz,o.z,k*o.d/n,tp)[0])}return out};
/* ---- 4. steps of the same size, and no octave. how well does a step hit the pure intervals? */
export const PURE=[['6/5',6/5,'#7fe0d0'],['5/4',5/4,'#8fd0ff'],['4/3',4/3,'#cfd8dc'],['3/2',3/2,'#ffd21f'],['7/4',7/4,'#ff8f5a'],['2/1',2,'#b9a5ff']];
export const miss=(c,r)=>{const x=C(r)/c;return(Math.round(x)-x)*c};export const good=c=>Math.sqrt([3/2,3/2,5/4,6/5].reduce((s,r)=>s+miss(c,r)**2,0)/4);
export const CAR=[['Alpha',77.965],['Beta',63.833],['Gamma',35.099],['The piano',100]];
const stepP=o=>{const R=rnd(o.sd*11+5),out=[],c=+o.c,n=r=>Math.round(C(r)/c),th=n(5/4),mi=n(6/5),fi=n(3/2),se=n(7/4);let t=0,root=0;const f=k=>o.hz*2*2**(k*c/1200),tp=o.tp;while(t<o.d-tp*2){const mn=R()<.4,ch=[0,mn?mi:th,fi,...(R()<.4?[se]:[])];ch.forEach((k,i)=>out.push(evt(t,4,f(root+k-(i?0:0)),tp*4*1.02,o.z*.26,.3+.13*i,'','#b9a5ff')));out.push(evt(t,4,f(root)/2,tp*4,o.z*.24,.5,'','#8fd0ff'));let m=pick(R,ch)+fi;for(let j=0;j<4;j++){if(t+j*tp<o.d)out.push(evt(t+j*tp,4,f(root+m),tp*(.9+R()*.5),o.z*.34,.68,'','#ffd21f'));m+=pick(R,[-2,-1,1,2,3,-3])}t+=tp*4;root+=pick(R,[fi-th*2,-th,th,-mi,mi,th-fi,2,-2]);if(root>fi)root-=fi;if(root<-fi)root+=fi}return out};
/* ---- 5. overtones 8 to 15, and on each of them overtones 8 to 15 */
export const HT=[8,9,10,11,12,13,14,15];export const hh=(r,n)=>r*n/64;
/* the next ground: one that has a tone in common, or nearly */
export const kin=(R,r,n)=>{const x=fold(hh(r,n)),l=[];for(const q of HT)for(const m of HT)if(q!==r&&Math.abs(C(fold(hh(q,m))/x))<9)l.push([q,m]);return l.length?pick(R,l):[pick(R,HT),n]};
export const wander=(R,s,mx)=>{const top=HT.slice(0,mx);let n=s.n;n=top[clamp(top.indexOf(n)+pick(R,[-2,-1,1,1,2]),0,top.length-1)]??8;s.n=n;if(R()<.18){const[r,m]=kin(R,s.r,n);s.r=r;s.n=top.includes(m)?m:pick(R,top);return 1}return 0};
const ringP=o=>{const R=rnd(o.sd*5+9),s={r:8,n:8},out=[],mx=Math.round(o.mx),b=o.hz;let t=0,t0=0,r0=8;const low=(a,z)=>{[[8,-1],[12,-1],[8,0],[10,0]].forEach(([n,q],i)=>{if(HT.slice(0,mx).includes(n))out.push(evt(a,1,b*hh(r0,n)*2**q,Math.min(4,z-a+2),o.z*.5,.35+.1*i,.3,`hsl(${(r0-8)*45} 80% 66%)`))})};low(0,3);while(t<o.d-.1){const ch=wander(R,s,mx),L=pick(R,[1,1,1,2,2,3])*o.tp;if(ch){r0=s.r;low(t,t+4)}out.push(evt(t,1,b*2*hh(s.r,s.n)*(R()<.18?2:1),3,o.z*(.45+.3*R()),.62,r3(.3+.4*R()),`hsl(${(s.r-8)*45} 90% 74%)`));t+=L}return out};
const S5=['sd','Another throw of the dice',1,99,1];
export const K={
 cloud:{t:'A cloud over the strings',c:'#ff9fd0',f:()=>({hz:F(51),d:24,z:.6,G:[0,1,3],n0:3,n1:18,eq:'0',sd:1}),s:[['d','Length',3,240,1,'s'],['n0','Strokes in a second, at the beginning',.5,28,.5],['n1','at the end',.5,28,.5],S5],m:[['eq','The tuning',[['0','fifths and sevenths'],['1','like on the piano']]]]},
 stand:{t:'A walk through standing tones',c:'#8fd0ff',f:()=>({hz:F(52),d:20,z:.6,S:1,x0:.1,y0:.2,x1:.8,y1:.7}),s:[['d','Length',4,240,1,'s'],['x0','From: left, right',0,1,.01],['y0','From: front, back',0,1,.01],['x1','To: left, right',0,1,.01],['y1','To: front, back',0,1,.01]],m:[['S','The numbers',SETS.map((q,i)=>[i,q[0]])]]},
 hymn:{t:'The tune',c:'#ffd21f',f:()=>({hz:F(55),d:32,z:.6,a:1,b:2,n:2}),s:[['d','Length',8,240,1,'s'],['n','How many times',1,6,1]],m:[['a','The first time',TUN.map((q,i)=>[i,q[0]])],['b','The last time',TUN.map((q,i)=>[i,q[0]])]]},
 step:{t:'Steps without an octave',c:'#b9a5ff',f:()=>({hz:F(48),d:20,z:.6,c:77.965,tp:.32,sd:1}),s:[['d','Length',3,180,1,'s'],['c','One step, in cents',30,130,.1],['tp','Tempo: one short tone',.12,1.2,.01,'s'],S5],m:[]},
 ring:{t:'Overtones of overtones',c:'#7fe0d0',f:()=>({hz:F(51),d:24,z:.6,mx:8,tp:.24,sd:1}),s:[['d','Length',3,240,1,'s'],['mx','How many overtones',3,8,1],['tp','Tempo: one short tone',.08,1,.01,'s'],S5],m:[]}};
export const mk=(k,o={})=>({k,s:0,pan:.5,...K[k].f(),...o});
const PF={cloud:cloudP,stand:standP,hymn:hymnP,step:stepP,ring:ringP},cache=new Map;const parts0=o=>{const q=JSON.stringify({...o,s:0});if(!cache.has(q)){if(cache.size>40)cache.clear();cache.set(q,PF[o.k](o).filter(e=>e.s<o.d+1))}return cache.get(q)};
export function ink(g,o,x,y,t){const X=x(o.s),px=x(1)-x(0),on=t!=null&&t>=o.s;for(const e of parts(o)){const now=on&&t-o.s>=e.s&&t-o.s<e.s+Math.max(.1,e.i===1?.25:e.d),a=X+e.s*px,z=+e.row(0,0).split(' ')[5],w=Math.max(2,(e.i===1?.35:e.d*.94)*px),h=2+8*z;g.fillStyle=now?'#ffffff':e.c;if(e.i===2){const q=e.row(0,0).split(' ').map(Number);for(let i=0;i<60;i++){const u=i/60,s=u*u*(3-2*u),A=Math.abs(Math.cos(6.28318*e.hz*(q[9]+(q[11]-q[9])*s)*7.3/343+e.hz*.37))*Math.abs(Math.cos(6.28318*e.hz*(q[10]+(q[12]-q[10])*s)*5.1/343+e.hz*.629));g.globalAlpha=.1+.8*A;g.fillRect(a+u*w,y(e.hz)-1-4*A,w/60+1,2+8*A)}}else{g.globalAlpha=now?1:.75;g.fillRect(a,y(clamp(e.hz,34,8000))-h/2,w,h)}}g.globalAlpha=1}
const N=(k,s,o)=>mk(k,{s,...o});
export const PIECES={
 suite:['Between the Keys',()=>[N('stand',0,{d:26,S:1,x0:.05,y0:.1,x1:.5,y1:.6,z:.5}),N('cloud',16,{d:30,n0:1.5,n1:18,G:[0,1,3,4]}),N('hymn',47,{d:44,a:1,b:3,n:2}),N('step',92,{d:18,c:77.965}),N('ring',110,{d:28,tp:.22}),N('cloud',134,{d:20,n0:20,n1:1.5,G:[0,1],hz:F(39)})]],
 cloud:['Rain on Two Fifths',()=>[N('cloud',0,{d:22,G:[0,1,3],n0:2,n1:22}),N('cloud',21,{d:24,G:[3,8,4,9],n0:22,n1:3,hz:F(51)})]],
 stand:['Four Steps to the Window',()=>[N('stand',0,{d:18,S:1,x0:.05,y0:.1,x1:.3,y1:.5}),N('stand',16,{d:18,S:3,x0:.3,y0:.5,x1:.7,y1:.3}),N('stand',32,{d:16,S:0,x0:.7,y0:.3,x1:.95,y1:.9})]],
 hymn:['One Tune, Five Centuries',()=>[N('hymn',0,{d:95,a:0,b:4,n:5})]],
 step:['Alpha, Beta, Gamma',()=>[N('step',0,{d:14,c:77.965}),N('step',15,{d:14,c:63.833,sd:3}),N('step',30,{d:14,c:35.099,sd:6})]],
 ring:['The Ground Moves',()=>[N('ring',0,{d:45,sd:2})]]};
/* a frame or a lasso may take only a part of a sound */
export const parts=cutter(parts0);
