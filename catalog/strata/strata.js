/* Csound Strata: layers that run on their own timelines, each with its own clock. After an idea that Dr. B teaches: Ives, Berio, Nancarrow, and the old Studio Vision. Dr.B & Dr.C, December 31, 2026 */
import{$,$$,clamp,r3,say,mm,rnd,nm,es,dl,system,CSD,canvas,at}from'./core.js';
import{ORC,PRE0}from'./ives.orc.js';
const calm=matchMedia('(prefers-reduced-motion:reduce)').matches,INK='#14162a',GOLD='#ffd21f',COL=['#7cc0ff','#ffd21f','#ff8a6a','#7fe0b0','#d7a6ff','#ffb347','#8fe3ff','#ff9ecb'];
export const SND={strings:['Muted strings',1,0],glass:['Glass',1,1],choir:['A choir without words',1,2],organ:['A far organ',1,3],wind:['Wind that has a pitch',1,4],trumpet:['Trumpet',2,0],cello:['A low string',2,1],bell:['Bell',2,2],voice:['A single voice',2,3],radio:['A tone out of an old radio',2,4],flutes:['Flute',3,0],reeds:['Reed',3,1],birds:['Birds',3,2],pluck:['Plucked string',3,3],talk:['People who talk',3,4],brass:['Cornet',4,0],marimba:['Marimba',5,0],kalimba:['Kalimba',5,1],bass:['Bass',5,2],piano:['Electric piano',5,3],drums:['Drums',6,0],wood:['Wood and stones',6,1]};
const DR=['Bass drum','Low tom','High tom','Snare','Closed cymbal','Open cymbal'],isD=L=>SND[L.s][1]===6;
export const MORE=`
instr 5                              ; struck and plucked. p9: 0 marimba, 1 kalimba, 2 bass, 3 electric piano
icps   = cpsmidinn(p4)
if p9 == 0 then
 asig  = oscili:a(.5, icps)*expon:a(1, .9*(200/icps)^.5, .01)+oscili:a(.17, icps*3.93)*expon:a(1, .16, .01)+oscili:a(.06, icps*9.2)*expon:a(1, .05, .01)
elseif p9 == 1 then
 asig  = oscili:a(.42, icps)*expon:a(1, 1.4, .02)+oscili:a(.11, icps*5.43)*expon:a(1, .3, .01)+oscili:a(.05, icps*8.9)*expon:a(1, .1, .01)
elseif p9 == 2 then
 a1    vco2 .4, icps
 asig  = moogladder(a1, expsegr:k(1700, .25, 420, .2, 200), .25)+oscili:a(.2, icps)
else
 asig  = foscili(.36, icps, 1, 1, expon:k(1.6, 1.2, .1)*(.5+p5))+foscili(.12, icps, 1, 14, expon:k(1, .25, .01))*expon:a(1, .3, .01)
endif
aenv   linsegr 1, .02, 1, .25, 0
       Send asig*aenv*p5*.9, p6, p7, p8
endin

instr 6                              ; drums. p4: 0 to 5. p9: 0 drums, 1 wood and stones
if p9 == 0 then
 if p4 < .5 then
  asig = oscili:a(.8, expon:k(130, .12, 46))*expon:a(1, .26, .004)
 elseif p4 < 2.5 then
  asig = oscili:a(.55, expon:k(70+p4*70, .2, 55+p4*52))*expon:a(1, .3, .005)
 elseif p4 < 3.5 then
  asig = butterhp(rand:a(.5), 1200)*expon:a(1, .16, .004)+oscili:a(.3, 188)*expon:a(1, .08, .004)
 else
  asig = butterhp(rand:a(.4), 7000)*expon:a(1, (p4 > 4.5 ? .45 : .06), .004)
 endif
else
 iff   = 210*1.42^p4
 asig  = (reson(mpulse(9, 0), iff, iff/28, 1)*2.2+oscili:a(.3, iff*1.01)*expon:a(1, .07, .005))*expon:a(1, .2, .005)
endif
aenv   linsegr 1, .02, 0
       Send asig*aenv*p5*.8, p6, p7, p8
endin`;
const ALL=PRE0+ORC.replace(/\ninstr 89[\s\S]*$/,'')+MORE.replace('\ninstr 5','\ninstr 5')+'\n\n'+ORC.slice(ORC.indexOf('instr 89'));
/* ---- layers ---- */
const RES=.5;/* the tempo of a layer: one number for each half second */
const lay=(s,n,len,N,bpm,o={})=>({n,s,len,N,tp:[bpm],on:1,z:.8,pan:.5,far:.3,k:0,a:0,b:1,c:0,...o});
const fresh=()=>({st:1,title:'',by:'',room:.3,vol:1,T:90,L:[lay('marimba','Marimba',4,[[0,1,60,.8],[1,1,64,.6],[2,1,67,.6],[3,1,71,.6]],72)]});
const tpo=(L,t)=>L.tp[Math.min(L.tp.length-1,Math.floor(t/RES))];/* a list of one number: the tempo never changes */
const T0=L=>(L.a||0)*X.S.T,T1=L=>(L.b??1)*X.S.T;
/* where is beat b? The beats of a layer are the sum of its tempo */
function clock(L){const a=T0(L),e=T1(L),B=[];let t=a,b=0;while(t<e-1e-6){const n=Math.min(e,(Math.floor(t/RES+1e-6)+1)*RES),q=tpo(L,t+1e-6)/60;B.push([t,b,q]);b+=(n-t)*q;t=n}return{B,end:b,time(x){let i=0,j=B.length-1;while(i<j){const m=(i+j+1)>>1;B[m][1]<=x+1e-9?i=m:j=m-1}return B[i]?B[i][0]+(x-B[i][1])/B[i][2]:a},beat(s){let i=0,j=B.length-1;while(i<j){const m=(i+j+1)>>1;B[m][0]<=s?i=m:j=m-1}return B[i]?B[i][1]+Math.max(0,s-B[i][0])*B[i][2]:0}}}
let X=null,EV=[],CL=[],MEET=[],SEL=0;
function build(){const S=X.S;SEL=clamp(SEL,0,S.L.length-1);CL=S.L.map(clock);EV=[];S.L.forEach((L,i)=>{const c=CL[i],e=T1(L);if(!L.N.length)return;const n=Math.ceil(c.end/L.len-1e-6);for(let r=0;r<n&&EV.length<12000;r++)for(let j=0;j<L.N.length;j++){const[b,d,k,z]=L.N[j],x=r*L.len+b;if(x>=c.end-1e-6||b>=L.len)continue;const s=c.time(x),f=Math.min(e,c.time(Math.min(c.end,x+d)));EV.push({i,id:`${i}.${r}.${j}`,s:r3(s),d:r3(Math.max(.06,(f-s)*.97)),k:isD(L)?k:k+L.k,z:z??.7})}});
 /* the moments when all layers begin their loop together */
 const A=S.L.map((L,i)=>({L,c:CL[i]})).filter(o=>o.L.on&&o.L.N.length);MEET=[];if(A.length>1){const[o,...q]=A;for(let r=0;r*o.L.len<o.c.end-1e-6;r++){const t=o.c.time(r*o.L.len);if(q.every(p=>{if(t<T0(p.L)-.04||t>T1(p.L)+.04)return false;const x=p.c.beat(t)/p.L.len,n=Math.round(x);return Math.abs(p.c.time(n*p.L.len)-t)<.045}))MEET.push(t)}}}
