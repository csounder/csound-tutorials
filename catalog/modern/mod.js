/* Csound by Design - Modern: one small idea, and seven ways to think about it. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,dl,system,CSD,canvas,at,OUT}from'./core.js';import{sheet}from'./sheet.js';import{midi}from'./voice.js';import{abc,key}from'./engrave.js';import{WAYS,make,opts}from'./ways.js';
const GM='sf_GMbank.sf2',LV=/*LV*/{0:1.15,6:2.29,8:1.93,9:1.17,11:0.73,12:1.26,19:1.88,40:0.75,41:0.92,42:0.87,43:1.01,46:0.54,48:0.79,52:1.19,56:1.29,57:1.46,60:0.62,68:0.74,70:1.19,71:0.84,73:0.63,79:0.26,45:0.74}/*LV*/,IN={0:'Piano',6:'Harpsichord',8:'Celesta',9:'Glockenspiel',11:'Vibraphone',12:'Marimba',19:'Organ',40:'Violin',41:'Viola',42:'Cello',43:'Double bass',46:'Harp',48:'Strings',52:'Voices',56:'Trumpet',57:'Trombone',60:'Horn',68:'Oboe',70:'Bassoon',71:'Clarinet',73:'Flute',79:'Ocarina'},STF={arch:['First violin','Second violin','Viola','Cello'],dance:['Right hand','Left hand'],grow:['Right hand','Left hand'],crystal:['First voice, one color','First voice, the other color','Second voice, one color','Second voice, the other color'],blocks:['On top','In the middle','At the bottom'],birds:['The bird','The melody','The colors','The deep tones'],night:['High','In the middle','Deep']},CO=['#ffd21f','#5fe0a0','#7cc0ff','#ff7a6b'];
const IDEAS=[['Four tones close together','E2 F ^C2 D'],['A question','C E D2'],['A sigh and a leap','A, _B, E2 _E ^C'],['Three steps up','C2 D2 E2'],['Wide leaps','C c B, ^F _D ^A F2'],['An old bell','D3 A, C2 D2']];
const fresh=()=>({md:1,title:'',by:'',room:.3,vol:1,w:'arch',idea:'E2 F ^C2 D',o:{},z:{arch:3,dance:5,grow:4,crystal:2,blocks:6,birds:3,night:2},tr:0,q:{},sh:{}});let X=null,P=null,I=[],sel=null;const S_=()=>X.S,W_=()=>S_().w,opt=w=>({...opts(w),bpm:WAYS[w].bpm,...(S_().o[w]||{})}),u_=()=>60/P.bpm/48;
const parse=t=>{const l=[];let a=0;for(const e of abc(t.replace(/\|/g,' '),0)[0]||[]){if(e.p.length)l.push({k:key(e.p.at(-1)),d:clamp(Math.round(e.d/12)*12,12,192)});else if(l.length)l.at(-1).d=Math.min(192,l.at(-1).d+Math.round(e.d/12)*12)}if(l.length<3||l.length>7)throw Error('An idea has three to seven tones. Less is no idea, and more is already a melody.');if(new Set(l.map(n=>n.k%12)).size<2)throw Error('An idea needs at least two different tones.');return l};
const build=w=>make(w,I,{...opt(w)},S_().z[w],I[0].k+S_().tr),insts=w=>S_().q[w]||P0(w);const P0=w=>({arch:[40,40,41,42],dance:[0,0],grow:[0,0],crystal:[71,46,40,42],blocks:[68,48,43],birds:[73,48,0,0],night:[0,0,0]})[w];
/* ---- the staves ---- */
const SP=[[0,0],[0,1],[1,0],[2,-1],[2,0],[3,0],[3,1],[4,0],[5,-1],[5,0],[6,-1],[6,0]],spell=k=>{const[s,a]=SP[((k%12)+12)%12];return[Math.floor(k/12)-1,s,a]},TK={0:'ordinary',1:'pizz.',2:'trem.',6:'with a snap',9:'overtone',11:'plucked inside',12:'scraped',13:'whistled'};
function toQ(p){const bars=[];let T=0;const by=p.cl.map((_,st)=>p.N.filter(n=>n.st===st).sort((a,b)=>a.t-b.t)),ptr=p.cl.map(()=>0),was=p.cl.map(()=>0);for(const[m,b]of p.bars.entries()){const gr=[];if(p.gr){let a=0;for(const g of p.gr){gr.push(a);a+=g*24}}const G=t=>p.gr?gr.filter(x=>x<=t).length:p.free?Math.floor(t/48):b.den===8?Math.floor(t/72):Math.floor(t/48);const s=by.map((L,st)=>{const V=[];let a=T;const E=T+b.len;for(const n of L){if(n.t+n.d<=T)continue;if(n.t>=E)break;const x=Math.max(n.t,T),y=Math.min(n.t+n.d,E);if(x>a)V.push({d:x-a,p:[]});const e={d:y-x,p:n.k.map(spell),n,gr:G(x-T)};if(n.t<T)e.tb=1;if(n.t+n.d>E)e.tie=1;if(n.t>=T){if(n.sc)e.st=1;if(n.ac)e.ac=1;const k=n.tk===10||n.tk===6?0:n.tk||0;if(k!==was[st]){e.tx=TK[k];was[st]=k}}V.push(e);a=y}if(a<E)V.push({d:E-a,p:[]});return[V]});const pv=p.bars[m-1];bars.push({s,len:b.len,...(!p.free&&(!m||pv.num!==b.num||pv.den!==b.den)?{num:b.num,den:b.den}:{}),...(b.tx?{tx:b.tx}:{})});T+=b.len}
 const S=S_(),b=p.bars[0];return{t:S.title.trim()||WAYS[S.w].t,by:S.by.trim()||'',cl:p.cl,fifths:0,mode:'none',num:b.num||4,den:b.den||4,free:p.free,dash:p.free,beam:48,bpm:p.bpm,bars}}
