/* A Csound Stroll Garden: nothing in it ever changes, only you walk. After thoughts by Toru Takemitsu about gardens. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,rnd,nm,es,system,CSD,OUT,canvas,at}from'./core.js';
const INK='#14162a',GOLD='#ffd21f',GW=100,GH=60;
/* what can stand in the garden: name, color, how often it speaks (seconds), how long it sounds, row */
const TY={stone:['A stone','#b9b4a6',13,5],water:['Water','#7cc0ff',2.6,1.6],tree:['A tree','#7fd08a',16,10],bamboo:['A bamboo pipe','#d8e08a',11,.8],birds:['A flock','#fff',18,5],bell:['A bell','#ffb36b',27,14],sand:['Raked sand','#e9d9b0',20,8],bench:['A bench','#d78f6a',0,0]},TK=Object.keys(TY),NUM={stone:1,water:2,tree:3,bamboo:4,birds:5,bell:6,sand:7};
const SCALES={five:['Five tones, like the black keys',[0,2,4,7,9]],jp:['Five tones with half-tones',[0,1,5,7,8]],shade:['Five tones, and their shadows',[0,2,4,7,9,1,6]],whole:['Whole tones',[0,2,4,6,8,10]],oct:['Half, whole, half, whole',[0,1,3,4,6,7,9,10]]};
const O=(t,x,y,n=0)=>({t,x,y,n}),G={flock:['Birds over Five Stones',{ob:[O('stone',18,16,0),O('stone',80,14,1),O('stone',86,46,2),O('stone',50,52,3),O('stone',14,44,4),O('birds',50,22,0),O('tree',34,32,1),O('tree',68,34,2),O('water',50,36,0),O('bell',87,31,0)],way:[[4,56],[16,38],[28,18],[48,12],[70,20],[74,40],[56,46],[36,44],[30,54]],home:54,sc:'five'}],
rain:['After the Rain',{ob:[O('water',20,20,0),O('water',36,40,2),O('water',56,18,4),O('water',78,36,1),O('bamboo',48,30,0),O('tree',66,50,3),O('stone',88,14,1),O('bench',50,38)],way:[[3,30],[20,30],[40,32],[52,38],[66,30],[82,24],[96,30]],home:57,sc:'shade',ma:1.1}],
stone:['Fifteen Stones',{ob:[[12,20],[17,24],[15,28],[30,42],[34,44],[46,18],[50,16],[52,21],[64,40],[67,44],[70,41],[82,18],[85,21],[88,46],[91,43]].map(([x,y],i)=>O('stone',x,y,i%7)).concat([O('sand',26,16,0),O('sand',58,30,2),O('sand',76,54,4)]),way:[[4,54],[24,55],[50,55],[74,55],[97,54]],home:50,sc:'jp',ma:1.7,sp:1.3,far:36}],
night:['The Garden at Night',{ob:[O('bell',50,30,0),O('bell',16,12,2),O('bamboo',80,20,1),O('bamboo',24,46,3),O('tree',62,48,0),O('tree',36,18,4),O('bench',50,20),O('bench',70,42)],way:[[4,8],[20,24],[40,22],[50,19],[64,24],[72,40],[58,52],[36,50],[10,54]],home:52,sc:'oct',ma:1.4,sp:1.8}],
child:['A Child Runs Through',{ob:[O('water',16,40,0),O('birds',30,16,1),O('bamboo',44,40,2),O('stone',56,18,3),O('water',68,44,4),O('birds',82,18,2),O('bell',92,48,0),O('tree',50,30,0)],way:[[2,50],[18,20],[28,48],[42,14],[52,50],[64,14],[76,50],[88,12],[97,40]],home:59,sc:'five',sp:6,ma:.55}]};
const fresh=()=>({sch:1,title:'',by:'',room:.5,vol:1,ob:[],way:[],home:54,sc:'five',ma:1,sp:2.2,far:34,rest:9,seed:3,on:{stone:1,water:1,tree:1,bamboo:1,birds:1,bell:1,sand:1},z:{stone:1,water:1,tree:1,bamboo:1,birds:1,bell:1,sand:1}});
let X=null,EV=[],WK=[],END=0,tool='way';const S=()=>X.S;
/* ---- the walk: a point for each tenth of a second ---- */
function walk(){const s=S();WK=[];if(s.way.length<2)return;const p=[],w=s.way;for(let i=0;i<w.length-1;i++){const a=w[Math.max(0,i-1)],b=w[i],c=w[i+1],d=w[Math.min(w.length-1,i+2)];for(let j=0;j<24;j++){const t=j/24,f=q=>.5*((2*b[q])+(-a[q]+c[q])*t+(2*a[q]-5*b[q]+4*c[q]-d[q])*t*t+(-a[q]+3*b[q]-3*c[q]+d[q])*t*t*t);p.push([f(0),f(1)])}}p.push(w.at(-1));
 const been=new Set;let x=p[0][0],y=p[0][1],i=1,h=0;for(let n=0;n<6000&&i<p.length;n++){let go=s.sp*.1;while(go>0&&i<p.length){const dx=p[i][0]-x,dy=p[i][1]-y,l=Math.hypot(dx,dy);if(l>.01)h=Math.atan2(dy,dx);if(l>go){x+=dx/l*go;y+=dy/l*go;go=0}else{x=p[i][0];y=p[i][1];go-=l;i++}}WK.push([x,y,h]);s.ob.forEach((o,k)=>{if(o.t==='bench'&&!been.has(k)&&Math.hypot(o.x-x,o.y-y)<5){been.add(k);for(let j=0;j<s.rest*10;j++)WK.push([x,y,h])}})}}