const row=(e,a,c=0)=>{const L=X.S.L[e.i],[,ins,w]=SND[L.s],f=L.far;return`i ${ins} ${r3(a)} ${r3(Math.max(.05,e.d-c))} ${e.k} ${r3(e.z*L.z*(1.05-.72*f))} ${r3(L.pan)} ${Math.round(1100+13000*Math.exp(-f*3))} ${r3(.06+f*.85)} ${w} .3`};
const A={key:'drb-strata',ext:'st',name:'strata',film:'Csound Strata',empty:'There is nothing in any layer yet.',nums:[1,2,3,4,5,6],always:[89],room:[.84,8500],w:2200,h:1100,fresh,events:()=>EV.filter(e=>X.S.L[e.i].on).map(e=>({id:e.id,s:e.s,d:e.d,i:e.i,row:(a,c)=>row(e,a,c||0)})),on:f=>X.S.L[f.i]?.on,end:()=>X.S.T+1.5,live:()=>ALL,restore(){build()},
 csd(){const S=X.S;return CSD(S,{what:'Made with Csound Strata',room:A.room,extra:'; Every layer has its own clock. The times below are seconds, so nobody has to wait for anybody.\n',orc:ALL,score:S.L.map((L,i)=>L.on?`; ---- ${i+1} ${L.n}, ${desc(L)}\n`+EV.filter(e=>e.i===i).sort((a,b)=>a.s-b.s).map(e=>row(e,e.s)).join('\n')+'\n':'').filter(Boolean).join('\n')+`\ni 89 0 ${(S.T+4).toFixed(2)}   ; the far room\ni 90 0 ${(S.T+4).toFixed(2)}   ; the near room`})},
 stems(){const N=X.S.L.map((L,i)=>[i,`${i+1} ${L.n}`]).filter(q=>X.S.L[q[0]].on);return{names:N.map(q=>q[1]),tag:(l,h)=>N.findIndex(q=>h.startsWith(`; ---- ${q[0]+1} `))}},
 show(){build();strip();edit()},draw(t){if(cv.w)paper(cv.g,cv.w,cv.h,t)},paint:(g,w,h,t)=>paper(g,w,h,t??0,1,t!=null)};
