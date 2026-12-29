/* The Long Tape: two or more oscillators, a record player, and one tape that runs through several machines. Dr.B & Dr.C, December 2026 */
import{$,$$,clamp,v,r3,mm,say,es,rnd,system,CSD,OUT,canvas,at}from'./core.js';import{writeWav}from'./space.js';import{decode,VOICES,CREDIT,peaks,level,recorder}from'./voice.js';
const SR=44100,COL=['#d6461f','#2747c9','#3f7d1e','#8a3fd1'],WAVE=[['sine','A sine'],['tri','A triangle'],['sqr','A square']],RE=[['slt',VOICES.slt],['rms',VOICES.rms],['drb',VOICES.drb],['kitchen',VOICES.kitchen],['cage/metal-swirl-1','Metal swirl'],['cage/glass-rattle1','Glass'],['cage/spring-stapler-2','A spring'],['cage/pebbles-in-a-box2','Pebbles in a box']];
const store=new Map,load=async k=>{if(store.has(k))return;if(k.startsWith('own'))throw Error('This recording is not here any more.');const r=await fetch(k.startsWith('cage/')?`../sounds/${k}.flac`:`../chatter/v/${k}.flac`);if(!r.ok)throw Error('The record could not be loaded.');put(k,level(await decode(await r.arrayBuffer())),RE.find(q=>q[0]===k)?.[1])},put=(k,x,t)=>store.set(k,{x,t,d:x.length/SR,p:peaks(x,500),n:801+store.size}),fn=k=>k.replace(/[^\w-]+/g,'-')+'.wav';
const F0=30,OCT=9,fr=x=>F0*2**(x*OCT);/* 30 to 15360 Hz */
const A={key:'drb-long',ext:'long',name:'my-tape',film:'The Long Tape',empty:'The tape is empty.',nums:[1,2,3,4,5,6],ctl:['room','vol','fb','bias','loss'],room:[.965,4200],w:1800,h:760,fresh:()=>({long:1,title:'',by:'',room:.35,vol:1,fb:.6,bias:.3,loss:.4,m:1.5,ips:.19,len:180,rec:'slt',spd:1,wave:'sine',st:[]})};
/* a stroke: {id,k:'o'|'r',s,d,c,pts:[[x,y]...],w, rec,a,spd} */
const D=()=>X.S.m/X.S.ips,TN=s=>200+s*2,tab=(n,a)=>`gi${n} ftgen ${n}, 0, -${a.length}, -2, ${a.join(', ')}`,tabs=q=>q.k==='o'?`${tab(TN(q.id),q.pts.map(p=>r3(Math.log2(F0)+p[0]*OCT)))}\n${tab(TN(q.id)+1,q.pts.map(p=>p[1]))}`:tab(TN(q.id)+1,q.pts.map(p=>p[1]));
const row=(q,s,cut)=>q.k==='o'?`i 1 ${s.toFixed(3)} ${Math.max(.05,q.d-cut).toFixed(3)} ${TN(q.id)} ${q.pts.length} ${WAVE.findIndex(w=>w[0]===q.w)} ${r3(q.d)} ${r3(cut)}`:`i 4 ${s.toFixed(3)} ${Math.max(.05,q.d-cut).toFixed(3)} ${store.get(q.rec)?.n||801} ${r3(q.a+cut*q.spd)} ${q.spd} ${TN(q.id)+1} ${q.pts.length} ${r3(q.d)} ${r3(cut)}`;
const TAPE=(s,d)=>[`i 3 ${s.toFixed(3)} ${d.toFixed(3)} ${r3(D())}`,...[[1,.5],[2,.87],[3,.13]].map(q=>`i 6 ${s.toFixed(3)} ${d.toFixed(3)} ${q[0]} ${q[1]}`)].join('\n');
A.events=()=>[{id:'tape',s:0,d:X.S.len,row:(s,c)=>TAPE(s,X.S.len-c)},...X.S.st.filter(q=>q.k==='o'||store.has(q.rec)).map(q=>({id:q.id,s:q.s,d:q.d,row:(s,c)=>row(q,s,c)}))];A.end=()=>X.S.len;
const ORC=()=>`gaMix  init 0
gaNow  init 0
gaTwo  init 0
gaThr  init 0
gkFb   init ${X.S.fb}
gkBias init ${X.S.bias}
gkLoss init ${X.S.loss}

opcode Osc, a, kki                   ; a test oscillator: sine, triangle or square
  kcps, kamp, iw xin
  if iw == 0 then
   a1 poscil 1, kcps
  elseif iw == 1 then
   a1 vco2 1, kcps, 12
  else
   a1 vco2 .5, kcps, 10
  endif
  xout a1*a(kamp)
endop

instr 1                              ; one movement of the hand on an oscillator. p4 its table, p5 points, p6 wave, p7 length, p8 already over
kx     = limit((timeinsts()+p8)/p7, 0, 1)*(p5-1)
koct   tablei kx, p4
kamp   tablei kx, p4+1
kamp   port kamp*kamp*.5, .02
asig   Osc 2^port(koct, .02, table:i(0, p4)), kamp, p6
gaMix  = gaMix+asig*linsegr:a(0, .02, 1, .05, 0)*linseg:a(1, max(p3-.05, .001), 1, .05, 0)
endin

instr 4                              ; the needle on the record. p4 the record, p5 where, p6 speed, p7 loudness, p8 points, p9 length, p10 already over
kamp   tablei limit((timeinsts()+p10)/p9, 0, 1)*(p8-1), p7
apos   = (p5+line:a(0, p3, p3)*p6)*ftsr(p4)
asig   tablei apos, p4
asig   = asig*a(k(apos) < ftlen(p4)-ksmps*4 ? 1 : 0)*a(port(kamp*kamp, .02))
gaMix  = gaMix+asig*linsegr:a(0, .01, 1, .05, 0)*linseg:a(1, max(p3-.05, .001), 1, .05, 0)
endin

instr 3                              ; the machines. p4 is how long the tape needs from the first one to the second
; when two high tones meet in a circuit that is not quite straight, their difference can be heard, too
asum   = gaMix+gkBias*3.5*gaMix*gaMix
asum   dcblock asum, .999
gaMix  = 0
awow   = p4+.0006+a(.0005*sin(6.28318*.7*timeinsts())+.00012*sin(6.28318*5.1*timeinsts()))
aback  init 0
atape  = tanh(asum+aback*gkFb)       ; the first machine records what comes in, and what comes back
abuf   delayr p4*2.2+.1
ahead2 deltapi awow                  ; the second machine plays the same tape, several seconds later
ahead3 deltapi awow*2.13             ; and a third one stands at the end of the room
       delayw atape
kcut   = 14000-12500*sqrt(gkLoss)
ahead2 butterhp butterlp(ahead2, kcut), 45
ahead3 butterhp butterlp(ahead3, kcut*.7), 45
aback  = ahead2
gaNow  = asum*.75
gaTwo  = ahead2*.8
gaThr  = ahead3*.7
endin

instr 6                              ; three loudspeakers. p4 which one, p5 its place
if p4 == 1 then
 asig  = gaNow
elseif p4 == 2 then
 asig  = gaTwo
else
 asig  = gaThr
endif
asig   = asig*linseg:a(1, max(p3-3, .01), 1, 3, 0)
${OUT('p5')}
endin`;
const LIVE=`
instr 2                              ; the hand, live. p4 which oscillator, p5 wave
koct   chnget sprintf("x%d", p4)
kamp   chnget sprintf("y%d", p4)
koct   port koct, .02, chnget:i(sprintf("x%d", p4))
kamp   port kamp*kamp*.5, .02
gaMix  = gaMix+Osc(2^koct, kamp, p5)*linsegr:a(0, .02, 1, .05, 0)
endin
instr 5                              ; the needle, live
apos   = (p5+line:a(0, 1, 1)*p6)*ftsr(p4)
asig   tablei apos, p4
kamp   chnget "y9"
gaMix  = gaMix+asig*a(k(apos) < ftlen(p4)-ksmps*4 ? 1 : 0)*a(port(kamp*kamp, .02))*linsegr:a(0, .01, 1, .05, 0)
endin`;
const FT=l=>l.map(k=>`gi${store.get(k).n} ftgen ${store.get(k).n}, 0, 0, 1, "${fn(k)}", 0, 0, 1`).join('\n'),used=()=>[...new Set(X.S.st.filter(q=>q.k==='r').map(q=>q.rec))].filter(k=>store.has(k));let up=new Set;
A.before=async()=>{await load(X.S.rec)};A.files=async l=>{const L=l?[...store.keys()]:used();if(l)up=new Set(L);return L.map(k=>[fn(k),writeWav([store.get(k).x],SR)])};A.own=()=>X.S.st.some(q=>q.rec?.startsWith('own'));
A.live=()=>`${FT([...store.keys()])}\n${X.S.st.map(tabs).join('\n')}\n${ORC()}\n${LIVE}`;
A.csd=()=>CSD(X.S,{what:'Made with The Long Tape',room:A.room,orc:`${FT(used())}\n${X.S.st.map(tabs).join('\n')}\n\n${ORC()}`,score:`; the tape: ${X.S.m} meters at ${(X.S.ips*100).toFixed(1)} centimeters a second need ${D().toFixed(2)} seconds\n${TAPE(0,X.S.len)}\n\n; the hands\n${[...X.S.st].filter(q=>q.k==='o'||store.has(q.rec)).sort((a,b)=>a.s-b.s).map(q=>row(q,q.s,0)).join('\n')}\n\ni 90 0 ${X.S.len+(X.S.room>.05?14:3)}   ; the cistern`});
A.stems=()=>({names:['now','the second machine','the third machine'],tag:l=>Math.max(0,+(l.match(/^i\s+6\S*\s+\S+\s+\S+\s+(\d)/)||[0,1])[1]-1)});
/* ---- pictures ---- */
const HX=w=>w*.03;function sheet(g,w,h,t,plain){const S=X.S,H=h*.82,Xx=s=>s/S.len*w,Y=x=>H-8-x*(H-16);g.fillStyle='#12131c';g.fillRect(0,0,w,h);for(const f of[100,1000,10000]){const y=Y(Math.log2(f/F0)/OCT);g.fillStyle='#2b2d3d';g.fillRect(0,y,w,1);g.fillStyle='#8d90a5';g.font='600 12px Archivo,Arial';g.textAlign='left';g.textBaseline='bottom';g.fillText(f+' Hz',6,y-2)}g.save();g.beginPath();g.rect(0,0,t==null||plain===2?w:w,h);g.clip();
 const dl=D(),paint=(q,off,a)=>{if(q.k==='o'){g.strokeStyle=COL[q.c%4];g.lineCap='round';for(let i=1;i<q.pts.length;i++){const p=q.pts[i-1],z=q.pts[i];g.globalAlpha=a*(.25+.75*z[1]);g.lineWidth=1+8*z[1];g.beginPath();g.moveTo(Xx(q.s+off+q.d*(i-1)/(q.pts.length-1)),Y(p[0]));g.lineTo(Xx(q.s+off+q.d*i/(q.pts.length-1)),Y(z[0]));g.stroke()}}else{const r=store.get(q.rec),x0=Xx(q.s+off),W=Xx(q.d),n=Math.max(2,Math.min(240,W/3|0));g.fillStyle='#ffd21f';g.globalAlpha=a;for(let i=0;i<n;i++){const m=r?r.p[Math.min(499,Math.floor((q.a+q.d*q.spd*i/n)/r.d*500))]||0:.3,l=q.pts[Math.floor(i/n*q.pts.length)][1];g.fillRect(x0+i/n*W,H+(h-H)/2-m*l*(h-H)*.45,2,Math.max(1,m*l*(h-H)*.9))}}g.globalAlpha=1};
 for(const q of S.st){let a=1;for(let k=4;k>0;k--){const f=S.fb**(k-1)*.45;if(f>.03&&q.s+k*dl<S.len)paint(q,k*dl,f)}paint(q,0,1);if(q.id===sel&&!plain){g.strokeStyle='#fff';g.lineWidth=2;g.setLineDash([5,4]);g.strokeRect(Xx(q.s)-3,3,Xx(q.d)+6,h-6);g.setLineDash([])}}for(const z of Object.values(hold))if(z)paint({k:z.k,c:z.c,s:z.s,d:Math.max(.02,(X.now()-z.s)),pts:z.pts.length>1?z.pts:[...z.pts,...z.pts],rec:X.S.rec,a:z.a,spd:X.S.spd},0,1);g.restore();if(t!=null){g.fillStyle='#ff5a4a';g.fillRect(Xx(t)-1,0,2,h)}}
