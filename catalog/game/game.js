/* Csound Game: a duel of two orchestras, a dilemma for two, a village, and a pack of cards. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,dl,system,CSD,canvas,at,OUT}from'./core.js';import*as K from'./keys.js';import{follow}from'./follow.js';import{midi}from'./voice.js';import*as G from'./rules.js';
const TAC=['Grains','Held','Slides','Drums','Winds','Silence'],TC=['#ffd21f','#7cc0ff','#5fe0a0','#ff7a6b','#d9a5ff','#8a93b8'],MX=[[-3,-1,-3,3,2,2],[-2,-1,-1,-3,2,4],[4,-1,-1,0,-3,2],[0,-1,2,-3,0,2],[-2,3,-1,0,-3,-3],[4,-2,3,1,2,-4]];
const SC={dorian:['Dorian',[0,2,3,5,7,9,10]],minor:['Minor',[0,2,3,5,7,8,10]],major:['Major',[0,2,4,5,7,9,11]],lydian:['Lydian',[0,2,4,6,7,9,11]],penta:['Pentatonic',[0,2,4,7,9]],hira:['Hirajoshi',[0,2,3,7,8]],whole:['Whole tones',[0,2,4,6,8,10]]};
const CARD={in:['Everybody','All of you come in.'],out:['Out','Everybody stops, and leaves the room to the echo.'],swap:['Change places','Who was playing stops, and who was silent plays.'],duo:['Two alone','Two of you, by chance. The others listen.'],trade:['Trade','Two of you take turns.'],round:['Around the circle','One tone each, one after the other.'],copy:['Like him','One leads, and all the others play what he plays.'],long:['Long tones','Hold it.'],dots:['Dots','Short, and far apart.'],loud:['Loud',''],soft:['Soft',''],key:['Another key','A fourth higher.'],keepa:['Remember this','The prompter takes a picture of who plays what.'],backa:['As it was','Back to the picture.'],revolt:['Revolt','One of you does not look at the cards anymore, for a while.']},CK=Object.keys(CARD);
const VK=['vibes','marimba','harp','rhodes','celesta','model','organ','musicbox'],fresh=()=>({gm:1,title:'',by:'',room:.35,vol:1,m:'duel',seed:7,sc:'dorian',base:50,M:structuredClone(MX),x:'min',y:'learn',D:7,rn:24,hand:{},bell:1,qa:{k:'vibes'},qb:{k:'model'},a:'tft',b:'joss',noise:.03,P:{...G.PAY},T:1.1,N:80,bet:{},bet2:{},gen:64,vt:1.2,start:{},qv:{k:'marimba'},bpm:112,beats:480,auto:1,cards:[],V:VK.map(k=>({k}))});
let X=null,EV=[],R=null,W=null,TB=null;const S_=()=>X.S,deg=(i,b)=>{const s=SC[S_().sc][1],n=s.length;return b+12*Math.floor(i/n)+s[((i%n)+n)%n]};
const own=(id,s,d,n,...p)=>({id,s:r3(s),d:r3(d),n,p:p.map(r3)}),key=(id,s,d,q,k,z,pan)=>({id,s:r3(s),d:r3(d),q,key:clamp(Math.round(k),21,112),z:r3(clamp(z,.03,1)),pan:r3(pan)});
/* ---- 1. the duel. Each of the six is composed new for each round, by chance, within its nature ---- */
function sound(t,D,side,i,E){const r=G.rng(S_().seed,'snd',side,i),pan=()=>clamp((side?.8:.2)+(r()-.5)*.3,0,1),c=side?64:52,id=k=>`${side}.${i}.${k}`,ex=a=>-Math.log(1-r())*a;let k=0;
 if(t===0){let s=ex(.1);while(s<D-.1){E.push(own(id(k++),i*D+s,.35,25,c+Math.round((r()+r()-1)*22),.23+r()*.35,pan()));s+=ex(.105)}}
 if(t===1){const n=6,b=c-9+Math.floor(r()*8),up=[0,1,3,7,8,13,14];for(let q=0;q<n;q++){const s=r()*.9;E.push(own(id(k++),i*D+s,D-s+.5,26,b+up[q]+(r()<.5?0:12),.36,pan(),r()<.4?6+r()*3:0))}}
 if(t===2){for(let q=0;q<7;q++){const s=r()*D*.35,a=c-14+r()*34,z=c-14+r()*34;E.push(own(id(k++),i*D+s,D-s-.1+r()*.4,27,a,.32,pan(),z))}}
 if(t===3){const v=[.17,.23,.31].map(x=>x*(.8+r()*.5));v.forEach((g,q)=>{let s=r()*g;const p=(side?58:46)+q*9+Math.floor(r()*4);while(s<D-.15){if(r()<.72)E.push(own(id(k++),i*D+s,.3,28,p,.22+r()*.42*(.5+.5*Math.sin(s/D*Math.PI)),pan()));s+=g}})}
 if(t===4){for(let q=0;q<4;q++){const p=c+2+q*5+Math.floor(r()*4);let s=ex(.5);while(s<D-.25){const d=Math.min(D-s,.12+ex(.55)),z=p+Math.floor(r()*9)-4;E.push(own(id(k++),i*D+s,d,29,z,.28+r()*.3,pan()));s+=d+ex(.35)}}}}
