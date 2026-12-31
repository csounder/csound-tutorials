/* The Trumpet Test: a real tone, a computed one, and your ears. After Jean-Claude Risset, 1965. Dr.B & Dr.C, December 31, 2026 */
import{$,$$,clamp,v,r3,mm,say,nm,system,CSD,canvas,at,OUT}from'./core.js';
import{T,LEV,ENV,CENT,PH}from'./data.js';
const INK='#10132b',GOLD='#ffd21f',N=40,B=60/112,col=h=>`hsl(${48-h*1.1+(h>18?320:0)} 95% ${70-h*.5}%)`;
/* tunes: beat, beats, key, how strongly at the beginning, and at the end */
const TUNES={call:['A call in the morning',[[0,.75,55,.6,.6],[.75,.25,55,.5,.5],[1,1,60,.8,.7],[2,.75,55,.6,.6],[2.75,.25,60,.6,.6],[3,1.5,64,.9,.6],[4.5,.5,62,.5,.5],[5,.5,60,.6,.6],[5.5,.5,59,.6,.6],[6,.5,57,.7,.7],[6.5,.5,60,.7,.7],[7,1,59,.8,.8],[8,3,55,.35,1]]],swell:['One tone, soft, loud, soft',[[0,4,55,.12,1],[4,4,55,1,.12],[9,2,58,.15,.15],[11,2,58,.4,.4],[13,2,58,1,1]]],far:['Far away, and near',[[0,1,60,.15,.15],[1,.5,63,.15,.15],[1.5,1.5,65,.2,.15],[4,1,60,.4,.4],[5,.5,63,.4,.4],[5.5,1.5,65,.5,.4],[8,1,60,1,1],[9,.5,63,1,1],[9.5,3,67,1,.8]]]};
const fresh=()=>({trumpet:1,title:'',by:'',room:.18,vol:.9,late:1,jit:1,shim:1,bright:1,L:Array(N).fill(1),n:N,q:TUNES.call[1].map(x=>[...x])});
const PRE={book:{late:0,jit:0,shim:0,bright:0},late:{late:1,jit:0,shim:0,bright:0},loud:{late:1,jit:0,shim:0,bright:1},all:{late:1,jit:1,shim:1,bright:1},never:{late:2.2,jit:3,shim:3,bright:2}};
let X=null,EV=[];
const lev=(h,S=X.S)=>h<S.n?LEV[h]*S.L[h]:0,gain=S=>{const e=LEV.reduce((a,x)=>a+x*x,0),q=LEV.reduce((a,x,h)=>a+lev(h,S)**2,0);return q?Math.min(6,Math.sqrt(e/q)):0};
const pt=t=>Math.round(1024*Math.min(1,t/1.3)),line=y=>T.map((t,i)=>`${pt(t)} ${y[i]}`).join(' '),f1=(a=0)=>{const g=gain(X.S);return`f 1 ${a} 64 -2 ${Array.from({length:N},(_,h)=>+(lev(h)*g).toFixed(5)).join(' ')}`},TAB=()=>[f1(),`f 2 0 1024 -27 ${line(CENT)}`,`f 4 0 64 -2 ${PH.join(' ')}`,...ENV.map((e,h)=>`f ${101+h} 0 1024 -27 ${line(e)}`)].join('\n');
const ORC=`; one harmonic, and then the next one: the opcode calls itself ${N} times
opcode Harmonics, a, kkki
kblow, kcps, ktime, ih xin
ilev   tab_i    ih-1, 1                 ; how strong is this harmonic?
kfirst tablei   ktime/1.3, 101, 1       ; how the lowest one begins
kown   tablei   ktime/1.3, 100+ih, 1    ; how this one begins
kenv   =        kfirst*(kown/kfirst)^gkLate
kenv   limit    kenv, 0, 1.6
kshim  randi    .13*gkShim, 7+ih*.37, frac(ih*.618)
kdark  =        kblow^((ih-1)*.13*gkBright) ; softer means darker
aenv   interp   ilev*kenv*(1+kshim)*kdark
asig   =        0
if kcps*ih < 15000 then
  asig poscil3  aenv, kcps*ih, -1, tab_i(ih-1, 4)
endif
if ih < ${N} then
  amore Harmonics kblow, kcps, ktime, ih+1
  asig =        asig+amore
endif
xout asig
endop

instr 1                              ; the computer. p4 to p6: how strongly, which key, how strongly at the end
kblow  expon    p4, p3, p6
ktime  timeinsts
kcent  tablei   ktime/1.3, 2, 1
kwob   randi    4, 8, frac(p2*.317+p5*.171)
kcps   =        cpsmidinn(p5)*cent((kcent+kwob)*gkJit)
aall   Harmonics kblow, kcps, ktime, 1
aend   linseg   0, .003, 1, p3-.053, 1, .05, 0
asig   =        aall*aend*kblow^.7*2.2
${OUT('.5')}
endin`,REAL=`instr 2                              ; a real trumpet
kcps   =        cpsmidinn(p5)/196.34
asnd   poscil3  1, kcps*44100/ftlen(3), 3
aend   linseg   0, .003, 1, p3-.053, 1, .05, 0
asig   =        asnd*aend*2.2
${OUT('.5')}
endin`,GL=S=>`gkLate   init ${S.late}                   ; 1: the high harmonics come as late as in the real trumpet. 0: all together
gkJit    init ${S.jit}                   ; the pitch trembles a little
gkShim   init ${S.shim}                   ; each harmonic trembles in its own way
gkBright init ${S.bright}                   ; 1: soft tones are dark, and loud ones bright`;
const build=()=>{EV=X.S.q.map((q,i)=>({i,s:q[0]*B,d:Math.max(.12,q[1]*B*.96),k:q[2],a:clamp(q[3],.05,1),b:clamp(q[4],.05,1)}))};
const row=(e,a,c=0)=>`i 1 ${r3(a)} ${r3(e.d-c)} ${r3(e.a)} ${e.k} ${r3(e.b)}`,end=()=>EV.reduce((m,e)=>Math.max(m,e.s+e.d),1);
const csd=()=>CSD(X.S,{what:'The Trumpet Test, my own trumpet',orc:GL(X.S)+'\n\n'+ORC,score:`; table 1: the strength of the harmonics. Table 2: the pitch at the beginning, in cents. Table 4: where in its swing each harmonic begins. From 101 on: each harmonic, measured from a real tone\n${TAB()}\n${EV.map(e=>row(e,e.s)).join('\n')}\ni 90 0 ${r3(end()+2.5)}`,room:[.86,9000]});
/* ---- the tune ---- */
const F=(g,s,w=600)=>g.font=`${w} ${s}px Archivo,Arial`;let geo=null;
function paint(g,w,h,t,plain){g.fillStyle=plain?'#fffdf6':INK;g.fillRect(0,0,w,h);const E=end()+.1,m=16,LH=h*.22,H=h-LH-3*m,ks=EV.map(e=>e.k),lo=Math.min(...ks,52)-1,hi=Math.max(...ks,68)+1,px=s=>m+s/E*(w-2*m),py=k=>m+H-(k-lo+.5)/(hi-lo+1)*H,nh=Math.max(10,H/(hi-lo+1)*.8);for(let k=lo;k<=hi;k++)if([0,2,4,5,7,9,11].includes(k%12)){g.fillStyle=plain?'#0000000d':'#ffffff0b';g.fillRect(m,py(k)-nh/2,w-2*m,nh)}
 for(const e of EV){const on=t!=null&&X.play&&t>=e.s&&t<e.s+e.d,x=px(e.s),W=Math.max(5,px(e.s+e.d)-x-2),G=g.createLinearGradient(x,0,x+W,0),c=q=>`hsl(${30+q*22} ${50+q*50}% ${plain?30+q*22:22+q*45}%)`;G.addColorStop(0,c(e.a));G.addColorStop(1,c(e.b));g.fillStyle=G;g.beginPath();g.roundRect(x,py(e.k)-nh/2,W,nh,4);g.fill();if(on){g.strokeStyle='#fff';g.lineWidth=2;g.stroke()}F(g,12);if(W>34){g.fillStyle=(e.a>.55)?'#14162a':plain?'#fff':'#ffffffd0';g.textAlign='left';g.textBaseline='middle';g.fillText(nm(e.k),x+6,py(e.k))}const y0=h-m;g.fillStyle=G;g.beginPath();g.moveTo(x,y0);g.lineTo(x,y0-e.a*LH);g.lineTo(x+W,y0-e.b*LH);g.lineTo(x+W,y0);g.fill()}
 F(g,12);g.fillStyle=plain?'#555':'#ffffffa0';g.textAlign='left';g.textBaseline='alphabetic';g.fillText('how strongly it is blown',m,h-m-LH-4);if(t!=null&&(X.play||X.head)){g.fillStyle=plain?'#14162a':'#fff';g.fillRect(px(clamp(t,0,E))-1,0,2,h)}return{px,py,E,m,w,h,LH,H,lo,hi}}
