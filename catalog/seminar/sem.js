/* The Composition Seminar: a topic, a workbook, the form of a piece as a small model, and a stage clock. Dr.B & Dr.C, December 31, 2026 */
import{$,$$,clamp,r3,mm,say,es,rnd,system,CSD,OUT,canvas,at,dl}from'./core.js';
const T=JSON.parse($('#tops').textContent),STEP=JSON.parse($('#steps').textContent),N=65,COL=['#ffd21f','#7fe0d0','#ff8f6b','#c9b3ff','#9be27f','#7cc0ff','#ff9fd0','#ffe9a0'];
const MAT=[['tone','Soft tones'],['bell','Bells'],['wind','Wind and noise'],['pluck','Plucked strings'],['pad','Long, warm sounds'],['wood','Wood and stones'],['still','Silence']],HAR=[['fifth','Open fifths'],['penta','Five tones'],['minor','A minor scale'],['whole','Whole tones'],['all','All twelve'],['series','The harmonic series']],PC={fifth:[0,7],penta:[0,2,4,7,9],minor:[0,2,3,5,7,8,10],whole:[0,2,4,6,8,10],all:[0,1,2,3,4,5,6,7,8,9,10,11]};
const CV={h:['Height','#ffd21f'],d:['Density','#7fe0d0'],l:['Loudness','#ff8f6b']},line=f=>Array.from({length:N},(_,i)=>r3(clamp(f(i/(N-1)),0,1))),PHI=(1+Math.sqrt(5))/2,FIB=[1,2,3,5,8,13,21,34];
const PROP={same:['Equal parts',n=>Array(n).fill(1)],grow:['Fibonacci, growing',n=>FIB.slice(1,n+1)],shrink:['Fibonacci, shrinking',n=>FIB.slice(1,n+1).reverse()],mirror:['There and back',n=>Array.from({length:n},(_,i)=>FIB[1+Math.min(i,n-1-i)])],gold:['One golden cut',n=>{const a=Math.ceil(n/2),b=n-a;return Array.from({length:n},(_,i)=>i<a?PHI/a:1/Math.max(1,b))}]};
const SHAPE={arch:['One great arch',()=>({h:line(x=>.25+.6*Math.sin(Math.PI*x)),d:line(x=>.12+.75*Math.sin(Math.PI*x)**2),l:line(x=>.25+.7*Math.sin(Math.PI*x)**1.5)})],
gold:['Slowly up, quickly down',()=>({h:line(x=>x<.618?.2+x*1.1:.88-(x-.618)*1.9),d:line(x=>x<.618?.08+(x/.618)**2*.85:.93*((1-x)/.382)**1.6),l:line(x=>x<.618?.25+(x/.618)*.7:.95-(x-.618)*1.9)})],
wave:['Wave after wave',()=>({h:line(x=>.35+.3*x+.2*Math.sin(x*25-1.5)),d:line(x=>.1+.3*x+.35*(.5+.5*Math.sin(x*25-1.5))),l:line(x=>.3+.25*x+.35*(.5+.5*Math.sin(x*25-1.5)))})],
door:['A new room for each part',()=>{const b=cuts();return Object.fromEntries(Object.keys(CV).map((k,j)=>[k,line(x=>{const i=Math.max(0,b.findIndex(q=>x<q)-1),r=rnd(S().seed*31+i*7+j*3);r();return .15+.75*r()})]))}],
calm:['Almost nothing',()=>({h:line(x=>.45+.08*Math.sin(x*9)),d:line(x=>.14+.05*Math.sin(x*14)),l:line(x=>.42+.1*Math.sin(x*6))})],
gone:['It goes away',()=>({h:line(x=>.75-.5*x),d:line(x=>.9*(1-x)**1.5+.04),l:line(x=>.9-.65*x)})]};
let X,cur='h',EV=[];const S=()=>X.S,fresh=()=>({sem:1,title:'',by:'',room:.3,vol:1,t:null,n:{},len:180,m:60,seed:3,secs:[{n:'It begins',w:3,m:'pad',h:'fifth'},{n:'It wakes up',w:5,m:'pluck',h:'penta'},{n:'The large part',w:8,m:'bell',h:'minor'},{n:'What is left',w:5,m:'wind',h:'series'}],c:{h:line(x=>x<.618?.2+x*1.1:.88-(x-.618)*1.9),d:line(x=>x<.618?.08+(x/.618)**2*.85:.93*((1-x)/.382)**1.6),l:line(x=>x<.618?.3+(x/.618)*.65:.95-(x-.618)*1.7)}});
const cuts=()=>{const s=S().secs,W=s.reduce((a,q)=>a+q.w,0);let a=0;return[0,...s.map(q=>(a+=q.w)/W)]},val=(k,x)=>{const p=clamp(x,0,1)*(N-1),i=Math.min(N-2,Math.floor(p)),c=S().c[k];return c[i]+(c[i+1]-c[i])*(p-i)};
const HZ=m=>440*2**((m-69)/12),pitch=(har,m)=>{if(har==='series'){const f=HZ(38),n=Math.max(1,Math.round(HZ(m)/f));return f*n}const p=PC[har];let b=60,d=99;for(let k=Math.round(m)-7;k<=Math.round(m)+7;k++)if(p.includes(((k-38)%12+12)%12)&&Math.abs(k-m)<d){d=Math.abs(k-m);b=k}return HZ(b)};
const K={tone:{i:1,r:5,d:[.8,2.2],a:.95},bell:{i:2,r:6,d:[1.2,3],a:1.35},wind:{i:3,r:3,d:[1.2,3.4],a:3},pluck:{i:4,r:9,d:[.7,1.8],a:1.9},pad:{i:5,r:1.6,d:[3,6],a:1.05},wood:{i:6,r:12,d:[.15,.4],a:1}};
function build(){const s=S(),b=cuts(),M=s.m;EV=[];s.secs.forEach((q,j)=>{const k=K[q.m];if(!k)return;const r=rnd(s.seed*101+j*13+7),a=b[j]*M,e=b[j+1]*M;let t=a+.02;while(t<e-.05){const x=t/M,d=val('d',x),step=1/(.35+k.r*d**1.7);if(d>.015){const u=val('l',x),dur=Math.min(k.d[0]+(k.d[1]-k.d[0])*r(),M+2-t),over=Math.max(1,(k.d[0]+k.d[1])/2/step),m=32+val('h',x)*62+(r()-.5)*(5+15*d);EV.push({id:EV.length,s:r3(t),d:r3(dur),j,hz:r3(pitch(q.h,clamp(m,28,100))),m,a:r3(k.a*(.12+.88*u**1.6)/over**.6),i:k.i,p:r3(.12+.76*r())})}else r(),r(),r();t+=step*(.55+.9*r())}})}
const ORC=`instr 1                              ; a soft tone
kenv   linseg 0, p3*.3, 1, p3*.7, 0
asig   poscil 1, p5
a2     poscil .3, p5*2.003
a3     poscil .12, p5*3
asig   = (asig+a2+a3)*kenv*p4*.6
${OUT('p6')}
endin

instr 2                              ; a bell: FM
kenv   expseg 1, p3, .001
kidx   = 3.2*kenv
asig   foscili kenv*p4*.8, p5, 1, 1.414, kidx
asig   linen asig, .002, p3, .05
${OUT('p6')}
endin

instr 3                              ; wind: noise through a narrow door
kenv   linseg 0, p3*.45, 1, p3*.55, 0
anoi   rand 1
kwob   lfo .06, 2/p3
asig   butterbp anoi, p5*(1+kwob), p5*.09+12
asig   = asig*kenv*p4*2.6*(1+60/p5)
${OUT('p6')}
endin

instr 4                              ; a plucked string
asig   pluck 1, p5, p5, 0, 1
asig   butterlp asig, 900+p5*3
asig   linen asig*p4*1.1, .002, p3, p3*.5
${OUT('p6')}
endin

instr 5                              ; long and warm
kenv   linseg 0, p3*.4, 1, p3*.6, 0
a1     vco2 .5, p5*.9985
a2     vco2 .5, p5*1.0015
asig   butterlp a1+a2, 250+p5*1.6*kenv+400*kenv
asig   = asig*kenv*p4
${OUT('p6')}
endin

instr 6                              ; wood and stones
apls   mpulse 1, 0
asig   mode apls, p5*1.5, 28
a2     mode apls, p5*3.93, 18
asig   = (asig+a2*.5)*p4*2.2
asig   linen asig, .001, p3, .05
${OUT('p6')}
endin`,row=(e,s,c=0)=>`i ${e.i} ${s.toFixed(3)} ${Math.max(.08,e.d-c).toFixed(3)} ${e.a} ${e.hz} ${e.p}`;
const topic=()=>T.find(q=>q.k===S().t),csd=l=>CSD(S(),{what:'A model of a form, made in The Composition Seminar',extra:`; ${topic()?`The topic: ${topic().t}\n; `:''}The whole piece: ${mm(S().len)}. This model: ${mm(S().m)}\n`,orc:ORC,room:[.86,8000],score:`i 90 0 ${S().m+2.5}\n`+S().secs.map((q,j)=>`; ==== ${q.n.replace(/[\r\n]/g,' ')||'Part '+(j+1)}, in the piece at ${mm(cuts()[j]*S().len)}\n${(l||EV).filter(e=>e.j===j).map(e=>row(e,e.s)).join('\n')}`).join('\n')});
const A={key:'drb-seminar',ext:'sem',name:'my-seminar-piece',film:'A form',empty:'All parts are silent. Give one of them a sound.',nums:[1,2,3,4,5,6],room:[.86,8000],w:1800,h:720,fresh,live:()=>ORC,events:()=>EV.map(e=>({...e,row:(s,c)=>row(e,s,c)})),end:()=>S().m+1.5,csd:()=>csd(),stems:()=>S().secs.map((q,j)=>[q.n||'Part '+(j+1),csd(EV.filter(e=>e.j===j))]).filter((_,j)=>EV.some(e=>e.j===j)),restore(){build()}};
const TOP=46;A.paint=(g,w,h,t,plain)=>{const b=cuts(),s=S(),H=h-TOP-30,Y=v=>TOP+(1-v)*H;g.fillStyle='#14162a';g.fillRect(0,0,w,h);s.secs.forEach((q,j)=>{const x=b[j]*w,e=b[j+1]*w;g.fillStyle=COL[j%8];g.globalAlpha=.13;g.fillRect(x,TOP,e-x,H);g.globalAlpha=1;g.fillRect(x+1,0,e-x-2,TOP-8);g.fillStyle='#14162a';g.font=`700 ${plain?22:15}px Archivo,Arial`;g.textBaseline='middle';g.textAlign='left';g.save();g.beginPath();g.rect(x,0,e-x-4,TOP-8);g.clip();g.fillText(q.n,x+8,(TOP-8)/2);g.restore();g.fillStyle='#fff';g.font=`600 ${plain?18:13}px Archivo,Arial`;if(e-x>34)g.fillText(mm(b[j]*s.len),x+6,h-14)});
 for(const e of EV){const y=TOP+(1-clamp((e.m-28)/72,0,1))*H,on=t!=null&&t>=e.s&&t<e.s+e.d;g.fillStyle=on?'#fff':COL[e.j%8];g.globalAlpha=on?1:.42;g.fillRect(e.s/s.m*w,y-1.5,Math.max(3,e.d/s.m*w),on?5:3)}g.globalAlpha=1;
 for(const k of Object.keys(CV)){const a=plain||k===cur;g.strokeStyle=CV[k][1];g.globalAlpha=a?1:.45;g.lineWidth=a?4:2;g.beginPath();s.c[k].forEach((v,i)=>g[i?'lineTo':'moveTo'](i/(N-1)*w,Y(v)));g.stroke();g.globalAlpha=1}if(t!=null&&t>0){g.fillStyle='#fff';g.fillRect(clamp(t/s.m,0,1)*w-1,TOP,2,H)}};