function reels(g,w,h,t){g.fillStyle='#f3e9c8';g.fillRect(0,0,w,h);const y=h*.46,r=Math.min(h*.33,w*.05),dd=(w-6*r-30)/Math.max(1,2.2),x1=r*2.4,sc=Math.min(1,.35+X.S.m/9),x2=x1+dd*sc+r*2,x3=x2+dd*sc+r*2.2,turn=(x,a)=>{g.save();g.translate(x,y);g.rotate(a);g.fillStyle='#14162a';g.beginPath();g.arc(0,0,r,0,7);g.fill();g.fillStyle='#f3e9c8';for(let i=0;i<3;i++){g.rotate(2.094);g.beginPath();g.arc(0,-r*.55,r*.24,0,7);g.fill()}g.restore()},a=(t||0)*2.4;g.strokeStyle='#7a4a1c';g.lineWidth=4;g.beginPath();g.moveTo(x1,y+r);g.lineTo(Math.min(w-r-8,x3),y+r);g.stroke();turn(x1,a);turn(x2,a);if(x3<w-r)turn(x3,a);else turn(w-r-8,a);g.fillStyle='#14162a';g.font='700 14px Archivo,Arial';g.textBaseline='bottom';g.textAlign='center';g.fillText('It records',x1,h-4);g.fillText(`${D().toFixed(1)} s later`,x2,h-4);g.fillText(`${(D()*2.13).toFixed(1)} s later`,Math.min(w-r-26,x3),h-4)}
A.paint=(g,w,h,t,plain)=>{if(t==null)return sheet(g,w,h,null,true);reels(g,w,h*.24,t);g.save();g.translate(0,h*.24);sheet(g,w,h*.76,t,2);g.restore()};
function pad(g,w,h,t){g.fillStyle='#17181f';g.fillRect(0,0,w,h);g.font='600 12px Archivo,Arial';g.textBaseline='bottom';for(const f of[50,100,200,500,1000,2000,5000,10000]){const x=Math.log2(f/F0)/OCT*w;g.fillStyle='#2b2d3d';g.fillRect(x,0,1,h);g.fillStyle='#8d90a5';g.textAlign='center';g.fillText(f>999?f/1000+' kHz':f+' Hz',x,h-4)}const dot=(x,y,c,a)=>{g.globalAlpha=a;g.fillStyle=c;g.beginPath();g.arc(x*w,h-y*h,10+16*y,0,7);g.fill();g.globalAlpha=1;g.strokeStyle='#fff';g.lineWidth=2;g.stroke();g.fillStyle='#fff';g.textAlign='center';g.fillText(Math.round(fr(x))+' Hz',x*w,h-y*h-26)};if(X.play)for(const q of X.S.st)if(q.k==='o'&&t>=q.s&&t<q.s+q.d){const p=q.pts[Math.floor((t-q.s)/q.d*(q.pts.length-1))];dot(p[0],p[1],COL[q.c%4],.45)}for(const z of Object.values(hold))if(z?.k==='o')dot(z.x,z.y,COL[z.c],1);const l=[...Object.values(hold)].filter(z=>z?.k==='o');if(l.length>1){g.fillStyle='#ffd21f';g.textAlign='left';g.font='700 15px Archivo,Arial';g.fillText(`Their difference: ${Math.abs(Math.round(fr(l[0].x)-fr(l[1].x)))} Hz`,12,26)}}
function disc(g,w,h,t){g.fillStyle='#17181f';g.fillRect(0,0,w,h);const r=store.get(X.S.rec);if(!r){return}g.fillStyle='#ffd21f';for(let i=0;i<500;i++){const m=r.p[i]*(h-20);g.fillRect(i/500*w,h/2-m/2,Math.max(1,w/700),Math.max(1,m))}const z=hold[9],q=X.play&&X.S.st.find(q=>q.k==='r'&&q.rec===X.S.rec&&t>=q.s&&t<q.s+q.d),p=z?z.a+(X.now()-z.s)*X.S.spd:q?q.a+(t-q.s)*q.spd:null;if(p!=null){g.fillStyle='#ff5a4a';g.fillRect(p/r.d*w-1.5,0,3,h)}}
let sel=null;const hold={},cv=$('#sheet'),pv=$('#pad'),dv=$('#disc'),rv=$('#reels');A.draw=t=>{if(C.w)sheet(C.g,C.w,C.h,X.play||X.head?t:null);if(P.w)pad(P.g,P.w,P.h,t);if(R.w)disc(R.g,R.w,R.h,t);if(E.w)reels(E.g,E.w,E.h,X.play?t:X.head);$('#n').textContent=`${mm(t)} of ${mm(X.S.len)}`};const X=system(A),C=canvas(cv,()=>A.draw(X.now())),P=canvas(pv,()=>A.draw(X.now())),R=canvas(dv,()=>A.draw(X.now())),E=canvas(rv,()=>A.draw(X.now()));
/* ---- playing ---- */
const need=()=>{if(X.play?.go)return true;if(!X.play){say('The tape starts. Now play.');X.start(X.head>=X.S.len-1?0:X.head)}return false},evs=s=>X.eng.cs.evalCode(s);
const send=z=>{X.ch('x'+(z.c+1),Math.log2(F0)+z.x*OCT);X.ch('y'+(z.c+1),z.y)},begin=(c,x,y)=>{const z=hold[c]={k:'o',c,x,y,s:X.now(),pts:[],w:X.S.wave};z.pts.push([r3(x),r3(y)]);send(z);X.read(`i 2.${c+1} 0 -1 ${c+1} ${WAVE.findIndex(w=>w[0]===X.S.wave)}`);return z},finish=async c=>{const z=hold[c];if(!z)return;hold[c]=null;const t=Math.min(X.S.len,X.play?X.now():z.last||z.s+.1);if(X.eng)X.read(z.k==='o'?`i -2.${c+1} 0 0 ${c+1} 0`:'i -5.1 0 0 801 0 1');const d=r3(Math.max(.1,t-z.s));let pts=z.pts;if(pts.length>240){const n=240;pts=Array.from({length:n},(_,i)=>z.pts[Math.round(i/(n-1)*(z.pts.length-1))])}if(pts.length<2)pts=[pts[0],pts[0]];X.keep();const id=1+X.S.st.reduce((m,q)=>Math.max(m,q.id),0),q=z.k==='o'?{id,k:'o',c,s:r3(z.s),d,pts,w:z.w}:{id,k:'r',c:0,s:r3(z.s),d,pts,rec:z.rec,a:r3(z.a),spd:z.spd};X.S.st.push(q);X.done();if(X.eng)await evs(tabs(q))};
/* the hand is written down twenty times a second */
setInterval(()=>{for(const z of Object.values(hold))if(z){z.pts.push([r3(z.x||0),r3(z.y)]);z.last=X.now()}},50);const free=()=>[0,1,2,3].find(c=>!hold[c]),xy=(c,e,o)=>{const[x,y]=at(c,e);return[clamp(x/o.w,0,1),clamp(1-y/o.h,0,1)]},ptr=new Map;
pv.onpointerdown=e=>{if(e.button)return;e.preventDefault();if(!need())return;try{pv.setPointerCapture(e.pointerId)}catch{}const[x,y]=xy(pv,e,P);let z=Object.values(hold).find(z=>z?.k==='o'&&Math.hypot((z.x-x)*P.w,(z.y-y)*P.h)<30&&![...ptr.values()].includes(z));if(!z){const c=free();if(c==null)return say('All four oscillators are sounding. Let go of one first.',1);z=begin(c,x,y)}ptr.set(e.pointerId,z)};pv.onpointermove=e=>{const z=ptr.get(e.pointerId);if(!z)return;[z.x,z.y]=xy(pv,e,P);send(z)};pv.onpointerup=pv.onpointercancel=e=>{const z=ptr.get(e.pointerId);ptr.delete(e.pointerId);if(z&&!$('#latch').checked)finish(z.c)};pv.ondblclick=()=>{};$('#let').onclick=()=>{for(const c of[0,1,2,3])finish(c)};$('#latch').onchange=()=>{if(!$('#latch').checked)$('#let').click()};
dv.onpointerdown=e=>{if(e.button)return;e.preventDefault();if(!need())return;const r=store.get(X.S.rec);if(!r)return;try{dv.setPointerCapture(e.pointerId)}catch{}const[x,y]=xy(dv,e,R),z=hold[9]={k:'r',y:Math.max(.3,y),x:0,s:X.now(),a:x*r.d,pts:[],rec:X.S.rec,spd:X.S.spd};z.pts.push([0,r3(z.y)]);X.ch('y9',z.y);X.read(`i 5.1 0 -1 ${r.n} ${r3(z.a)} ${X.S.spd}`)};dv.onpointermove=e=>{const z=hold[9];if(!z||!e.buttons)return;z.y=xy(dv,e,R)[1];X.ch('y9',z.y)};dv.onpointerup=dv.onpointercancel=()=>{if(hold[9]&&!$('#turn').checked)finish(9)};$('#lift').onclick=()=>finish(9);$('#turn').onchange=()=>{if(!$('#turn').checked)finish(9)};A.stopped=()=>{for(const c of[0,1,2,3,9])finish(c)};
/* the score of what the hands did */
let dg=null;cv.onpointerdown=e=>{e.preventDefault();cv.focus({preventScroll:true});const[x,y]=at(cv,e),t=x/C.w*X.S.len,H=C.h*.82;const q=[...X.S.st].reverse().find(q=>{if(t<q.s-.3||t>q.s+q.d+.3)return 0;if(q.k==='r')return y>H;const p=q.pts[clamp(Math.round((t-q.s)/q.d*(q.pts.length-1)),0,q.pts.length-1)];return Math.abs(H-8-p[0]*(H-16)-y)<14});sel=q?.id??null;$('#del').disabled=!q;if(!q){if(X.play)X.start(t);else X.head=clamp(t,0,X.S.len)}else if(!X.play){dg={q,x,s:q.s,was:JSON.stringify(X.S)};try{cv.setPointerCapture(e.pointerId)}catch{}}A.draw(X.now())};cv.onpointermove=e=>{if(!dg)return;const[x]=at(cv,e);if(Math.abs(x-dg.x)>3||dg.m){dg.m=1;dg.q.s=r3(clamp(dg.s+(x-dg.x)/C.w*X.S.len,0,X.S.len-.1));A.draw(X.now())}};cv.onpointerup=cv.onpointercancel=()=>{if(dg?.m){X.undo.push(dg.was);X.redo=[];X.done()}dg=null};const del=()=>{if(sel==null)return;X.keep();X.S.st=X.S.st.filter(q=>q.id!==sel);sel=null;$('#del').disabled=true;X.done()};$('#del').onclick=del;cv.onkeydown=e=>{if(e.key===' '){e.preventDefault();$('#play').click()}if(e.key==='Delete'||e.key==='Backspace'){e.preventDefault();del()}};
/* knobs */
$('#rec').innerHTML=RE.map(q=>`<option value="${q[0]}">${es(q[1])}</option>`).join('');const pick=async k=>{try{await load(k)}catch(e){say(e.message,1);return}if(X.eng&&!up.has(k)){up.add(k);await X.write(fn(k),writeWav([store.get(k).x],SR));await evs(FT([k]))}};$('#rec').onchange=async()=>{const k=$('#rec').value;await pick(k);X.S.rec=k;X.done()};let on=0;recorder('#mic','#file',60,async x=>{const k='own-'+(++on);put(k,x,'My record '+on);$('#rec').insertAdjacentHTML('beforeend',`<option value="${k}">My record ${on}</option>`);await pick(k);X.S.rec=k;$('#rec').value=k;X.done();say('Your sound is on the record now. Put the needle down.')});
const lab=()=>{$('#mt').textContent=X.S.m.toFixed(1);$('#dt').textContent=D().toFixed(1);$('#lt').textContent=mm(X.S.len);$('#st').textContent=X.S.spd.toFixed(2)},show=()=>{for(const k of['m','ips','len','spd','wave','rec'])if($('#'+k))$('#'+k).value=X.S[k];lab()};A.show=show;for(const k of['m','ips','len','spd','wave'])$('#'+k)[$('#'+k).tagName==='SELECT'?'onchange':'oninput']=()=>{X.S[k]=k==='wave'?$('#wave').value:v(k);lab();X.done();if((k==='m'||k==='ips')&&X.play){clearTimeout(lab.t);lab.t=setTimeout(()=>X.play&&X.start(X.now()),250)}};
A.restore=async()=>{await Promise.all([...new Set([X.S.rec,...X.S.st.filter(q=>q.k==='r').map(q=>q.rec)])].map(k=>pick(k)));if(!store.has(X.S.rec)){X.S.rec='slt';await pick('slt')}if(X.eng)for(const q of X.S.st)await evs(tabs(q));sel=null};
$('#ex').onclick=async()=>{const S=A.fresh(),q=rnd(1988),L=f=>Math.log2(f/F0)/OCT;Object.assign(S,{title:'Letter to a Cistern',by:'Dr.B & Dr.C',len:150,m:1.25,fb:.72,bias:.6,loss:.35,room:.5,vol:1.1});let id=0;const O=(c,s,d,P,w='sine')=>{const n=Math.min(240,Math.max(8,Math.round(d*4))),pts=Array.from({length:n},(_,i)=>{const u=i/(n-1)*(P.length-1),k=Math.min(P.length-2,Math.floor(u)),f=u-k,e=f*f*(3-2*f);return[r3(L(P[k][0])*(1-e)+L(P[k+1][0])*e+(q()-.5)*.0009),r3(P[k][1]*(1-f)+P[k+1][1]*f)]});S.st.push({id:++id,k:'o',c,s,d,pts,w})},N=(s,d,a,l,rec='slt',spd=1)=>S.st.push({id:++id,k:'r',c:0,s,d,a,spd,rec,pts:Array.from({length:20},(_,i)=>[0,r3(l*Math.sin(Math.PI*(i+.6)/20.2)**.4)])});
 O(0,0,46,[[4100,0],[4100,.45],[4180,.5],[4100,.45],[3900,0]]);O(1,8,38,[[4210,0],[4205,.5],[4310,.55],[4400,.45],[4100,0]]);O(2,30,14,[[220,0],[219,.55],[164,.5],[165,0]]);N(43,2.9,1.2,.75);O(0,50,26,[[1250,0],[1300,.45],[880,.55],[660,.4],[655,0]]);N(57,3.1,3.09,.7);O(1,60,24,[[1380,0],[1410,.4],[990,.5],[655,.45],[651,0]]);N(70,2.3,5,.75,'slt',.5);O(3,78,30,[[82,0],[82,.75],[82.6,.8],[110,.7],[110,0]],'tri');O(0,84,40,[[6200,0],[6150,.4],[3000,.5],[1650,.45],[1320,.35],[1318,0]]);O(1,88,40,[[6700,0],[6480,.4],[3110,.5],[1700,.5],[1324,.35],[1321,0]]);N(101,2.9,1.2,.6,'rms',.5);O(2,112,26,[[330,0],[330,.45],[329,.5],[220,.4],[220,0]]);X.keep();if(X.play)X.halt();X.S=S;X.head=0;await A.restore();X.all();$('#desk').scrollIntoView({block:'start'});X.start(0)};
(async()=>{await load('slt').catch(()=>{});await X.init();show();X.done()})();self.LONG=X;X.A=A;
