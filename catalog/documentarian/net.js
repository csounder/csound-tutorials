/* The net: scanned synthesis, written out so that one can read and see it. Physics and sound: Csound. Picture: what stands in Csound's table. Dr.B & Dr.C, December 30, 2026 */
import{$,dl,clamp}from'./core.js';
const ENG=['https://cdn.jsdelivr.net/npm/@csound/browser@7.0.0/dist/csound.js','https://unpkg.com/@csound/browser@7.0.0/dist/csound.js'];
const N=64,ring=(d,i)=>(i+d+N)%N;
export const NETS={
 string:['A string','Each mass holds the hands of its two neighbors. The two ends are free.',i=>[i>0?i-1:-1,i<N-1?i+1:-1,-1,-1]],
 ring:['A ring','The string, closed to a circle. The shape has no end, and so the tone has no seam.',i=>[ring(-1,i),ring(1,i),-1,-1]],
 tube:['A tube','Eight rings of eight, one behind another. A stroke runs around, and also along the tube.',i=>[(i&56)+((i+7)&7),(i&56)+((i+1)&7),i>7?i-8:-1,i<56?i+8:-1]],
 cloth:['A cloth','Eight times eight, like a handkerchief. It flutters.',i=>[(i&7)>0?i-1:-1,(i&7)<7?i+1:-1,i>7?i-8:-1,i<56?i+8:-1]],
 small:['A net with secrets','A ring, but some masses also know somebody on the other side. What happens here is heard over there at once.',i=>{const L=[[3,41],[8,52],[13,35],[19,58],[24,47],[29,62]],a=L.find(p=>p[0]===i||p[1]===i);return[ring(-1,i),ring(1,i),a?(a[0]===i?a[1]:a[0]):-1,-1]}]};
const S={net:'ring',midi:41,stif:.45,cen:.25,damp:.18,path:'around',fifth:1,ghost:1};
const PATHS={around:['One after another',i=>i],jump:['In steps of seven',i=>i*7%N],back:['There and back',i=>i<32?i*2:127-i*2]};
export const csd=s=>`<CsoundSynthesizer>
; The Net: scanned synthesis, written out. ${NETS[s.net][0]}. Dr.B & Dr.C, in homage to Menno Knevel
<CsOptions>
-odac
</CsOptions>
<CsInstruments>

sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

; Who holds whose hand? Four neighbors for each of the 64 masses. -1 is nobody.
giHand ftgen 3, 0, 256, -2, ${Array.from({length:N},(_,i)=>NETS[s.net][2](i).join(', ')).join(', ')}
; In which order does the ear walk through the net?
giPath ftgen 4, 0, 128, -2, ${Array.from({length:N+2},(_,i)=>PATHS[s.path][1](i%N)).join(', ')}
giX    ftgen 1, 0, 64, -2, 0           ; where each mass is
giV    ftgen 2, 0, 64, -2, 0           ; how fast it moves
giNow  ftgen 5, 0, 128, -2, 0          ; the shape along the path, now
giWas  ftgen 6, 0, 128, -2, 0          ; and a moment ago
chn_k "stif", 3
chn_k "cen", 3
chn_k "damp", 3
chn_k "pitch", 3
chn_k "fifth", 3
chn_k "hit", 3
chn_k "where", 3
chn_k "force", 3
chnset ${(+s.stif).toFixed(3)}, "stif"
chnset ${(+s.cen).toFixed(3)}, "cen"
chnset ${(+s.damp).toFixed(3)}, "damp"
chnset ${s.midi}, "pitch"
chnset ${s.fifth}, "fifth"

instr 1                                ; the net. It moves slowly, below 15 Hz
kstif = 900*200^chnget:k("stif")       ; how hard the springs are
kcen  = 40*300^chnget:k("cen")         ; how strongly each mass wants to go home
kdamp = 1-.00006*160^chnget:k("damp")  ; how fast it gets tired
kdt   = ksmps/sr
khit  = chnget:k("hit")
if changed2(khit) == 1 && khit > 0 then ; a stroke: one mass, and a little of its friends
 kw    = chnget:k("where")
 kf    = chnget:k("force")
 kx    = tab:k(kw, giX)
 tabw kx+kf, kw, giX
 kn    = 0
 while kn < 4 do
  kj   = tab:k(kw*4+kn, giHand)
  if kj >= 0 then
   kx  = tab:k(kj, giX)
   tabw kx+kf*.6, kj, giX
  endif
  kn   = kn+1
 od
endif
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
 kv    = (tab:k(ki, giV)+kdt*(kstif*ksum-kcen*kx))*kdamp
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

instr 2                                ; the ear. It runs around the net, as often as the tone needs
kfr   = cpsmidinn(port:k(chnget:k("pitch"), .03, 41))
kfi   = port:k(chnget:k("fifth"), .1)
amix  = phasor:a(kr)                   ; from the old shape to the new one, without a step
ap1   = phasor:a(kfr)*64
ap2   = phasor:a(kfr*1.4983)*64
ap3   = phasor:a(kfr*.5007)*64
a1    = tablei:a(ap1, giWas)*(1-amix)+tablei:a(ap1, giNow)*amix
a2    = tablei:a(ap2, giWas)*(1-amix)+tablei:a(ap2, giNow)*amix
a3    = tablei:a(ap3, giWas)*(1-amix)+tablei:a(ap3, giNow)*amix
aL    = dcblock2(a1+a2*.5*kfi+a3*.35)
aR    = dcblock2(a1*.8+a2*.7*kfi+a3*.35)
aL    = butterlp(aL, 7500)*2.1
aR    = butterlp(aR, 7500)*2.1
aL    = tanh(aL)
aR    = tanh(aR)
arl, arr reverbsc aL*.22, aR*.22, .8, 7000
outs (aL+arl)*.6, (aR+arr)*.6
endin
</CsInstruments>
<CsScore>
i 1 0 36000
i 2 0 36000
</CsScore>
</CsoundSynthesizer>`;

