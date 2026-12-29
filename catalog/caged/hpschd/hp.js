/* Harpsichord Hall: many tapes, each with its own octave, seven harpsichords, and six knobs for the listener. Dr.B & Dr.C, December 2026 */
import{$,$$,clamp,v,r3,mm,say,rnd,system,CSD,OUT,canvas,at,nm}from'../core.js';import{toss,yang,BY}from'../hex.js';
const KN=['Left: loudness','Left: treble','Left: bass','Right: loudness','Right: treble','Right: bass'],COL=d=>`hsl(${(d*47)%360} 62% 42%)`,cast=()=>BY[[...Array(6)].map(()=>yang(toss(false).v)).join('')].n,TM=[.5,.7,1,1.4,2,2.8,4,5.6];
const tape=()=>{const a=cast(),b=cast(),c=cast();return{div:5+Math.floor((a-1)/64*52),sp:r3(TM[(b-1)%8]*(1+((c-1)%8)*.05)),reg:36+((b*5)%4)*12,w:c%3,z:1+Math.floor(Math.random()*1e6),on:1}};
const solo=k=>({k,z:1+Math.floor(Math.random()*1e6),bpm:[132,120,144,108,132,96,160][k],on:k<3?1:0});
const A={key:'drb-hpschd',ext:'hp',name:'my-hall',film:'Harpsichord Hall',empty:'Nobody plays. Switch on a tape or a harpsichord.',nums:[1,2],always:[96],room:[.9,7000],w:1600,h:900,
 fresh:()=>({hp:1,title:'',by:'',room:.35,vol:1,len:120,tapes:[...Array(16)].map(tape),solos:[0,1,2,3,4,5,6].map(solo),mode:'comp',every:5,kz:1+Math.floor(Math.random()*1e6),turns:[],walk:[],x:0,y:0})};
/* ---- a minuet by dice: sixteen measures, and eleven ways to play each of them. The measures are our own ---- */
const PLAN=['I','I','IV','I','V','I','II','V','V','I','V','I','IV','I','V','I'],CH={I:[0,4,7],IV:[5,9,0],V:[7,11,2],II:[2,6,9]},FIG=[[0,1,2],[2,1,0],[0,1,2,1,0,1],[0,2,1,2,0,2],[0,-1,1,-1,2,-1],[2,2,1,0],[0,1,2,3,2,1],[3,2,1,0],[1,0,1,2,1,0],[0,3,2],[2,'t',1,0]];
export function minuet(z,mess){const r=rnd(z),o=[];PLAN.forEach((c,b)=>{const die=2+Math.floor(r()*6)+Math.floor(r()*6),T=CH[c],f=FIG[die-2],up=60+(r()<.5?0:12),deg=i=>up+T[((i%3)+3)%3]+12*Math.floor(i/3)+(T[((i%3)+3)%3]<T[0]&&c!=='I'?12:0),n=f.length,last=b===7||b===15;const add=(s,d,k,l)=>o.push([b*3+s,d,r()<mess?Math.round(48+r()*40):k,l]);
  if(last)add(0,2,deg(b===15?0:0),.8);else f.forEach((q,i)=>{const s=i*3/n;if(q==='t'){add(s,.25,deg(2)+2,.6);add(s+.25,.25,deg(2),.6)}else if(q===-1)add(s,3/n,deg(0),.45);else add(s,3/n,deg(q),i?.6:.8)});
  add(0,last?2:1,36+T[0]+(T[0]<5?12:0),.8);if(!last){add(1,.9,48+T[1],.45);add(1,.9,48+T[2],.45);add(2,.9,48+T[1],.4);add(2,.9,48+T[2],.4)}});return o}
