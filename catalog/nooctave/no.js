/* No Octave Anywhere: the Bohlen-Pierce scale under your fingers. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,es,system,CSD,canvas,at}from'./core.js';
const INK='#14162a',R0=27,N=32,LAM=[0,2,3,4,6,7,9,10,12],CO=['#ffd21f','#8fe3ff','#ff9f8a'];
const SND=[['Clarinet: only odd partials','clar'],['Strings: all partials','string'],['Struck tube','tube'],['Soft glass','glass']];
const fresh=()=>({no:1,title:'',by:'',room:.45,vol:1,bpm:84,snd:0,key:0,lam:1,g:{}});
/* g: "step,row" = length in steps */
const P=t=>Object.fromEntries(t.trim().split(/\s+/).map(w=>{const[s,r,d]=w.split(':').map(Number);return[`${s},${r}`,d||1]}));
const EX={rest:['At Rest, and Nowhere at Home',0,P('0:0:8 0:6:8 0:10:8 2:19:2 4:17:2 6:16:2 8:0:8 8:4:8 8:10:8 10:20:3 13:17:3 16:3:8 16:7:8 16:13:8 18:23:2 20:20:2 22:19:2 24:0:8 24:6:8 24:10:8 26:16:2 28:13:4')],
steps:['Thirteen Steps to Three',2,P('0:0 1:2 2:3 3:4 4:6 5:7 6:9 7:10 8:12 9:13:3 12:12 13:10 14:9 15:7 16:6 17:10 18:16:2 20:4 21:10 22:13:2 24:3 25:7 26:12:2 28:0 29:6 30:10 31:13')],
slow:['One Song for Two Tubes',0,P('0:13:3 0:0:8 3:16 4:17:4 8:19:2 10:17:2 12:16:4 8:4:8 16:20:3 19:19 20:17:4 16:7:8 24:16:2 26:14:1 27:16 28:13:4 24:0:8 24:6:8')],
ice:['Ice on Wires',3,P('0:26 2:23 4:20 6:16 7:19 9:22 11:26 12:25:2 15:20 16:10:8 17:23 19:26 21:19 22:16 24:13:6 25:22 27:17 29:26 30:20')]};
let X=null,EV=[],END=0,fl={};const S=()=>X.S,hz=r=>r3(130.81*3**((r+S().key)/13)),st=()=>60/S().bpm/2;
const ORC=`gaW    init 0

instr 1                                ; the clarinet: a tube that is closed at one end has only odd partials, 1, 3, 5, 7
kenv   linsegr 0, .04, 1, .1, .85, .09, 0
kv     = 1+.002*poscil:k(linseg:k(0, .5, 1), 4.6)
asig   = poscil(1, p5*kv)+poscil(.42, p5*3*kv)+poscil(.24*kenv, p5*5*kv)+poscil(.13*kenv, p5*7*kv)+poscil(.06*kenv, p5*9*kv)
asig   = asig*kenv*p4*.55
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.35
endin

instr 2                                ; strings: all partials, also the even ones. Here the chords begin to beat
kenv   linsegr 0, .12, 1, .15, 0
a1     vco2 .5, p5
a2     vco2 .5, p5*1.003
asig   moogladder2 a1+a2, 500+2600*kenv, .12
asig   = asig*kenv*p4*.75
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.35
endin

instr 3                                ; a tube that is struck. Its partials are 1, 3, 5, 7 again, and they die away
kenv   expsegr 1, 2.2, .001, .25, .001
asig   = poscil(1, p5)+poscil(.5, p5*3)*expon:k(1, .6, .1)+poscil(.3, p5*5)*expon:k(1, .35, .05)+poscil(.2, p5*7)*expon:k(1, .2, .02)
asig   = asig*kenv*p4*.8
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.5
endin

instr 4                                ; glass: FM with a ratio of 3, and so the octave is missing here, too
kenv   expsegr 1, 3, .001, .4, .001
amod   poscil p5*3*1.1*kenv, p5*3
asig   poscil kenv, p5+amod
asig   = asig*p4*.75
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.8
endin`;
const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .019), .87, 6500
       outs tanh((gaL+aw1*gkRoom*1.4)*gkVol*1.3)*.85, tanh((gaR+aw2*gkRoom*1.4)*gkVol*1.3)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
