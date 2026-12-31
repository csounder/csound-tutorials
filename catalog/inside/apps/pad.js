/* An app in thirty lines: a glass plate, up to five fingers, and Csound. Dr.B & Dr.C, December 31, 2026 */
import{$,say,boot,save,calm}from'./mini.js';
const ORC=`sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1
gaL    init 0
gaR    init 0

instr 1                              ; one finger: p4 is its number, 1 to 5
SX     sprintf "x%d", p4
SY     sprintf "y%d", p4
kx     chnget SX                     ; left and right: the pitch, as a key number
ky     chnget SY                     ; up and down: how bright and how loud
kx     portk kx, .04
ky     portk ky, .06
kenv   linsegr 0, .12, 1, .9, 0      ; it stays as long as the finger does
kvib   lfo .12*ky, 5.1
kcps   = cpsmidinn(kx+kvib)
a1     vco2 .3, kcps*.997
a2     vco2 .3, kcps*1.003
a3     poscil .35, kcps*.5
asig   moogladder a1+a2+a3, 180+ky*ky*5200, .28
asig   = asig*kenv*(.22+.42*ky)
aL, aR pan2 asig, .5+.35*sin(p4*2.4)
gaL    += aL
gaR    += aR
endin

instr 99                             ; the hall
aL, aR reverbsc gaL, gaR, .88, 7000
       outs tanh(gaL+aL*.5), tanh(gaR+aR*.5)
       clear gaL, gaR
endin`,SC=[0,2,4,7,9],note=x=>{const n=Math.round(x*17);return 45+12*Math.floor(n/5)+SC[n%5]};
const C=$('#pad'),g=C.getContext('2d'),F=new Map,COL=['#ffd21f','#7fe0d0','#ff8f6b','#c9b3ff','#9be27f'];let E=null,tr=[];
const at=e=>{const r=C.getBoundingClientRect();return[Math.min(1,Math.max(0,(e.clientX-r.left)/r.width)),Math.min(1,Math.max(0,1-(e.clientY-r.top)/r.height))]},send=(k,p)=>{E?.cs.setControlChannel('x'+k,note(p[0]));E?.cs.setControlChannel('y'+k,.15+.85*p[1])},
down=async(id,p)=>{if(F.has(id)||F.size>4)return;let k=1;while([...F.values()].some(f=>f.k===k))k++;const f={k,p};F.set(id,f);try{E=await boot(ORC);await E.ac.resume()}catch{F.delete(id);return}if(!F.has(id))return;send(k,f.p);E.cs.readScore(`i 1.0${k} 0 -1 ${k}\n`);f.on=1},up=id=>{const f=F.get(id);F.delete(id);if(f?.on)E.cs.readScore(`i -1.0${f.k} 0 0 ${f.k}\n`)};
C.onpointerdown=e=>{e.preventDefault();C.focus({preventScroll:true});C.setPointerCapture(e.pointerId);down(e.pointerId,at(e))};C.onpointermove=e=>{const f=F.get(e.pointerId);if(f){f.p=at(e);if(f.on)send(f.k,f.p)}};C.onpointerup=C.onpointercancel=C.onlostpointercapture=e=>up(e.pointerId);C.oncontextmenu=e=>e.preventDefault();
const KEY='asdfghjkl';C.onkeydown=e=>{const i=KEY.indexOf(e.key.toLowerCase());if(i>=0&&!e.repeat&&!e.metaKey&&!e.ctrlKey){e.preventDefault();down('k'+i,[.2+i*.0588,.55])}};C.onkeyup=e=>up('k'+KEY.indexOf(e.key.toLowerCase()));C.onblur=()=>[...F.keys()].forEach(up);
(function draw(){requestAnimationFrame(draw);if(document.hidden)return;const r=devicePixelRatio||1,w=C.clientWidth,h=C.clientHeight;if(C.width!==Math.round(w*r)||C.height!==Math.round(h*r)){C.width=Math.round(w*r);C.height=Math.round(h*r)}g.setTransform(r,0,0,r,0,0);g.fillStyle='#14162a';g.fillRect(0,0,w,h);for(let i=0;i<18;i++){g.fillStyle=i%5?'#ffffff10':'#ffffff2a';g.fillRect(i/17*w-.5,0,1,h)}for(const f of F.values())if(!calm)tr.push([f.p[0],f.p[1],f.k,1]);tr=tr.slice(-260).filter(t=>(t[3]-=.012)>0);for(const[x,y,k,a]of tr){g.globalAlpha=a*.16;g.fillStyle=COL[k-1];g.beginPath();g.arc(x*w,(1-y)*h,12+26*(1-a),0,7);g.fill()}g.globalAlpha=1;for(const f of F.values()){g.fillStyle=COL[f.k-1];g.beginPath();g.arc(f.p[0]*w,(1-f.p[1])*h,24,0,7);g.fill()}if(!F.size&&!tr.length){g.fillStyle='#fff';g.font='600 19px Archivo,Arial';g.textAlign='center';g.fillText('Touch here, with one finger or with five',w/2,h/2)}})();
const csd=()=>`<CsoundSynthesizer>\n; An app in thirty lines: the engine. Dr.B & Dr.C, Dr.B's Csound Instrument Library\n; The app sends x1 to x5 (key numbers) and y1 to y5 (0 to 1). Here, instr 2 plays the part of the finger.\n<CsOptions>\n-odac\n</CsOptions>\n<CsInstruments>\n${ORC}\n\ninstr 2\nkx     randomi 50, 74, .7, 3\nky     randomi .2, .9, .5, 3\n       chnset kx, "x1"\n       chnset ky, "y1"\nendin\n</CsInstruments>\n<CsScore>\ni 99 0 24\ni 2  0 20\ni 1  0 20 1\n</CsScore>\n</CsoundSynthesizer>\n`;
$('#see').onclick=()=>{const p=$('#code');p.hidden=!p.hidden;$('#see').textContent=p.hidden?'Read the engine':'Close the engine';p.textContent=ORC};$('#csd').onclick=()=>{save('app-in-thirty-lines.csd',csd());say('Saved. In this file, a random finger plays, so that you hear something at once.')};self.PAD={E:()=>E,F,csd};