const desc=L=>{const a=Math.round(tpo(L,T0(L))),b=Math.round(tpo(L,T1(L)-.01));return a===b&&L.tp.every(x=>Math.abs(x-L.tp[0])<1)?`tempo ${a}`:`tempo ${a} to ${b}`};
/* ---- the paper: every layer with its own beat lines, and its own clock ---- */
const HX=w=>w<620?54:92,PX=(w,s)=>HX(w)+s/X.S.T*(w-HX(w)-10);
function paper(g,w,h,t,plain,play){const S=X.S,n=S.L.length,H=(h-26)/n,x0=HX(w);g.fillStyle=INK;g.fillRect(0,0,w,h);const go=X.play||play;
 S.L.forEach((L,i)=>{const y=i*H,c=CL[i],col=COL[L.c%8];g.globalAlpha=1;g.fillStyle=i%2?'#1b1e36':'#171a30';g.fillRect(0,y,w,H-3);if(i===SEL&&!plain){g.fillStyle=col+'22';g.fillRect(0,y,w,H-3)}
  const xa=PX(w,T0(L)),xb=PX(w,T1(L));for(let r=0;r*L.len<c.end;r++){const a=PX(w,c.time(r*L.len)),b=PX(w,Math.min(T1(L),c.time(Math.min(c.end,(r+1)*L.len))));if(r%2===0){g.fillStyle=col+'16';g.fillRect(a,y,b-a,H-3)}g.fillStyle=col+'90';g.fillRect(a,y,1.5,H-3);const bw=(b-a)/L.len;if(bw>5)for(let q=1;q<L.len;q++){const xx=PX(w,c.time(r*L.len+q));if(xx<xb){g.fillStyle=col+'30';g.fillRect(xx,y,1,H-3)}}}
  if(!plain){g.fillStyle=col;g.fillRect(xa,y,4,H-3);g.fillRect(xb-4,y,4,H-3)}
  g.globalAlpha=L.on?1:.25;const K=isD(L)?[0,5]:L.N.reduce((a,q)=>[Math.min(a[0],q[2]),Math.max(a[1],q[2])],[127,0]),lo=K[0]-1,sp=Math.max(6,K[1]-K[0]+2),k0=isD(L)?0:L.k;for(const e of EV){if(e.i!==i)continue;const a=PX(w,e.s),ww=Math.max(2,PX(w,e.s+e.d)-a-1),on=go&&t>=e.s&&t<e.s+Math.max(.12,e.d);g.fillStyle=on?'#fff':col;const yy=y+H-10-(e.k-k0-lo)/sp*(H-24);g.fillRect(a,yy-(on?4:3),isD(L)?Math.min(ww,5):ww,on?8:6)}
  /* its clock: the hand goes round once in each loop */
  g.globalAlpha=L.on?1:.35;const R=Math.min(x0*.32,H*.33),cx=x0*.45,cy=y+H/2-(H>66?7:0),bt=t>=T0(L)&&t<=T1(L)?c.beat(t)/L.len%1:0;g.strokeStyle=col;g.lineWidth=2.5;g.beginPath();g.arc(cx,cy,R,0,7);g.stroke();for(let q=0;q<L.len&&L.len<17;q++){const an=q/L.len*6.2832;g.fillStyle=col;g.fillRect(cx+Math.sin(an)*R*.82-1,cy-Math.cos(an)*R*.82-1,2.5,2.5)}if(t>=T0(L)&&t<=T1(L)){g.strokeStyle='#fff';g.lineWidth=3;g.beginPath();g.moveTo(cx,cy);g.lineTo(cx+Math.sin(bt*6.2832)*R*.86,cy-Math.cos(bt*6.2832)*R*.86);g.stroke()}
  g.fillStyle='#fff';g.textAlign='center';g.font=`700 ${w<620?11:13}px Archivo,Arial`;if(H>66)g.fillText(Math.round(tpo(L,clamp(t,T0(L),T1(L)-.01))),cx,y+H-10);g.textAlign='left';g.fillStyle=col;const tw=g.measureText(L.n).width;g.fillStyle=INK+'cc';g.fillRect(x0+6,y+4,tw+10,18);g.fillStyle=col;g.fillText(L.n,x0+11,y+17);g.globalAlpha=1});
 for(const m of MEET){const x=PX(w,m),near=go&&Math.abs(t-m)<.5;g.fillStyle=GOLD;g.globalAlpha=near?1:.75;g.fillRect(x-1,0,near?5:3,h-22);g.beginPath();g.moveTo(x-6,h-22);g.lineTo(x+7,h-22);g.lineTo(x+.5,h-13);g.fill()}g.globalAlpha=1;
 g.fillStyle='#ffffffb0';g.font='600 12px Archivo,Arial';const st=[5,10,15,30,60,120].find(q=>(w-x0)*q/S.T>58)||120;for(let s=0;s<=S.T;s+=st)g.fillText(mm(s),Math.min(PX(w,s)+2,w-30),h-3);
 if(!plain||play){g.fillStyle='#fff';g.fillRect(PX(w,clamp(t,0,S.T)),0,2,h-20)}}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now()));