let cs=null,ac=null,X=null,on=0,hits=0,raf=0,ghost=0,drag=0,lib=null;
const say=t=>{$('#nsay').textContent=t},ch=(n,v)=>{try{cs?.setControlChannel(n,v)}catch{}};
export function hit(i,f=.55){hits++;ch('where',i);ch('force',f);ch('hit',hits);FL[i]=1}
const FL=new Float32Array(N);
async function start(){if(on)return;on=1;$('#nplay').textContent='Stop';say('One moment, Csound is waking up.');try{
 ac||=new AudioContext({sampleRate:44100,latencyHint:'playback'});await ac.resume();lib||=import(ENG[0]).catch(()=>import(ENG[1]));const{Csound}=await lib;
 const c=await Csound({audioContext:ac,useWorker:false,autoConnect:true});if(await c.compileCSD(csd(S).replace('-odac','-odac -d -m0'),1)!==0)throw 0;if(!on){await c.terminateInstance?.();return}await c.start();cs=c;hits=0;say('Click a mass. Or let the ghost do it.');setTimeout(()=>hit(20,.7),250);poll();tick()}catch(e){on=0;$('#nplay').textContent='Play';lib=null;say('Csound could not start. Check your internet connection, and press Play again.')}}
export async function stop(){if(!on)return;on=0;clearTimeout(ghost);$('#nplay').textContent='Play';const c=cs;cs=null;if(c){try{await c.stop()}catch{}try{await c.terminateInstance?.()}catch{}}say('Silence. The net hangs still.')}
async function poll(){while(on&&cs){try{const t=await cs.getTable(1);if(t)X=Float32Array.from(t).slice(0,N)}catch{}await new Promise(r=>setTimeout(r,33))}X=null}
function tick(){clearTimeout(ghost);if(on&&S.ghost)hit(Math.floor(Math.random()*N),.25+.45*Math.random());ghost=setTimeout(tick,1400+Math.random()*2600)}
/* the picture */
const P=[],cv=()=>$('#net');
function place(){const c=cv(),W=c.clientWidth,H=c.clientHeight,k=S.net,m=Math.min(W,760),x0=(W-m)/2;for(let i=0;i<N;i++){let x,y;
 if(k==='string'){x=x0+m*(.03+.94*i/(N-1));y=H*.42}
 else if(k==='ring'||k==='small'){const a=i/N*6.2832-1.57;x=W/2+Math.cos(a)*m*.42;y=H*.42+Math.sin(a)*H*.24}
 else if(k==='tube'){const r=i>>3,a=(i&7)/8*6.2832+.3;x=x0+m*(.1+.11*r)+Math.cos(a)*m*.035;y=H*.42+Math.sin(a)*H*.2}
 else{const r=i>>3,q=i&7;x=W/2+(q-3.5)*m*.105+(r-3.5)*m*.035;y=H*.42+(r-3.5)*H*.062}
 P[i]=[x,y]}}