const cv=canvas($('#cv'),()=>X&&draw(X.now()));const draw=t=>{if(cv.w)geo=paint(cv.g,cv.w,cv.h,t)};
{const el=$('#cv');let d=null;el.onpointerdown=e=>{if(!geo)return;const[x,y]=at(el,e),t=(x-geo.m)/(geo.w-2*geo.m)*geo.E,n=EV.find(q=>t>=q.s&&t<=q.s+q.d);if(!n){X.head=clamp(t,0,end());if(X.play)X.start(X.head);else draw(X.head);return}const low=y>geo.h-geo.LH-geo.m-6;if(!low&&Math.abs(geo.py(n.k)-y)>18)return;e.preventDefault();el.setPointerCapture(e.pointerId);if(X.play)X.halt();X.keep();d={i:n.i,low,x,y,q:[...X.S.q[n.i]],m:0}};
el.onpointermove=e=>{if(!d)return;const[x,y]=at(el,e),q=X.S.q[d.i],n=EV[d.i];d.m=1;if(d.low){const a=clamp((geo.h-geo.m-y)/geo.LH,.05,1),first=(x-geo.px(n.s))<(geo.px(n.s+n.d)-geo.px(n.s))/2;q[first?3:4]=r3(a)}else q[2]=clamp(d.q[2]+Math.round((d.y-y)/(geo.H/(geo.hi-geo.lo+1))),48,72);build();draw(X.now())};
el.onpointerup=el.onpointercancel=()=>{if(!d)return;const n=EV[d.i];if(!d.m)X.undo.pop();d=null;X.done();X.hear(()=>load()+'\n'+row(n,.02),'')}}
/* ---- the workshop ---- */
const ripple=canvas($('#cr'),()=>X&&fan()),bars=canvas($('#cb'),()=>X&&bar());
const env=(h,t)=>{let j=T.findIndex(x=>x>=t);if(j<0)j=T.length-1;const q=a=>j?a[j-1]+(a[j]-a[j-1])*(t-T[j-1])/(T[j]-T[j-1]):a[0],a=q(ENV[0]),b=q(ENV[h]);return clamp(a*(b/a)**X.S.late,0,1.6)};
/* harmonics as a mountain range: from left to right the first .16 seconds, the low ones in front */
function fan(){if(!ripple.w)return;const g=ripple.g,w=ripple.w,h=ripple.h,M=24,S=X.S,bl=v('blow'),G=gain(S);g.fillStyle=INK;g.fillRect(0,0,w,h);const dx=w*.22/M,dy=h*.6/M,W=w*.72;for(let k=M-1;k>=0;k--){const x0=14+k*dx,y0=h-30-k*dy,A=lev(k,S)*G*bl**(k*.13*S.bright)*bl**.7/.085;g.beginPath();g.moveTo(x0,y0);for(let i=0;i<=70;i++){const t=i/70*.16;g.lineTo(x0+W*i/70,y0-Math.min(1.5,A*env(k,t))*h*.24)}g.lineTo(x0+W,y0);g.closePath();g.fillStyle=INK+'e0';g.fill();g.fillStyle=col(k);g.globalAlpha=.28;g.fill();g.globalAlpha=1;g.strokeStyle=col(k);g.lineWidth=2;g.stroke();if(k%4===0||k===M-1){F(g,12);g.fillStyle='#fff';g.textAlign='left';g.textBaseline='middle';g.fillText(k+1,x0+W+6,y0-4)}}F(g,13);g.fillStyle='#ffffffb0';g.textBaseline='alphabetic';g.textAlign='left';g.fillText('0',14,h-10);g.textAlign='right';g.fillText('.16 seconds',14+W,h-10)}
const db=x=>clamp(1+Math.log10(Math.max(1e-6,x)/.11)/2.2,0,1);
function bar(){if(!bars.w)return;const g=bars.g,w=bars.w,h=bars.h,bw=(w-20)/N,H=h-40;g.fillStyle=INK;g.fillRect(0,0,w,h);for(let k=0;k<N;k++){const x=10+k*bw,y=q=>12+H*(1-q);g.fillStyle='#ffffff16';g.fillRect(x+1,y(db(LEV[k])),bw-2,H*db(LEV[k]));g.fillStyle=col(k);const q=db(lev(k));g.fillRect(x+1,y(q),bw-2,H*q);g.fillStyle='#fff';g.fillRect(x+1,y(db(LEV[k]))-1,bw-2,2);if(!k||(k+1)%5===0){F(g,12);g.textAlign='center';g.textBaseline='alphabetic';g.fillText(k+1,x+bw/2,h-8)}}}
{const el=$('#cb');let d=0;const mv=e=>{const[x,y]=at(el,e),k=clamp(Math.floor((x-10)/((bars.w-20)/N)),0,N-1),q=clamp(1-(y-12)/(bars.h-40),0,1),a=q<=.01?0:.11*10**((q-1)*2.2);X.S.L[k]=+(a/LEV[k]).toFixed(3);if(k>=X.S.n){X.S.n=k+1;$('#nh').value=k+1}bar();fan();live()};el.onpointerdown=e=>{e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();d=1;mv(e)};el.onpointermove=e=>{if(d)mv(e)};el.onpointerup=el.onpointercancel=()=>{if(d){d=0;X.done();tone(1)}}}
let lt=0;const live=()=>{if(X.eng&&!lt)lt=setTimeout(()=>{lt=0;X.read(f1())},80)},load=()=>f1();
let KEY=55;const tone=(who,k=KEY)=>{KEY=k;X.hear(()=>`${load()}\ni ${who} .02 1.2 ${who===2?1:r3(v('blow'))} ${k} ${who===2?1:r3(v('blow'))}`,'')};
$('#mine').onclick=()=>tone(1);$('#real').onclick=()=>tone(2);$('#both').onclick=()=>X.hear(()=>`${load()}\ni 2 .02 1.1 1 ${KEY} 1\ni 1 1.4 1.1 1 ${KEY} 1`,'First the real one, then yours.');
$('#blow').oninput=fan;$('#blow').onchange=()=>tone(1);$('#nh').oninput=()=>{X.S.n=v('nh');bar();fan();live();X.done()};
$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(!b)return;X.keep();if(X.play)X.halt();Object.assign(X.S,PRE[b.dataset.p]);X.S.n=N;X.S.L=Array.from({length:N},(_,h)=>b.dataset.p==='never'?+(LEV[(h*7+3)%16]/LEV[h]).toFixed(3):1);X.all();setTimeout(()=>tone(1),60)};
for(const k of['late','jit','shim','bright'])$('#'+k).addEventListener('input',()=>{fan();$('#what').textContent=tell()});for(const k of['late','jit','shim','bright'])$('#'+k).addEventListener('change',()=>{if(!X.play)tone(1)});
const tell=()=>{const S=X.S;return!S.late&&!S.jit&&!S.shim?'This is the trumpet from the textbook. All its harmonics are right, and it is an organ.':S.late>1.5?'The high harmonics come far too late. The tone opens like a mouth.':S.late&&!S.jit&&!S.shim&&S.bright?'A loud tone sounds as before. Now pull “How strongly do you blow?” down, and hear how it gets dark.':S.late&&!S.jit&&!S.shim?'Now it begins like a trumpet. But it stands still, like a photograph.':S.jit>2||S.shim>2?'It trembles too much. Somebody is nervous.':'All the discoveries are in. Is anything missing?'};
$('#keys').innerHTML=[50,52,53,55,57,59,60,62].map(k=>`<button type="button" data-k="${k}">${nm(k)}</button>`).join('');$('#keys').onclick=e=>{const b=e.target.closest('[data-k]');if(b)tone(1,+b.dataset.k)};
$('#tune').onchange=e=>{const q=TUNES[e.target.value];if(!q)return;X.keep();if(X.play)X.halt(1);X.S.q=q[1].map(x=>[...x]);build();X.head=0;X.done();X.start(0)};
/* ---- the test ---- */
let Q=null;const shuffle=a=>{for(let i=a.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return a};
const START=()=>{const n=4+Math.floor(Math.random()*3);Q={l:shuffle(Array.from({length:10},(_,i)=>({r:i<n}))),i:0};for(const q of Q.l){q.k=53+Math.floor(Math.random()*5);q.a=1-Math.random()*.12}if(X.play)X.halt();$('#res').textContent='';slots();ask()},play1=(q,t)=>X.hear(()=>`${load()}\ni ${q.r?2:1} .02 1.05 1 ${q.k} 1`,t);
const ask=()=>{$('#go').textContent='Play this tone again';$('#say1').textContent=`Tone ${Q.i+1} of 10. Who is it?`;for(const b of['isT','isC'])$('#'+b).disabled=false;play1(Q.l[Q.i],'')};
const slots=()=>{$('#slots').innerHTML=Array.from({length:10},(_,i)=>{const q=Q?.l[i],d=q&&q.w!=null,fin=Q&&Q.i>9;return`<button type="button" data-i="${i}" ${fin?'':'disabled'} class="${i===Q?.i?'now':''} ${fin?q.w===q.r?'ok':'no':''}" aria-label="Tone ${i+1}${fin?`, it was ${q.r?'the trumpet':'the computer'}, you said ${q.w?'trumpet':'computer'}`:''}"><b>${i+1}</b><span>${fin?q.r?'T':'C':d?q.w?'T?':'C?':'·'}</span></button>`}).join('')};
const answer=w=>{if(!Q||Q.i>9)return;Q.l[Q.i].w=w;Q.i++;slots();if(Q.i<10)return ask();for(const b of['isT','isC'])$('#'+b).disabled=true;$('#go').textContent='Ten new tones';const n=Q.l.filter(q=>q.w===q.r).length;$('#say1').textContent=`${n} of 10 were right.`;$('#res').innerHTML=(n>8?'You hear the difference. Now find out what it is, in the workshop below.':n>6?'You have a suspicion, but luck could do this, too: somebody who throws a coin gets seven or more in one of six tests.':n>3?'You might as well have thrown a coin. For your ears, it is the same trumpet.':'You hear a difference, but you take the computer for the real one. What made it sound more real?')+` The key: <b>${Q.l.map(q=>q.r?'T':'C').join(' ')}</b>. Press a number, and hear that tone once more.`;let best=0;try{best=+localStorage.getItem('drb-trumpet-n')||0;localStorage.setItem('drb-trumpet-n',best+1)}catch{}};
$('#go').onclick=()=>{if(!Q||Q.i>9)START();else play1(Q.l[Q.i],'')};$('#isT').onclick=()=>answer(true);$('#isC').onclick=()=>answer(false);$('#slots').onclick=e=>{const b=e.target.closest('[data-i]');if(b&&Q?.i>9){const q=Q.l[+b.dataset.i];play1(q,q.r?'The real trumpet.':'The computer.')}};
addEventListener('keydown',e=>{if(e.metaKey||e.ctrlKey||e.altKey||e.repeat||/INPUT|TEXTAREA|SELECT/.test(document.activeElement?.tagName)||!Q||Q.i>9)return;const k=e.key.toLowerCase();if(k==='t')answer(true);if(k==='c')answer(false)});
$('#intest').onclick=()=>{Q=null;START();$('#test').scrollIntoView({behavior:matchMedia('(prefers-reduced-motion:reduce)').matches?'auto':'smooth'})};
X=system({key:'drb-trumpet',ext:'trumpet',name:'my-trumpet',film:'The Trumpet Test',fresh,csd,ctl:['room','vol','late','jit','shim','bright'],nums:[1,2],room:[.86,9000],before:async()=>{},files:async l=>l?[['trumpet.wav',new Uint8Array(await(await fetch('trumpet.wav')).arrayBuffer())]]:[],live:()=>GL(X.S)+`\ngi3 ftgen 3, 0, 0, 1, "trumpet.wav", 0, 0, 0\ngi2 ftgen 2, 0, 1024, -27, ${line(CENT).replace(/ /g,', ')}\n${ENV.map((e,h)=>`gi${101+h} ftgen ${101+h}, 0, 1024, -27, ${line(e).replace(/ /g,', ')}`).join('\n')}\ngi4 ftgen 4, 0, 64, -2, ${PH.join(', ')}\ngi1 ftgen 1, 0, 64, -2, ${Array.from({length:N},(_,h)=>r3(lev(h))).join(', ')}\n${ORC}\n${REAL}`,events:()=>[{id:'f',s:0,d:end(),row:a=>f1(a)},...EV.map(e=>({id:e.i,s:e.s,d:e.d,row:(a,c)=>row(e,a,c)}))],end,draw,paint,show(){build();$('#nh').value=X.S.n;bar();fan();$('#what').textContent=tell();$('#n').textContent=`${EV.length} tones, ${mm(end())}`},w:1800,h:900,stems:()=>({names:['Trumpet'],tag:()=>0})});
build();slots();self.TT={X,get Q(){return Q},answer,tone};X.init().then(()=>self.TT.ok=1);