function duel(){const S=S_();R=G.duel(S.M,S.x,S.y,S.rn,S.seed,S.hand);const E=[];R.R.forEach((o,i)=>{sound(o.x,S.D,0,i,E);sound(o.y,S.D,1,i,E);if(S.bell&&o.v)for(let q=0;q<Math.abs(o.v);q++)E.push(own(`p.${i}.${q}`,(i+1)*S.D-.9+q*.13,1.5,30,(o.v>0?74:81)+[0,2,5,7,9][q],.3,o.v>0?.15:.85))});return E}
/* ---- 2. the dilemma. Only when both are together does the harmony go on ---- */
const CH=[0,3,4,5,2,3,1,4];function duet(){const S=S_(),E=[],T=S.T;R=G.dilemma(S.a,S.b,S.N,S.seed,S.noise,S.P,S.bet);let ch=0,st=0,ba=0;R.forEach((o,i)=>{const t=i*T,root=CH[ch%CH.length],r=G.rng(S.seed,'d',i),tn=j=>root+[0,2,4,7,9,11,14][j],A=(k,s,d,p,z)=>E.push(key(`a.${i}.${k}`,t+s,d,'qa',p,z,.28)),B=(k,s,d,p,z)=>E.push(key(`b.${i}.${k}`,t+s,d,'qb',p,z,.72)),hi=S.base+12,lo=S.base;o.ch=ch;o.st=st;
  if(o.x&&o.y){const n=st<1?1:st<4?2:4;for(let k=0;k<n;k++){A(k,k*T/n,T/n*1.5,deg(tn([2,3,1,4][(k+i)%4]),hi),.55+.15*(k===0));B(k,(k+(n>1&&st>7?.5:0))*T/n,T/n*1.6,deg(tn([0,2,1,3][(k+i)%4]),lo),.5)}if(st>11&&i%2)A('x',T*.75,T*.6,deg(tn(5),hi),.4);E.push(own(`g.${i}`,t,T+.9,26,deg(root,S.base-12),.2,.4,0),own(`h.${i}`,t,T+.9,26,deg(root+4,S.base-12),.16,.6,0));st++;ba=0;if(st%2===0)ch++}
  else if(o.x!==o.y){st=0;ba=0;const me=o.x?B:A,ot=o.x?A:B,v=deg(tn(1),o.x?hi:lo),w=[1,6,11,13][Math.floor(r()*4)],p=v+w+(o.x?-12:0);ot(0,0,T*.9,v,.28);[0,T/3,T*2/3].forEach((s,k)=>me(k,Math.max(-t,s-(k?0:T*.07)),T*.2,p,.95-k*.08));E.push(own(`g.${i}`,t,T,26,deg(root,S.base-12),.13,.5,0))}
  else{st=0;ba++;const v=deg(root,lo)+Math.floor(r()*3);const q=Math.max(.22,1-ba/22),z=.8*(.45+.55*q),f=Math.min(12,Math.floor(ba/5));for(let k=0;k<4;k++){if(r()<.88*q)A(k,k*T/4,T*(.12+.5*(1-q)),v+13+(k===2?6:0)-f,z);if(r()<.88*q)B(k,k*T/4+T/8,T*(.12+.5*(1-q)),v+(k===1?-6:0)-f,z)}}});return E}
/* ---- 3. the village ---- */
const table=()=>{const S=S_(),k=S.noise+JSON.stringify(S.P);if(TB?.k!==k)TB={k,T:G.tournament(S.noise,S.P)};return TB.T};
function village(){const S=S_(),E=[],T=S.vt;R=G.village(table(),S.gen,S.start);R.forEach((p,g)=>{const root=CH[Math.floor(g/8)%CH.length];p.forEach((v,i)=>{if(v<.012)return;const n=clamp(Math.round(v*13),1,8),ph=G.rng(S.seed,'v',i)()*8|0,z=.25+.6*Math.sqrt(v);for(let k=0;k<8;k++)if(((k+ph+i*3)*n)%8<n)E.push(key(`${i}.${g}.${k}`,(g+k/8)*T,T/5+v*T*.5,'qv',deg(root+[0,2,4,5,7,9,11,12,14,16][i]+(k%4===2&&v>.3?2:0),S.base-5),.85*z*(k?.8:1),.12+i*.084))});E.push(own(`g.${g}`,g*T,T+.8,26,deg(root,S.base-12),.17,.5,0))});return E}
/* ---- 4. the cards ---- */
function deal(){const S=S_(),r=G.rng(S.seed,'deal'),L=[[0,'in']];if(!S.auto)return S.cards.length?S.cards.slice().sort((a,b)=>a[0]-b[0]):L;let b=0,la='in';for(let i=0;b<S.beats-40;i++){b+=8*(1+Math.floor(r()*r()*5));let k;do k=CK[Math.floor(r()*CK.length)];while(k===la||(k==='out'&&la!=='loud'&&r()<.6)||(k==='backa'&&!L.some(c=>c[1]==='keepa')));L.push([b,k]);la=k;if(k==='out'){b+=4;L.push([b,['in','duo','swap','round'][Math.floor(r()*4)]])}}L.push([S.beats-24,'long'],[S.beats-8,'out']);return L.concat(S.cards).sort((a,b)=>a[0]-b[0])}
function cards(){const S=S_(),E=[],T=30/S.bpm,L=deal(),st={on:Array(8).fill(1),how:'free',dyn:.6,two:[0,1],led:0,k:0,rev:-1,ru:0,ph:0},snap=()=>JSON.parse(JSON.stringify(st));let mem=null,c=0;R={L,H:[]};
 for(let b=0;b<S.beats;b++){while(c<L.length&&L[c][0]<=b){const k=L[c][1],r=G.rng(S.seed,'c',c,k),two=()=>{const a=Math.floor(r()*8);return[a,(a+1+Math.floor(r()*7))%8]};st.ph++;if(k==='in'){st.on.fill(1);st.how='free'}if(k==='out')st.on.fill(0);if(k==='swap'){st.on=st.on.map(v=>v?0:1);if(!st.on.includes(1))st.on=st.on.map((_,i)=>i%2);if(!st.on.includes(0))st.on=st.on.map((_,i)=>i%2);st.how=st.how==='trade'||st.how==='round'?'free':st.how}if(k==='duo'||k==='trade'){st.two=two();st.on.fill(0);st.two.forEach(i=>st.on[i]=1);st.how=k==='duo'?'free':'trade'}if(k==='round'||k==='copy'||k==='long'||k==='dots'){st.how=k;if(!st.on.includes(1)||k==='round')st.on.fill(1);if(k==='copy'){st.led=Math.floor(r()*8);st.on.fill(1)}}if(k==='loud')st.dyn=.95;if(k==='soft')st.dyn=.32;if(k==='key')st.k=(st.k+5)%12;if(k==='keepa')mem=snap();if(k==='backa'&&mem){const q=mem;Object.assign(st,JSON.parse(JSON.stringify(q)))}if(k==='revolt'){st.rev=Math.floor(r()*8);st.ru=b+48}c++}
  if(b>=st.ru)st.rev=-1;R.H.push({on:st.on.slice(),how:st.how,rev:st.rev,led:st.led,two:st.two,dyn:st.dyn,k:st.k,hit:[]});const bar=Math.floor(b/16),root=CH[bar%8],h=R.H[b];
  for(let p=0;p<8;p++){const re=p===st.rev,how=re?(st.how==='long'?'dots':'free'):st.how,s8=b%8;if(!st.on[p]&&!re)continue;const mo=how==='copy'?st.led:p,r=G.rng(S.seed,'m',mo,how==='copy'?st.ph:Math.floor(b/32),s8),f=G.rng(S.seed,'f',p,b),reg=S.base+st.k-5+[12,0,17,-7,24,5,-12,29][p],z=re?.95:st.dyn;let d=0,n=0;if(how==='free'||how==='copy'){if(r()<(st.on.filter(Boolean).length>4?.3:.55)){d=T*(1+Math.floor(r()*2));n=root+Math.floor(r()*5)}}else if(how==='trade'){if(p===st.two[Math.floor(b/8)%2]&&r()<.75){d=T*1.1;n=root+Math.floor(r()*8)}}else if(how==='round'){if(b%8===p){d=T*3;n=root+[0,2,4,6,7,4,2,1][p]}}else if(how==='long'){if(s8===p%4*2&&Math.floor(b/8)%2===p%2){d=T*14;n=root+[0,2,4,7][p%4]}}else if(how==='dots'){if(f()<.16){d=T*.35;n=root+Math.floor(f()*15)-4}}if(d){h.hit.push(p);E.push(key(`${p}.${b}`,b*T,d,p,deg(n,reg),(re?.8:z*.86)*(.8+.2*(s8===0)),.1+p*.114))}}}return E}
