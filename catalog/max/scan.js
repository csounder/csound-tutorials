/* Scanned synthesis, live: Csound moves 64 masses and reads them; the picture shows what stands in Csound's table. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,say,nm,canvas,at,dl,CSD}from'./core.js';import{F,MI}from'./shop.js';
const N=64,nb=f=>Array.from({length:N},(_,i)=>f(i).filter(x=>x>=0)),rg=i=>(i+N)%N;
export const PHYS={nets:{string:{n:nb(i=>[i>0?i-1:-1,i<63?i+1:-1])},ring:{n:nb(i=>[rg(i-1),rg(i+1)])},cloth:{n:nb(i=>[(i&7)>0?i-1:-1,(i&7)<7?i+1:-1,i>7?i-8:-1,i<56?i+8:-1])},tube:{n:nb(i=>[(i&56)+((i+7)&7),(i&56)+((i+1)&7),i>7?i-8:-1,i<56?i+8:-1])}},
orc:`giX    ftgen 1, 0, 64, -2, 0           ; where each mass is
giV    ftgen 2, 0, 64, -2, 0           ; how fast it moves
giHand ftgen 3, 0, 256, -2, 0          ; who holds whose hand? Four neighbors for each mass, -1 is nobody
giPath ftgen 4, 0, 128, -2, 0          ; in which order does the ear walk?
giNow  ftgen 5, 0, 128, -2, 0          ; the shape along the path, now
giWas  ftgen 6, 0, 128, -2, 0          ; and a moment ago
gkStif init .4
gkTire init .3
gkWind init 0
gkHz   init 87

instr 20                               ; the net. It moves slowly, below 15 Hz
kstif = 900*200^gkStif                 ; how hard the springs are
kdamp = 1-.00006*160^gkTire            ; how fast it gets tired
kdt   = ksmps/sr
kph   phasor .37
ki    = 0
while ki < 64 do                       ; everybody feels the neighbors
 kx    = tab:k(ki, giX)
 ksum  = 0
 kn    = 0
 while kn < 4 do
  kj   = tab:k(ki*4+kn, giHand)
  if kj >= 0 then
   ksum = ksum+tab:k(kj, giX)-kx
  endif
  kn   = kn+1
 od
 kwind = gkWind*260*sin(ki*.21+kph*6.2832)*sin(ki*.77-kph*18.85)
 kv    = (tab:k(ki, giV)+kdt*(kstif*ksum-160*kx+kwind))*kdamp
 tabw kv, ki, giV
 ki    = ki+1
od
ki    = 0
while ki < 64 do                       ; and takes one small step
 kx    = limit(tab:k(ki, giX)+kdt*tab:k(ki, giV), -1.5, 1.5)
 tabw kx, ki, giX
 ki    = ki+1
od
ki    = 0
while ki < 66 do                       ; the shape along the path
 kold  = tab:k(ki, giNow)
 tabw kold, ki, giWas
 kx    = tab:k(tab:k(ki, giPath), giX)
 tabw kx, ki, giNow
 ki    = ki+1
od
endin

instr 21                               ; the ear. It runs around the net, as often as the tone needs
kfr   = port:k(gkHz, .03, i(gkHz))
amix  = phasor:a(kr)                   ; from the old shape to the new one, without a step
ap1   = phasor:a(kfr)*64
ap2   = phasor:a(kfr*1.4983)*64
ap3   = phasor:a(kfr*.5007)*64
a1    = tablei:a(ap1, giWas)*(1-amix)+tablei:a(ap1, giNow)*amix
a2    = tablei:a(ap2, giWas)*(1-amix)+tablei:a(ap2, giNow)*amix
a3    = tablei:a(ap3, giWas)*(1-amix)+tablei:a(ap3, giNow)*amix
aL    = tanh(butterlp(dcblock2(a1+a3*.35), 7500)*4)*.42*linsegr:a(1, .2, 0)
aR    = tanh(butterlp(dcblock2(a1*.8+a2*.35+a3*.35), 7500)*4)*.42*linsegr:a(1, .2, 0)
gaL   = gaL+aL
gaR   = gaR+aR
endin

instr 22                               ; a stroke: one mass, and a little of its friends. p4 which one, p5 how strong
ix     tab_i p4, giX
       tabw_i ix+p5, p4, giX
in1    = 0
while in1 < 4 do
 ij    tab_i p4*4+in1, giHand
 if ij >= 0 then
  iy   tab_i ij, giX
       tabw_i iy+p5*.6, ij, giX
 endif
 in1   = in1+1
od
       turnoff
endin

instr 23                               ; the knobs. p4 springs, p5 tired, p6 wind, p7 Hz
gkStif init p4
gkTire init p5
gkWind init p6
gkHz   init p7
       turnoff
endin`.replace(/in1/g,'iq')};
export function scan({S,net,K,PATHS,FIRST}){const $c=canvas($('#cn'),()=>draw()),NT=['string','ring','cloth','tube'];let on=0,X=new Float32Array(N),FL=new Float32Array(N),turn=.5,raf=0,ghost=0,wind=0,drag=0,path=null,making=0,last=0,poll=0,busy=0;const calm=matchMedia('(prefers-reduced-motion:reduce)').matches;
 const kind=()=>NT[net.net],nbs=()=>PHYS.nets[kind()].n,order=()=>net.path==='own'&&net.px?net.px:Array.from({length:64},(_,i)=>PATHS[net.path][1](i));
 const tabs=()=>{const o=order();return`f 3 0 256 -2 ${nbs().map(l=>[0,1,2,3].map(j=>l[j]??-1).join(' ')).join(' ')}\nf 4 0 128 -2 ${Array.from({length:66},(_,i)=>o[i%64]).join(' ')}`},knobs=(t=0)=>`i 23 ${t} .1 ${r3(net.stif)} ${r3(net.tire)} ${wind?1:0} ${r3(net.hz)}`;
 /* where a mass stands, in space: x to the right, y up, z to the back */
 const pos=i=>{const v=clamp(X[i]||0,-1.5,1.5),k=kind();if(k==='string')return[(i/63-.5)*2.5,v*.42,0];if(k==='ring'){const a=i/64*2*Math.PI;return[Math.cos(a)*1.05,v*.4,Math.sin(a)*1.05]}const r=i>>3,q=i&7;if(k==='cloth')return[(q/7-.5)*2,v*.45,(r/7-.5)*2];const a=q/8*2*Math.PI,R=.52+v*.28;return[(r/7-.5)*2.3,Math.cos(a)*R,Math.sin(a)*R]};
 let P=[];const proj=([x,y,z])=>{const c=Math.cos(turn),s=Math.sin(turn),x1=x*c-z*s,z1=x*s+z*c,t=kind()==='string'?.1:.55,y1=y*Math.cos(t)-z1*Math.sin(t)*.9,z2=z1*Math.cos(t)+y*Math.sin(t),m=Math.min($c.w*.36,$c.h*.44)/(1+z2*.16);return[$c.w/2+x1*m,$c.h*.43-y1*m,z2]};
 const heat=v=>{const t=clamp(v*1.4,-1,1);return t>0?[255,210-60*t|0,60+(1-t)*110|0]:[110+(1+t)*90|0,170+(1+t)*20|0,255]};
 function draw(){if(!$c.w)return;const g=$c.g,W=$c.w,H=$c.h;g.fillStyle='#14162a';g.fillRect(0,0,W,H);P=Array.from({length:64},(_,i)=>proj(pos(i)));const k=kind();
  if(k==='cloth'||k==='tube'){const Q=[];for(let r=0;r<7;r++)for(let q=0;q<(k==='tube'?8:7);q++){const l=[r*8+q,r*8+(q+1)%8,(r+1)*8+(q+1)%8,(r+1)*8+q];Q.push([l,l.reduce((a,i)=>a+P[i][2],0),l.reduce((a,i)=>a+(X[i]||0),0)/4])}Q.sort((a,b)=>b[1]-a[1]);for(const[l,,v]of Q){const[a,b,c]=heat(v);g.fillStyle=`rgba(${a},${b},${c},.5)`;g.strokeStyle='#ffffff55';g.lineWidth=1;g.beginPath();l.forEach((i,j)=>j?g.lineTo(P[i][0],P[i][1]):g.moveTo(P[i][0],P[i][1]));g.closePath();g.fill();g.stroke()}}
  else{g.lineWidth=4;nbs().forEach((l,i)=>{for(const j of l)if(j>i){const[a,b,c]=heat((X[i]+X[j])/2||0);g.strokeStyle=`rgb(${a},${b},${c})`;g.beginPath();g.moveTo(P[i][0],P[i][1]);g.lineTo(P[j][0],P[j][1]);g.stroke()}})}
  const o=making?path:order();if(making||net.path!=='round'||k==='cloth'||k==='tube'){g.strokeStyle='#ffd21f';g.globalAlpha=making?1:.5;g.lineWidth=making?4:2;g.beginPath();o.forEach((i,j)=>j?g.lineTo(P[i][0],P[i][1]):g.moveTo(P[i][0],P[i][1]));g.stroke();g.globalAlpha=1}
  for(let i=0;i<64;i++){const[a,b,c]=heat(X[i]||0);g.fillStyle=`rgb(${a},${b},${c})`;g.beginPath();g.arc(P[i][0],P[i][1],clamp(4.6-P[i][2]*1.2,2.5,7)+FL[i]*9,0,7);g.fill();FL[i]*=.9}
  if(on&&!making){const e=order()[Math.floor(performance.now()/40)%64];g.strokeStyle='#fff';g.lineWidth=2.5;g.beginPath();g.arc(P[e][0],P[e][1],11,0,7);g.stroke()}
  if(!making){const q=order();g.strokeStyle='#ffd21f';g.lineWidth=2.5;g.beginPath();for(let i=0;i<=64;i++){const x=W*(.04+.92*i/64),y=H*.9-clamp(X[q[i%64]]||0,-1.4,1.4)*H*.055;i?g.lineTo(x,y):g.moveTo(x,y)}g.stroke();g.fillStyle='#e9e6d8';g.font='600 14px Archivo,Arial';g.textAlign='left';g.fillText('What the ear reads: one walk is one wave',W*.04,H*.985)}}
 function loop(){if($('.room[data-r="scan"]').hidden){raf=0;return}raf=requestAnimationFrame(loop);if(!calm&&$('#nturn').checked&&!drag&&!making&&kind()!=='string')turn+=.0035;else if(kind()==='string')turn=0;const t=performance.now();if(on&&!busy&&t-poll>28){poll=t;busy=1;S.X.eng.cs.getTable(1).then(a=>{if(a)X=Float32Array.from(a).slice(0,64);busy=0}).catch(()=>busy=0)}if(on&&ghost&&t-last>1500){last=t-Math.random()*900;hit(Math.random()*64|0,.2+.4*Math.random())}draw()}
 const hit=(i,f=.55)=>{FL[i]=1;if(on)S.X.read(`i 22 0 .1 ${i} ${r3(f)}`)};
 async function start(i=20){if(on)return;S.stopLive();await S.X.hear(`${tabs()}\n${knobs()}\ni 20 0 36000\ni 21 0 36000`,'Touch the net. Each touch is a stroke.');if(!S.X.eng)return;on=1;$('#ngo').textContent='Let it rest';setTimeout(()=>hit(i,.7),420)}
 const stop=()=>{if(on){on=0;$('#ngo').textContent='Play the net';S.X.quiet();X=new Float32Array(N);draw()}},again=async()=>{if(on){stop();await new Promise(r=>setTimeout(r,350));start()}else draw()};
 const near=e=>{const[x,y]=at($('#cn'),e);let b=0,m=1e9;P.forEach((p,i)=>{const d=(p[0]-x)**2+(p[1]-y)**2+p[2]*40;if(d<m){m=d;b=i}});return b};
 {const c=$('#cn');let lt=-1;c.onpointerdown=e=>{c.setPointerCapture(e.pointerId);drag=1;const i=near(e);lt=i;if(making){path.push(i);return draw()}if(!on)return start(i);hit(i,.65)};c.onpointermove=e=>{if(!drag)return;const i=near(e);if(i===lt)return;lt=i;if(making){path.push(i);return draw()}hit(i,.22)};c.onpointerup=c.onpointercancel=()=>{drag=0;if(making&&path.length>2){making=0;$('#npa').textContent='Draw a path with your finger';const q=path.slice(0,64);net.px=Array.from({length:64},(_,i)=>q[Math.floor(i*q.length/64)]);net.path='own';form();again();say(`Your path has ${q.length} stations. The ear walks along it now, ${Math.round(net.hz)} times in a second.`)}};
 c.onkeydown=e=>{const k='1234567890'.indexOf(e.key);if(k<0)return;e.preventDefault();if(!on)start(k*6+3);else hit(k*6+3,.6)}}
 $('#ngo').onclick=()=>on?stop():start();$('#npa').onclick=()=>{making=making?0:1;path=[];$('#npa').textContent=making?'Now draw on the net':'Draw a path with your finger';if(making)say('Pull a line over the net. When you let go, the ear walks along it.');draw()};
 $('#nghost').onchange=e=>{ghost=e.target.checked;last=0};$('#nwind').onchange=e=>{wind=e.target.checked;if(on)S.X.read(knobs())};
 $('#nball').onclick=async()=>{if(!on)await start();if(!on)return;let x=.5,y=.5,vx=.043,vy=.071,h=1,vh=0,n=0;const id=setInterval(()=>{if(!on||n>40)return clearInterval(id);x+=vx;y+=vy;if(x<0||x>1){vx=-vx;x=clamp(x,0,1)}if(y<0||y>1){vy=-vy;y=clamp(y,0,1)}n++;hit(Math.round(y*7)*8+Math.round(x*7),.5*.965**n+.1)},260)};
 $('#nkeys').innerHTML=[33,36,38,40,43,45,48,50,52,55,57,60].map(k=>`<button type="button" data-m="${k}">${nm(k)}</button>`).join('');$('#nkeys').onclick=e=>{const b=e.target.closest('[data-m]');if(!b)return;net.hz=F(+b.dataset.m);form();if(on)S.X.read(knobs());else start()};
 const form=()=>S.form($('#nf'),()=>net,(c,ch)=>{if(c){form();again()}else if(on)S.X.read(knobs());draw()});
 $('#nsave').onclick=()=>{const l=[[0,9,.7],[2.2,40,.5],[4,25,.6],[5.5,52,.4],[8,12,.7],[11,33,.5],[13,58,.6]];dl(`net-${kind()}.csd`,CSD({...S.fresh(),title:`A net: ${K.scan.m[0][2][net.net][1]}`},{what:'Scanned synthesis, written out. Csound to the Max, the lab of Max Mathews',room:[.86,8500],orc:PHYS.orc,score:`${tabs()}\n${knobs()}\ni 20 0 20\ni 21 0 20\n; the strokes: which mass, how strong\n${l.map(([t,i,f])=>`i 22 ${t} .1 ${i} ${f}`).join('\n')}\ni 90 0 24`}),'text/plain');say('Saved. In this CSD you can read how the springs work, line by line.')};
 $('#noff').onclick=()=>{stop();S.solo([{...net,s:0}],'The same net with the ready-made opcodes scanu and scans, twelve seconds.')};
 return{show(){form();draw();if(!raf)raf=requestAnimationFrame(loop)},free(k){if(k!=='scan'&&on)stop()},hit,start,stop,stat:()=>({on,mx:Math.max(...X.map(Math.abs))}),csd:()=>$('#nsave').click()}}