X=system(A);
/* changes. While it plays, it goes on playing: what is already over stays as it was */
const refresh=()=>{build();if(X.play){const l=A.events().sort((a,b)=>a.s-b.s);const t=X.now();for(const e of l)if(e.s<t-.02)X.play.done.add(e.id);X.play.l=l}status()},ch=f=>{X.keep();f();refresh();X.done();strip();edit()};
const status=()=>{const S=X.S,n=S.L.filter(L=>L.on&&L.N.length).length;$('#meet').textContent=n<2?'Switch on at least two layers.':MEET.length===0?`These ${n} layers never begin together.`:MEET.length===1?`${n===2?'Both':'All '+n} layers begin together only once, at ${mm(MEET[0])}.`:`${n===2?'Both':'All '+n} layers begin together ${MEET.length} times: ${MEET.slice(0,7).map(mm).join(', ')}${MEET.length>7?' …':''}`};
/* the strip of each layer */
function strip(){const S=X.S;$('#strips').innerHTML=S.L.map((L,i)=>`<div class="lane${i===SEL?' sel':''}" style="--c:${COL[L.c%8]}" data-i="${i}"><button type="button" data-a="on" aria-pressed="${!!L.on}" aria-label="${es(L.n)} on or off">${L.on?'On':'Off'}</button><button type="button" data-a="sel" aria-pressed="${i===SEL}">${es(L.n)}</button><label>Tempo <b>${Math.round(tpo(L,clamp(X.now(),T0(L),T1(L)-.01)))}</b><input type="range" data-a="tp" min="20" max="240" step="1" value="${tpo(L,clamp(X.now(),T0(L),T1(L)-.01))}"></label><label>Loudness<input type="range" data-a="z" min="0" max="1.4" step=".01" value="${L.z}"></label></div>`).join('');$('#addl').disabled=S.L.length>7;$('#copyl').disabled=S.L.length>7;$('#dell').disabled=S.L.length<2;$('#T').value=S.T;status()}
let grab=null;$('#strips').addEventListener('pointerdown',e=>{if(e.target.type==='range')X.keep()});
$('#strips').oninput=e=>{const a=e.target.dataset.a;if(!a)return;const i=+e.target.closest('[data-i]').dataset.i,L=X.S.L[i];if(a==='z')L.z=+e.target.value;if(a==='tp'){setT(L,+e.target.value);e.target.parentNode.querySelector('b').textContent=e.target.value}cancelAnimationFrame(grab);grab=requestAnimationFrame(()=>{refresh();if(!X.play)A.draw(X.now());if(i===SEL)drawT();X.done()})};
/* while it plays, the tempo changes from this moment on. Otherwise the whole layer gets it */
function setT(L,v){if(!X.play){L.tp=[v];return}const n=Math.ceil(X.S.T/RES),p=Math.ceil((X.now()+.3)/RES);if(L.tp.length<n)L.tp=Array.from({length:n},(_,k)=>tpo(L,k*RES));for(let k=p;k<n;k++)L.tp[k]=v}
$('#strips').onclick=e=>{const b=e.target.closest('button');if(!b)return;const i=+b.closest('[data-i]').dataset.i;if(b.dataset.a==='sel'){SEL=i;strip();edit();A.draw(X.now())}else ch(()=>{X.S.L[i].on=X.S.L[i].on?0:1})};
/* ---- the paper answers the hand: choose, pull the beginning and the end ---- */
{let d=null;const el=$('#cv');const mv=e=>{const[x,y]=at(el,e);if(!d){const i=Math.floor(y/((cv.h-26)/X.S.L.length)),L=X.S.L[i];el.style.cursor=L&&(Math.abs(x-PX(cv.w,T0(L))-2)<10||Math.abs(x-PX(cv.w,T1(L))+2)<10)?'ew-resize':'pointer';return}const u=clamp((x-HX(cv.w))/(cv.w-HX(cv.w)-10),0,1),L=X.S.L[d.i],q=Math.round(u*X.S.T)/X.S.T;if(d.e==='a')L.a=Math.min(q,L.b-.03);else L.b=Math.max(q,L.a+.03);refresh();A.draw(X.now())};
 el.onpointerdown=e=>{const[x,y]=at(el,e),i=Math.floor(y/((cv.h-26)/X.S.L.length)),L=X.S.L[i];if(L){if(i!==SEL){SEL=i;strip();edit()}const a=PX(cv.w,T0(L)),b=PX(cv.w,T1(L));if(Math.abs(x-a-2)<12||Math.abs(x-b+2)<12){e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();d={i,e:Math.abs(x-a-2)<12?'a':'b'};return}}if(x<HX(cv.w))return A.draw(X.now());X.head=clamp((x-HX(cv.w))/(cv.w-HX(cv.w)-10)*X.S.T,0,X.S.T);if(X.play)X.start(X.head);else A.draw(X.head)};el.onpointermove=mv;el.onpointerup=el.onpointercancel=()=>{if(d){d=null;X.done();drawT()}}}