function build(){const m=S_().m;EV=(m==='duel'?duel:m==='duet'?duet:m==='village'?village:cards)().sort((a,b)=>a.s-b.s)}
const qof=q=>typeof q==='number'?S_().V[q]:S_()[q],QL=()=>[S_().qa,S_().qb,S_().qv,...S_().V],used=()=>[...new Set(EV.filter(e=>e.q!=null).map(e=>e.q))].map(qof);
const E_=(a,r)=>`linsegr 0, ${a}, 1, max(.02, p3-${a}), 1, ${r}, 0`,ORC={25:`instr 25                             ; a plucked string, a grain
ihz    = cpsmidinn(p4)
aenv   ${E_('.002','.1')}
asig   pluck 1, ihz, ihz, 0, 1
asig   butterlp asig, limit(ihz*(3+6*p5), 200, 12000)
asig   = asig*aenv*p5*.55
${OUT('p6')}
endin`,26:`instr 26                             ; a held string. p7 = speed of the tremolo
ihz    = cpsmidinn(p4)
aenv   ${E_('.6','.8')}
kvib   = 1+.004*poscil:k(1, 4.6+rnd(.8))
a1     vco2 .4, ihz*kvib
a2     vco2 .4, ihz*1.004
asig   butterlp a1+a2, limit(ihz*4, 300, 5000)
if p7 > 0 then
asig   = asig*(.55+.45*poscil:a(1, p7))
endif
asig   = asig*aenv*p5*.42
${OUT('p6')}
endin`,27:`instr 27                             ; a sliding string, from p4 to p7
kkey   linseg p4, p3, p7
ahz    = a(cpsmidinn(kkey))
aenv   ${E_('.5','.4')}
a1     vco2 .5, k(ahz)
a2     vco2 .3, k(ahz)*1.006
asig   butterlp a1+a2, 2600
asig   = asig*aenv*p5*.46
${OUT('p6')}
endin`,28:`instr 28                             ; skin and wood
ihz    = cpsmidinn(p4)
a1     = poscil:a(expon:a(1, .22, .001), ihz*expon:k(1.25, .05, 1))
a2     = poscil:a(expon:a(.4, .07, .001), ihz*2.76)
a3     butterbp rand:a(expon:a(1, .03, .001)), 1800+p5*2500, 1500
asig   = (a1+a2+a3*.6)*linsegr:a(1, .02, 0)*p5*.85
${OUT('p6')}
endin`,29:`instr 29                             ; a wind instrument
ihz    = cpsmidinn(p4)
aenv   ${E_('.03','.08')}
a1     vco2 .5, ihz*(1+.004*poscil:k(linseg:k(0, .4, 1), 5.3)), 2, .32
asig   butterlp a1, limit(ihz*(2.5+3*p5*linseg:k(.4, .06, 1)), 300, 9000)
abr    butterbp rand:a(.25), ihz*2, ihz
asig   = (asig+abr*.4)*aenv*p5*.62
${OUT('p6')}
endin`,30:`instr 30                             ; a point: one stroke of the bell
ihz    = cpsmidinn(p4)
asig   = poscil:a(expon:a(1, 1.3, .001), ihz)+poscil:a(expon:a(.5, .7, .001), ihz*2.41)+poscil:a(expon:a(.25, .3, .001), ihz*4.1)
asig   = asig*linsegr:a(1, .1, 0)*p5*.26
${OUT('p6')}
endin`};
const rowE=(e,a,c=0)=>e.n?`i ${e.n} ${r3(a)} ${r3(Math.max(.05,e.d-c))} ${e.p.join(' ')}`:K.row(qof(e.q),a,Math.max(.05,e.d-c),e.key,e.z,e.pan),evs=()=>EV.map(e=>({id:e.id,s:e.s,d:e.d+.5,e,row:(a,c)=>rowE(e,a,c||0)}));
const LN=()=>{const S=S_();return S.m==='duel'?S.rn*S.D:S.m==='duet'?S.N*S.T:S.m==='village'?S.gen*S.vt:S.beats*30/S.bpm},WHAT={duel:'A duel of two orchestras',duet:'A dilemma for two',village:'The village',cards:'A pack of cards'};
const part=e=>S_().m==='duel'?(e.id[0]==='p'?2:+e.id[0]):S_().m==='duet'?'ab'.indexOf(e.id[0])<0?2:'ab'.indexOf(e.id[0]):S_().m==='village'?(e.n?10:+e.id.split('.')[0]):+e.id.split('.')[0],NMS=()=>({duel:['Orchestra X','Orchestra Y','The points'],duet:['A','B','The ground'],village:[...G.KIDS.map(k=>G.PL[k][0]),'The ground'],cards:S_().V.map((q,i)=>`${i+1} ${K.name(q)}`)})[S_().m];
const A={key:'drb-game',ext:'gm',name:'my-game',film:'Csound Game',empty:'Nobody plays.',nums:[...K.nums,25,26,27,28,29,30],room:[.86,7500],w:1900,h:1050,fresh,events:evs,end:()=>LN()+2.5,live:()=>K.orc(QL(),1)+'\n\n'+Object.values(ORC).join('\n\n'),files:async()=>K.files(used()),
 async restore(){for(const q of QL())await K.restore(q);build()},csd(){const S=S_(),n=[...new Set(EV.filter(e=>e.n).map(e=>e.n))].sort(),u=used();return CSD(S,{what:`${WHAT[S.m]}. Made with Csound Game`,room:A.room,extra:prot().map(l=>'; '+l).join('\n')+'\n',orc:[u.length?K.orc(u):K.orc([{k:'marimba'}]),...n.map(i=>ORC[i])].join('\n\n'),score:NMS().map((m,i)=>{const l=EV.filter(e=>part(e)===i);return l.length?`; ---- ${m}\n${l.map(e=>rowE(e,e.s)+`   ; =${i}`).join('\n')}`:''}).filter(Boolean).join('\n\n')+`\n\ni 90 0 ${(A.end()+3).toFixed(2)}   ; the room`})},
 stems:()=>({names:NMS(),tag:l=>{const m=/; =(\d+)/.exec(l);return m?+m[1]:-1}})};