const notes=(s,L)=>{const b=60/s.bpm,o=[];let t=0,p=0;while(t<L){for(const n of minuet(s.z+p*97,s.k<2?0:(s.k-1)/6)){const a=t+n[0]*b;if(a<L)o.push([r3(a),r3(Math.min(3,n[1]*b*1.05+.12)),n[2],n[3]])}t+=48*b;p++}return o};
/* ---- the printout: every five seconds, another place for every knob ---- */
export const sheet=S=>{if(S.mode!=='comp')return[];const r=rnd(S.kz),o=[];for(let t=0;t<S.len;t+=S.every)o.push([t,KN.map((_,i)=>Math.floor(r()*10))]);return o};const val=(i,n)=>i%3===0?r3(n/9):r3(n/4.5-1);
const place=(i,n)=>{const a=(i+.5)/n*2*Math.PI;return[r3(Math.sin(a)*.9),r3(Math.cos(a)*.9)]},home=k=>[r3(Math.sin(k/7*2*Math.PI)*.38),r3(Math.cos(k/7*2*Math.PI)*.38)];
const memo={k:'',v:null};A.events=()=>{const S=X.S,k=JSON.stringify([S.len,S.tapes,S.solos,S.mode,S.every,S.kz,S.turns,S.walk]);if(memo.k===k)return memo.v;const o=[],L=S.len,F=(id,i,s,d,p,x={})=>o.push({id,i,s,d,p,row:(a,cut)=>`i ${i} ${a.toFixed(3)} ${Math.max(.02,d-cut).toFixed(3)} ${p.join(' ')}`,...x});
 S.tapes.forEach((t,i)=>t.on&&F('t'+i,1,0,L,[...place(i,S.tapes.length),t.div,t.sp,t.reg,t.w,t.z],{tape:i}));S.solos.forEach((s,k)=>s.on&&notes(s,L).forEach((n,j)=>F('s'+k+'.'+j,2,n[0],n[1],[...home(k),n[2],n[3]],{solo:k})));
 if(o.length){sheet(S).forEach(([t,r])=>r.forEach((n,i)=>F('k'+t+'.'+i,20,t,.02,[i,val(i,n)],{ctl:1})));if(S.mode==='me')S.turns.forEach(([t,i,x],j)=>F('m'+j,20,t,.02,[i,x],{ctl:1}));if(S.mode==='off')KN.forEach((_,i)=>F('o'+i,20,0,.02,[i,i%3?0:.8],{ctl:1}));S.walk.forEach(([t,x,y],j)=>F('w'+j,21,t,.02,[x,y],{ctl:1}))}memo.k=k;memo.v=o;return o};