const where=t=>WK[clamp(Math.round(t*10),0,WK.length-1)]||[0,0,0];
function build(){const s=S();walk();EV=[];END=WK.length/10;const P=SCALES[s.sc][1],key=(n,o=0)=>s.home+12*o+P[n%P.length]+12*Math.floor(n/P.length);
 s.ob.forEach((o,k)=>{const[,,per,dur]=TY[o.t];if(!per||!s.on[o.t])return;const R=rnd(s.seed*100+k*7+1),step=per*s.ma;let t=R()*step*.8,j=0;while(t<END){const[x,y,h]=where(t),dx=o.x-x,dy=o.y-y,d=Math.hypot(dx,dy);if(d<s.far){const near=1-d/s.far,a=Math.atan2(dy,dx)-h,pan=d<1?.5:clamp(.5+.45*Math.sin(a)*Math.min(1,d/6),.05,.95),behind=Math.cos(a)<-.2?.75:1,add=(q,dt,key_,z=1,dd=dur)=>EV.push({k:o.t,s:r3(t+dt),d:r3(dd),z:r3(z*near**1.4*behind),key:key_,pan:r3(pan),br:r3(.25+.75*near),o:k,id:`${k}.${j}.${q}`});
  if(o.t==='tree')[0,2,4,6,o.n+1].forEach((n,q)=>add(q,q*.18,key(n+o.n,0),.8,dur*(1-.05*q)));else if(o.t==='birds'){const n=7+Math.floor(R()*4),top=P.length*2+o.n;for(let q=0;q<n;q++)add(q,q*q*.035+q*.13,key(Math.max(0,top-q-(q%3===2?-1:0)),0),.5+.5*q/n,1.2+q*.12)}else if(o.t==='water'){add(0,0,key(o.n+P.length+Math.floor(R()*3),1));if(R()>.6)add(1,.16+R()*.2,key(o.n+P.length+1,1),.6)}else if(o.t==='stone')add(0,0,key(o.n,-1)-(o.n>3?12:0));else if(o.t==='bamboo'){add(0,0,key(o.n,1));add(1,.13,key(o.n,1)-1,.35)}else if(o.t==='bell')add(0,0,key(o.n,0)-12);else add(0,0,key(o.n,1))}
   t+=step*(o.t==='bamboo'?1:.75+.5*R());j++}});EV.sort((a,b)=>a.s-b.s)}
