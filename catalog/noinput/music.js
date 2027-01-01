/* No-Input Csound: a mixing board that hears only itself, a room that listens to its own voice, dust that remembers, a sum that is repeated, and the art of leaving something alone. After ideas of Toshimaru Nakamura and Agostino Di Scipio. All programs and pieces are our own. Dr.B & Dr.C, December 31, 2026 */
import{clamp,r3,rnd}from'./core.js';import{F,MI,cutter}from'./shop.js';
export const D=(d,c)=>r3(Math.max(.02,d-c));
export const evt=(s,i,hz,d,z,pan,x=[],c='#ffd21f',L=null)=>({s:r3(s),d:r3(d),hz,i,c,L,row:(a,q)=>`i ${i} ${r3(a)} ${D(d,q)} ${r3(q)} ${r3(z)} ${r3(clamp(pan,.03,.97))} ${(+hz).toFixed(3)} ${r3(d)}${x.length?' '+x.map(v=>+(+v).toFixed(4)).join(' '):''}`});
const pick=(R,l)=>l[Math.floor(R()*l.length)];export const CC=['#ff8f5a','#ffd21f','#7fe0d0'];
/* ---- 1. the board. B = three channels [Hz, gain], x mixing, s tiredness */
export const board=(t,d,A,B,x0,x1,s,z)=>evt(t,1,A[0][0],d,z,.5,[B[0][0],A[1][0],B[1][0],A[2][0],B[2][0],...[0,1,2].map(i=>(A[i][1]+B[i][1])/2),x0,x1,s],CC[0],[0,1,2].map(i=>[A[i][0],B[i][0],(A[i][1]+B[i][1])/2>1.02?CC[i]:null]));
export const BD={A:[[110,1.7],[331,1.6],[870,1.4]],B:[[140,1.7],[290,1.6],[1200,1.4]]};
const at=(H,u)=>{let i=0;while(i<H.length-1&&H[i+1][0]<u)i++;const a=H[i],b=H[Math.min(i+1,H.length-1)],k=b[0]>a[0]?clamp((u-a[0])/(b[0]-a[0]),0,1):0;return a.map((v,j)=>v+(b[j]-v)*k)};
const boardP=o=>{if(!o.H)return[board(0,o.d,o.A,o.B,o.x0,o.x1,o.s0,o.z)];const n=Math.max(1,Math.round(o.d/3)),L=o.d/n,q=k=>at(o.H,k/n),ch=v=>[[v[1],v[4]],[v[2],v[5]],[v[3],v[6]]];return Array.from({length:n},(_,k)=>{const a=q(k),b=q(k+1);return board(k*L,L+.2,ch(a),ch(b),a[7],b[7],(a[8]+b[8])/2,o.z)})};
/* ---- 2. the room. W = a walk of the microphone [place in time 0 to 1, x, y] */
const roomP=o=>{const n=Math.max(1,Math.round(o.d/7)),L=o.d/n;return Array.from({length:n},(_,k)=>{const a=at(o.W,k/n),b=at(o.W,(k+1)/n);return evt(k*L,2,300,L+.2,o.z*.9,.5,[a[1],a[2],b[1],b[2],o.sp],'#8fd0ff')})};
export const WALK=[[0,.3,.5],[.3,.55,.25],[.6,.85,.6],[1,.4,.8]];
/* ---- 3. dust. it hears its own loudness from some time ago. more dust makes more dust, and when it is too much, the door closes */
export const dust=(R)=>({l:0,q:Array(9).fill(0),door:1,shut:0,M:[310,470,700,1040,1560,2300].map(f=>f*(.9+.2*R())),n:0});
export const cough=(S,f,R)=>{S.l=Math.min(1,S.l+.16);S.M.push(f);if(S.M.length>14)S.M.shift()};
/* the next tenth of a second. x: how sensitive. gives [time, Hz, length, loudness, how narrow] */
export const sweep=(S,x,R)=>{const old=S.q.shift(),out=[];S.q.push(S.l);if(S.shut>0){S.shut-=.1;if(S.shut<=0)S.door=1}const w=S.door?(.12+.5*x)+old*(7+34*x)*(1-.45*S.l):.02;let n=Math.floor(w)+(R()<w%1?1:0);n=Math.min(n,14);for(let i=0;i<n;i++){const f=pick(R,S.M)*(1+(R()-.5)*(.04+.5*S.l*S.l)),b=clamp(f,90,7000);out.push([R()*.1,b,.03+.16*R()*(1.2-S.l)+(R()<.05?.4:0),.1+.32*R()*R()+.12*S.l,3+R()*(1-S.l)*60]);if(R()<.12){S.M[Math.floor(R()*S.M.length)]=clamp(b*(R()<.5?1.02:.97),90,6000)}}S.l+=(n/9-S.l)*.16;S.l=clamp(S.l,0,1);if(S.door&&S.l>.62){S.door=0;S.shut=1.2+2.6*R();S.n++}return out};
const dustP=o=>{const R=rnd(o.sd*13+5),S=dust(R),C=o.C||[[.5,900],[1.1,500],[1.6,1400]],out=[evt(0,5,60,o.d,o.z*.1,.5,[],'#5a6480')];for(let t=0;t<o.d-.1;t=r3(t+.1)){for(const c of C)if(c[0]>=t&&c[0]<t+.1)cough(S,c[1],R);sweep(S,o.x,R).forEach(([a,f,d,v,q])=>out.push(evt(t+a,3,f,d,o.z*v*2.2,.08+.84*R(),[q],`hsl(${200+Math.log2(f/90)*24} 75% 72%)`)))}return out};
/* ---- 4. the sum. J = a way [place in time, r, how often, how wide, Hz] */
const iterP=o=>{const n=Math.max(1,Math.round(o.d/2.5)),L=o.d/n;return Array.from({length:n},(_,k)=>{const a=at(o.J,k/n),b=at(o.J,(k+1)/n);return evt(k*L,4,(a[4]+b[4])/2,L+.2,o.z*.9,.5,[a[1],b[1],a[2],b[2],(a[3]+b[3])/2],'#ff9fd0')})};
export const SUM=[[0,2,1,.5,70],[.35,3.1,4,.5,70],[.7,3.4,8,.4,30],[1,3.7,9,.15,3]];
/* what one starting value becomes after n times */
export const again=(x,r,n)=>{let y=x;for(let i=0;i<Math.floor(n);i++)y=Math.sin(r*y);return y+(Math.sin(r*y)-y)*(n%1)};
/* ---- 5. leaving it alone. a board with its own weather. N = what a hand did: [seconds, 'n' nudge or 'c' cut] */
export const weather=R=>({f:[70*2**(R()*1.6),220*2**(R()*1.8),900*2**(R()*1.6)],g:[R()<.7?1.5:.6,R()<.7?1.5:.6,R()<.45?1.4:.6],x:R()*.5,s:R()<.4?.4+.6*R():0});
/* a board that has gone out by itself is turned up a little */
export const alive=W=>{const m=Math.max(...W.g)*(1-.6*W.x),k=m<1.35?1.35/m:1;return W.g.map(g=>g>1?Math.min(4,g*k):g)};
export const drift=(W,R)=>({f:W.f.map((f,i)=>clamp(f*2**((R()-.5)*.35),[50,160,600][i],[260,900,3600][i])),g:[...W.g],x:clamp(W.x+(R()-.5)*.16,0,.9),s:clamp(W.s+(R()-.5)*.15,0,1)});
export const nudge=(W,R)=>{const q={f:[...W.f],g:[...W.g],x:W.x,s:W.s},k=Math.floor(R()*5);if(k<3){if(q.g[k]>1&&R()<.35)q.g[k]=.6;else{q.g[k]=1.4+R()*1.6;q.f[k]=[70,220,900][k]*2**(R()*1.7)}}else if(k===3)q.x=R()*.9;else q.s=q.s>.3?0:.5+.5*R();if(q.g.every(g=>g<1))q.g[1]=1.5;return q};
const waitP=o=>{const R=rnd(o.sd*17+3),out=[];let W=weather(R),t=0;if(W.g.every(g=>g<1))W.g[1]=1.5;const N=[...o.N].sort((a,b)=>a[0]-b[0]),pts=[...new Set([0,...Array.from({length:Math.floor(o.d/6)},(_,i)=>(i+1)*6),...N.map(n=>n[0]),o.d].filter(v=>v<=o.d))].sort((a,b)=>a-b);let mute=0;for(let i=0;i<pts.length-1;i++){const a=pts[i],b=pts[i+1],n=N.find(q=>q[0]===a);if(n){if(n[1]==='n'){W=nudge(W,R);mute=0}else mute=1}else if(mute&&a>0)mute=R()<.5?0:mute;const Q=drift(W,R);if(!mute&&b-a>.15)out.push(board(a,b-a+.1,W.f.map((f,k)=>[f,alive(W)[k]]),Q.f.map((f,k)=>[f,alive(Q)[k]]),W.x,Q.x,W.s,o.z*.9));W=Q}return out};
const S5=['sd','Another throw of the dice',1,99,1];
export const K={
 board:{t:'The board',c:'#ff8f5a',f:()=>({d:14,z:.62,A:BD.A,B:BD.B,x0:0,x1:.7,s0:0}),s:[['d','Length',2,180,1,'s'],['x0','How much the channels mix, at the beginning',0,1,.01],['x1','at the end',0,1,.01],['s0','How tired they get',0,1,.01]],m:[]},
 room:{t:'The room',c:'#8fd0ff',f:()=>({d:24,z:.62,W:WALK,sp:1}),s:[['d','Length',4,240,1,'s'],['sp','How quickly it reacts',.2,6,.1]],m:[]},
 dust:{t:'Dust',c:'#b9c6ff',f:()=>({d:24,z:.62,x:.45,sd:1}),s:[['d','Length',4,240,1,'s'],['x','How sensitive it is',0,1,.01],S5],m:[]},
 iter:{t:'The repeated sum',c:'#ff9fd0',f:()=>({d:18,z:.62,J:SUM}),s:[['d','Length',3,180,1,'s']],m:[]},
 wait:{t:'Left alone',c:'#7fe0d0',f:()=>({d:40,z:.62,N:[[9,'n'],[21,'c'],[25,'n']],sd:3}),s:[['d','Length',8,300,1,'s'],S5],m:[]}};