A.end=()=>X.S.len;
const POS=`; you walk: how far away is it, and on which side?
kdx    = p4-gkX
kdy    = p5-gkY
kdis   = sqrt(kdx*kdx+kdy*kdy)
kplace = .5+.5*kdx/max(kdis, .15)
kgain  = 1/(1+3.2*kdis*kdis)
iside  = (p4 < 0 ? 0 : 3)                   ; the knobs of the left side, or of the right one
kvol   = gkS[iside]
ktre   = gkS[iside+1]
kbas   = gkS[iside+2]
alow   butterlp asig, 260
adark  butterlp asig, 2200
ahigh  = asig-adark
asig   = (asig+ahigh*(ktre > 0 ? ktre*2.5 : ktre)+alow*(kbas > 0 ? kbas*2 : kbas))*kvol*kgain
${OUT('kplace')}
endin`;
const SET=`gkKnob[] init 6
gkS[]    init 6
gkKnob[0] init .8
gkKnob[3] init .8
gkS[0]   init .8
gkS[3]   init .8
gkXgo    init ${0}
gkYgo    init ${0}
gkX      init ${0}
gkY      init ${0}`,TAPE=()=>`instr 1                              ; one tape
; p4 and p5 where its loudspeaker stands, p6 equal parts of the octave, p7 tones a second, p8 the lowest key, p9 sound, p10 seed
kran   init p10
kage   init 9
kstep  init 0
ktick  metro p7
if ktick == 1 then
 kran  = (kran*16807) % 2147483647
 if (kran % 100) > 17 then                 ; about one tone in six is silent
  kran = (kran*16807) % 2147483647
  kstep = kstep+(kran % 9)-4               ; a line that walks, in steps of its own octave
  if kstep < 0 then
   kstep = -kstep
  endif
  if kstep > p6*2 then
   kstep = p6*2-4
  endif
  kage = 0
 endif
endif
khz    = cpsmidinn(p8)*2^(kstep/p6)
kage   = kage+1/kr
kenv   = exp(-kage*(2.2+khz*.0022))
asaw   vco2 .5, khz, (p9 == 1 ? 10 : 0)
asaw2  vco2 .35, khz*(p9 == 2 ? 2 : 1.002)
asig   butterlp asaw+asaw2, min(khz*(1.2+9*kenv), 15000)
asig   = asig*a(port(kenv, .002))*${r3(.62/Math.sqrt(Math.max(4,X.S.tapes.filter(t=>t.on).length)))}*linseg:a(0, .05, 1, max(p3-.3, .01), 1, .25, 0)
${POS}`,SOLO=`instr 2                              ; one tone of a harpsichord: p6 key, p7 loudness
ihz    = cpsmidinn(p6)
a1     pluck 1, ihz, ihz, 0, 1
a2     pluck .5, ihz*2, ihz*2, 0, 1
asig   butterhp a1+a2, 180
asig   = asig*linseg:a(1, max(p3-.06, .01), 1, .06, 0)*p7*.5
${POS.replace('; you walk: how far away is it, and on which side?\n','')}`,KNOBS=`instr 20                             ; a knob is turned: p4 which one, p5 where to
gkKnob[p4] init p5
turnoff
endin

instr 21                             ; you walk to another place: p4 and p5
gkXgo  init p4
gkYgo  init p5
turnoff
endin

instr 96                             ; a hand turns the knobs, and it is not a switch
kn     = 0
while kn < 6 do
 gkS[kn] = gkS[kn]+(gkKnob[kn]-gkS[kn])*.006
 kn    += 1
od
gkX    = gkX+(gkXgo-gkX)*.002
gkY    = gkY+(gkYgo-gkY)*.002
endin`;
A.live=()=>[SET,TAPE(),SOLO,KNOBS].join('\n\n');
A.csd=()=>{const S=X.S,E=[...A.events()].sort((a,b)=>a.s-b.s),R=e=>e.row(e.s,0),g=(t,l)=>l.length?`\n; ${t}\n${l.map(R).join('\n')}\n`:'';return CSD(S,{what:'Made with Harpsichord Hall',room:A.room,orc:[SET,TAPE(),SOLO,KNOBS].join('\n\n'),score:`i 96 0 ${S.len+3}\n`+g('the tapes',E.filter(e=>e.i===1))+S.solos.map((s,k)=>g('harpsichord '+(k+1),E.filter(e=>e.solo===k))).join('')+g('KNOBS',E.filter(e=>e.i===20))+g('the walk',E.filter(e=>e.i===21))+`\ni 90 0 ${S.len+4}   ; the room`})};
A.stems=()=>{const u=[...(X.S.tapes.some(t=>t.on)?['tapes']:[]),...X.S.solos.filter(s=>s.on).map(s=>'harpsichord '+(s.k+1))];return{names:u,tag:(l,h)=>Math.max(0,u.indexOf(h.replace(/^; (the )?/,'').trim()))}};
/* ---- the hall from above ---- */
let me=[0,0],go=[0,0],live=KN.map((_,i)=>i%3?0:.8),act=null;
function hall(g,w,h,t,plain){const S=X.S,R=Math.min(w*.5,h)*.5,cx=plain&&w>h*1.4?w*.36:w/2,cy=h/2,P=(x,y)=>[cx+x*R,cy-y*R];g.fillStyle='#fffdf6';g.fillRect(0,0,w,h);const u=clamp(R/230,.55,2);g.textAlign='center';g.textBaseline='middle';for(const[r,c]of[[1.0,'#f3ecd6'],[.62,'#fffdf6'],[.5,'#f3ecd6']]){g.fillStyle=c;g.beginPath();g.arc(cx,cy,R*r,0,7);g.fill()}
 S.tapes.forEach((q,i)=>{const[x,y]=P(...place(i,S.tapes.length)),b=t!=null&&q.on?1-((t*q.sp)%1):0,r=clamp(3.0/S.tapes.length*R*.42,9,24*u)*(1+.28*b*b);g.beginPath();g.arc(x,y,r,0,7);if(q.on){g.fillStyle=COL(q.div);g.fill();g.fillStyle='#fff'}else{g.strokeStyle='#b9b6a8';g.lineWidth=1.5;g.stroke();g.fillStyle='#8a8776'}g.font=`800 ${Math.round(clamp(r*.8,9,20))}px Archivo,Arial`;g.fillText(q.div,x,y+1)});
 S.solos.forEach((q,k)=>{const[x,y]=P(...home(k)),z=17*u,on=q.on&&t!=null&&A.events().some(e=>e.solo===k&&t>=e.s&&t<e.s+.12);g.fillStyle=q.on?(on?'#ffb800':'#14162a'):'#fffdf6';g.strokeStyle=q.on?'#14162a':'#b9b6a8';g.lineWidth=1.5;g.beginPath();g.moveTo(x-z,y+z*.6);g.lineTo(x-z,y-z);g.quadraticCurveTo(x+z*.1,y-z*.9,x+z*.2,y-z*.1);g.quadraticCurveTo(x+z*.4,y+z*.4,x+z*1.1,y+z*.6);g.closePath();g.fill();g.stroke();g.fillStyle=q.on?'#fff':'#8a8776';g.font=`800 ${Math.round(13*u)}px Archivo,Arial`;g.fillText(k+1,x-z*.45,y+z*.12)});
 const[x,y]=P(...me);g.fillStyle='#d63b2f';g.beginPath();g.arc(x,y,11*u,0,7);g.fill();g.beginPath();g.moveTo(x-6*u,y-8*u);g.lineTo(x,y-19*u);g.lineTo(x+6*u,y-8*u);g.fill();g.font=`700 ${Math.round(13*u)}px Archivo,Arial`;g.fillText('You',x,y+22*u);
 if(plain&&w>h*1.4){const L=sheet(S),x0=w*.72,rh=Math.min(26,h/ (L.length+4));g.fillStyle='#14162a';g.textAlign='left';g.font=`700 ${Math.min(17,rh*.8)}px ui-monospace,Menlo,monospace`;g.fillText('KNOBS',x0,rh);g.fillText('        LEFT       RIGHT',x0,rh*2);const n=Math.floor(h/rh)-3;const k0=t==null?0:Math.max(0,Math.min(L.length-n,Math.floor(t/S.every)-4));L.slice(k0,k0+n).forEach(([a,r],i)=>{if(t!=null&&t>=a&&t<a+S.every){g.fillStyle='#ffd21f';g.fillRect(x0-6,rh*(2.5+i),w*.26,rh)}g.fillStyle='#14162a';g.fillText(`${mm(a)}  ${r.slice(0,3).join('  ')}    ${r.slice(3).join('  ')}`,x0,rh*(3+i))})}return[R,cx,cy]}