const hz=k=>r3(440*2**((k-69)/12)),V={stone:.55,water:.62,tree:.26,bamboo:.5,birds:.55,bell:.62,sand:.85},NA={stone:'The stones',water:'The water',tree:'The trees',bamboo:'The bamboo pipes',birds:'The flocks',bell:'The bells',sand:'The sand'};
const row=(e,a,c=0)=>`i ${NUM[e.k]} ${r3(a)} ${r3(Math.max(.1,e.d-c))} ${r3(e.z*V[e.k]*S().z[e.k])} ${hz(e.key)} ${e.pan} ${e.br}`;
/* p4 how loud, p5 how high, p6 from where, p7 how near: what is far away is also darker */
const ORC=ks=>[`instr 1                              ; a stone: something heavy is touched, and the ground answers
aenv   expon 1, p3, .001
asig   = poscil(p4, p5)*aenv+poscil(p4*.5, p5*2.31)*aenv*aenv+poscil(p4*.3, p5*3.87)*aenv^4
anoi   butterbp rand:a(p4), 300+900*p7, 400
asig   = (asig+anoi*expon:a(1, .07, .001)*2)*linseg:a(0, .004, 1, p3-.02, 1, .016, 0)
${OUT('p6')}
endin`,`instr 2                              ; a drop falls into a jar that is buried in the ground
kcps   expon p5*.86, .05, p5
asig   poscil p4, kcps
asig   = asig*expon:a(1, .5, .001)+poscil(p4*.35, p5*2.76)*expon:a(1, .2, .001)
asig   = asig*linseg:a(0, .002, 1, p3-.01, 1, .008, 0)
${OUT('p6')}
endin`,`instr 3                              ; a tree: strings, and the wind in them
kwnd   = .7+.3*rspline:k(-1, 1, .2, .7)
asig   = vco2(p4*.5, p5*(1+.002*rnd(1)))+vco2(p4*.5, p5*1.004)+vco2(p4*.4, p5*.998, 12)
asig   butterlp asig, (300+p5*3*p7)*kwnd
asig   = asig*kwnd*linseg:a(0, p3*.35, 1, p3*.2, .8, p3*.45, 0)
${OUT('p6')}
endin`,`instr 4                              ; a bamboo pipe fills with water, tips over, and knocks on a stone
aexc   = mpulse:a(p4*9, 0)+rand:a(p4)*expon:a(1, .012, .001)
asig   = reson:a(aexc, p5, p5*.06, 2)+reson:a(aexc, p5*2.9, p5*.1, 2)*.4
asig   dcblock2 asig
asig   = asig*linseg:a(1, p3-.05, 1, .05, 0)
${OUT('p6')}
endin`,`instr 5                              ; a flock comes down: each bird is one short tone
asig   = poscil(p4, p5*(1+.004*poscil:k(1, 5.5)))+poscil(p4*.3*p7, p5*3)+poscil(p4*.2, p5*2)
abr    butterbp pinker(), p5*2, p5
asig   = (asig+abr*p4*.5)*linseg:a(0, .05, 1, p3*.3, .5, p3*.7-.06, 0, .01, 0)
${OUT('p6')}
endin`,`instr 6                              ; a bell that needs a long time
asig   = 0
aenv   expon 1, p3, .002
amod   poscil p5*1.41*1.6*p7, p5*1.41
asig   = (poscil(p4*.6, p5+amod*aenv*aenv)+poscil(p4*.5, p5*.5)+poscil(p4*.45, p5*.503)+poscil(p4*.25, p5*2.74)*aenv)*aenv
asig   = asig*linseg:a(0, .008, 1, p3-.1, 1, .092, 0)
${OUT('p6')}
endin`,`instr 7                              ; raked sand: a breath that almost finds a tone
kcps   = p5*(1+.03*rspline:k(-1, 1, .3, 1.5))
asig   butterbp pinker(), kcps, kcps*(.04+.5*(1-linseg:k(0, p3*.5, 1, p3*.5, 0)))
asig   = (asig*3+poscil(.12, kcps)*linseg:k(0, p3*.5, 1, p3*.5, 0))*p4*linseg:a(0, p3*.3, 1, p3*.2, .8, p3*.5, 0)
${OUT('p6')}
endin`].filter((_,i)=>!ks||ks.includes(Object.keys(NUM)[i])).join('\n\n').replace('asig   = 0\naenv   expon 1, p3, .002','aenv   expon 1, p3, .002');
const A={key:'drb-stroll',ext:'gar',name:'my-garden',film:'A Csound Stroll Garden',empty:'Nothing speaks on this way. Put something into the garden, or walk nearer to it.',nums:[1,2,3,4,5,6,7],ctl:['room','vol'],room:[.9,6500],w:2000,h:1200,fresh,events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+6,live:()=>ORC(),
 csd(){const s=S(),k=Object.keys(NUM).filter(k=>EV.some(e=>e.k===k));return CSD(s,{what:'Made with A Csound Stroll Garden',room:A.room,extra:'; Each thing in the garden has its own clock, and it never changes. What changes is how near you are.\n',orc:ORC(k),score:k.map(q=>`; ---- ${NA[q]}\n`+EV.filter(e=>e.k===q).map(e=>row(e,e.s)).join('\n')).join('\n\n')+`\n\ni 90 0 ${r3(END+12)}`})},
 stems(){const N=Object.keys(NUM).filter(k=>EV.some(e=>e.k===k));return{names:N.map(k=>NA[k]),tag:(l,h)=>N.findIndex(k=>h.startsWith(`; ---- ${NA[k]}`))}},
 show(){build();panel()},draw(t){if(cv.w)garden(cv.g,cv.w,cv.h,t);if(tl.w)score(t)},paint:(g,w,h,t)=>garden(g,w,h,t??0,1)};