const notes=()=>Object.entries(S().g).map(([k,d])=>{const[s,r]=k.split(',').map(Number);return{s,r,d}}).sort((a,b)=>a.s-b.s||a.r-b.r),pn=r=>r3(.2+.6*(r/26));
const build=()=>{const b=st();EV=notes().map((n,i)=>({id:'n'+n.s+','+n.r,n,s:r3(n.s*b),d:r3(n.d*b*.97)}));END=N*b};
const row=(e,a,c=0)=>`i ${S().snd+1} ${r3(a)} ${r3(Math.max(.06,e.d-c))} .3 ${hz(e.n.r)} ${pn(e.n.r)}`;
const A={key:'drb-nooctave',ext:'no',name:'no-octave',film:'No Octave Anywhere',empty:'There are no tones yet. Click into the grid.',nums:[1,2,3,4],ctl:['room','vol'],roomCode:RC,w:1800,h:900,fresh,events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+2.5,live:()=>ORC,csd:()=>CSD(S(),{what:'Made with No Octave Anywhere',roomCode:RC,extra:'; The Bohlen-Pierce scale: 13 equal steps up to three times the frequency. There is no octave in it.\n; frequency = 130.81 * 3^(step/13)\n',orc:ORC,score:`; ---- The scale\n;  start length loud hz left-right\n`+EV.map(e=>row(e,e.s)).join('\n')+`\n\ni 90 0 ${r3(END+4)}`}),stems:()=>({names:['The scale'],tag:()=>0}),show(){build();panel()},draw(t){if(cv.w)grid(cv.g,cv.w,cv.h,t)},paint:(g,w,h,t,p)=>grid(g,w,h,t??-1,p)};
function grid(g,w,h,t){const x0=52,cw=(w-x0-6)/N,ch=(h-10)/R0;g.fillStyle=INK;g.fillRect(0,0,w,h);for(let r=0;r<R0;r++){const y=5+(R0-1-r)*ch,l=LAM.includes(r%13),home=r%13===0;g.fillStyle=home?'#ffd21f30':l?'#ffffff12':'#ffffff05';g.fillRect(x0,y+1,w-x0-6,ch-2);g.fillStyle=home?'#ffd21f':l?'#ffffffb0':'#ffffff55';g.font=`${home?800:600} ${clamp(ch*.62,9,14)}px Archivo,Arial`;g.textAlign='right';g.textBaseline='middle';g.fillText(r===0?'1':r===13?'× 3':r===26?'× 9':r%13,x0-8,y+ch/2+1)}for(let i=0;i<=N;i++){g.fillStyle=i%8?'#ffffff0c':'#ffffff50';g.fillRect(x0+i*cw,5,1,h-10)}const b=st();for(const e of EV){const on=t>0&&t>=e.s&&t<e.s+e.d;g.fillStyle=on?'#fff':CO[Math.floor(e.n.r/9)];g.beginPath();g.roundRect(x0+e.n.s*cw+1.5,5+(R0-1-e.n.r)*ch+1.5,e.n.d*cw-3,ch-3,4);g.fill()}for(const r in fl){g.fillStyle='#ffffff50';g.fillRect(x0,5+(R0-1-r)*ch,w-x0-6,ch)}if(t>=0){g.fillStyle='#ff5a4d';g.fillRect(x0+t/b*cw-1,0,2.5,h)}g.textAlign='left';g.textBaseline='alphabetic'}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now()));X=system(A);
const go=()=>{build();if(X.play){const q=X.play,t=X.now();q.l=A.events();q.done=new Set(q.l.filter(e=>e.s<t+.02).map(e=>e.id));if(t>END)X.halt(1)}X.done();panel();A.draw(X.now())},ch=f=>{X.keep();f();go()};
function panel(){const s=S();$('#snd').value=s.snd;$('#bpm').value=s.bpm;$('#key').value=s.key;$('#lam').checked=!!s.lam;$('#n').textContent=`${EV.length} tones, ${mm(END)}`;$('#kb').innerHTML=Array.from({length:27},(_,r)=>s.lam&&!LAM.includes(r%13)?'':`<button type="button" data-r="${r}" class="${r%13===0?'ho':LAM.includes(r%13)?'':'bl'}"><b>${r%13===0?['1','× 3','× 9'][r/13]:r%13}</b><small>${Math.round(hz(r))}</small></button>`).join('')}
const tone=(rs,d=1.2,t='',s=S().snd,gap=0)=>{if(X.play)X.halt();X.hear(rs.map((f,i)=>`i ${s+1} ${r3(.04+i*gap)} ${d} ${r3(.34/Math.sqrt(rs.length))} ${r3(f)} ${r3(.35+.3*i/Math.max(1,rs.length-1))}`).join('\n'),t)};
$('#kb').onpointerdown=e=>{const b=e.target.closest('[data-r]');if(!b)return;const r=+b.dataset.r;tone([hz(r)],.9);fl={[r]:1};A.draw(X.now());setTimeout(()=>{fl={};A.draw(X.now())},300)};$('#kb').onkeydown=e=>{const b=e.target.closest('[data-r]');if(b&&/^(Enter| )$/.test(e.key)){e.preventDefault();tone([hz(+b.dataset.r)],.9)}};
const F=130.81*1.2;const TT={oct:['An octave: twice as high. The same tone, as it seems to us.',()=>tone([F,F*2],1.4,TT.oct[0],0,1.1)],tri:['Three times as high. This is the frame of the new scale. In the clarinet, it sounds like the same tone, too.',()=>tone([F,F*3],1.4,TT.tri[0],0,1.1)],maj:['4 to 5 to 6: the major chord that you know.',()=>tone([F,F*1.25,F*1.5],2.6,TT.maj[0],1)],bp:['3 to 5 to 7: the home chord of Bohlen-Pierce. It is pure, and it is not major and not minor.',()=>tone([F,F*5/3,F*7/3],2.6,TT.bp[0],0)],bps:['The same chord with strings. The even partials rub against each other, and the rest is gone.',()=>tone([F,F*5/3,F*7/3],2.6,TT.bps[0],1)],scale:['Nine of the thirteen steps, from 1 up to 3.',()=>tone([...LAM,13].map(r=>130.81*3**(r/13)),.5,TT.scale[0],0,.42)],step:['First a half step from the piano, and then one step of Bohlen-Pierce: 146 cents, nearly one and a half times as wide.',()=>tone([F,F*2**(1/12),F,F*3**(1/13)],.6,TT.step[0],0,.75)]};
$('#tt').onclick=e=>{const k=e.target.closest('[data-t]')?.dataset.t;if(k)TT[k][1]()};
$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;if(X.play)X.halt(1);X.keep();X.S={...fresh(),by:S().by,title:EX[k][0],snd:EX[k][1],g:{...EX[k][2]}};X.head=0;X.all();X.start(0)};
$('#snd').onchange=e=>ch(()=>S().snd=+e.target.value);$('#lam').onchange=e=>ch(()=>S().lam=e.target.checked?1:0);for(const k of['bpm','key']){$('#'+k).onpointerdown=()=>X.keep();$('#'+k).oninput=e=>{S()[k]=+e.target.value;go()}}$('#clr').onclick=()=>ch(()=>S().g={});
$('#dice').onclick=()=>ch(()=>{const s=S(),r=Math.random,g={},U=[0,2,3,4,6,7,9,10,12,13,15,16,17,19,20,22,23,25,26],C=[[0,6,10],[0,4,7],[3,7,13],[4,10,13]];for(let b=0;b<4;b++)for(const q of C[b===0||b===3?0:1+Math.floor(r()*3)])if(r()<.85)g[`${b*8},${q}`]=8;let i=10+Math.floor(r()*4);for(let t=Math.floor(r()*3);t<30;){const d=[1,1,2,2,3][Math.floor(r()*5)];i=clamp(i+[-2,-1,-1,1,1,2,3,-3][Math.floor(r()*8)],8,18);if(r()<.82)g[`${t},${U[i]}`]=Math.min(d,32-t);t+=d}g['28,13']=4;s.g=g});
{const el=$('#cv');let D=null;const Q=e=>{const[x,y]=at(el,e),x0=52;return[clamp(Math.floor((x-x0)/((cv.w-x0-6)/N)),0,N-1),clamp(R0-1-Math.floor((y-5)/((cv.h-10)/R0)),0,26)]};const find=(s,r)=>EV.find(e=>e.n.r===r&&s>=e.n.s&&s<e.n.s+e.n.d);el.onpointerdown=e=>{e.preventDefault();el.setPointerCapture?.(e.pointerId);const[s,r]=Q(e),f=find(s,r);X.keep();if(f)D={k:`${f.n.s},${r}`,s:f.n.s,old:1,x:s};else{D={k:`${s},${r}`,s,x:s};S().g[D.k]=1;build();A.draw(X.now());if(!X.play)tone([hz(r)],.5)}};el.onpointermove=e=>{if(!D)return;const[s]=Q(e);if(s===D.x&&!D.mv)return;D.mv=1;S().g[D.k]=clamp(s-D.s+1,1,N-D.s);build();A.draw(X.now())};el.onpointerup=el.onpointercancel=()=>{if(!D)return;if(D.old&&!D.mv)delete S().g[D.k];D=null;go()};el.onkeydown=e=>{if(e.key===' '){e.preventDefault();$('#play').click()}}}
self.NOO={X,A,EX,TT,get EV(){return EV}};X.S={...fresh(),title:EX.rest[0],snd:0,g:{...EX.rest[2]}};X.init().then(()=>{build();X.all();self.NOO.ok=1});