let G=[1,0,0];A.paint=(g,w,h,t,plain)=>{hall(g,w,h,t,plain)};
const cv=$('#sheet');A.draw=t=>{if(!C.w)return;const S=X.S,on=X.play;if(on){const w=[...S.walk].reverse().find(q=>q[0]<=t);if(!act&&w)go=[w[1],w[2]]}me=[me[0]+(go[0]-me[0])*(on?.05:1),me[1]+(go[1]-me[1])*(on?.05:1)];G=hall(C.g,C.w,C.h,on?t:null,false);const a=S.tapes.filter(q=>q.on),b=S.solos.filter(q=>q.on).length;$('#n').textContent=(on?`${mm(t)} of ${mm(S.len)}`:mm(S.len))+`   ${a.length} tapes, ${b} harpsichords, ${new Set(a.map(q=>q.div)).size} tunings`;
 if(on){const L=sheet(S),r=Math.floor(t/S.every);if(L[r]&&r!==row){row=r;mark(r);L[r][1].forEach((n,i)=>{live[i]=val(i,n);$('#k'+i).value=live[i]})}if(S.mode==='me'&&!turning)KN.forEach((_,i)=>{const q=[...S.turns].reverse().find(q=>q[1]===i&&q[0]<=t);if(q){live[i]=q[2];$('#k'+i).value=q[2]}})}};let row=-1,turning=0;