/* ---- one layer: its loop ---- */
const ce=canvas($('#ce'),()=>drawE()),ct=canvas($('#ct'),()=>drawT()),CUR=()=>X.S.L[SEL];let MID=60;
/* the piece of the keyboard that one sees. It stays where it is while one works */
const rng=()=>isD(CUR())?[-.5,6]:[MID-13.5,27],center=()=>{const k=CUR().N.map(q=>q[2]);if(k.length&&!isD(CUR())){const a=Math.min(...k),b=Math.max(...k);if(a<MID-12||b>MID+12||edit.o!==CUR())MID=Math.round((a+b)/2)}edit.o=CUR()},ex=b=>46+b/CUR().len*(ce.w-56),ey=k=>{const[l,s]=rng();return ce.h-8-(k-l)/s*(ce.h-16)};
function drawE(){if(!ce.w||!X?.S.L)return;const g=ce.g,w=ce.w,h=ce.h,L=CUR(),[lo,sp]=rng(),col=COL[L.c%8],rh=(h-16)/sp;g.fillStyle=INK;g.fillRect(0,0,w,h);g.font='600 12px Archivo,Arial';for(let k=Math.ceil(lo);k<lo+sp;k++){const y=ey(k+.5),bl=[1,3,6,8,10].includes(((k%12)+12)%12);if(isD(L)){g.fillStyle=k%2?'#1b1e36':'#22264a';g.fillRect(46,y,w-56,rh-1);g.fillStyle='#fff';g.fillText(DR[k]?.split(' ')[0]||'',4,y+rh/2+4)}else{if(bl){g.fillStyle='#ffffff0a';g.fillRect(46,y,w-56,rh)}if(k%12===0){g.fillStyle='#ffffff30';g.fillRect(46,y+rh,w-56,1);g.fillStyle='#ffffffc0';g.fillText(nm(k),6,y+rh-2)}}}
 for(let b=0;b<=L.len*4;b++){g.fillStyle=b%4?'#ffffff10':'#ffffff45';g.fillRect(ex(b/4),0,1,h)}for(const q of L.N){if(q[0]>=L.len)continue;g.fillStyle=col;const a=ex(q[0]),ww=isD(L)?Math.max(8,ex(.25)-ex(0)-3):Math.max(6,ex(Math.min(L.len,q[0]+q[1]))-a-2);g.globalAlpha=.45+.55*(q[3]??.7);g.beginPath();g.roundRect(a+1,ey(q[2]+.5)+1,ww,Math.max(5,rh-2),4);g.fill();g.globalAlpha=1}
 if(X.play){const t=X.now(),c=CL[SEL];if(t>=T0(L)&&t<=T1(L)){g.fillStyle='#fff';g.fillRect(ex(c.beat(t)%L.len),0,2,h)}}}
{let d=null;const el=$('#ce'),find=(x,y)=>{const L=CUR();for(let i=L.N.length-1;i>=0;i--){const q=L.N[i],a=ex(q[0]),b=isD(L)?a+Math.max(12,ex(.25)-ex(0)):Math.max(a+10,ex(Math.min(L.len,q[0]+q[1]))),t=ey(q[2]+.5),u=ey(q[2]-.5);if(x>=a-2&&x<=b+3&&y>=t-2&&y<=u+2)return[i,x>b-9&&b-a>16&&!isD(L)]}return null},pk=y=>{const[lo,sp]=rng();return Math.round(lo+(ce.h-8-y)/(ce.h-16)*sp)},pb=x=>clamp(Math.floor((x-46)/(ce.w-56)*CUR().len*4+.001)/4,0,CUR().len-.25);
 const hearN=(L,k)=>{const r=row({i:SEL,d:.5,k:isD(L)?k:k+L.k,z:.75},0);if(X.eng&&!X.play)X.read(r)};
 el.onpointerdown=e=>{const[x,y]=at(el,e),L=CUR();if(x<46)return;e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();const f=find(x,y);if(f){const q=L.N[f[0]];d={q,e:f[1]?'d':'m',x,y,b0:q[0],k0:q[2],m:0,old:1}}else{const k=pk(y);if(isD(L)&&(k<0||k>5))return;const q=[pb(x),isD(L)?.25:1,k,.7];q[1]=Math.min(q[1],L.len-q[0]);L.N.push(q);d={q,e:isD(L)?'m':'d',x,y,b0:q[0],k0:k,m:0};hearN(L,k);refresh();drawE()}};
 el.onpointermove=e=>{if(!d)return;const[x,y]=at(el,e),L=CUR();if(Math.hypot(x-d.x,y-d.y)>5)d.m=1;if(!d.m)return;if(d.e==='d')d.q[1]=clamp(Math.round((x-ex(d.q[0]))/(ce.w-56)*L.len*4)/4,.25,L.len-d.q[0]);else{d.q[0]=clamp(Math.round((d.b0+(x-d.x)/(ce.w-56)*L.len)*4)/4,0,L.len-.25);const[,sp]=rng(),k=Math.round(d.k0-(y-d.y)/(ce.h-16)*sp),kk=isD(L)?clamp(k,0,5):clamp(k,20,108);if(kk!==d.q[2]){d.q[2]=kk;hearN(L,kk)}}drawE()};
 el.onpointerup=()=>{if(!d)return;if(d.old&&!d.m){const N=CUR().N;N.splice(N.indexOf(d.q),1)}d=null;refresh();X.done();drawE()};el.onpointercancel=()=>{d=null;refresh();drawE()}}
