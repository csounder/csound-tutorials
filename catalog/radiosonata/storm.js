/* A third way to hold the stick: after GrainStorm by Richard Boulanger. Our own instrument and our own code. Dr.B & Dr.C, January 1, 2027 */
import{$,clamp,say,CSD,canvas,dl,r3,rnd,wait}from'./core.js';
export const GR=`giSine ftgen 0, 0, 8192, 10, 1
giBell ftgen 0, 0, 4096, 20, 2      ; the shape of one grain: it comes, and it goes

instr 12                             ; the storm. It lives as long as the foot is on the pedal
k1     port chnget:k("sx1"), .06, chnget:i("sx1")
k2     port chnget:k("sy1"), .06, chnget:i("sy1")
k3     port chnget:k("sz1"), .06, chnget:i("sz1")
k4     port chnget:k("sx2"), .06, chnget:i("sx2")
k5     port chnget:k("sy2"), .06, chnget:i("sy2")
k6     port chnget:k("sz2"), .06, chnget:i("sz2")
khz    = 55*64^k1                    ; the right stick, left to right: from 55 to 3520 Hz
kwide  = khz*.92*k2^2                ; away from you: the grains scatter around this pitch
kloud  = .16+1.1*(1-k3)^2            ; close to the plate: loud
kmany  = 4*100^k4                    ; the left stick, left to right: from 4 to 400 grains in a second
klong  = .008*35^k5                  ; away from you: from 8 to 280 thousandths of a second
kamp   = .42*kloud/(1+.55*sqrt(kmany*klong))
a1     grain3 khz, 0, kwide, .5, klong, kmany*.5, 120, giSine, giBell, 0, 0, 1, 2
a2     grain3 khz, 0, kwide, .5, klong, kmany*.5, 120, giSine, giBell, 0, 0, 2, 2
aenv   linsegr 0, .03, 1, .5, 0
amid   = (a1+a2)*.5
aside  = (a1-a2)*.5*(.15+1.5*k6)     ; the height of the left stick: how far the cloud stretches around you
gaL    = gaL+(amid+aside)*kamp*aenv
gaR    = gaR+(amid-aside)*kamp*aenv
endin`;
const SET=`instr 13                             ; where the two sticks are
       chnset p4, "sx1"
       chnset p5, "sy1"
       chnset p6, "sz1"
       chnset p7, "sx2"
       chnset p8, "sy2"
       chnset p9, "sz2"
endin`;
export function storm({X,before}){const K=['sx1','sy1','sz1','sx2','sy2','sz2'],P={sx1:.45,sy1:.25,sz1:.3,sx2:.6,sy2:.5,sz2:.5};let foot=false,rec=null,last=null,auto=0,tr=[],raf=0,t0=0;
 const now=()=>performance.now()/1000,send=()=>{for(const k of K)X.ch(k,P[k])},row=()=>K.map(k=>r3(P[k]));
 const HZ=()=>55*64**P.sx1,TX=()=>{const n=Math.round(4*100**P.sx2),ms=Math.round(8*35**P.sy2);$('#stn').textContent=`${n} grains in a second, each ${ms} thousandths of a second long, around ${Math.round(HZ())} Hz. ${foot?'The foot is down.':'The foot is up.'}`};
 const pads=[['#st1','sx1','sy1','sz1','#ffd21f','Right stick'],['#st2','sx2','sy2','sz2','#7cc0ff','Left stick']].map(([id,x,y,z,c,n])=>{const cv=$(id),o=canvas(cv,()=>dr());const dr=()=>{const{g,w,h}=o;if(!w)return;g.fillStyle='#14162a';g.fillRect(0,0,w,h);const r=rnd(Math.floor(now()*(foot?14:0))*2+(x==="sx1"?3:4)),m=foot?Math.min(150,4*100**P.sx2/2.4):0;for(let i=0;i<m;i++){g.fillStyle=c+'88';const q=2+12*P.sy2*r();g.beginPath();g.arc(P[x]*w+(r()-.5)*w*(.08+P.sy1),h*(1-P[y])+(r()-.5)*h*(.08+P.sy1),q,0,7);g.fill()}const R=10+26*P[z];g.fillStyle=c+'33';g.beginPath();g.arc(P[x]*w,h*(1-P[y]),R,0,7);g.fill();g.fillStyle=c;g.beginPath();g.arc(P[x]*w,h*(1-P[y]),10,0,7);g.fill();g.fillStyle='#fff';g.font='600 15px Archivo,Arial';g.textAlign='left';g.fillText(n,14,24);g.fillStyle='#c9cde6';g.font='14px Archivo,Arial';g.fillText(x==='sx1'?'low':'few',14,h-12);g.textAlign='right';g.fillText(x==='sx1'?'high':'many',w-14,h-12);g.fillText(x==='sx1'?'up: scattered':'up: long',w-14,24)};
  const mv=e=>{const q=cv.getBoundingClientRect();stopAuto();P[x]=clamp((e.clientX-q.left)/q.width,0,1);P[y]=clamp(1-(e.clientY-q.top)/q.height,0,1);ch()};
  cv.onpointerdown=e=>{cv.setPointerCapture(e.pointerId);mv(e);if(e.pointerType!=='mouse'||e.button===0)down()};cv.onpointermove=mv;cv.onpointerup=cv.onpointercancel=()=>{if(!$('#stk').checked)up()};cv.onwheel=e=>{e.preventDefault();P[z]=clamp(P[z]-e.deltaY*.0015,0,1);$('#'+z).value=P[z];ch()};
  cv.onkeydown=e=>{const d={ArrowLeft:[x,-.03],ArrowRight:[x,.03],ArrowUp:[y,.03],ArrowDown:[y,-.03]}[e.key];if(d){e.preventDefault();stopAuto();P[d[0]]=clamp(P[d[0]]+d[1],0,1);ch()}else if(e.key===' '){e.preventDefault();if(!e.repeat)down()}};cv.onkeyup=e=>{if(e.key===' '&&!$('#stk').checked)up()};
  $('#'+z).oninput=e=>{stopAuto();P[z]=+e.target.value;ch()};return dr});
 const draw=()=>{for(const d of pads)d();TX()},loop=()=>{draw();if(foot)raf=requestAnimationFrame(loop)},ch=()=>{send();note();if(!foot)draw()},note=()=>{if(!rec)return;const t=now()-t0;if(!rec.g.length||t-rec.g[rec.g.length-1][0]>.045)rec.g.push([t,...row()])};
 let want=false;async function down(){want=true;if(foot)return;if(!X.eng){before();say('Csound is loading. This happens only once.');try{await X.ready()}catch{return}say('')}await X.eng.ac.resume();if(!want||foot)return;before();send();if(!rec){rec={g:[],n:[]};t0=now()}foot=true;rec.n.push([now()-t0,0]);rec.g.push([now()-t0,...row()]);X.read('i 12.1 0 -1');$('#stp').setAttribute('aria-pressed','true');$('#stp').textContent='The foot is on the pedal';cancelAnimationFrame(raf);loop()}
 function up(){want=false;if(!foot)return;foot=false;X.read('i -12.1 0 0');const n=rec?.n[rec.n.length-1];if(n)n[1]=now()-t0-n[0];last=rec;$('#stp').setAttribute('aria-pressed','false');$('#stp').textContent='The pedal: hold me';cancelAnimationFrame(raf);draw()}
 const stopAuto=()=>{if(!auto)return;auto=0;$('#sta').textContent='Somebody improvises'};
 const off=()=>{stopAuto();up()};
 const p=$('#stp');p.onpointerdown=e=>{p.setPointerCapture(e.pointerId);stopAuto();down()};p.onpointerup=p.onpointercancel=()=>{if(!$('#stk').checked)up()};p.onkeydown=e=>{if((e.key===' '||e.key==='Enter')&&!e.repeat){e.preventDefault();stopAuto();down()}};p.onkeyup=e=>{if((e.key===' '||e.key==='Enter')&&!$('#stk').checked)up()};$('#stk').onchange=e=>{stopAuto();e.target.checked?down():up()};
 /* somebody improvises: one minute in five gusts */
 const go=path=>{const me=++tr.length;auto=me;const s=now();let i=0,g=0;const f=()=>{if(auto!==me)return;const t=now()-s,a=path(t);if(!a){off();return say('That was it. Save it as a CSD, or take the sticks yourself.')}for(const k of K)if(a[k]!=null){P[k]=clamp(a[k],0,1);const q=$('#'+k);if(q)q.value=P[k]}send();note();if(a.foot&&!foot)down();if(!a.foot&&foot)up();if(!foot)draw();setTimeout(f,40)};f()};
 const MIND=t=>{const G=[[0,7],[8,15],[16.5,20],[21,34],[35.5,46]],e=46.5;if(t>e)return null;const i=G.findIndex(([a,b])=>t>=a&&t<b),q=i<0?0:(t-G[i][0])/(G[i][1]-G[i][0]),w=Math.sin;return{foot:i>=0,...[{},{sx1:.25+.2*q,sy1:.05+.1*q,sz1:.6-.3*q,sx2:.05+.3*q,sy2:.6,sz2:.4},{sx1:.75-.25*q+.05*w(t*5),sy1:.3+.3*q,sz1:.35,sx2:.5+.3*q,sy2:.12,sz2:.9},{sx1:.1,sy1:.02,sz1:.2,sx2:.2,sy2:.95,sz2:.2},{sx1:.45+.35*w(t*.9),sy1:.9*q,sz1:.3-.25*w(q*3.14),sx2:.5+.5*w(q*3.14),sy2:.35+.3*w(t*1.7),sz2:.5+.5*w(t*.6)},{sx1:.5+.3*q,sy1:.5-.5*q,sz1:.3+.65*q,sx2:.85-.85*q,sy2:.4+.5*q,sz2:1}][i+1]}};
 $('#sta').onclick=async()=>{if(auto)return off();off();rec=null;before();say('Csound is loading. This happens only once.');try{await X.ready()}catch{return}say('');$('#sta').textContent='Stop';go(MIND)};
 const again=r=>t=>{const e=r.n[r.n.length-1];if(!e||t>e[0]+e[1]+.3)return null;let a=r.g[0];for(const q of r.g){if(q[0]>t)break;a=q}return{foot:r.n.some(([s,d])=>t>=s&&t<s+d),...Object.fromEntries(K.map((k,i)=>[k,a[i+1]]))}};
 $('#str').onclick=()=>{if(!last)return say('There is nothing yet. Put your foot on the pedal first.');const r=last;off();rec=null;$('#sta').textContent='Stop';go(again(r))};
 $('#stw').onclick=()=>{off();rec=null;last=null;say('A new storm. It begins when your foot goes down.')};
 const csd=()=>{const r=last,o=r.n[0][0];return CSD({title:'Grain storm',by:'',room:X.S.room,vol:X.S.vol},{what:'After GrainStorm by Richard Boulanger: two sticks and a pedal',room:[.86,8500],extra:'; Each line with i 12 is the foot on the pedal. Each line with i 13 tells where the two sticks are: right stick x, y, height, left stick x, y, height, from 0 to 1.\n',orc:GR+'\n\n'+SET,score:[...r.g.map(q=>`i 13 ${r3(Math.max(0,q[0]-o))} 0 ${q.slice(1).join(' ')}`),...r.n.map(([s,d])=>`i 12 ${r3(s-o+.01)} ${r3(Math.max(.05,d))}`)].join('\n')+`\ni 90 0 ${r3(r.n[r.n.length-1][0]+r.n[r.n.length-1][1]-o+4)}`})};
 $('#sts').onclick=()=>{off();if(!last)return say('There is nothing yet. Put your foot on the pedal first.');dl('grain-storm.csd',csd(),'text/plain');say('Saved: grain-storm.csd')};
 addEventListener('blur',()=>{if(!auto&&!$('#stk').checked)up()});draw();return{off,csd,P,get last(){return last},get foot(){return foot}}}