/* ---- the garden from above ---- */
function thing(g,o,x,y,u,hot){const c=TY[o.t][1];g.save();g.translate(x,y);if(hot>0){g.fillStyle=c;g.globalAlpha=.16*hot;g.beginPath();g.arc(0,0,u*(4+7*(1-hot)),0,7);g.fill();g.globalAlpha=1}g.fillStyle=g.strokeStyle=c;g.lineWidth=Math.max(1.4,u*.28);g.lineCap='round';
 if(o.t==='stone'){g.beginPath();g.ellipse(0,0,u*(2+o.n*.12),u*(1.4+o.n*.08),o.n,0,7);g.fill()}else if(o.t==='water'){for(const r of[1,2,3]){g.globalAlpha=1-.25*r;g.beginPath();g.arc(0,0,u*r*.85,0,7);g.stroke()}}else if(o.t==='tree'){for(let i=0;i<7;i++){g.globalAlpha=.55;g.beginPath();g.arc(Math.cos(i*.9+o.n)*u*1.5,Math.sin(i*.9+o.n)*u*1.5,u*1.5,0,7);g.fill()}}else if(o.t==='bamboo'){g.lineWidth=u*.9;g.beginPath();g.moveTo(-u*2.2,u*1.2);g.lineTo(u*2,-u*1.2);g.stroke();g.lineWidth=u*.25;g.beginPath();g.arc(0,0,u*.5,0,7);g.stroke()}else if(o.t==='birds'){for(let i=0;i<5;i++){const a=(i-2)*u*1.4,b=Math.abs(i-2)*u*.9-u;g.beginPath();g.moveTo(a-u*.7,b-u*.4);g.lineTo(a,b);g.lineTo(a+u*.7,b-u*.4);g.stroke()}}else if(o.t==='bell'){g.beginPath();g.arc(0,0,u*1.9,0,7);g.stroke();g.beginPath();g.arc(0,0,u*.8,0,7);g.fill()}else if(o.t==='sand'){for(let i=-2;i<3;i++){g.globalAlpha=.8;g.beginPath();g.moveTo(-u*4,i*u);g.bezierCurveTo(-u*2,i*u-u*.6,u*2,i*u+u*.6,u*4,i*u);g.stroke()}}else{g.fillRect(-u*1.8,-u*.6,u*3.6,u*1.2)}g.restore()}