export const mk=(k,o={})=>({k,s:0,pan:.5,...K[k].f(),...o});
const PF={board:boardP,room:roomP,dust:dustP,iter:iterP,wait:waitP},cache=new Map;const parts0=o=>{const q=JSON.stringify({...o,s:0});if(!cache.has(q)){if(cache.size>40)cache.clear();cache.set(q,PF[o.k](o).filter(e=>e.s<o.d+.5))}return cache.get(q)};
export function ink(g,o,x,y,t){const X=x(o.s),px=x(1)-x(0),on=t!=null&&t>=o.s;for(const e of parts(o)){const now=on&&t-o.s>=e.s&&t-o.s<e.s+e.d,a=X+e.s*px,w=Math.max(2,e.d*px);g.globalAlpha=now?1:.75;if(e.L){for(const[f,h,c]of e.L){if(!c)continue;g.strokeStyle=now?'#ffffff':c;g.lineWidth=4;g.beginPath();g.moveTo(a,y(f));g.lineTo(a+w,y(h));g.stroke()}}else if(e.i===2||e.i===4){const p=e.row(0,0).split(' ').map(Number);g.fillStyle=now?'#ffffff':e.c;for(let i=0;i<w/5;i++){const u=i/(w/5),h=e.i===2?y(170*2**(Math.abs(Math.sin((p[9]+(p[11]-p[9])*u)*9+(p[10]+(p[12]-p[10])*u)*5))*1.7)):y(clamp(e.hz*2**(((p[11]+(p[12]-p[11])*u)*.55)*(1+.3*Math.sin(i*12.9))),40,7000));g.fillRect(a+i*5,h-2,4,4)}}else{g.fillStyle=now?'#ffffff':e.c;g.fillRect(a,y(clamp(e.hz,34,7500))-(e.i===5?1:2),w,e.i===5?2:4)}}g.globalAlpha=1}
const N=(k,s,o)=>mk(k,{s,...o});
export const PIECES={
 suite:['Nothing Plugged In',()=>[N('dust',0,{d:34,x:.35}),N('wait',24,{d:40,z:.5}),N('room',60,{d:30,z:.5}),N('iter',86,{d:22,z:.45}),N('board',106,{d:20,x0:.1,x1:.9,s0:.6,A:[[70,2],[420,1.7],[1500,1.3]],B:[[60,3],[300,2],[900,2]]}),N('dust',122,{d:26,x:.7,sd:6,z:.5})]],
 board:['Three Channels, No Microphone',()=>[N('board',0,{d:12,x0:0,x1:0,A:[[98,1.6],[294,.5],[880,.5]],B:[[131,1.6],[294,.5],[880,.5]]}),N('board',12,{d:14}),N('board',26,{d:16,x0:.7,x1:.3,s0:.95,A:[[60,3],[500,2.4],[1900,2]],B:[[90,3],[350,2.4],[1300,2]]})]],
 room:['A Walk with a Microphone',()=>[N('room',0,{d:38})]],
 dust:['Three Times Almost Nothing',()=>[N('dust',0,{d:42,x:.55,sd:4})]],
 iter:['Rain out of One Line',()=>[N('iter',0,{d:32,J:[[0,2.2,1,.6,110],[.25,2.9,3,.6,110],[.5,3.4,7,.5,55],[.75,3.55,9,.2,7],[1,3.1,10,.08,1.5]]})]],
 wait:['I Did Almost Nothing',()=>[N('wait',0,{d:60,N:[[14,'n'],[33,'c'],[39,'n'],[52,'n']],sd:8})]]};
/* a frame or a lasso may take only a part of a sound */
export const parts=cutter(parts0);