/* the protocol of the game, in words */
const prot=()=>{const S=S_();if(S.m==='duel')return[`X is ${G.WHO[S.x][0]}, Y is ${G.WHO[S.y][0]}`,...R.R.map((o,i)=>`${String(i+1).padStart(2)}. X ${TAC[o.x]}, Y ${TAC[o.y]}: ${o.v>0?o.v+' for X':o.v<0?-o.v+' for Y':'nobody'}. X stands at ${o.sum}`)];if(S.m==='duet')return[`A is ${G.PL[S.a][0]}, B is ${G.PL[S.b][0]}`,...(R.map(o=>(o.x?'+':'-')+(o.y?'+':'-')).join(' ').match(/.{1,72}/g)||[]),`A has ${R.at(-1).sa}, B has ${R.at(-1).sb}`];if(S.m==='village')return[0,R.length-1].map(g=>`Generation ${g+1}: `+R[g].map((v,i)=>v>.005?`${G.PL[G.KIDS[i]][0]} ${Math.round(v*100)}%`:'').filter(Boolean).join(', '));return R.L.map(([b,k])=>`${mm(b*30/S.bpm)} ${CARD[k][0]}`)};
/* ---- the pictures ---- */
const F=(g,s,w=700)=>g.font=`${w} ${Math.round(s)}px Archivo,Arial`,T_=(g,t,x,y,c,a='center')=>{g.textAlign=a;g.textBaseline='middle';g.fillStyle=c;g.fillText(t,x,y)};
const C1=canvas($('#cv'),()=>X&&A.draw(X.now()));A.paint=(g,w,h,t,plain)=>{g.fillStyle='#0f1322';g.fillRect(0,0,w,h);const S=S_(),p=t??0,run=t!=null;if(!R)return;({duel:pDuel,duet:pDuet,village:pVil,cards:pCards})[S.m](g,w,h,p,run)};
function pDuel(g,w,h,t,run){const S=S_(),i=clamp(Math.floor(t/S.D),0,S.rn-1),o=R.R[i],f=clamp(t/S.D-i,0,1),sm=w<620,cs=Math.min(w*(sm?.105:.062),h*.105),mx=w/2-cs*3,my=(sm?h*.45:h*.53)-cs*3,nx=G.WHO[S.x][0],ny=G.WHO[S.y][0],done=run?(f>.88?o.sum:R.R[i-1]?.sum||0):R.R.at(-1).sum;
 for(let a=0;a<6;a++){F(g,cs*.27);T_(g,sm?TAC[a][0]:TAC[a],mx-cs*.2,my+cs*(a+.5),run&&a===o.x?TC[a]:'#9aa3c4','right');g.save();g.translate(mx+cs*(a+.5),my-cs*.2);if(!sm)g.rotate(-.7);T_(g,sm?TAC[a][0]:TAC[a],0,0,run&&a===o.y?TC[a]:'#9aa3c4',sm?'center':'left');g.restore();for(let b=0;b<6;b++){const v=S.M[a][b],on=run&&a===o.x&&b===o.y;g.fillStyle=v>0?`rgba(255,179,71,${.14+v*.13})`:v<0?`rgba(124,192,255,${.14-v*.13})`:'#ffffff14';g.beginPath();g.roundRect(mx+b*cs+1.5,my+a*cs+1.5,cs-3,cs-3,5);g.fill();if(on){g.strokeStyle='#fff';g.lineWidth=3;g.stroke()}F(g,cs*.34);T_(g,v>0?'+'+v:v,mx+cs*(b+.5),my+cs*(a+.5),on?'#fff':'#fffdf6cc')}}
 for(const s of[0,1]){const x=s?w*.86:w*.14,k=s?o.y:o.x,R0=Math.min(w*.09,h*.17),n=28,sc=s?-done:done;F(g,sm?13:h*.036);T_(g,s?'Y':'X',x,h*.06,'#fffdf6');F(g,sm?11.5:h*.032,600);T_(g,s?ny:nx,x,h*(sm?.105:.12),'#fffdf6aa');if(!sm)for(let q=0;q<n;q++){const r=G.rng('p',s,q),a=Math.PI*(1.08+.84*(q%14)/13),d=R0*(.62+.38*(q>13)),px=x+Math.cos(a)*d*1.1,py=h*.47+Math.sin(a)*d;let e=0;if(run&&k!==5)e=k===1||k===2?.75+.25*Math.sin(t*3+q):r()*.2+(Math.sin(t*(7+q%5)+q*2.4)>.45?.8:0);g.globalAlpha=.25+.75*e;g.fillStyle=run?TC[k]:'#8a93b8';g.beginPath();g.arc(px,py+(k===2&&run?Math.sin(t*2+q)*6:0),R0*.075*(1+e*.5),0,7);g.fill()}g.globalAlpha=1;F(g,sm?16:h*.055,800);if(run)T_(g,TAC[k],sm?(s?w*.8:w*.2):x,h*(sm?.7:.56),TC[k]);F(g,sm?30:h*.13,800);T_(g,sc>0?'+'+sc:sc,sm?(s?w*.8:w*.2):x,h*(sm?.78:.74),sc>0?'#ffb347':sc<0?'#7cc0ff88':'#fffdf6aa');if(run&&f>.86&&o.v&&(o.v>0)!==!!s){g.fillStyle='#ffd21f';for(let q=0;q<Math.abs(o.v);q++){g.beginPath();g.arc(x+(q-(Math.abs(o.v)-1)/2)*R0*.32,h*.63,R0*.1,0,7);g.fill()}}}
 const bw=w*.94/S.rn;R.R.forEach((q,j)=>{const x=w*.03+j*bw,on=run&&j===i;g.globalAlpha=run&&j>i?.25:1;g.fillStyle=TC[q.x];g.fillRect(x+1,h*.87,bw-2,h*.035);g.fillStyle=TC[q.y];g.fillRect(x+1,h*.91,bw-2,h*.035);if(on){g.fillStyle='#fff';g.fillRect(x+bw*f-1,h*.85,2,h*.115)}});g.globalAlpha=1}