function garden(g,w,h,t,plain){const s=S(),u=w/GW,v=h/GH,m=Math.min(u,v);g.fillStyle='#17251f';g.fillRect(0,0,w,h);if(s.way.length>1&&WK.length){g.strokeStyle='#ffffff38';g.lineWidth=m*1.6;g.lineCap=g.lineJoin='round';g.beginPath();for(let i=0;i<WK.length;i+=4){const[x,y]=WK[i];i?g.lineTo(x*u,y*v):g.moveTo(x*u,y*v)}g.stroke();g.strokeStyle=GOLD;g.lineWidth=m*.5;g.beginPath();const n=Math.floor(t*10);for(let i=0;i<=Math.min(n,WK.length-1);i+=2){const[x,y]=WK[i];i?g.lineTo(x*u,y*v):g.moveTo(x*u,y*v)}g.stroke()}
 const hot={};if(X.play||plain)for(const e of EV){if(e.s>t)break;const a=(t-e.s)/Math.min(3,e.d);if(a<1)hot[e.o]=Math.max(hot[e.o]||0,(1-a))}s.ob.forEach((o,k)=>thing(g,o,o.x*u,o.y*v,m,hot[k]||0));
 if(WK.length){const[x,y,a]=where(t);g.strokeStyle='#ffffff30';g.lineWidth=1.5;g.setLineDash([5,7]);g.beginPath();g.ellipse(x*u,y*v,s.far*u,s.far*v,0,0,7);g.stroke();g.setLineDash([]);g.save();g.translate(x*u,y*v);g.rotate(Math.atan2(Math.sin(a)*v,Math.cos(a)*u));g.fillStyle=GOLD;g.beginPath();g.arc(0,0,m*1.1,0,7);g.fill();g.beginPath();g.moveTo(m*2.2,0);g.lineTo(m*.7,-m*.9);g.lineTo(m*.7,m*.9);g.fill();g.restore()}else{g.fillStyle='#fff';g.font='700 17px Archivo,Arial';g.textAlign='left';g.fillText('Draw a way through the garden.',16,30)}}