const mark=r=>$$('#print tr').forEach(q=>{const o=+q.dataset.r===r;q.classList.toggle('on',o);if(o)q.scrollIntoView({block:'nearest'})}),print=()=>{const L=sheet(X.S);$('#prin').hidden=!L.length;$('#print').innerHTML=L.map(([t,r],i)=>`<tr data-r="${i}"><th>${mm(t)}</th>${r.map(n=>`<td>${n}</td>`).join('')}</tr>`).join('')};
A.stopped=()=>{row=-1;mark(-1)};A.show=()=>{const S=X.S;$('#nt').value=S.tapes.length;$('#len').value=String(S.len);$('#mode').value=S.mode;$('#ntt').textContent=S.tapes.length;print();tells();if(!X.play){go=[0,0];me=[0,0]}};
const tells=()=>{const S=X.S;$('#tapes').innerHTML=S.tapes.map((q,i)=>`<button type="button" data-t="${i}" aria-pressed="${!!q.on}" style="--c:${COL(q.div)}">${q.div} parts, ${q.sp.toFixed(1)} a second</button>`).join('');$('#solos').innerHTML=S.solos.map((q,k)=>`<button type="button" data-s="${k}" aria-pressed="${!!q.on}">Harpsichord ${k+1}</button>`).join('')};
const X=system(A),C=canvas(cv,()=>A.draw(X.now()));
const re=f=>{X.keep();const p=X.play?X.now():null;f();A.show();X.done();if(p!=null)X.start(p)};
const sw=q=>re(()=>{q.on=q.on?0:1});$('#tapes').onclick=e=>{const b=e.target.closest('[data-t]');if(b)sw(X.S.tapes[b.dataset.t])};$('#solos').onclick=e=>{const b=e.target.closest('[data-s]');if(b)sw(X.S.solos[b.dataset.s])};
$('#nt').oninput=()=>$('#ntt').textContent=v('nt');$('#nt').onchange=()=>re(()=>{const T=X.S.tapes,n=v('nt');while(T.length<n)T.push(tape());T.length=n});$('#len').onchange=()=>re(()=>{X.S.len=v('len')});$('#mode').onchange=()=>{re(()=>{X.S.mode=$('#mode').value});say({comp:'The computer turns the knobs, as on the printout.',me:'The knobs are yours. What you do while it plays is written down, and stays in the piece.',off:'Nobody turns a knob.'}[X.S.mode])};
$('#cast').onclick=()=>re(()=>{X.S.tapes=X.S.tapes.map(tape)});$('#print2').onclick=()=>re(()=>{X.S.mode='comp';X.S.kz=1+Math.floor(Math.random()*1e6)});$('#dice').onclick=()=>re(()=>{X.S.solos.forEach(s=>s.z=1+Math.floor(Math.random()*1e6))});$('#forget').onclick=()=>re(()=>{X.S.turns=[];X.S.walk=[]});
$('#mine').onclick=()=>re(()=>{const L=sheet(X.S);X.S.turns=L.flatMap(([t,r])=>r.map((n,i)=>[t,i,val(i,n)]));X.S.mode='me';say('The printout is yours now. Turn against it.')});
KN.forEach((_,i)=>{const k=$('#k'+i);k.oninput=()=>{turning=1;live[i]=+k.value;X.read(`i 20 0 .02 ${i} ${live[i]}`);if(X.S.mode!=='me'){X.S.mode='me';$('#mode').value='me';X.S.turns=[]}if(X.play){const t=r3(X.now());X.S.turns=X.S.turns.filter(q=>q[1]!==i||q[0]<t-.5||q[0]>t+2);X.S.turns.push([t,i,live[i]]);X.S.turns.sort((a,b)=>a[0]-b[0])}};k.onchange=()=>{turning=0;X.done()}});
const hit=(x,y)=>{const[R,cx,cy]=G,d=(p,m)=>Math.hypot(cx+p[0]*R-x,cy-p[1]*R-y)<m,S=X.S;for(let i=0;i<S.tapes.length;i++)if(d(place(i,S.tapes.length),24))return S.tapes[i];for(let k=0;k<7;k++)if(d(home(k),22))return S.solos[k]};
const to=e=>{const[x,y]=at(cv,e),[R,cx,cy]=G;let a=(x-cx)/R,b=(cy-y)/R,q=Math.hypot(a,b);if(q>1){a/=q;b/=q}return[r3(a),r3(b)]},walk=p=>{go=p;X.read(`i 21 0 .02 ${p[0]} ${p[1]}`);if(X.play){const t=r3(X.now());X.S.walk=X.S.walk.filter(q=>q[0]<t-.05||q[0]>t+3);X.S.walk.push([t,...p]);X.S.walk.sort((a,b)=>a[0]-b[0])}else A.draw(0)};
cv.onpointerdown=e=>{if(e.button)return;e.preventDefault();cv.focus({preventScroll:true});const[x,y]=at(cv,e),[R,cx,cy]=G,on=Math.hypot(cx+me[0]*R-x,cy-me[1]*R-y)<26,h=!on&&hit(x,y);if(h)return sw(h);try{cv.setPointerCapture(e.pointerId)}catch{}act={t:0};walk(to(e))};cv.onpointermove=e=>{if(!act)return;const n=performance.now();if(n-act.t<90)return;act.t=n;walk(to(e))};cv.onpointerup=cv.onpointercancel=e=>{if(!act)return;walk(to(e));act=null;X.done()};
cv.onkeydown=e=>{const k=e.key;if(k===' '){e.preventDefault();$('#play').click()}else if(/^Arrow/.test(k)){e.preventDefault();walk([clamp(go[0]+(k==='ArrowRight'?.08:k==='ArrowLeft'?-.08:0),-1,1),clamp(go[1]+(k==='ArrowUp'?.08:k==='ArrowDown'?-.08:0),-1,1)].map(r3))}};
$('#ex').onclick=()=>{X.keep();if(X.play)X.halt();let s=19690516;const R=Math.random;Math.random=()=>(s=s*16807%2147483647)/2147483647;try{X.S={...A.fresh(),title:'Hall with Sixteen Octaves',by:'Dr.B & Dr.C',tapes:[...Array(20)].map(tape),len:120,room:.4};X.S.walk=[[.1,0,-.9],[14,0,-.3],[30,.5,.2],[48,.1,.6],[66,-.7,.1],[84,-.2,-.1],[104,0,-.95]]}finally{Math.random=R}X.all();$('#desk').scrollIntoView({block:'nearest'});X.start(0)};
X.init();self.HALL=X;X.A=A;