let cv;A.draw=t=>{if(cv?.w){A.paint(cv.g,cv.w,cv.h,t);ST.tick()}};
const redo=()=>{build();secs();X.done()},change=f=>{X.keep();if(X.play)X.halt();f();redo()};
/* ---- 1. the topic ---- */
const cards=()=>{const q=$('#q').value.trim().toLowerCase(),l=T.filter(t=>(t.l+' '+t.t+' '+t.x).toLowerCase().includes(q));$('#tl').innerHTML=l.map(t=>`<button type="button" data-t="${t.k}" aria-pressed="${t.k===S().t}"><b>${es(t.l)}</b><span>${t.t}</span></button>`).join('')||'<p>Nothing with this word. Try another one: voices, space, dice, birds …</p>';$('#tn').textContent=`${l.length} of ${T.length} topics`},
own=()=>{const t=topic();$('#mine').hidden=!t;if(!t)return;$('#mine').innerHTML=`<p class="lb">Your topic</p><h3>${es(t.l[0].toUpperCase()+t.l.slice(1))}</h3><p>${t.t}. ${t.x}</p><div class="bar">${t.r?`<a class="btn" href="../../library/study/${t.r}/" target="_blank" rel="noopener">1. The Study Room</a>`:''}<a class="btn main" href="../${t.s}/" target="_blank" rel="noopener">${t.r?'2. ':''}The lab</a><button type="button" id="cp">Copy a link to this topic</button></div>`;$('#cp').onclick=async()=>{const u=location.href.replace(/[?#].*/,'')+'?t='+encodeURIComponent(t.k);try{await navigator.clipboard.writeText(u);say('The link is copied. Whoever opens it begins with this topic.')}catch{say(u)}}},
take=k=>{X.keep();S().t=k;X.done();cards();own();$('#mine').scrollIntoView({block:'nearest',behavior:matchMedia('(prefers-reduced-motion:reduce)').matches?'auto':'smooth'})};
$('#q').oninput=cards;$('#tl').onclick=e=>{const b=e.target.closest('[data-t]');if(b)take(b.dataset.t)};$('#deal').onclick=()=>take(T[Math.floor(Math.random()*T.length)].k);
/* ---- 2. the workbook ---- */
const notes=()=>{$$('[data-n]').forEach(t=>t.value=S().n[t.dataset.n]||'');mark()},mark=()=>{const a=$$('.book [data-n]'),k=a.filter(t=>t.value.trim()).length;$('#how').textContent=k?`${k} of ${a.length} answers are written.`:''};$$('[data-n]').forEach(t=>t.oninput=()=>{S().n[t.dataset.n]=t.value;mark();X.done()});
/* ---- 3. the form ---- */
const opt=(l,d)=>l.map(([a,b])=>`<option value="${a}"${a===d?' selected':''}>${b}</option>`).join(''),secs=()=>{const b=cuts(),s=S(),L=s.len;$('#sc').innerHTML=s.secs.map((q,j)=>`<div class="se" style="--c:${COL[j%8]}"><b>${mm(b[j]*L)}</b><label><span>Name</span><input data-i="${j}" data-f="n" maxlength="40" value="${es(q.n)}"></label><label><span>Sound</span><select data-i="${j}" data-f="m">${opt(MAT,q.m)}</select></label><label><span>Tones</span><select data-i="${j}" data-f="h">${opt(HAR,q.h)}</select></label><span class="ln">${mm((b[j+1]-b[j])*L)} long</span><button type="button" data-x="${j}" aria-label="Take out part ${j+1}"${s.secs.length<2?' disabled':''}>Take out</button></div>`).join('');$('#plus').disabled=s.secs.length>7;let m=0,p=0;for(let i=0;i<N;i++){const v=s.c.l[i]+s.c.d[i];if(v>m){m=v;p=i/(N-1)}}$('#pk').innerHTML=`In the piece, the strongest moment comes at <b>${mm(p*L)}</b>. The golden cut would be at <b>${mm(L/PHI)}</b>. In this model, one second stands for ${(L/s.m).toFixed(1).replace('.0','')} seconds.`;$('#len').value=String(L);$('#m').value=String(s.m);$$('[data-c]').forEach(x=>x.setAttribute('aria-pressed',x.dataset.c===cur))};
$('#sc').onchange=e=>{const{i,f}=e.target.dataset;if(f)change(()=>S().secs[i][f]=e.target.value)};$('#sc').onclick=e=>{const x=e.target.dataset.x;if(x!=null)change(()=>S().secs.splice(+x,1))};
$('#plus').onclick=()=>change(()=>S().secs.push({n:'And then',w:S().secs.at(-1).w,m:'tone',h:'penta'}));$('#len').onchange=e=>change(()=>S().len=+e.target.value);$('#m').onchange=e=>change(()=>S().m=+e.target.value);$('#dice').onclick=()=>change(()=>S().seed=1+Math.floor(Math.random()*9999));
$('#props').onclick=e=>{const p=e.target.dataset.p;if(p)change(()=>PROP[p][1](S().secs.length).forEach((w,i)=>S().secs[i].w=w))};$('#shapes').onclick=e=>{const p=e.target.dataset.s;if(p)change(()=>S().c=SHAPE[p][1]())};$('#crv').onclick=e=>{const c=e.target.closest('[data-c]')?.dataset.c;if(c){cur=c;secs();A.draw(X.now())}};
{const C=$('#cv');let m=null;C.onpointerdown=e=>{const[x,y]=at(C,e),b=cuts();if(y<TOP){let j=0,d=99;for(let i=1;i<b.length-1;i++){const q=Math.abs(b[i]*cv.w-x);if(q<d){d=q;j=i}}if(d>16)return;X.keep();m={j}}else{X.keep();m={i:null}}if(X.play)X.halt();C.setPointerCapture(e.pointerId);C.onpointermove(e)};
C.onpointermove=e=>{const[x,y]=at(C,e);if(!m){const b=cuts();C.style.cursor=y<TOP?(b.slice(1,-1).some(q=>Math.abs(q*cv.w-x)<16)?'ew-resize':'default'):'crosshair';return}if(m.j){const b=cuts(),s=S().secs,W=s.reduce((a,q)=>a+q.w,0),lo=b[m.j-1]+.02,hi=b[m.j+1]-.02,p=clamp(x/cv.w,lo,hi);s[m.j-1].w=(p-b[m.j-1])*W;s[m.j].w=(b[m.j+1]-p)*W}else{const i=clamp(Math.round(x/cv.w*(N-1)),0,N-1),v=clamp(1-(y-TOP)/(cv.h-TOP-30),0,1),c=S().c[cur],a=m.i??i,u=m.i==null?v:c[a],n=Math.abs(i-a)||1;for(let k=0;k<=n;k++)c[a+Math.sign(i-a)*k]=r3(u+(v-u)*k/n);m.i=i}build();A.draw(X.now())};C.onpointerup=C.onpointercancel=()=>{if(m){m=null;redo()}}}
/* ---- 4. on the stage ---- */
const ST={on:0,t:0,at:0,au:null,url:null,now(){return ST.t+(ST.at?(performance.now()-ST.at)/1000:0)},tick(){},draw(){if(!ST.on)return;const t=ST.now(),L=STEP,i=L.reduce((a,q,k)=>t>=q.s?k:a,0),nx=L[i+1]?.s??600;$('#clk').textContent=mm(Math.min(t,5999));$('#clk').classList.toggle('over',t>600);$('#stx').textContent=L[i].x;const note=L[i].n.map(k=>S().n[k]?.trim()).filter(Boolean).join('\n\n');$('#stn').textContent=note;$('#stl').textContent=t>600?'The ten minutes are over. Thank you!':L[i+1]?`Next, in ${mm(Math.max(0,nx-t))}: ${L[i+1].x}`:`${mm(Math.max(0,nx-t))} left`;$('#stb').style.width=Math.min(100,t/6)+'%'},
open(){ST.on=1;$('#stage').hidden=false;document.body.style.overflow='hidden';$('#stage').requestFullscreen?.().catch(()=>{});$('#sth').textContent=(S().title.trim()||'My piece')+(S().by.trim()?', by '+S().by.trim():'');ST.draw();$('#sgo').focus()},close(){ST.on=0;ST.stop();ST.hush();$('#stage').hidden=true;document.body.style.overflow='';if(document.fullscreenElement)document.exitFullscreen();$('#show').focus()},stop(){ST.t=ST.now();ST.at=0;$('#sgo').textContent='Go on'},hush(){if(ST.au)ST.au.pause();if(X.play)X.halt(1)}};
setInterval(()=>ST.on&&ST.draw(),250);$('#show').onclick=ST.open;$('#sx').onclick=ST.close;$('#sgo').onclick=()=>{if(ST.at)ST.stop();else{ST.at=performance.now();$('#sgo').textContent='Hold the clock'}};$('#sz').onclick=()=>{ST.t=0;ST.at=0;$('#sgo').textContent='Start the clock';ST.draw()};$('#snx').onclick=()=>{const t=ST.now(),q=STEP.find(q=>q.s>t);if(q){ST.t=q.s;if(ST.at)ST.at=performance.now();ST.draw()}};
$('#spl').onclick=()=>{if(ST.au){if(ST.au.paused){ST.au.currentTime=0;ST.au.play()}else ST.au.pause()}else if(X.play)X.halt(1);else X.start(0)};document.addEventListener('keydown',e=>{if(!ST.on)return;if(e.key==='Escape')ST.close();else if(e.key==='ArrowRight')$('#snx').click()});
$('#aud').onchange=e=>{const f=e.target.files[0];if(!f)return;if(ST.url)URL.revokeObjectURL(ST.url);ST.au=new Audio(ST.url=URL.createObjectURL(f));$('#audn').textContent=`On the stage, “Play the piece” plays ${f.name}. The file stays on this computer.`};
/* ---- the sheet to hand in ---- */
$('#hand').onclick=()=>{const s=S(),t=topic(),b=cuts(),l=$$('.book [data-n]').map(x=>[x.closest('label').querySelector('b').textContent,s.n[x.dataset.n]?.trim()]).filter(q=>q[1]);const c=document.createElement('canvas');c.width=1500;c.height=600;A.paint(c.getContext('2d'),1500,600,null,true);
dl(X.fn('-sheet.html'),`<!DOCTYPE html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${es(s.title||'My piece')}</title><style>body{font:17px/1.55 Georgia,serif;max-width:46em;margin:32px auto;padding:0 20px;color:#14162a;background:#fff}h1,h2,th{font-family:Arial,sans-serif}h1{margin:0}h2{font-size:18px;margin:22px 0 2px}p{margin:4px 0;white-space:pre-wrap}img{width:100%}td,th{text-align:left;padding:4px 18px 4px 0}</style><h1>${es(s.title||'My piece')}</h1><p>${es(s.by)}</p>${t?`<h2>The topic</h2><p>${es(t.l)}: ${t.t}</p>`:''}${l.map(q=>`<h2>${es(q[0])}</h2><p>${es(q[1])}</p>`).join('')}<h2>The form</h2><img src="${c.toDataURL('image/png')}" alt="The form as a picture"><table><tr><th>Starts at</th><th>Part</th><th>Lasts</th></tr>${s.secs.map((q,j)=>`<tr><td>${mm(b[j]*s.len)}</td><td>${es(q.n)}</td><td>${mm((b[j+1]-b[j])*s.len)}</td></tr>`).join('')}</table><p>Made in The Composition Seminar, Dr.B's Csound Instrument Library, csound-tutorials.netlify.app</p></html>`,'text/html');say('Saved. Open the file and print it, or send it to your teacher.')};
$('#props').innerHTML=Object.entries(PROP).map(([k,q])=>`<button type="button" data-p="${k}">${q[0]}</button>`).join('');$('#shapes').innerHTML=Object.entries(SHAPE).map(([k,q])=>`<button type="button" data-s="${k}">${q[0]}</button>`).join('');$('#crv').innerHTML=Object.entries(CV).map(([k,q])=>`<button type="button" data-c="${k}" style="--c:${q[1]}"><i></i>${q[0]}</button>`).join('');
A.show=()=>{build();secs();cards();own();notes()};X=system(A);cv=canvas($('#cv'),()=>A.draw(X.now()));self.SEM={X,A,EV:()=>EV,ST,T};
X.init().then(()=>{const t=new URLSearchParams(location.search).get('t');if(t&&T.some(q=>q.k===t)&&S().t!==t)take(t)});