function score(t){const g=tl.g,w=tl.w,h=tl.h,K=Object.keys(NUM),rh=h/7,T=END+6,x=q=>8+q/T*(w-16);g.fillStyle=INK;g.fillRect(0,0,w,h);K.forEach((k,i)=>{g.fillStyle='#ffffff14';if(i%2)g.fillRect(0,i*rh,w,rh);g.fillStyle=TY[k][1];g.font='600 12px Archivo,Arial';g.textAlign='left';g.globalAlpha=.9;g.fillText(NA[k],8,i*rh+13);g.globalAlpha=1});for(const e of EV){const i=K.indexOf(e.k);g.globalAlpha=Math.min(1,.2+e.z);g.fillStyle=t>=e.s&&t<e.s+e.d&&X.play?'#fff':TY[e.k][1];const y=i*rh+rh*.5+((60-e.key)%12)/12*rh*.25;g.fillRect(x(e.s),y,Math.max(2,x(e.s+e.d)-x(e.s)),Math.max(2,2+4*e.z))}g.globalAlpha=1;g.fillStyle=GOLD;g.fillRect(x(clamp(t,0,T))-1,0,3,h)}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now())),tl=canvas($('#tl'),()=>X&&score(X.now()));X=system(A);
const go=()=>{build();if(X.play){const P=X.play,t=X.now();P.l=A.events();P.done=new Set(P.l.filter(e=>e.s<t+.02).map(e=>e.id))}X.done();panel();A.draw(X.now())},ch=f=>{X.keep();f();go()},ID=['ma','sp','far','rest'];
function panel(){const s=S();for(const k of[...ID,'home','sc'])$('#'+k).value=s[k];for(const k in NUM){$('#on-'+k).checked=!!s.on[k];$('#z-'+k).value=s.z[k]}const so=EV.filter(e=>e.k!=='sand').map(e=>[e.s,e.s+Math.min(e.d,2.5)]).sort((a,b)=>a[0]-b[0]);let q=0,l=0;for(const[a,b]of so){if(a>l)q+=a-l;l=Math.max(l,b)}q+=Math.max(0,END-l);$('#t1').textContent=s.ob.length?`${s.ob.filter(o=>o.t!=='bench').length} things${s.ob.some(o=>o.t==="bench")?", and somewhere to sit":""}. The walk takes ${mm(END)}. For ${Math.round(100*q/(END||1))} percent of the time, nothing new begins.`:'The garden is empty.'}
for(const k of ID){$('#'+k).onpointerdown=()=>X.keep();$('#'+k).oninput=e=>{S()[k]=+e.target.value;go()}}$('#home').onchange=e=>ch(()=>S().home=+e.target.value);$('#sc').onchange=e=>ch(()=>S().sc=e.target.value);
for(const k in NUM){$('#on-'+k).onchange=e=>ch(()=>S().on[k]=e.target.checked?1:0);$('#z-'+k).onpointerdown=()=>X.keep();$('#z-'+k).oninput=e=>{S().z[k]=+e.target.value;X.done()}}
/* hands in the garden */
const pick=k=>{tool=k;$$('#tools button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.t===k));say({way:'Draw a way with the finger. Where it begins, you go in.',move:'Take hold of a thing, and carry it somewhere else.',off:'Touch a thing, and it is gone.'}[k]||`Touch the garden where ${TY[k][0].replace(/^A /,'the ').toLowerCase()} should be.`)};$('#tools').onclick=e=>{const k=e.target.closest('[data-t]')?.dataset.t;if(k)pick(k)};
let drag=null;const pt=e=>{const[x,y]=at($('#cv'),e);return[r3(clamp(x/cv.w*GW,1,GW-1)),r3(clamp(y/cv.h*GH,1,GH-1))]},near=([x,y])=>{let b=-1,d=5;S().ob.forEach((o,i)=>{const q=Math.hypot(o.x-x,o.y-y);if(q<d){d=q;b=i}});return b};
$('#cv').onpointerdown=e=>{e.preventDefault();const p=pt(e),k=near(p);$('#cv').setPointerCapture?.(e.pointerId);if(tool==='way'){X.keep();S().way=[p];drag=['way'];WK=[];A.draw(X.now())}else if(tool==='off'){if(k>=0)ch(()=>S().ob.splice(k,1))}else if(k>=0){X.keep();drag=['ob',k]}else if(tool!=='move'){if(S().ob.length>=40)return say('Forty things are enough for one garden.');ch(()=>S().ob.push(O(tool,...p,S().ob.filter(o=>o.t===tool).length%5)));drag=['ob',S().ob.length-1]}};
$('#cv').onpointermove=e=>{if(!drag)return;const p=pt(e);if(drag[0]==='way'){const l=S().way.at(-1);if(Math.hypot(p[0]-l[0],p[1]-l[1])>3.5&&S().way.length<160){S().way.push(p);walk();A.draw(X.now())}}else{const o=S().ob[drag[1]];o.x=p[0];o.y=p[1];A.draw(X.now())}};$('#cv').onpointerup=$('#cv').onpointercancel=()=>{if(!drag)return;const w=drag[0]==='way';drag=null;go();if(w)say(S().way.length<3?'This way is very short. Draw a longer one.':`Your way takes ${mm(END)}. Press Play.`)};
$('#tl').onpointerdown=e=>{const[x]=at($('#tl'),e),t=clamp((x-8)/(tl.w-16),0,1)*(END+6);X.head=t;X.play?X.start(t):A.draw(t)};
$('#back').onclick=()=>ch(()=>S().way.reverse());$('#empty').onclick=()=>ch(()=>{S().ob=[];say('An empty garden. Begin with one single stone.')});
const load=k=>{const by=S().by;X.S={...fresh(),...structuredClone(G[k][1]),title:G[k][0],by}};$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;X.keep();if(X.play)X.halt(1);load(k);X.head=0;X.all();X.start(0)};
$('#deal').onclick=()=>{const r=rnd(Date.now()%1e6),p=l=>l[Math.floor(r()*l.length)];if(X.play)X.halt(1);ch(()=>{const s=S(),ob=[];for(let i=0;i<7+r()*6;i++)for(let j=0;j<30;j++){const x=r3(8+r()*84),y=r3(7+r()*46);if(ob.every(o=>Math.hypot(o.x-x,o.y-y)>11)){ob.push(O(p(['stone','stone','water','tree','tree','bamboo','birds','bell','sand','bench']),x,y,Math.floor(r()*5)));break}}const way=[[3,r3(8+r()*44)]];for(let x=14;x<98;x+=10+r()*8)way.push([r3(x),r3(7+r()*46)]);Object.assign(s,{ob,way,home:50+Math.floor(r()*9),sc:p(Object.keys(SCALES)),ma:r3(.8+r()*.8),sp:r3(1.6+r()*1.8),far:r3(26+r()*14),title:'',seed:Math.floor(r()*99)})});X.head=0;X.all();X.start(0)};
/* the tour */
const ST=[['There is only one stone here, and somebody walks past it. It always speaks in the same way. But listen to how it comes near, and goes away.',()=>({ob:[O('stone',50,24,1)],way:[[4,44],[50,36],[96,44]],ma:.35,sp:4})],['Now there is a jar into which water drops, and a bamboo pipe. Each has its own clock. They do not know of each other.',()=>({ob:[O('water',34,20,0),O('bamboo',66,22,1)],way:[[4,40],[50,30],[96,40]],ma:.7,sp:3.6})],['A tree, and a flock that comes down to it. Five tones are enough for both.',()=>({ob:[O('tree',50,26,0),O('birds',44,20,1)],way:[[6,50],[40,36],[62,32],[94,50]],ma:.6,sp:3})],['The whole garden. Nothing in it changes. What you hear as a melody is your way.',()=>G.flock[1]],['And now the same garden, walked backwards. Is it the same piece?',()=>({...structuredClone(G.flock[1]),way:[...G.flock[1].way].reverse()})]];let sp=0;
const tour=()=>{$('#tour').hidden=false;$('#tt').textContent=`${sp+1} of ${ST.length}. ${ST[sp][0]}`;$('#tb').classList.toggle('off',!sp);$('#tn').textContent=sp===ST.length-1?'Done':'Next step';if(X.play)X.halt(1);X.keep();const by=S().by;X.S={...fresh(),...structuredClone(ST[sp][1]()),by};X.head=0;X.all();X.start(0)};$('#lead').onclick=()=>{sp=0;tour()};$('#tn').onclick=()=>{if(sp===ST.length-1)return $('#tour').hidden=true;sp++;tour()};$('#tb').onclick=()=>{if(sp){sp--;tour()}};
self.GAR={X,A,get EV(){return EV},get END(){return END},get WK(){return WK}};load('flock');X.init().then(()=>{build();X.all();self.GAR.ok=1});