/* ---- its tempo, as a line that one draws ---- */
const ty=v=>ct.h-22-Math.log(v/20)/Math.log(12)*(ct.h-34),tv=y=>clamp(20*12**((ct.h-22-y)/(ct.h-34)),20,240),tx=s=>46+s/X.S.T*(ct.w-56);
function drawT(){if(!ct.w||!X?.S.L)return;const g=ct.g,w=ct.w,h=ct.h,L=CUR();g.fillStyle=INK;g.fillRect(0,0,w,h);g.font='600 12px Archivo,Arial';for(const v of[20,30,40,60,80,120,160,240]){g.fillStyle='#ffffff18';g.fillRect(46,ty(v),w-56,1);g.fillStyle='#ffffffb0';g.fillText(v,8,ty(v)+4)}X.S.L.forEach((q,i)=>{g.strokeStyle=COL[q.c%8];g.globalAlpha=i===SEL?1:.35;g.lineWidth=i===SEL?4:2;g.beginPath();for(let s=T0(q);s<T1(q);s+=RES){const y=ty(tpo(q,s));s===T0(q)?g.moveTo(tx(s),y):g.lineTo(tx(s),y);g.lineTo(tx(Math.min(T1(q),s+RES)),y)}g.stroke()});g.globalAlpha=1;g.fillStyle='#ffffffb0';for(let k=0;k<=4;k++)g.fillText(mm(X.S.T*k/4),Math.min(tx(X.S.T*k/4),w-32),h-5);if(X.play){g.fillStyle='#fff';g.fillRect(tx(X.now()),0,2,h-18)}}
{let d=null;const el=$('#ct');const put=e=>{const[x,y]=at(el,e),L=CUR(),n=Math.ceil(X.S.T/RES),k=clamp(Math.floor((x-46)/(ct.w-56)*n),0,n-1),v=Math.round(tv(y));if(L.tp.length<n)L.tp=Array.from({length:n},(_,j)=>tpo(L,j*RES));const a=d.k??k,b=d.v??v,m=Math.abs(k-a);for(let j=0;j<=m;j++)L.tp[a+Math.sign(k-a)*j]=Math.round(m?b+(v-b)*j/m:v);d={k,v};drawT()};el.onpointerdown=e=>{e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();d={};put(e)};el.onpointermove=e=>d&&put(e);el.onpointerup=el.onpointercancel=()=>{if(!d)return;d=null;refresh();X.done();strip()}}
const curve=f=>ch(()=>{const L=CUR(),n=Math.ceil(X.S.T/RES),m=tpo(L,T0(L));L.tp=Array.from({length:n},(_,k)=>Math.round(clamp(f(clamp((k*RES-T0(L))/(T1(L)-T0(L)),0,1),m),20,240)))}),CV={same:()=>ch(()=>{const L=CUR();L.tp=[tpo(L,T0(L))]}),up:()=>curve((u,m)=>m*2**(u*1.5)),down:()=>curve((u,m)=>m*2**(-u*1.5)),wave:()=>curve((u,m)=>m*2**(.55*Math.sin(u*6.2832*3))),arch:()=>curve((u,m)=>m*2**(1.4*Math.sin(u*Math.PI)))};$('#tcur').onclick=e=>{const b=e.target.closest('[data-c]');if(b)CV[b.dataset.c]()};
function edit(){center();const L=CUR();$('#ln').value=L.n;$('#ls').value=L.s;for(const k of['len','k','pan','far'])$('#l'+k).value=L[k];$('#en').textContent=`Layer ${SEL+1}: ${L.n}`;$('#lk').disabled=isD(L);drawE();drawT()}
$('#ln').onchange=e=>ch(()=>CUR().n=e.target.value.trim().slice(0,24)||'A layer');$('#ls').onchange=e=>ch(()=>{const L=CUR(),d=isD(L),old=SND[L.s][0];L.s=e.target.value;if(L.n===old||L.n===old.split(',')[0])L.n=SND[L.s][0];if(isD(L)!==d)L.N=L.N.map((q,i)=>[q[0],q[1],isD(L)?((q[2]%6)+6)%6:48+[0,4,7,11,14,16][q[2]%6],q[3]])});
$('#llen').onchange=e=>ch(()=>CUR().len=clamp(Math.round(+e.target.value)||4,1,32));for(const k of['k','pan','far'])$('#l'+k).onchange=e=>ch(()=>CUR()[k]=+e.target.value);
/* what one can do to a loop */
const SCALE=[0,2,4,7,9],OPS={rev(L){L.N=L.N.map(q=>[r3(Math.max(0,L.len-q[0]-q[1])),q[1],q[2],q[3]])},inv(L){if(isD(L)){L.N.forEach(q=>q[2]=5-q[2]);return}const k=L.N[0]?.[2]??60;L.N.forEach(q=>q[2]=clamp(2*k-q[2],20,108))},half(L){L.len=Math.min(32,L.len*2);L.N.forEach(q=>{q[0]*=2;q[1]*=2})},turn(L){L.N.forEach(q=>q[0]=(q[0]+1)%L.len)},thin(L){const r=rnd(Date.now()%1e5);L.N=L.N.filter((q,i)=>i===0||r()>.35)},dice(L){const r=rnd(Date.now()%1e6),D=isD(L);L.N=[];const b=D?0:[43,48,55,60,67,72][Math.floor(r()*6)];for(let x=0;x<L.len;){const d=[.5,.5,1,1,1.5,2][Math.floor(r()*6)];if(r()<.78)L.N.push([x,D?.25:Math.min(d,L.len-x),D?Math.floor(r()*6):b+SCALE[Math.floor(r()*5)]+12*Math.floor(r()*2),r3(.5+.4*r())]);x+=d}},none(L){L.N=[]}};
$('#ops').onclick=e=>{const b=e.target.closest('[data-o]');if(b)ch(()=>OPS[b.dataset.o](CUR()))};
$('#addl').onclick=()=>ch(()=>{const S=X.S,U=S.L.map(L=>L.s),s=['bell','flutes','cello','kalimba','drums','piano','glass','trumpet'].find(k=>!U.includes(k))||'bell';const L=lay(s,SND[s][0],[3,5,4,7,6][S.L.length%5],[],[60,75,90,50,100][S.L.length%5],{c:[0,1,2,3,4,5,6,7].find(c=>!S.L.some(q=>q.c===c))||0});OPS.dice(L);S.L.push(L);SEL=S.L.length-1});
$('#copyl').onclick=()=>ch(()=>{const S=X.S,L=structuredClone(CUR());L.c=[0,1,2,3,4,5,6,7].find(c=>!S.L.some(q=>q.c===c))||0;L.n=(L.n+' 2').slice(0,24);S.L.splice(SEL+1,0,L);SEL++});$('#dell').onclick=()=>ch(()=>{X.S.L.splice(SEL,1)});
$('#T').onchange=e=>ch(()=>{X.S.T=+e.target.value});
/* tempos in proportion */
const RAT={same:[1],r45:[4,5,6,7,8,9,10,11],r34:[3,4,5,7,8,9,10,11],hair:[100,101,102,103,104,105,106,107],gold:[1,1.618,2.618,.618,4.236,.382,1.236,2],har:[1,2,3,4,5,6,7,8]};$('#rat').onchange=e=>{const R=RAT[e.target.value];e.target.value='';if(R)ch(()=>{const b=tpo(X.S.L[0],T0(X.S.L[0]));X.S.L.forEach((L,i)=>{let v=b*R[i%R.length]/R[0];while(v>240)v/=2;while(v<20)v*=2;L.tp=[r3(v)]})})};
/* a standard MIDI file: one track for each layer, at the right times */
$('#mid').onclick=()=>{if(!X.some())return;const vl=n=>{const o=[n&127];while(n>>=7)o.unshift(n&127|128);return o},ck=(t,b)=>[...[...t].map(c=>c.charCodeAt(0)),b.length>>>24&255,b.length>>>16&255,b.length>>>8&255,b.length&255,...b],tr=[[0,255,88,4,4,2,24,8,0,255,81,3,15,66,64,0,255,47,0]];X.S.L.forEach((L,i)=>{if(!L.on)return;const D=isD(L),c=D?9:i>=9?i+1:i,E=[];for(const e of EV)if(e.i===i){const k=D?[36,45,50,38,42,46][e.k]:e.k;E.push([Math.round(e.s*960),1,k,clamp(Math.round(e.z*L.z*127),1,127)],[Math.round((e.s+e.d)*960),0,k,0])}E.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const nme=[...new TextEncoder().encode(L.n)],b=[0,255,3,nme.length,...nme];let t=0;for(const[a,o,k,z]of E){b.push(...vl(a-t),(o?144:128)|c,k,z);t=a}b.push(0,255,47,0);tr.push(b)});dl(X.fn('.mid'),new Uint8Array([...ck('MThd',[0,1,0,tr.length,3,192]),...tr.flatMap(b=>ck('MTrk',b))]),'audio/midi');say(`Saved: ${X.fn('.mid')}. The file runs at tempo 60, so one beat is one second, and every layer keeps its own time.`)};
/* the small pictures move, too */
(function f(){requestAnimationFrame(f);if(X.play){drawE();drawT();const now=X.now();if(!f.k||now-f.k>.25||now<f.k){f.k=now;$$('#strips [data-a=tp]').forEach((r,i)=>{if(document.activeElement===r&&r.matches(':active'))return;const L=X.S.L[i],q=Math.round(tpo(L,clamp(now,T0(L),T1(L)-.01)));r.value=q;r.parentNode.querySelector('b').textContent=q})}}})();
/* ---- beginnings ---- */
const PRE={clocks:()=>({title:'Four Clocks',T:96,L:[lay('marimba','Marimba',4,[[0,1,60,.95],[1,1,67,.6],[2,1,64,.6],[3,1,71,.6]],60,{pan:.3,c:0}),lay('kalimba','Kalimba',4,[[0,1,72,.95],[1.5,.5,76,.6],[2,1,79,.7],[3,1,83,.6]],75,{pan:.78,c:1,a:16/96}),lay('piano','Electric piano',4,[[0,1.5,55,.9],[1.5,.5,64,.6],[2,1,62,.6],[3,1,59,.6]],90,{pan:.5,c:3,a:32/96,far:.4}),lay('bell','Bell',4,[[0,2,76,.8],[2,1,79,.5],[3,1,74,.5]],105,{pan:.6,c:2,far:.6,z:.6,a:48/96})]}),
 cross:()=>({title:'They Cross in the Middle',T:80,L:[lay('piano','One slows down',4,[[0,.5,72,.8],[.5,.5,79,.6],[1,.5,76,.6],[1.5,.5,83,.6],[2,1,81,.7],[3,.5,76,.5],[3.5,.5,74,.5]],60,{pan:.2,c:1,tp:Array.from({length:160},(_,k)=>Math.round(200*2**(-k/160*2.4)))}),lay('piano','One gets faster',4,[[0,.5,48,.8],[.5,.5,55,.6],[1,.5,52,.6],[1.5,.5,59,.6],[2,1,57,.7],[3,.5,52,.5],[3.5,.5,50,.5]],60,{pan:.8,c:4,tp:Array.from({length:160},(_,k)=>Math.round(200*2**(-(1-k/160)*2.4)))})]}),
 river:()=>({title:'A River and Three Boats',T:150,room:.5,L:[lay('strings','The river',16,[[0,8,48,.5],[0,16,55,.45],[0,8,64,.45],[8,8,45,.5],[8,8,60,.45]],48,{far:.7,z:.9,c:0}),lay('flutes','The first boat',7,[[0,1.5,79,.7],[1.5,.5,83,.5],[2,2,81,.6],[5,1,76,.5]],66,{a:.1,b:.62,pan:.2,c:3}),lay('voice','The second boat',9,[[0,3,69,.7],[3,1,71,.6],[4,3,64,.6]],52,{a:.3,b:.85,pan:.8,far:.45,c:4}),lay('pluck','The third boat',5,[[0,1,60,.8],[1,1,67,.6],[1.5,1,74,.6],[3,1,71,.6]],96,{a:.5,b:.97,pan:.5,c:1,tp:Array.from({length:300},(_,k)=>Math.round(96*2**(.4*Math.sin(k/22))))})]}),
 poly:()=>({title:'Three Drummers, One Street',T:64,room:.15,L:[lay('drums','The first drummer',4,[[0,.25,0,.9],[1,.25,3,.7],[2,.25,0,.8],[2.5,.25,0,.6],[3,.25,3,.7],[0,.25,4,.4],[.5,.25,4,.4],[1.5,.25,4,.4],[3.5,.25,5,.4]],96,{pan:.5,c:2,far:.1}),lay('wood','Wood from next door',5,[[0,.25,2,.8],[.75,.25,4,.6],[1.5,.25,1,.7],[3,.25,5,.6],[4,.25,3,.7]],120,{pan:.12,c:3,a:.125,far:.3}),lay('bass','A bass that does not care',6,[[0,1.5,36,.8],[2,.5,39,.6],[3,1.5,43,.7],[5,.5,41,.6]],72,{pan:.6,c:5,a:.25,far:.1}),lay('talk','People on the corner',3,[[0,.3,60,.6],[.5,.3,63,.6],[1,.2,58,.6],[1.75,.5,62,.6]],80,{pan:.9,c:7,far:.7,a:.5,z:.6})]}),
 night:()=>({title:'Night, With Many Clocks',T:120,vol:1.7,room:.6,L:[lay('wind','Wind',12,[[0,7,50,.5],[5,7,57,.4]],30,{far:.6,c:6}),lay('birds','Something in the tree',11,[[0,.3,84,.5],[.5,.2,88,.5],[1,.3,86,.4],[6,.2,91,.4]],58,{pan:.85,far:.4,c:3,a:.08}),lay('kalimba','A drop',7,[[0,1,88,.6],[4.5,1,81,.4]],63,{pan:.2,far:.3,c:0,a:.17}),lay('bell','A tower, far away',20,[[0,4,55,.6],[4,4,55,.6]],50,{pan:.35,far:.95,c:1,a:.25,z:1}),lay('trumpet','Somebody practices',13,[[0,1,67,.6],[1,1,70,.6],[2,3,69,.6]],44,{pan:.7,far:.9,c:2,a:.4})]})};
const load=k=>{X.keep();if(X.play)X.halt(1);X.head=0;SEL=0;X.S={...fresh(),...PRE[k](),by:X.S.by}};
$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(!b)return;load(b.dataset.p);X.all();X.start(0)};
self.ST={X,PRE,A,build,ALL,get EV(){return EV},get MEET(){return MEET},get SEL(){return SEL},set SEL(v){SEL=v}};
(async()=>{X.S={...fresh(),...PRE.clocks()};build();await X.init();self.ST.ok=1})();