function pDuet(g,w,h,t,run){const S=S_(),i=clamp(Math.floor(t/S.T),0,S.N-1),f=clamp(t/S.T-i,0,1),o=R[i],y0=h*.36;let tr=0;for(let j=Math.max(0,i-9);j<=i;j++)tr+=(R[j].x&&R[j].y?1:R[j].x||R[j].y?-.6:-1.2);tr=clamp(tr/9,-1,1);const d=Math.min(w*.3,h*.62)*(.62-.36*(run?tr:0)),r=Math.min(w*.1,h*.17);
 if(run){g.strokeStyle=o.x&&o.y?`rgba(95,224,160,${.4+.5*(1-f)})`:o.x!==o.y?'#ffb347aa':'#ff5a4acc';g.lineWidth=o.x&&o.y?4+Math.min(14,o.st):3;g.beginPath();for(let q=0;q<=60;q++){const x=w/2-d+q/60*2*d,am=o.x&&o.y?Math.sin(q/60*Math.PI)*h*.05*Math.sin(t*4+q*.2):(o.x!==o.y?1:2)*((q*7919+i*31)%13-6)*h*.006;g[q?'lineTo':'moveTo'](x,y0+am)}g.stroke()}
 [[-1,o.x,S.a,o.sa,'A',o.ox],[1,o.y,S.b,o.sb,'B',o.oy]].forEach(([s,c,k,sc,n,er])=>{const x=w/2+s*d,b=run?1+.12*(1-f):1;g.fillStyle=!run?'#7cc0ff':c?'#5fe0a0':'#ff5a4a';g.beginPath();if(c||!run)g.arc(x,y0,r*b,0,7);else for(let q=0;q<22;q++){const a=q/22*Math.PI*2,R0=r*b*(q%2?1.18:.8);g[q?'lineTo':'moveTo'](x+Math.cos(a)*R0,y0+Math.sin(a)*R0)}g.fill();F(g,r*.75,800);T_(g,n,x,y0+2,'#14162a');F(g,Math.max(13,h*.036));T_(g,G.PL[k][0]+(er&&run?', by mistake':''),x,y0+r*1.55,'#fffdf6cc');F(g,Math.max(18,h*.06),800);T_(g,run?sc:R.at(-1)[s<0?'sa':'sb'],x,y0-r*1.55,'#fffdf6')});
 const n=Math.min(S.N,w<620?40:80),c=(w*.94)/n,a=clamp(i-Math.floor(n*.6),0,S.N-n);for(let q=0;q<n;q++){const j=a+q,z=R[j],x=w*.03+q*c;g.globalAlpha=run&&j>i?.22:1;[[z.x,z.ox],[z.y,z.oy]].forEach(([v,e],s)=>{const y=h*.74+s*(Math.min(c,h*.08)+3),k=Math.min(c-2,h*.08);g.fillStyle=v?'#5fe0a0':'#ff5a4a';g.fillRect(x+1,y,c-2,k);if(e){g.fillStyle='#fff';g.beginPath();g.arc(x+c/2,y+k/2,Math.min(4,c*.2),0,7);g.fill()}});if(run&&j===i){g.globalAlpha=1;g.fillStyle='#fff';g.fillRect(x+f*c-1,h*.72,2,Math.min(c,h*.08)*2+14)}}g.globalAlpha=1}
const VC=['#5fe0a0','#a8e05f','#fffdf6','#ff5a4a','#b06b4f','#7cc0ff','#5f8dff','#ffb347','#d9a5ff','#ffd21f'];function pVil(g,w,h,t,run){const S=S_(),x0=w*.02,W0=w*(w<620?.96:.8),n=R.length,y0=h*.05,H=h*.84,X_=q=>x0+q/(n-1)*W0,cum=R.map(()=>0),gp=clamp(t/S.vt,0,n-1);R[0].forEach((_,k)=>{g.fillStyle=VC[k];g.globalAlpha=.88;g.beginPath();for(let q=0;q<n;q++)g[q?'lineTo':'moveTo'](X_(q),y0+cum[q]*H);for(let q=0;q<n;q++)cum[q]+=R[q][k];for(let q=n-1;q>=0;q--)g.lineTo(X_(q),y0+cum[q]*H);g.fill()});g.globalAlpha=1;if(run){g.fillStyle='#0f1322aa';g.fillRect(X_(gp),y0,x0+W0-X_(gp),H);g.fillStyle='#fff';g.fillRect(X_(gp)-1.5,y0-6,3,H+12)}const z=R[Math.floor(run?gp:n-1)];if(w>=620){let y=h*.09;[...z.keys()].sort((a,b)=>z[b]-z[a]).forEach(k=>{if(z[k]<.004)return;F(g,h*.036);g.fillStyle=VC[k];g.beginPath();g.arc(w*.845,y,h*.013+z[k]*h*.03,0,7);g.fill();T_(g,`${G.PL[G.KIDS[k]][0]} ${Math.round(z[k]*100)}%`,w*.875,y,'#fffdf6','left');y+=h*.082})}F(g,Math.max(12,h*.032),600);T_(g,`Generation ${Math.floor(run?gp:n-1)+1}`,x0+4,h*.95,'#fffdf6cc','left')}
function pCards(g,w,h,t,run){const S=S_(),b=clamp(Math.floor(t/(30/S.bpm)),0,S.beats-1),H=R.H[b],cx=w/2,cy=h*.5,rx=Math.min(w*.4,h*.75),ry=h*.36,cur=R.L.filter(c=>c[0]<=b).at(-1);for(let p=0;p<8;p++){const a=-Math.PI/2+(p+.5)/8*Math.PI*2,x=cx+Math.cos(a)*rx,y=cy+Math.sin(a)*ry,re=run&&H.rev===p,on=run&&(H.on[p]||re);let e=0;if(run)for(let q=0;q<4;q++)if(R.H[b-q]?.hit.includes(p)){e=1-q*.25;break}const r=Math.min(w*.055,h*.075)*(1+e*.3);g.globalAlpha=on||!run?1:.25;g.fillStyle=re?'#ff5a4a':e>0?'#ffd21f':'#7cc0ff';g.beginPath();g.arc(x,y,r,0,7);g.fill();if(run&&H.how==='copy'&&H.led===p){g.strokeStyle='#fff';g.lineWidth=4;g.stroke()}F(g,r*.8,800);T_(g,p+1,x,y+1,'#14162a');if(w>=620){F(g,h*.03,600);T_(g,K.name(S.V[p]).replace(/^an? /,'').slice(0,20),x,y+r+h*.03,'#fffdf6bb')}g.globalAlpha=1}
 const cw=Math.min(w*.36,h*.62),chh=cw*.6,k=run||S.auto?cur[1]:'in',age=run?b-cur[0]:9;g.save();g.translate(cx,cy);if(age<3)g.rotate((3-age)*.02);g.fillStyle='#fffdf6';g.beginPath();g.roundRect(-cw/2,-chh/2,cw,chh,14);g.fill();g.fillStyle=['loud','revolt','out'].includes(k)?'#d63b2f':'#1d3cc4';g.fillRect(-cw/2+14,-chh/2+14,cw-28,8);let fs=cw*.15;F(g,fs,800);while(g.measureText(CARD[k][0]).width>cw*.86)F(g,--fs,800);T_(g,CARD[k][0],0,2,'#14162a');g.restore()}