function draw(){raf=requestAnimationFrame(draw);const c=cv(),r=c.getBoundingClientRect();if(r.bottom<0||r.top>innerHeight)return;const d=devicePixelRatio||1,W=c.clientWidth,H=c.clientHeight;if(c.width!==Math.round(W*d)||c.height!==Math.round(H*d)){c.width=W*d;c.height=H*d}place();const g=c.getContext('2d');g.setTransform(d,0,0,d,0,0);g.fillStyle='#14162a';g.fillRect(0,0,W,H);const z=i=>P[i][1]-(X?clamp(X[i],-1.6,1.6):0)*H*.17;
 g.lineWidth=2;for(let i=0;i<N;i++)for(const j of NETS[S.net][2](i))if(j>i){const t=X?Math.min(1,Math.abs(X[i]-X[j])*3):0;g.strokeStyle=`rgb(${110+t*145|0},${120+t*90|0},${190-t*120|0})`;g.beginPath();g.moveTo(P[i][0],z(i));g.lineTo(P[j][0],z(j));g.stroke()}
 for(let i=0;i<N;i++){const v=X?X[i]:0;g.fillStyle=v>.02?'#ffd21f':v<-.02?'#6fc3ff':'#e9e6d8';g.beginPath();g.arc(P[i][0],z(i),4.5+FL[i]*7,0,7);g.fill();FL[i]*=.9}
 g.strokeStyle='#ffd21f';g.lineWidth=2.5;g.beginPath();for(let i=0;i<=N;i++){const v=X?X[PATHS[S.path][1](i%N)]:0,x=W*(.04+.92*i/N),y=H*.87-clamp(v,-1.4,1.4)*H*.08;i?g.lineTo(x,y):g.moveTo(x,y)}g.stroke();g.fillStyle='#e9e6d8';g.font='600 14px Archivo,Arial';g.fillText('What the ear reads: one round is one wave',W*.04,H*.965)}
const near=e=>{const r=cv().getBoundingClientRect(),x=e.clientX-r.left,y=e.clientY-r.top;let b=0,q=1e9;P.forEach((p,i)=>{const h=(p[0]-x)**2+(p[1]-(X?X[i]:0)*r.height*.17-y)**2;if(h<q){q=h;b=i}});return b};
const again=async()=>{$('#nabout').textContent=NETS[S.net][1];if(on){await stop();start()}};
export function init(){$('#nets').innerHTML=Object.entries(NETS).map(([k,v])=>`<button type="button" data-n="${k}" aria-pressed="${k===S.net}">${v[0]}</button>`).join('');$('#npath').innerHTML=Object.entries(PATHS).map(([k,v])=>`<option value="${k}">${v[0]}</option>`).join('');
 $('#nets').onclick=e=>{const b=e.target.closest('button');if(!b)return;S.net=b.dataset.n;for(const x of $('#nets').children)x.setAttribute('aria-pressed',x===b);again()};
 $('#npath').onchange=e=>{S.path=e.target.value;again()};$('#nplay').onclick=()=>on?stop():start();$('#nghost').onchange=e=>S.ghost=+e.target.checked;$('#nfif').onchange=e=>{S.fifth=+e.target.checked;ch('fifth',S.fifth)};
 for(const[k,n]of[['stif','stif'],['cen','cen'],['damp','damp'],['midi','pitch']]){const el=$('#n'+k);el.value=S[k];el.oninput=()=>{S[k]=+el.value;ch(n,S[k])}}
 const c=cv();c.onpointerdown=async e=>{const i=near(e);drag=1;c.setPointerCapture(e.pointerId);if(!on){await start();return}hit(i,.65)};c.onpointermove=e=>{if(!drag||!on)return;const i=near(e);if(FL[i]<.35)hit(i,.3)};c.onpointerup=c.onpointercancel=()=>drag=0;
 c.onkeydown=e=>{const k='1234567890'.indexOf(e.key);if(k<0||!on)return;e.preventDefault();hit(Math.floor(k*6.4+2),.6)};
 $('#nsave').onclick=()=>dl(`Net-${S.net}.csd`,csd(S).replace('i 1 0 36000\ni 2 0 36000',`i 1 0 60\ni 2 0 60\ni 3 0 60`).replace('</CsInstruments>',`\ninstr 3                                ; a ghost strikes the net\nkc init 0\nif metro(.45) == 1 then\n kc += 1\n chnset int(random:k(0, 63.99)), "where"\n chnset random:k(.25, .7), "force"\n chnset kc, "hit"\nendif\nendin\n</CsInstruments>`));
 $('#nabout').textContent=NETS[S.net][1];draw();self.NET={S,stat:()=>({on,hits,mx:X?Math.max(...X.map(Math.abs)):-1}),hit,csd,start,stop}}