/* ---- Csound ---- */
const ORC=`giGM   sfload "${GM}"                ; 128 instruments
gindx  = 0
while gindx < 128 do
 gip   sfpreset gindx, 0, giGM, gindx
 gindx = gindx+1
od

instr 63                             ; a player. p4 key, p5 loudness, p6 left and right, p7 instrument, p8 how it is played, p9 level
ihz    = cpsmidinn(p4)
if p8 == 11 then                     ; a string inside the piano, plucked with a finger
 asig  pluck 1, ihz, ihz, 0, 1
 asig  butterlp asig, limit(ihz*(3+6*p5), 400, 7000)
 ahit  butterbp rand:a(expon:a(.4, .02, .001)), 1500, 900
 asig  = (asig+ahit)*p5*.62*linseg:a(0, .002, 1, max(p3-.4, .01), 1, .39, 0)
elseif p8 == 12 then                 ; a fingernail on a string that is wound with copper
 ano   rand 1
 kmv   randi 1, 9
 a1    reson ano, ihz*(7+kmv), ihz*.5, 2
 a2    reson ano, ihz*(19+kmv*3), ihz*2, 2
 a3    reson ano, ihz*2, 3, 2
 asig  = (a1+a2*.6+a3*1.5)*p5*.3*linseg:a(0, p3*.45, 1, p3*.55, 0)
elseif p8 == 13 then                 ; somebody whistles
 kvb   = linseg:k(0, .3, 0, .4, .006, 1, .006)*poscil:k(1, 5.1)
 asig  = poscil:a(1, ihz*(1+kvb+expon:k(.03, .08, .0001)))+butterbp:a(rand:a(.35), ihz, ihz*.08)
 asig  = asig*p5*.3*linseg:a(0, .05, 1, max(p3-.15, .01), 1, .1, 0)
else
 iprog = (p7 >= 40 && p7 <= 48 && p7 != 46 ? (p8 == 1 || p8 == 6 ? 45 : (p8 == 2 ? 44 : p7)) : p7)
 ilev  = (iprog == 45 ? .95 : p9)
 if p8 == 9 && p7 < 40 then          ; an overtone of a piano string: the tone, an octave higher and thin
  asig = (poscil:a(expon:a(1, 2.6, .01), ihz*2)+poscil:a(expon:a(.25, 1.1, .01), ihz*4))*p5*.34*linseg:a(0, .003, 1, max(p3-.3, .01), 1, .29, 0)
 else
  aL, aR sfplay3 int(35+80*p5), int(p8 == 9 ? p4+12 : p4), 1, 1, iprog
  aenv = linseg:a(0, (iprog < 40 || iprog >= 45 && iprog <= 46 ? .002 : .03), 1, max(p3-.17, .01), 1, .14, 0)
  asig = (aL+aR)/65536*aenv*p5*ilev*4
  if p8 == 10 then                   ; with a mute
   asig butterlp asig, 1300
   asig = asig*1.2
  elseif p8 == 9 then
   asig butterlp asig, ihz*4.4
   asig = asig*.8
  elseif p8 == 6 then                ; the string hits the wood
   ahit butterbp rand:a(expon:a(.6*p5, .02, .001)), 1900, 1800
   asig = asig*1.3+ahit
  endif
 endif
endif
${OUT('p6')}
endin`;
let gm=null;const bank=()=>gm||=fetch('../samples/'+GM).then(r=>{if(!r.ok)throw Error('The instruments could not be loaded.');return r.arrayBuffer()}).then(b=>new Uint8Array(b)).catch(e=>{gm=null;throw e});
const GA={arch:1.3,dance:1.05,grow:1.45,crystal:1.8,blocks:1.05,birds:1.6,night:1.8},pan=(n,w)=>w==='arch'?[.2,.4,.6,.8][n.st]:w==='crystal'?[.25,.42,.6,.78][n.st]:w==='birds'&&!n.st?.75:clamp(.5+(n.k[0]-60)/120,.2,.8);
const rowN=(n,k,a,cut=0,w=W_(),u=u_())=>{const q=insts(w)[n.st],z=clamp(n.z,.05,1.2)*GA[w]/Math.sqrt(Math.max(1,n.k.length*.62)),d=n.d*u*(n.sc?.55:1)+(n.rg||.03);return`i 63 ${r3(a)} ${r3(Math.max(.09,d-cut))} ${k} ${r3(z)} ${r3(pan(n,w))} ${q} ${n.tk||0} ${LV[q]||1}`};
const evs=()=>{const u=u_();return P.N.flatMap((n,i)=>n.k.map((k,j)=>({id:i+'.'+j,s:n.t*u,d:n.d*u+(n.rg||0)+.1,n,k,row:(a,c)=>rowN(n,k,a,c||0)}))).sort((a,b)=>a.s-b.s)};
const SH=sheet({X:()=>X,Q:()=>{P=build(W_());return toQ(P)},inst:()=>[],size:()=>38,foot:'Dr.B\u2019s Csound Instrument Library',click:n=>why(n.e.n),done:()=>{info();X&&X.done()}});
const END=()=>P?P.bars.reduce((a,b)=>a+b.len,0)*u_()+(W_()==='night'?4:2):0;
const A={key:'drb-modern',ext:'md',name:'my-idea',film:'Csound by Design - Modern',empty:'There is no piece yet.',nums:[63],room:[.88,8000],w:1800,h:1000,fresh,events:()=>P?evs():[],end:END,live:()=>ORC,files:async()=>[[GM,(await bank()).slice()]],draw:t=>{SH.draw(t);if(C1.w)paint(C1.g,C1.w,C1.h,X.play||t>0?t:null)},paint:(g,w,h,t)=>paint(g,w,h,t),
 csd(){const S=S_(),E=evs();return CSD(S,{what:`${WAYS[S.w].t}, after ${WAYS[S.w].by}. Made with Csound by Design - Modern`,room:A.room,extra:`; The idea: ${S.idea}\n${P.facts.map(f=>'; '+f+'\n').join('')}`,orc:ORC,score:STF[S.w].map((t,st)=>{const x=E.filter(e=>e.n.st===st);let l=-1;return x.length?`; ---- ${t}\n`+x.map(e=>{const c=e.n.lb!==l?`   ; ${P.L[e.n.lb]}`:'';l=e.n.lb;return e.row(e.s)+c}).join('\n'):''}).filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(END()+3).toFixed(2)}   ; the room`})},stems:()=>{const c=evs().map(e=>[e.row(e.s),e.n.st]),M=new Map(c);return{names:STF[W_()],tag:l=>M.get(l.replace(/\s*;.*$/,'').trim())??-1}}};
/* ---- the picture: time can be a line, a bow, a circle or a spiral ---- */
const C1=canvas($('#pic'),()=>X&&P&&A.draw(X.now())),shape=()=>S_().sh[W_()]||{arch:'arch',night:'circle',birds:'spiral'}[W_()]||'line';let GEO=null;
function paint(g,w,h,t){g.fillStyle='#0b0e1a';g.fillRect(0,0,w,h);if(!P)return;const T=P.bars.reduce((a,b)=>a+b.len,0),K=P.N.flatMap(n=>n.k),lo=Math.min(...K)-2,hi=Math.max(...K)+2,sh=shape(),m=Math.min(w,h),cx=w/2,cy=sh==='arch'?h*.93:h/2,tt=t==null?null:t/u_();
 const pos=sh==='line'?(x,k)=>[w*.03+x/T*w*.94,h*.94-(k-lo)/(hi-lo)*h*.86]:sh==='arch'?(x,k)=>{const a=Math.PI*(1-x/T),R=Math.min(w*.47,h*.86),r=R*(.42+.58*(k-lo)/(hi-lo));return[cx+Math.cos(a)*r,cy-Math.sin(a)*r]}:sh==='circle'?(x,k)=>{const a=-Math.PI/2+2*Math.PI*x/T,r=m*(.13+.35*(k-lo)/(hi-lo));return[cx+Math.cos(a)*r,cy+Math.sin(a)*r]}:(x,k)=>{const N=2.6,f=x/T,a=-Math.PI/2+2*Math.PI*N*f,r=m*(.365-.27*f+.1*(k-lo)/(hi-lo));return[cx+Math.cos(a)*r*Math.min(1.35,w/h),cy+Math.sin(a)*r]};GEO={pos,T,w,h};
 /* five lines */g.strokeStyle='#ffffff1c';g.lineWidth=1;for(let i=0;i<5;i++){const k=lo+(hi-lo)*(i+.5)/5;g.beginPath();for(let q=0;q<=160;q++){const[x,y]=pos(T*q/160,k);g[q?'lineTo':'moveTo'](x,y)}g.stroke()}if(P.ax){g.strokeStyle='#ffffff77';g.setLineDash([6,6]);g.beginPath();for(let q=0;q<=80;q++){const[x,y]=pos(T*q/80,P.ax);g[q?'lineTo':'moveTo'](x,y)}g.stroke();g.setLineDash([])}
 const lw=clamp((sh==='line'?h*.86:m*.3)/(hi-lo)*.8,sh==='spiral'?2.6:4.6,13)*(sh==='spiral'?.8:1);g.lineCap='round';for(const n of P.N){const on=tt!=null&&tt>=n.t&&tt<n.t+n.d+(n.rg?Math.min(n.rg,1)/u_():0),e=n.t+Math.max(4,n.d*(n.sc?.5:.9)),sg=Math.max(1,Math.ceil((e-n.t)/12));g.strokeStyle=on?'#fff':CO[n.c];g.globalAlpha=on?1:(tt!=null&&n.t>tt?.5:1)*(.6+.4*Math.min(1,n.z));g.lineWidth=lw*(on?1.5:1)*(n===sel?1.7:1);for(const k of n.k){g.beginPath();for(let q=0;q<=sg;q++){const[x,y]=pos(n.t+(e-n.t)*q/sg,k);g[q?'lineTo':'moveTo'](x,y)}g.stroke();if(n.rg>1&&!on){const a0=g.globalAlpha;g.globalAlpha=a0*.22;g.beginPath();for(let q=0;q<=12;q++){const[x,y]=pos(Math.min(T,e+(n.rg/u_())*q/12),k);g[q?'lineTo':'moveTo'](x,y)}g.stroke();g.globalAlpha=a0}}}g.globalAlpha=1;
 if(tt!=null){g.strokeStyle='#ffffffcc';g.lineWidth=2;const a=pos(clamp(tt,0,T),lo-1),b=pos(clamp(tt,0,T),hi+1);g.beginPath();g.moveTo(...a);g.lineTo(...b);g.stroke()}g.font=`600 ${clamp(Math.round(h/34),12,21)}px Archivo,Arial`;g.textBaseline='alphabetic';g.textAlign='left';let x=14,y=clamp(Math.round(h/34),12,21)+8;P.C.forEach((c,i)=>{if(!c)return;const tw=g.measureText(c).width+24;if(x+tw>w){x=14;y+=clamp(h/30,16,26)}g.fillStyle=CO[i];g.fillText(c,x,y);x+=tw})}
$('#pic').onclick=e=>{if(!GEO)return;const[mx,my]=at($('#pic'),e);let b=null,d=26;for(const n of P.N)for(const k of n.k)for(const f of[0,.5,1]){const[x,y]=GEO.pos(n.t+n.d*f*.9,k),q=Math.hypot(x-mx,y-my);if(q<d){d=q;b=n}}if(!b)return;why(b);if(X.play)X.start(b.t*u_());else X.head=b.t*u_();A.draw(X.now())};
function why(n){if(!n)return;sel=n;$('#why').hidden=false;$('#why-h').textContent=n.k.map(nm).join(', ');$('#why-t').textContent=P.L[n.lb]+'.';if(!X.play)X.hear(()=>n.k.map(k=>rowN({...n,rg:Math.max(n.rg||0,.5)},k,0)).join('\n'),'')}
/* ---- the desk ---- */
const info=()=>{$('#n').textContent=`${P.N.reduce((a,n)=>a+n.k.length,0)} tones, ${mm(END())}`;$('#facts').innerHTML=P.facts.filter(Boolean).map(f=>`<li>${es(f)}</li>`).join('')};let u0=1,tm=0;const again=async rew=>{sel=null;$('#why').hidden=true;const p=X.play?X.now()/u0:null;if(rew&&X.play)X.halt(1);if(rew)X.head=0;try{await SH.refresh()}catch(e){say(e.message,1)}u0=u_();if(p!=null&&!rew){const s=p*u0;X.start(s<END()-2?s:0)}},ch=(f,rew)=>{X.keep();f();return again(rew)},soft=f=>{f();lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();again()},260)};
const lab=()=>{const w=W_(),o=opt(w);for(const x of WAYS[w].o)if(x.f){const e=$('#o-'+x.k+'-t');if(e)e.textContent=x.f(o[x.k])}$('#bpm-t').textContent=o.bpm;$('#tr-t').textContent=S_().tr>0?'+'+S_().tr:S_().tr};
A.show=()=>{const S=S_(),w=S.w,W=WAYS[w],o=opt(w);try{I=parse(S.idea)}catch{I=parse(S.idea='E2 F ^C2 D')}$$('#ways [data-w]').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.w===w)));$('#idea').value=S.idea;$('#wt').textContent=`${W.t}, after ${W.by}`;$$('[data-about]').forEach(e=>e.hidden=e.dataset.about!==w);
 $('#opts').innerHTML=W.o.map(x=>x.o?`<label>${x.t}<select id="o-${x.k}">${Object.entries(x.o).map(([k,t])=>`<option value="${k}"${String(o[x.k])===k?' selected':''}>${t}</option>`).join('')}</select></label>`:x.c?`<label class="ck"><input type="checkbox" id="o-${x.k}"${o[x.k]?' checked':''}> ${x.t}</label>`:`<label>${x.t} <span id="o-${x.k}-t"></span><input type="range" id="o-${x.k}" min="${x.a}" max="${x.b}" step="${x.s}" value="${o[x.k]}"></label>`).join('');
 for(const x of W.o){const e=$('#o-'+x.k),set=v=>{(S_().o[w]||={})[x.k]=v};if(x.o)e.onchange=()=>ch(()=>set(e.value));else if(x.c)e.onchange=()=>ch(()=>set(e.checked?1:0));else e.oninput=()=>soft(()=>set(+e.value))}
 $('#bpm').min=Math.round(W.bpm*.5);$('#bpm').max=Math.round(W.bpm*1.7);$('#bpm').value=o.bpm;$('#tr').value=S.tr;$('#shp').value=shape();const q=insts(w);$('#band').innerHTML=STF[w].map((t,i)=>`<label>${t}<select data-i="${i}">${Object.entries(IN).map(([k,n])=>`<option value="${k}"${+k===q[i]?' selected':''}>${n}</option>`).join('')}</select></label>`).join('');lab();return SH.refresh().then(()=>{u0=u_()})};
$('#band').onchange=e=>{const i=+e.target.dataset.i;X.keep();const w=W_();S_().q[w]=[...insts(w)];S_().q[w][i]=+e.target.value;if(X.play)X.play.l=evs().filter(q=>q.s>X.now()-.02||X.play.done.has(q.id));X.done()};
$('#ways').onclick=async e=>{const b=e.target.closest('[data-w]');if(!b)return;X.keep();if(X.play)X.halt(1);X.head=0;S_().w=b.dataset.w;sel=null;$('#why').hidden=true;await A.show();X.done();X.start(0)};$('#bpm').oninput=()=>soft(()=>{(S_().o[W_()]||={}).bpm=+$('#bpm').value});$('#tr').oninput=()=>soft(()=>S_().tr=+$('#tr').value);$('#shp').onchange=()=>{X.keep();S_().sh[W_()]=$('#shp').value;X.done()};
$('#dice').onclick=async()=>{const p=X.play;await ch(()=>S_().z[W_()]=1+Math.floor(Math.random()*99999),1);X.start(0)};
/* the idea */
const take=(t,quiet)=>{try{parse(t)}catch(e){say(e.message,1);return false}ch(()=>{S_().idea=t;I=parse(t)},1).then(()=>{$('#idea').value=t;if(!quiet)hearI()});return true},hearI=()=>{if(X.play)X.halt();let a=.05;const r=[];for(const n of I){r.push(`i 63 ${r3(a)} ${r3(n.d/48*.62+.25)} ${n.k} .9 .5 0 0 ${LV[0]||1}`);a+=n.d/48*.62}setTimeout(()=>X.hear(r.join('\n'),'This is the idea.'),20)};
$('#idea').onchange=()=>take($('#idea').value.trim());$('#id-h').onclick=hearI;$('#id-r').onclick=()=>{const N="C ^C D _E E F ^F G _A A _B B c ^c d _e e".split(' '),n=3+Math.floor(Math.random()*4);let i=3+Math.floor(Math.random()*9),l=[];for(let j=0;j<n;j++){l.push(N[i]+(Math.random()<.45?'2':Math.random()<.15?'3':''));let q;do q=i+Math.round((Math.random()-.5)*(Math.random()<.3?18:7));while(q===i||q<0||q>=N.length);i=q}take(l.join(' '))};$('#ideas').onchange=e=>{if(e.target.value)take(IDEAS[+e.target.value][1]);e.target.value=''};
let own=[];$('#keys').onclick=e=>{const b=e.target.closest('[data-k]');if(!b)return;if(own.length>=7)own=[];own.push(b.dataset.k);const k=+b.dataset.n;if(!X.play)X.hear(`i 63 0 .8 ${k} .9 .5 0 0 ${LV[0]||1}`,`${own.length} ${own.length===1?'tone':'tones'}: ${own.map(x=>x.replace(/^\^(.)/,'$1♯').replace(/^_(.)/,'$1♭')).join(' ')}. ${own.length<3?'Go on.':'Press “This is my idea”, or go on.'}`)};$('#id-k').onclick=()=>{if(own.length<3)return say('Play three to seven tones on the keys first.',1);if(take(own.map((x,i)=>x+(i%3===0||i===own.length-1?'2':'')).join(' ')))own=[]};
/* one idea, seven times */
$('#tour').onclick=()=>{if(X.play)X.halt();const L=[];let t=.1;const keep=P;for(const w in WAYS){P=build(w);const u=u_(),M=w==='night'?13:9;for(const n of P.N)if(n.t*u<M)for(const k of n.k)L.push([t+n.t*u,rowN({...n,d:Math.min(n.d,(M-n.t*u)/u),rg:Math.min(n.rg||0,1.5)},k,t+n.t*u,0,w,u)]);t+=M+1.6}P=keep;L.sort((a,b)=>a[0]-b[0]);X.hear(L.map(x=>x[1]).join('\n'),'');const ks=Object.keys(WAYS);let i=0,a=0;clearInterval(A.tour);const go=()=>{if(i>=ks.length||X.play){say('');return}const w=ks[i++];say(`${i}. ${WAYS[w].t}, after ${WAYS[w].by}`);A.tour=setTimeout(go,((w==='night'?13:9)+1.6)*1000)};A.tour=setTimeout(go,X.eng?350:2500)};$('#tour-x').onclick=()=>{clearTimeout(A.tour);if(X.play)X.halt();X.quiet();say('')};
const midi3=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(evs().map(e=>({s:e.s,d:e.n.d*u_(),key:e.k,loud:clamp(e.n.z,.1,1),ch:e.n.st})),P.bpm)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Each staff has a channel of its own, beginning with channel 1.`)};
$('#ideas').innerHTML='<option value="">Take one of ours</option>'+IDEAS.map(([t],i)=>`<option value="${i}">${t}</option>`).join('');
X=system(A);self.MD={X,A,SH,WAYS,get P(){return P},take,why};
(async()=>{SH.wire();$('#mid').onclick=midi3;await X.init();self.MD.ok=1})();