A.draw=t=>{if(!C1.w)return;A.paint(C1.g,C1.w,C1.h,X.play||t>0?t:null);$('#n').textContent=X.play?mm(t):`${EV.length} tones, ${mm(A.end())}`;const S=S_();if(X.play&&S.m==='duel'){const i=Math.min(S.rn-1,Math.floor(t/S.D));if(i!==A.li){A.li=i;you()}}if(X.play&&S.m==='duet'&&betray!=null&&(S.a==='you'||S.b==='you')){const i=Math.floor(t/S.T)+1;if(i!==A.bi&&i<S.N){A.bi=i;S.bet[i]=betray?1:0;live()}}};
/* ---- while it is running, the future can still be changed ---- */
const live=()=>{build();if(X.play){const t=X.now();X.play.l=evs().filter(q=>q.s>t-.02||X.play.done.has(q.id)).sort((a,b)=>a.s-b.s)}};function redo(){const L0=W;live();const L=LN();if(X.play&&L0&&Math.abs(L-L0)>.01&&redo.len){const t=X.now()/L0*L;X.halt(1);X.head=t;X.start(t)}redo.len=0;W=L;X.done();info()}const ch=f=>{X.keep();f();redo()};
const you=()=>{const S=S_(),i=X.play?Math.floor(X.now()/S.D):-1,nx=i+1,me=S.x==='you'?'x':S.y==='you'?'y':null;$('#hand').hidden=!me;if(!me)return;$$('#hand [data-t]').forEach(b=>b.setAttribute('aria-pressed',String(+b.dataset.t===(S.hand[nx]??R.R[Math.min(nx,S.rn-1)]?.[me]))));$('#hand-t').textContent=X.play?`Your choice for round ${Math.min(nx+1,S.rn)}. The other one is choosing now, too.`:'Press Play. Then choose for the next round, again and again.'};
$('#hand').onclick=e=>{const b=e.target.closest('[data-t]');if(b)hand(+b.dataset.t)};const hand=k=>{const S=S_();if(S.x!=='you'&&S.y!=='you')return;const i=X.play?Math.floor(X.now()/S.D)+1:0;if(i>=S.rn)return;S.hand[i]=k;for(const j in S.hand)if(+j>i)delete S.hand[j];live();you();info()};
let betray=null;const bt=v=>{betray=v;$('#bt').setAttribute('aria-pressed',String(!!v))};$('#bt').onpointerdown=()=>bt(1);self.addEventListener('pointerup',()=>betray&&bt(0));const typing=e=>/^(INPUT|SELECT|TEXTAREA)$/.test(e.target.tagName)&&e.target.type!=='range';addEventListener('keydown',e=>{if(typing(e)||e.metaKey||e.ctrlKey)return;const m=S_().m;if(m==='duel'&&/^[1-6]$/.test(e.key))hand(+e.key-1);if(m==='duet'&&e.code==='Space'&&(S_().a==='you'||S_().b==='you')&&X.play){e.preventDefault();e.stopImmediatePropagation();if(!e.repeat)bt(1)}},true);addEventListener('keyup',e=>{if(e.code==='Space'&&betray){e.preventDefault();e.stopImmediatePropagation();bt(0)}},true);
$('#cards').innerHTML=CK.map(k=>`<button type="button" data-c="${k}" title="${CARD[k][1]}">${CARD[k][0]}</button>`).join('');$('#cards').onclick=e=>{const b=e.target.closest('[data-c]');if(!b)return;const S=S_(),T=30/S.bpm,at_=X.play?Math.ceil((X.now()+.12)/T/2)*2:S.cards.length?Math.max(...S.cards.map(c=>c[0]))+16:0;if(at_>=S.beats)return;if(S.auto){X.keep();S.cards=deal().filter(c=>c[0]<=at_);S.auto=0;$('#auto').checked=false;say('Now you are the prompter. Nothing happens anymore without you.')}S.cards.push([at_,b.dataset.c]);live();X.done();info();if(!X.play)X.start(at_*T)};$('#auto').onchange=()=>ch(()=>{const S=S_();S.auto=$('#auto').checked?1:0;if(S.auto)S.cards=[]});$('#wipe').onclick=()=>ch(()=>{S_().cards=[[0,'in']];S_().auto=0;$('#auto').checked=false;X.head=0});
/* ---- the desk ---- */
const pct=v=>Math.round(v*100)+' %',info=()=>{const S=S_();for(const k of['duel','duet','village','cards'])$('#g-'+k).hidden=S.m!==k;$$('#tabs [data-m]').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.m===S.m)));if(S.m==='duel'){const s=R.s,e=R.R.at(-1).sum;$('#sol').innerHTML=(s.sad?`<p><b>This game has a solid point:</b> X always plays ${TAC[s.sad[0]]}, and Y always plays ${TAC[s.sad[1]]}. Whoever leaves it loses. For a mathematician this is perfect. For a composer it is the end of the piece.</p>`:'')+`<table><tr><th></th>${TAC.map((t,i)=>`<th style="border-color:${TC[i]}">${t}</th>`).join('')}</tr><tr><th>X</th>${s.x.map(v=>`<td>${pct(v)}</td>`).join('')}</tr><tr><th>Y</th>${s.y.map(v=>`<td>${pct(v)}</td>`).join('')}</tr></table><p>${Math.abs(s.v)<.005?'With this mixture, the game is fair: in the long run nobody wins.':`With this mixture, ${s.v>0?'X':'Y'} wins ${Math.abs(s.v).toFixed(2)} points per round, on average, and nobody can do anything about it.`}</p>`;$('#res').textContent=`${S.rn} rounds. ${e?`${e>0?'X':'Y'} wins with ${Math.abs(e)} points.`:'Nobody wins.'}`;you()}if(S.m==='duet'){const l=R.at(-1),c=R.filter(o=>o.x&&o.y).length;$('#res').textContent=`${S.N} rounds, ${c} of them together. A has ${l.sa} points, B has ${l.sb}. If they had never fought, each of them would have ${S.N*S.P.R}.`;$('#bt').hidden=S.a!=='you'&&S.b!=='you';$('#a-t').textContent=G.PL[S.a][1];$('#b-t').textContent=G.PL[S.b][1]}if(S.m==='village'){const T=table(),rk=G.KIDS.map(a=>[a,G.KIDS.reduce((s,b)=>s+T[a][b],0)/10]).sort((a,b)=>b[1]-a[1]);$('#tour').innerHTML=`<table><tr><th></th>${G.KIDS.map(b=>`<th><span>${G.PL[b][0]}</span></th>`).join('')}<th><span>On average</span></th></tr>${rk.map(([a,m])=>`<tr><th>${G.PL[a][0]}</th>${G.KIDS.map(b=>`<td><button type="button" data-d="${a} ${b}" style="background:rgba(${T[a][b]>=2.5?'95,224,160':'255,122,107'},${Math.min(.9,Math.abs(T[a][b]-2.25)/2.2)})">${T[a][b].toFixed(1)}</button></td>`).join('')}<td><b>${m.toFixed(2)}</b></td></tr>`).join('')}</table>`;const z=R.at(-1),b=[...z.keys()].sort((x,y)=>z[y]-z[x]);$('#res').textContent=`After ${R.length} generations: ${b.filter(i=>z[i]>.01).slice(0,4).map(i=>`${G.PL[G.KIDS[i]][0]} ${pct(z[i])}`).join(', ')}.`}if(S.m==='cards')$('#res').textContent=S.auto?`The computer holds up ${R.L.length} cards. Press one yourself, and it leaves the rest to you.`:`You have held up ${R.L.length} ${R.L.length===1?'card':'cards'}.`;$('#prot').textContent=prot().join('\n')};
$('#tour').onclick=e=>{const b=e.target.closest('[data-d]');if(!b)return;const[a,c]=b.dataset.d.split(' ');if(X.play)X.halt(1);X.keep();Object.assign(S_(),{m:'duet',a,b:c});X.head=0;X.all();$('#desk').scrollIntoView({behavior:'smooth'});X.start(0)};
const opt=(o,s)=>Object.entries(o).map(([k,q])=>`<option value="${k}"${k===s?' selected':''}>${q[0]}</option>`).join(''),NUMS={D:v=>`${v} seconds`,rn:v=>v,T:v=>`${v} seconds`,N:v=>v,noise:v=>`${Math.round(v*100)} of 100 times`,gen:v=>v,vt:v=>`${v} seconds`,bpm:v=>v,beats:v=>mm(v*30/S_().bpm),base:v=>nm(v)},lab=()=>{for(const k in NUMS)$('#'+k+'-t').textContent=NUMS[k](S_()[k])};
A.show=()=>{const S=S_();$('#x').innerHTML=opt(G.WHO,S.x);$('#y').innerHTML=opt(G.WHO,S.y);$('#a').innerHTML=opt(G.PL,S.a);$('#b').innerHTML=opt(G.PL,S.b);$('#sc').innerHTML=opt(SC,S.sc);for(const k in NUMS)$('#'+k).value=S[k];$('#bell').checked=!!S.bell;$('#auto').checked=!!S.auto;for(const k of'TRPS')$('#p-'+k).value=S.P[k];mat();for(const f of FI)f();$('#start').innerHTML=G.KIDS.map((k,i)=>`<label class="ck"><input type="checkbox" data-k="${k}"${(S.start[k]??1)?' checked':''}> <i style="background:${VC[i]}"></i><span><b>${G.PL[k][0]}</b> ${G.PL[k][1]}</span></label>`).join('');build();W=LN();lab();info()};
const mat=()=>{$('#mat').innerHTML=`<table><tr><th></th>${TAC.map(t=>`<th>Y: ${t}</th>`).join('')}</tr>${S_().M.map((r,i)=>`<tr><th>X: ${TAC[i]}</th>${r.map((v,j)=>`<td><input type="number" min="-9" max="9" step="1" value="${v}" data-i="${i}" data-j="${j}" aria-label="X ${TAC[i]}, Y ${TAC[j]}"></td>`).join('')}</tr>`).join('')}</table>`};$('#mat').onchange=e=>{const d=e.target.dataset;if(d.i==null)return;const v=clamp(Math.round(+e.target.value||0),-9,9);e.target.value=v;ch(()=>S_().M[d.i][d.j]=v)};$('#m0').onclick=()=>{ch(()=>S_().M=structuredClone(MX));mat()};$('#mr').onclick=()=>{ch(()=>S_().M=MX.map(r=>r.map(()=>Math.floor(Math.random()*11)-5)));mat()};
$('#pair').onclick=async e=>{const b=e.target.closest('[data-h]');if(!b)return;const i=+$('#hx').value,j=+$('#hy').value,o=EV,E=[];sound(i,5,0,0,E);sound(j,5,1,0,E);X.hear(()=>E.map(q=>rowE(q,q.s)).join('\n'),`${TAC[i]} on the left, ${TAC[j]} on the right.`)};$('#hx').innerHTML=$('#hy').innerHTML=TAC.map((t,i)=>`<option value="${i}">${t}</option>`).join('');$('#hy').value=3;
$('#tabs').onclick=e=>{const b=e.target.closest('[data-m]');if(!b||b.dataset.m===S_().m)return;if(X.play)X.halt(1);X.keep();S_().m=b.dataset.m;X.head=0;build();W=LN();X.done();info();A.draw(0)};
for(const k of['x','y','a','b','sc'])$('#'+k).onchange=()=>ch(()=>{S_()[k]=$('#'+k).value;if('xy'.includes(k))S_().hand={};if('ab'.includes(k))S_().bet={}});let tm=0;for(const k in NUMS)$('#'+k).oninput=()=>{S_()[k]=+$('#'+k).value;lab();clearTimeout(tm);tm=setTimeout(()=>{X.keep();redo.len=/^(D|T|vt|bpm)$/.test(k);redo()},200)};$('#bell').onchange=()=>ch(()=>S_().bell=$('#bell').checked?1:0);for(const k of'TRPS')$('#p-'+k).onchange=()=>ch(()=>S_().P[k]=clamp(+$('#p-'+k).value||0,0,10));$('#start').onchange=e=>{const k=e.target.dataset.k;if(!k)return;const S=S_();if(!e.target.checked&&G.KIDS.filter(q=>(S.start[q]??1)).length<2){e.target.checked=true;return say('One must stay.',1)}ch(()=>S.start[k]=e.target.checked?1:0)};$('#dice').onclick=()=>{ch(()=>{S_().seed=1+Math.floor(Math.random()*1e6)});say('The same rules, and another game.')};
$('#protl').onclick=()=>{const p=$('#prot');p.hidden=!p.hidden;$('#protl').textContent=p.hidden?'Read the protocol of the game':'Close it'};$('#mid').onclick=()=>{if(!X.some())return;dl(X.fn('.mid'),new Blob([midi(EV.filter(e=>e.n!==28||1).map(e=>({s:Math.max(0,e.s),d:e.d,key:clamp(Math.round(e.n?e.p[0]:e.key),0,127),loud:clamp((e.n?e.p[1]:e.z)*1.2,.1,1),ch:part(e)%16,x:e.n===28||e.n===27})),60)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Each player has a channel of his own.`)};
/* two instruments of Csound that play the dilemma themselves */
const SELF=()=>`<CsoundSynthesizer>
; A dilemma for two, played by Csound itself. No note is in the score.
; Each round, both players decide at the same time. They know only what has happened before.
; From Csound Game, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

seed   0                                ; every time another game
giRound = .9                            ; how long is a round, in seconds
giNoise = .04                           ; how often does somebody slip
giChord ftgen 0, 0, -8, -2, 0,5,7,9,4,5,2,7
giLastA init 1                          ; 1 = together, 0 = betrayal
giLastB init 1
giGrudge init 0
giScA   init 0
giScB   init 0
giStep  init 0
gaRoom  init 0

instr 1                                 ; the referee: one round
iA     = giLastB                        ; A is Tit for Tat: what B has just done
if giLastA == 0 then
giGrudge = 1
endif
iB     = (giGrudge == 1 ? 0 : 1)        ; B is Grudge: once betrayed, never again
; try this for B instead. Pavlov:  iB = (giLastA == giLastB ? 1 : 0)
; or Generous:  iB = (giLastA == 1 || random:i(0, 1) < .33 ? 1 : 0)
iA     = (random:i(0, 1) < giNoise ? 1-iA : iA)
iB     = (random:i(0, 1) < giNoise ? 1-iB : iB)
iroot  = 48+table(giStep % 8, giChord)
if iA == 1 && iB == 1 then              ; both together: the harmony goes on
  event_i "i", 2, 0, giRound*1.6, iroot+16, .22, .3
  event_i "i", 2, giRound/2, giRound, iroot+19, .16, .3
  event_i "i", 2, 0, giRound*1.6, iroot, .24, .7
  event_i "i", 2, giRound/2, giRound, iroot+7, .16, .7
giStep = giStep+1
giScA  = giScA+3
giScB  = giScB+3
elseif iA == 0 && iB == 1 then          ; A takes it all
  event_i "i", 2, 0, giRound, iroot+7, .08, .7
  event_i "i", 3, 0, .2, iroot+20, .26, .3
  event_i "i", 3, giRound/3, .2, iroot+20, .22, .3
giScA  = giScA+5
elseif iA == 1 && iB == 0 then          ; B takes it all
  event_i "i", 2, 0, giRound, iroot+16, .08, .3
  event_i "i", 3, 0, .2, iroot+3, .26, .7
  event_i "i", 3, giRound/3, .2, iroot+3, .22, .7
giScB  = giScB+5
else                                    ; war
  event_i "i", 3, 0, .12, iroot+13, .2, .3
  event_i "i", 3, giRound/4, .12, iroot, .2, .7
  event_i "i", 3, giRound/2, .12, iroot+13, .2, .3
  event_i "i", 3, giRound*3/4, .12, iroot, .2, .7
giScA  = giScA+1
giScB  = giScB+1
endif
prints "A %s  B %s    %d : %d\\n", (iA == 1 ? "+" : "-"), (iB == 1 ? "+" : "-"), giScA, giScB
giLastA = iA
giLastB = iB
endin

instr 2                                 ; the friendly sound
aenv   linsegr 0, .03, 1, .2, .6, .5, 0
asig   = poscil:a(1, cpsmidinn(p4))+poscil:a(.25, cpsmidinn(p4)*2)
asig   = asig*aenv*p5*.7
aL, aR pan2 asig, p6
       outs aL, aR
gaRoom = gaRoom+asig*.4
endin

instr 3                                 ; the other one
kndx   linseg 5, p3, 1
asig   foscil .7*p5*linsegr:k(1, .06, 0), cpsmidinn(p4), 1, 1.414, kndx, -1
aL, aR pan2 asig, p6
       outs aL, aR
gaRoom = gaRoom+asig*.2
endin

instr 99
aL, aR reverbsc gaRoom, gaRoom, .85, 7000
       outs aL*.7, aR*.7
gaRoom = 0
endin
</CsInstruments>
<CsScore>
{100 N
i 1 [$N*.9] .1
}
i 99 0 95
</CsScore>
</CsoundSynthesizer>
`;$('#selfc').onclick=()=>{dl('a-dilemma-for-two.csd',SELF(),'text/plain');say('Saved: a-dilemma-for-two.csd')};$('#selfl').onclick=()=>{const p=$('#selfp');p.hidden=!p.hidden;p.textContent=SELF();$('#selfl').textContent=p.hidden?'Read it':'Close it'};
const PRE={duel:{title:'Orchestra against Orchestra',m:'duel'},trust:{title:'One Small Mistake',m:'duet',a:'tft',b:'grim',noise:.02,seed:42,N:64},vill:{title:'How Kindness Survives',m:'village',noise:0,sc:'penta',base:52,gen:64},cards:{title:'Eight Players and a Pack of Cards',m:'cards',sc:'dorian',seed:12,beats:448}},pre=k=>{X.keep();if(X.play)X.halt(1);X.head=0;X.S={...fresh(),by:X.S.by,...structuredClone(PRE[k])};X.all()};$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(b){pre(b.dataset.p);X.start(0)}};
X=system(A);follow(X,A,{keys:[25,26,29,30]});const FI=[['q-a',()=>S_().qa,q=>S_().qa=q],['q-b',()=>S_().qb,q=>S_().qb=q],['q-v',()=>S_().qv,q=>S_().qv=q],...VK.map((_,i)=>['q-'+i,()=>S_().V[i],q=>S_().V[i]=q])].map(([i,g,s])=>K.menu($('#'+i),X,g,q=>{s(q);redo()}));self.GA={X,A,G,pre,SELF,bt,hand,R:()=>R,EV:()=>EV};
(async()=>{X.S={...fresh(),...structuredClone(PRE.duel)};await X.init();self.GA.ok=1})();
