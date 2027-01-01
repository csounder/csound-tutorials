/* Csound Spatial: motives made of movement, and the counterpoint between them. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,rnd,nm,es,system,CSD,canvas,at}from'./core.js';
const INK='#14162a',GOLD='#ffd21f',PI=Math.PI,NP=49,MC=['#ffd21f','#7cc0ff','#ff9ecb'],MN=['A','B','C'],VC=['#ffffff','#a5e887','#ffb36b','#d7a6ff'];
const SND=[['wood','Wood'],['glass','Glass'],['metal','Metal'],['breath','Breath'],['insect','An insect'],['voice','A voice']],GAIN=[1,1,1,1,1,1];
const P5=[0,2,4,7,9],deg=n=>P5[((n%5)+5)%5]+12*Math.floor(n/5);
/* ---- shapes that one can begin with: u runs from 0 to 1. x is right, y is in front, 1 is ten meters ---- */
const pol=(a,r)=>[r*Math.sin(a*PI/180),r*Math.cos(a*PI/180)],SH={arc:['An arc',u=>pol(-80+160*u,.6)],orbit:['Once around you',u=>pol(360*u,.55)],come:['It comes, and goes',u=>{const x=-1+2*u;return[x*.95,.14+.5*x*x]}],near:['From far to near',u=>pol(25,1-.88*u)],leap:['Four leaps',u=>pol([-45,135,45,-135][Math.min(3,Math.floor(u*4))],.6)],zig:['Zigzag',u=>[-.9+1.8*u,.45+.35*(2*Math.abs(2*((u*3)%1)-1)-1)]],spiral:['A spiral',u=>pol(720*u,.95-.75*u)],pend:['A pendulum',u=>pol(65*Math.cos(u*6*PI),.55)],still:['It stays',()=>pol(0,.5)]};
const shape=k=>Array.from({length:NP},(_,i)=>SH[k][1](i/(NP-1)).map(r3)),mot=(k,len,n=0,acc=0)=>({p:shape(k),len,n,acc}),B=(v,m,s,x={})=>({v,m,s,st:1,rot:0,mx:0,my:0,bk:0,sc:1,...x}),V=(a)=>a.map(([snd,key,z=1])=>({snd,key,z,on:1}));
const fresh=()=>({spt:1,title:'',by:'',room:.35,vol:1,mot:[mot('arc',4,8),mot('orbit',8),mot('near',5,10,1)],bl:[],vo:V([['wood',67],['glass',74],['metal',55],['breath',62]]),mel:'none'});
const EX={canon:['Canon in the Round',()=>({mot:[mot('orbit',8,16),mot('arc',4,8),mot('near',5,10,1)],vo:V([['wood',72],['glass',79],['metal',62],['wood',60]]),mel:'front',bl:[0,1,2,3].flatMap(v=>[B(v,0,v*2),B(v,0,v*2+8,{mx:v%2}),B(v,1,v*2+16,{bk:v%2})])})],
ask:['Question and Answer',()=>({mot:[mot('arc',3,7),mot('leap',3,4),mot('near',4,12,1)],vo:V([['wood',69],['glass',76],['metal',57],['breath',64,.5]]),mel:'near',bl:[B(0,0,0),B(1,0,3.4,{mx:1}),B(0,0,7,{rot:180}),B(1,0,10.4,{mx:1,rot:180}),B(2,1,14),B(0,0,17.4,{st:.5}),B(1,0,19.2,{st:.5,mx:1}),B(0,0,21,{st:.5,my:1}),B(1,0,22.8,{st:.5,mx:1,my:1}),B(3,2,24.6),B(2,1,28.8,{bk:1})]})],
contra:['Contrary Motion',()=>({mot:[mot('orbit',12),mot('pend',9,18),mot('come',6)],vo:V([['voice',57],['voice',64],['glass',76],['breath',69]]),mel:'none',bl:[B(0,0,0),B(1,0,0,{mx:1}),B(2,1,6),B(3,2,11,{}),B(0,0,13,{mx:1}),B(1,0,13,{rot:180}),B(2,1,16,{rot:180}),B(3,2,20,{mx:1})]})],
fugue:['Fugue for a Room',()=>({mot:[mot('zig',4,9),mot('orbit',8,0),mot('leap',2,4)],vo:V([['wood',72],['metal',65],['glass',79],['breath',53]]),mel:'front',bl:[B(0,0,0),B(1,0,4,{rot:90}),B(0,2,4.3),B(2,0,8,{rot:180}),B(1,2,8.3,{rot:90}),B(0,1,12,{sc:.7}),B(1,0,13,{bk:1}),B(2,0,15,{mx:1,rot:90}),B(3,0,17,{st:2,rot:270}),B(0,0,20),B(1,0,21,{rot:90}),B(2,0,22,{rot:180}),B(3,1,25.5,{bk:1}),B(0,0,26,{my:1}),B(1,0,26,{mx:1,my:1}),B(2,2,30,{bk:1})]})],
swarm:['One Goes, Three Stay',()=>({mot:[mot('still',20),mot('spiral',18),mot('come',5)],vo:V([['breath',57],['voice',52],['insect',69],['glass',81]]),mel:'none',bl:[B(0,0,0,{rot:-60}),B(1,0,1.5,{rot:60}),B(2,1,2),B(3,2,9),B(3,2,16,{mx:1}),B(2,1,21,{bk:1,mx:1}),B(0,0,21,{rot:150}),B(1,0,21,{rot:-150}),B(3,2,31,{my:1})]})]};
let X=null,EV=[],END=0,sel=-1,cur=0;const S=()=>X.S,len=b=>S().mot[b.m].len*b.st;
/* ---- where is the sound? The same four lines stand in the Csound code ---- */
function pos(b,u){const p=S().mot[b.m].p;u=clamp(b.bk?1-u:u,0,1)*(NP-1);const i=Math.min(NP-2,Math.floor(u)),f=u-i;let x=(p[i][0]+(p[i+1][0]-p[i][0])*f)*(b.mx?-1:1),y=(p[i][1]+(p[i+1][1]-p[i][1])*f)*(b.my?-1:1);const a=b.rot*PI/180;return[(x*Math.cos(a)+y*Math.sin(a))*b.sc,(y*Math.cos(a)-x*Math.sin(a))*b.sc]}
const azi=([x,y])=>Math.atan2(x,y+1e-6)*180/PI,dis=([x,y])=>10*Math.hypot(x,y),wrap=a=>((a+540)%360)-180;
function build(){const s=S();EV=[];END=0;s.bl.forEach((b,k)=>{const D=len(b),w=s.vo[b.v],m=s.mot[b.m];END=Math.max(END,b.s+D);if(!w.on)return;const add=(q,a,d,long)=>{const p=pos(b,a),n=s.mel==='none'||long?0:s.mel==='near'?Math.round(5-dis(p)*.5):Math.round(3*Math.cos(azi(p)*PI/180)+(azi(p)>0?1:0));EV.push({k:b.v,bl:k,s:r3(b.s+a*D),d:r3(d),key:w.key+(n?deg(n):0),z:w.z,a:b.bk?1-a:a,b:b.bk?1-a-d/D:a+d/D,long,q:b,id:`${k}.${q}`})};
  if(!m.n)add(0,0,D,1);else for(let i=0;i<m.n;i++){const u=i/m.n,a=m.acc?1-(1-u)**1.8:u,nx=(i+1)/m.n,c=m.acc?1-(1-nx)**1.8:nx,ring={wood:.5,glass:2,metal:2.6}[w.snd]||Math.max(.12,(c-a)*D*1.05);add(i,a,Math.max(ring,.1),0)}});EV.sort((a,b)=>a.s-b.s)}
const hz=k=>r3(440*2**((k-69)/12)),IN=k=>SND.findIndex(q=>q[0]===S().vo[k].snd)+1;
const row=(e,a,c=0)=>{const f=c/e.d,p0=e.a+(e.b-e.a)*f,b=e.q;return`i ${IN(e.k)} ${r3(a)} ${r3(Math.max(.08,e.d-c))} ${r3(e.z*.64)} ${hz(e.key)} ${10+2*b.m} ${b.mx?-1:1} ${b.my?-1:1} ${b.rot} ${r3(b.sc)} ${r3(p0)} ${r3(e.b)} ${e.long?1:0}`};
/* ---- Csound ---- */
const TAB=()=>S().mot.map((m,i)=>[0,1].map(q=>`gi${q?'Y':'X'}${MN[i]}   ftgen ${10+2*i+q}, 0, -${NP}, -2, ${m.p.map(p=>p[q]).join(', ')}`).join('\n')).join('\n');
const HEADUDO=`opcode Head, 0, ak                   ; what your two ears notice: time, loudness, and the shadow of the head
asig, kazim xin
ksid   = sin(kazim*.0174533)         ; -1 is left, 1 is right
kbak   = limit(-cos(kazim*.0174533), 0, 1)
asig   butterlp asig, 15000-9500*kbak                        ; from behind, everything is a little darker
aL     vdelay3 asig, a(.05+.33*(1+ksid)), 3                  ; to the far ear, sound needs up to 0.66 milliseconds more
aR     vdelay3 asig, a(.05+.33*(1-ksid)), 3
aL     butterlp aL, 16000-13000*limit(ksid, 0, 1)
aR     butterlp aR, 16000-13000*limit(-ksid, 0, 1)
gaL    = gaL+aL*sqrt(.5-.42*ksid)
gaR    = gaR+aR*sqrt(.5+.42*ksid)
endop

`;
const WHERE=flat=>`; ---- where is it? p6 the motive, p7 and p8 the mirrors, p9 the turn, p10 how far, p11 and p12 from where to where on the way
kway   line p11, p3, p12
kway   limit kway, 0, 1
kx     tablei kway, p6, 1
ky     tablei kway, p6+1, 1
kx     = kx*p7                       ; the mirror: what was left is right
ky     = ky*p8                       ; what was in front is behind
iturn  = p9*.0174533
kxx    = (kx*cos(iturn)+ky*sin(iturn))*p10
kyy    = (ky*cos(iturn)-kx*sin(iturn))*p10
kxx    portk kxx, .012, i(kxx)
kyy    portk kyy, .012, i(kyy)
kdis   = 10*sqrt(kxx*kxx+kyy*kyy)     ; in meters
kazim  = taninv2(kxx, kyy+.00001)*57.2958                    ; 0 is in front of you, 90 on the right
kelev  = 0
; ---- what does the distance do? It comes later (so a fast one changes its pitch), weaker, darker, and with more room
asig   vdelay3 asig*linseg:a(0, .003, 1, max(p3-.033, .001), 1, .03, 0), a(.1+kdis/343*1000), 200
asig   butterlp asig, 1500+14000*exp(-kdis*.09)
asig   = asig*p4*1.5/(1+(kdis/4)^1.2)
kwet   = .1+.05*kdis
${flat?`kplace = .5+.48*sin(kazim*.0174533)
aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*kwet`:`       Head asig, kazim
gaW    = gaW+asig*kwet`}
endin`;
const BODY=[`instr 1                              ; wood: two knocks are one sound. A long one is a roll
aexc   mpulse 1, p13 == 1 ? 1/11 : 0
aexc   = aexc*(1+.5*rnd:k(1))
asig   = mode(aexc, p5, 38)+mode(aexc, min(p5*2.57, 9000), 30)*.5+mode(aexc, min(p5*4.9, 12000), 22)*.3
asig   = asig*G1+butterbp(pinker(), 3200, 2600)*expon:a(1, .02, .001)*.35*(p13 == 1 ? 0 : 1)`,
`instr 2                              ; glass. A long one trembles
aexc   mpulse 1, p13 == 1 ? 1/5 : 0
asig   = mode(aexc, p5, 420)+mode(aexc, min(p5*2.76, 12000), 500)*.5+mode(aexc, min(p5*5.4, 13000), 500)*.3
asig   = asig*G2+butterhp(pinker(), 5000)*expon:a(1, .015, .001)*.25*(p13 == 1 ? 0 : 1)`,
`instr 3                              ; metal: partials that do not fit together
aexc   mpulse 1, p13 == 1 ? 1/3 : 0
asig   = mode(aexc, p5, 300)+mode(aexc, p5*1.506, 380)*.8+mode(aexc, p5*2.44, 420)*.6+mode(aexc, min(p5*3.91, 12000), 500)*.5+mode(aexc, min(p5*6.17, 13000), 500)*.35
asig   = asig*G3`,
`instr 4                              ; breath: noise around a tone. The ear finds it at once
asig   butterbp pinker(), p5*2, p5*.5
ahi    butterbp pinker(), p5*6, p5*3
ato    poscil .09, p5
asig   = (asig*G4+ahi*.5+ato)*(.8+.2*rspline:k(-1, 1, 2, 6))*linseg:a(0, min(.3, p3*.2), 1, p3*.6, 1, p3*.2, 0)`,
`instr 5                              ; an insect: a saw that flutters
kwob   rspline -.012, .012, 3, 8
asig   vco2 .5, p5*.5*(1+kwob)
asig   = asig*(.6+.4*poscil:k(1, 31))
asig   = (butterhp(asig, 300)+butterbp(asig, 2600, 900)*1.5)*G5*linseg:a(0, min(.1, p3*.2), 1, p3*.6, 1, p3*.2, 0)`,
`instr 6                              ; a voice that sings between a and o
kvib   poscil .006*linseg:k(0, .5, 1, 1, 1), 5.1
aglo   vco2 .5, p5*(1+kvib)
aglo   = aglo+pinker()*.06
kvow   = .5+.5*rspline:k(-1, 1, .15, .5)
asig   = reson(aglo, 420+330*kvow, 90, 1)+reson(aglo, 850+300*kvow, 110, 1)*.6+reson(aglo, 2600, 170, 1)*.35+reson(aglo, 3300, 220, 1)*.2
asig   = (asig+butterhp(aglo, 2000)*.1)*G6*linseg:a(0, min(.25, p3*.25), 1, p3*.5, 1, p3*.25, 0)`],GA=['1','.75','.6','6.5','1','2'];
const ORC=(only,flat)=>'gaW    init 0\n; the way of each motive: x is right, y is in front, 1 is ten meters\n'+TAB()+'\n\n'+(flat?'':HEADUDO)+BODY.map((b,i)=>only&&!only.includes(i+1)?'':b.replace('G'+(i+1),GA[i])+'\n'+WHERE(flat)).filter(Boolean).join('\n\n');
const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .013), .86, 7500
       outs tanh((gaL+aw1*gkRoom*1.5)*gkVol)*.85, tanh((gaR+aw2*gkRoom*1.5)*gkVol)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
const VN=k=>`Voice ${k+1}: ${SND[IN(k)-1][1].toLowerCase()}`,used=()=>[0,1,2,3].filter(k=>EV.some(e=>e.k===k)),code=flat=>CSD(S(),{what:'Made with Csound Spatial',roomCode:RC,extra:'; Three motives made of movement. Every voice says them in its own way: mirrored, turned, backward, slower.\n; For headphones, or for two loudspeakers.\n',orc:ORC([...new Set(used().map(IN))],flat),score:used().map(k=>`; ---- ${VN(k)}\n`+EV.filter(e=>e.k===k).map(e=>row(e,e.s)).join('\n')).join('\n\n')+`\n\ni 90 0 ${r3(END+4)}`});
const A={key:'drb-spatial',ext:'spt',name:'my-room',film:'Csound Spatial',empty:'Nothing moves yet. Put a motive into one of the voices.',nums:[1,2,3,4,5,6],ctl:['room','vol'],roomCode:RC,w:1800,h:1100,fresh,events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+2.5,live:()=>ORC(),csd:()=>code(),flat:()=>code(1),
 stems(){const N=used();return{names:N.map(k=>`voice ${k+1} ${SND[IN(k)-1][1].toLowerCase()}`),tag:(l,h)=>N.findIndex(k=>h.startsWith(`; ---- ${VN(k)}`))}},
 show(){sel=Math.min(sel,S().bl.length-1);build();panel();live()},draw(t){if(cv.w)room(cv.g,cv.w,cv.h,t);if(sc.w)score(sc.g,sc.w,sc.h,t);if(pd.w&&!hand)pad()},paint(g,w,h,t){const q=Math.round(h*.62);g.save();g.beginPath();g.rect(0,0,w,q);g.clip();room(g,w,q,t??0,1);g.restore();g.save();g.translate(0,q);score(g,w,h-q,t??0,1);g.restore()}};
let lt=0;const live=()=>{clearTimeout(lt);lt=setTimeout(()=>{if(X?.eng)X.evalCode(TAB())},60)};
/* ---- the room from above ---- */
const floor=(g,w,h,M)=>{const cx=w/2,cy=h/2;g.fillStyle=INK;g.fillRect(0,0,w,h);g.lineWidth=1;g.font='600 13px Archivo,Arial';g.textAlign='left';for(const m of[2.5,5,10]){g.strokeStyle='#ffffff26';g.beginPath();g.arc(cx,cy,M*m/10,0,7);g.stroke();g.fillStyle='#ffffff80';if(M>110)g.fillText(m+' m',cx+4,cy-M*m/10+14)}g.fillStyle='#ffffff99';g.textAlign='center';g.fillText('in front',cx,15);g.fillText('behind',cx,h-7);g.save();g.translate(12,cy);g.rotate(-PI/2);g.fillText('left',0,0);g.restore();g.save();g.translate(w-12,cy);g.rotate(PI/2);g.fillText('right',0,0);g.restore();
 g.fillStyle='#fff';g.beginPath();g.ellipse(cx,cy,9,11,0,0,7);g.fill();g.beginPath();g.moveTo(cx-4,cy-9);g.lineTo(cx,cy-17);g.lineTo(cx+4,cy-9);g.fill();g.fillRect(cx-12,cy-4,4,8);g.fillRect(cx+8,cy-4,4,8);g.textAlign='left'};
const SZ=(w,h)=>Math.min(w,h)/2-20;
function room(g,w,h,t,plain){const M=SZ(w,h),cx=w/2,cy=h/2,at_=(p)=>[cx+p[0]*M,cy-p[1]*M];floor(g,w,h,M);const s=S(),on=s.bl.filter(b=>t>=b.s&&t<b.s+len(b)&&s.vo[b.v].on),show=X.play||plain||t>0?on:sel>=0?[s.bl[sel]]:s.bl.slice(0,4);g.lineCap=g.lineJoin='round';
 for(const b of show){const u=(t-b.s)/len(b),moving=on.includes(b);g.strokeStyle=MC[b.m];g.globalAlpha=.28;g.lineWidth=2;g.beginPath();for(let i=0;i<=60;i++){const[x,y]=at_(pos(b,i/60));i?g.lineTo(x,y):g.moveTo(x,y)}g.stroke();g.globalAlpha=1;if(!moving){const[x,y]=at_(pos(b,0));g.fillStyle=VC[b.v];g.beginPath();g.arc(x,y,7,0,7);g.fill();continue}
  for(let i=14;i>0;i--){const q=u-i*.018;if(q<0)continue;const[x,y]=at_(pos(b,q));g.globalAlpha=.5*(1-i/15);g.fillStyle=MC[b.m];g.beginPath();g.arc(x,y,5,0,7);g.fill()}g.globalAlpha=1;const[x,y]=at_(pos(b,u));let hit=0;for(const e of EV){if(e.s>t)break;if(e.q===b&&t-e.s<.35)hit=Math.max(hit,1-(t-e.s)/.35)}g.strokeStyle=VC[b.v];g.lineWidth=3;g.beginPath();g.arc(x,y,12+12*hit,0,7);g.stroke();g.fillStyle=VC[b.v];g.beginPath();g.arc(x,y,9,0,7);g.fill();g.fillStyle=INK;g.font='800 12px Archivo,Arial';g.textAlign='center';g.fillText(b.v+1,x,y+4);g.textAlign='left'}}
/* ---- the score: one lane for each voice. The line is the direction: behind, left, in front, right, behind ---- */
let LX=132;const T=()=>Math.max(24,END+4),tx=(t,w)=>LX+t/T()*(w-LX-10),name=b=>MN[b.m]+(b.mx?', left and right changed':'')+(b.my?', front and back changed':'')+(b.bk?', backward':'')+(b.rot?`, turned ${b.rot}°`:'')+(b.st!==1?`, ${b.st>1?r3(b.st)+' times slower':r3(1/b.st)+' times faster'}`:'')+(b.sc<1?', nearer':b.sc>1?', farther':'');
function score(g,w,h,t,plain){LX=w<560?60:132;const s=S(),H=(h-22)/4;g.fillStyle=INK;g.fillRect(0,0,w,h);for(let v=0;v<4;v++){const y0=v*H;g.fillStyle=v%2?'#ffffff0c':'#ffffff05';g.fillRect(LX,y0,w-LX,H);g.fillStyle=VC[v];g.globalAlpha=s.vo[v].on?1:.4;g.font='800 15px Archivo,Arial';g.textAlign='left';g.fillText(w<560?`${v+1}`:`${v+1} ${SND[IN(v)-1][1]}`,6,y0+17);g.globalAlpha=1;g.font='600 10.5px Archivo,Arial';g.textAlign='right';g.fillStyle='#ffffffa0';[['behind',.06],['right',.27],['front',.5],['left',.73],['behind',.96]].forEach(([n,q])=>{if(H>70&&(q>.2||H>95))g.fillText(n,LX-5,y0+4+q*(H-8)+3);g.fillStyle='#ffffff22';g.fillRect(LX,y0+4+q*(H-8),w-LX,q===.5?1.5:.6);g.fillStyle='#ffffffa0'})}
 const st=[1,2,5,10,20,30,60].find(x=>tx(x,w)-LX>46)||120;g.textAlign='left';g.font='600 12px Archivo,Arial';for(let q=0;q<=T();q+=st){g.fillStyle='#ffffff18';g.fillRect(tx(q,w),0,1,h-20);g.fillStyle='#ffffffa0';g.fillText(mm(q),tx(q,w)+3,h-6)}
 s.bl.forEach((b,k)=>{const x=tx(b.s,w),x2=tx(b.s+len(b),w),y0=b.v*H+4,hh=H-8,Y=a=>y0+hh*(.5-.44*a/180);g.globalAlpha=s.vo[b.v].on?1:.35;g.fillStyle=MC[b.m]+(k===sel&&!plain?'44':'1e');g.fillRect(x,y0,x2-x,hh);if(k===sel&&!plain){g.strokeStyle='#fff';g.lineWidth=2;g.setLineDash([5,4]);g.strokeRect(x,y0,x2-x,hh);g.setLineDash([])}g.fillStyle=MC[b.m];g.font='800 13px Archivo,Arial';g.save();g.beginPath();g.rect(x,y0,x2-x-2,hh);g.clip();g.fillText(name(b),x+5,y0+13);g.restore();const n=Math.max(20,Math.round((x2-x)/3));let pv=null;g.strokeStyle=MC[b.m];g.lineCap='round';for(let i=0;i<=n;i++){const p=pos(b,i/n),a=azi(p),xx=x+(x2-x)*i/n,yy=Y(a);if(pv&&Math.abs(a-pv[2])<150&&Math.hypot(...p.map((q,j)=>q-pv[3][j]))<.35){g.lineWidth=1+6/(1+dis(p)/3);g.beginPath();g.moveTo(pv[0],pv[1]);g.lineTo(xx,yy);g.stroke()}pv=[xx,yy,a,p]}for(const e of EV)if(e.bl===k&&!e.long){const u=(e.s-b.s)/len(b),p=pos(b,u);g.fillStyle=X.play&&t>=e.s&&t<e.s+.25?'#fff':MC[b.m];g.beginPath();g.arc(tx(e.s,w),Y(azi(p)),2+4/(1+dis(p)/3),0,7);g.fill()}g.globalAlpha=1});
 g.fillStyle='#ff5a4d';g.fillRect(tx(clamp(t,0,T()),w)-1,0,2.5,h-20)}
/* ---- the pad: draw a motive ---- */
let hand=null;function pad(raw){const g=pd.g,w=pd.w,h=pd.h,M=SZ(w,h);floor(g,w,h,M);const p=raw||S().mot[cur].p;g.strokeStyle=MC[cur];g.lineWidth=3;g.lineCap=g.lineJoin='round';g.beginPath();p.forEach((q,i)=>{const x=w/2+q[0]*M,y=h/2-q[1]*M;i?g.lineTo(x,y):g.moveTo(x,y)});g.stroke();const d=(q,r)=>{g.beginPath();g.arc(w/2+q[0]*M,h/2-q[1]*M,r,0,7);g.fill()};g.fillStyle=MC[cur];if(!raw)for(let i=0;i<NP;i+=4)d(p[i],3.4);g.fillStyle='#fff';d(p[0],7)}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now())),sc=canvas($('#sc'),()=>X&&score(sc.g,sc.w,sc.h,X.now())),pd=canvas($('#pd'),()=>X&&pad());X=system(A);
const go=()=>{build();if(X.play){const P=X.play,t=X.now();P.l=A.events().sort((a,b)=>a.s-b.s);P.done=new Set(P.l.filter(e=>e.s<t+.02).map(e=>e.id))}X.done();panel();live();A.draw(X.now())},ch=f=>{X.keep();f();go()};
/* ---- what does the counterpoint do? ---- */
function look(){const s=S(),c={con:0,par:0,obl:0,one:0,two:0,all:0},sec=Array(8).fill(0);let most=0;for(let t=0;t<END;t+=.1){const on=s.bl.filter(b=>s.vo[b.v].on&&t>=b.s&&t<b.s+len(b)),M=on.map(b=>{const u=(t-b.s)/len(b),p=pos(b,u),q=pos(b,Math.min(1,u+.1/len(b)));return{a:azi(p),d:dis(p),w:wrap(azi(q)-azi(p))*10,p}});if(on.length)c.all++;most=Math.max(most,new Set(on.map(b=>b.v)).size);M.forEach(m=>sec[Math.floor(((m.a+382.5)%360)/45)%8]++);if(M.length>1){c.two++;let con=0,par=0,one=0;for(let i=0;i<M.length;i++)for(let j=i+1;j<M.length;j++){const a=M[i],b=M[j],x=Math.abs(a.w)>6,y=Math.abs(b.w)>6;if(x&&y)a.w*b.w<0?con++:par++;if(Math.hypot(a.p[0]-b.p[0],a.p[1]-b.p[1])<.18)one++}if(con&&con>=par)c.con++;else if(par)c.par++;else c.obl++;if(one)c.one++}}
 const pc=(a,b)=>Math.round(100*a/(b||1)),o=[],SN=['in front','in front on the right','on the right','behind on the right','behind','behind on the left','on the left','in front on the left'];if(!c.all)return['As soon as two voices move at the same time, you can read here what they do with each other.'];o.push(`${most===1?'Never more than one voice':`Up to ${most} voices`} at the same time.${most>1?` For ${pc(c.two,c.all)} percent of the piece, there are at least two.`:' They take turns, like question and answer.'}`);if(c.two){o.push(`Contrary motion ${pc(c.con,c.two)} percent, the same direction ${pc(c.par,c.two)} percent, one moves while the other one stays ${pc(c.obl,c.two)} percent.`);if(pc(c.par,c.two)>65)o.push('Most of the time, the voices turn the same way round. Then the ear makes one thing out of them. Mirror one of them, if you want two.');o.push(c.one?`For ${pc(c.one,c.two)} percent of this time, two sounds stand in the same place. This is the unison of space: a meeting, or a collision.`:'Two sounds never stand in the same place.')}const sum=sec.reduce((a,b)=>a+b,0),no=sec.map((v,i)=>v/sum<.02?i:-1).filter(i=>i>=0);o.push(no.length?`From here, there is nearly nothing to hear: ${no.map(i=>SN[i]).join(', ')}.`:'You use all eight directions.');return o}
function panel(){const s=S(),m=s.mot[cur],b=s.bl[sel];$$('#ms [data-m]').forEach(x=>x.setAttribute('aria-pressed',+x.dataset.m===cur));$('#len').value=m.len;$('#len-t').textContent=`${r3(m.len)} seconds`;$('#str').value=m.n;$('#acc').checked=!!m.acc;$('#mel').value=s.mel;s.vo.forEach((w,k)=>{$('#sn'+k).value=w.snd;$('#ky'+k).value=w.key;$('#on'+k).checked=!!w.on;$('#z'+k).value=w.z});$('#ops').classList.toggle('off',!b);$('#sl').textContent=b?`Voice ${b.v+1}, at ${mm(b.s)}: motive ${name(b)}.`:'Touch one of the boxes in the score. Then you can turn it round.';for(const k of['mx','my','bk'])$('#o-'+k).setAttribute('aria-pressed',!!b?.[k]);$('#ana').innerHTML=look().map(x=>`<li>${es(x)}</li>`).join('');$('#n').textContent=s.bl.length?`${s.bl.length} ${s.bl.length===1?'entry':'entries'}, ${mm(END)}`:''}
/* motives */
$('#ms').onclick=e=>{const k=e.target.closest('[data-m]')?.dataset.m;if(k!=null){cur=+k;panel();pad()}};$('#shp').onchange=e=>{const k=e.target.value;e.target.value='';if(k)ch(()=>{S().mot[cur].p=shape(k);say(`Motive ${MN[cur]} has a new way. Every entry of it has changed.`)})};
{let P=null;const pt=e=>{const[x,y]=at($('#pd'),e),M=SZ(pd.w,pd.h);let p=[(x-pd.w/2)/M,(pd.h/2-y)/M];const d=Math.hypot(...p);if(d>1.05)p=p.map(q=>q*1.05/d);return p};$('#pd').onpointerdown=e=>{e.preventDefault();$('#pd').setPointerCapture?.(e.pointerId);P=[[...pt(e),performance.now()]];hand=1};$('#pd').onpointermove=e=>{if(!P)return;P.push([...pt(e),performance.now()]);pad(P)};$('#pd').onpointerup=$('#pd').onpointercancel=()=>{if(!P)return;const l=P;P=null;hand=null;const D=(l.at(-1)[2]-l[0][2])/1000;X.keep();const m=S().mot[cur];if(l.length<4||D<.15){m.p=Array.from({length:NP},()=>[r3(l[0][0]),r3(l[0][1])]);say('It stays where you pressed.')}else{let j=0;m.p=Array.from({length:NP},(_,i)=>{const t=l[0][2]+i/(NP-1)*D*1000;while(j<l.length-2&&l[j+1][2]<t)j++;const a=l[j],b=l[j+1],f=clamp((t-a[2])/Math.max(1,b[2]-a[2]),0,1);return[r3(a[0]+(b[0]-a[0])*f),r3(a[1]+(b[1]-a[1])*f)]});m.len=r3(clamp(D,.5,24));say(`Your hand needed ${m.len.toFixed(1)} seconds. Motive ${MN[cur]} moves exactly as you did, also where you were slow.`)}go()}}
const slide=(id,f)=>{$('#'+id).onpointerdown=()=>X.keep();$('#'+id).oninput=e=>{f(+e.target.value);go()}};slide('len',v=>S().mot[cur].len=v);$('#str').onchange=e=>ch(()=>S().mot[cur].n=+e.target.value);$('#acc').onchange=e=>ch(()=>S().mot[cur].acc=e.target.checked?1:0);$('#mel').onchange=e=>ch(()=>S().mel=e.target.value);
$('#hm').onclick=()=>{if(X.play)X.halt();const k=X.S.bl,b=B(sel>=0?k[sel].v:0,cur,0);X.S.bl=[b];build();const r=EV.map(e=>row(e,e.s+.05)).join('\n'),d=END;X.S.bl=k;build();clearTimeout(lt);(async()=>{try{X.first();await X.ready()}catch{return}await X.evalCode(TAB());X.hear(r,`Motive ${MN[cur]}, alone. ${d.toFixed(1)} seconds.`)})()};
for(let k=0;k<4;k++){$('#sn'+k).onchange=e=>ch(()=>S().vo[k].snd=e.target.value);$('#ky'+k).onchange=e=>ch(()=>S().vo[k].key=+e.target.value);$('#on'+k).onchange=e=>ch(()=>S().vo[k].on=e.target.checked?1:0);slide('z'+k,v=>S().vo[k].z=v)}
/* entries */
const room_=(v,s,d,not)=>!S().bl.some((b,i)=>i!==not&&b.v===v&&b.s<s+d-.01&&b.s+len(b)>s+.01),free=(v,s,d)=>{for(let q=s;q<600;q+=.25)if(room_(v,q,d))return r3(q);return s},put=(b)=>{if(S().bl.length>=80)return say('Eighty entries are enough for one piece.');b.s=free(b.v,b.s,len(b));ch(()=>{S().bl.push(b);sel=S().bl.length-1});return b};
$$('#ad [data-v]').forEach(x=>x.onclick=()=>{const v=+x.dataset.v,l=S().bl.filter(b=>b.v===v),b=put(B(v,cur,r3(Math.max(0,...l.map(b=>b.s+len(b))))));if(b)say(`Motive ${MN[cur]} enters in voice ${v+1}, at ${mm(b.s)}.`)});
const OP={mx:b=>b.mx^=1,my:b=>b.my^=1,bk:b=>b.bk^=1,rot:b=>b.rot=(b.rot+90)%360,slow:b=>b.st=Math.min(4,b.st*2),fast:b=>b.st=Math.max(.25,b.st/2),near:b=>b.sc=r3(Math.max(.25,b.sc*.7)),far:b=>b.sc=r3(Math.min(1.5,b.sc/.7))},SAY={mx:'Mirrored: left is right now.',my:'Mirrored: what was in front of you is behind you.',bk:'Backward: the last place is the first one.',rot:'Turned by a quarter of the circle.',slow:'Twice as slow. In a fugue, this is an augmentation.',fast:'Twice as fast. In a fugue, this is a diminution.',near:'Nearer to you.',far:'Farther away.'};
$('#ops').onclick=e=>{const k=e.target.closest('[data-o]')?.dataset.o,b=S().bl[sel];if(!k||!b)return;if(k==='ans'){const v=(b.v+1)%4,n=put({...b,v,s:r3(b.s+len(b)*.5)});if(n)say(`Voice ${v+1} imitates. It comes half a motive later. Now turn it round.`);return}if(k==='copy'){put({...b,s:r3(b.s+len(b))});return}if(k==='del'){ch(()=>{S().bl.splice(sel,1);sel=-1});return}ch(()=>{OP[k](b);if(!room_(b.v,b.s,len(b),sel))b.s=(()=>{const s=b.s;S().bl.splice(sel,1);const q=free(b.v,s,len(b));S().bl.splice(sel,0,b);return q})()});say(SAY[k])};
{let P=null;const hit=(x,y)=>{const H=(sc.h-22)/4,v=clamp(Math.floor(y/H),0,3),t=(x-LX)/(sc.w-LX-10)*T();return{v,t,k:S().bl.findIndex(b=>b.v===v&&t>=b.s&&t<=b.s+len(b))}};$('#sc').onpointerdown=e=>{const[x,y]=at($('#sc'),e),h=hit(x,y);$('#sc').focus({preventScroll:true});if(x<LX)return;if(h.k<0||y>sc.h-22){sel=-1;const t=clamp(h.t,0,END);X.head=t;if(X.play)X.start(t);panel();A.draw(t);return}sel=h.k;cur=S().bl[sel].m;const b=S().bl[sel];P={dx:h.t-b.s,b,was:{s:b.s,v:b.v},x,y};$('#sc').setPointerCapture?.(e.pointerId);panel();A.draw(X.now())};
$('#sc').onpointermove=e=>{if(!P)return;const[x,y]=at($('#sc'),e);if(!P.go&&Math.hypot(x-P.x,y-P.y)<5)return;if(!P.go){P.go=1;X.keep()}const h=hit(x,y),s=Math.round(Math.max(0,h.t-P.dx)*4)/4,k=S().bl.indexOf(P.b);if(room_(h.v,s,len(P.b),k)){P.b.s=s;P.b.v=h.v;score(sc.g,sc.w,sc.h,X.now())}};$('#sc').onpointerup=$('#sc').onpointercancel=()=>{if(P?.go)go();P=null};
$('#sc').onkeydown=e=>{const b=S().bl[sel],k=e.key;if(k===' '){e.preventDefault();return $('#play').click()}if(!b)return;if(k==='Delete'||k==='Backspace'){e.preventDefault();ch(()=>{S().bl.splice(sel,1);sel=-1})}else if(/^Arrow/.test(k)){e.preventDefault();const s=r3(Math.max(0,b.s+(k==='ArrowLeft'?-.25:k==='ArrowRight'?.25:0))),v=clamp(b.v+(k==='ArrowUp'?-1:k==='ArrowDown'?1:0),0,3);if(room_(v,s,len(b),sel))ch(()=>{b.s=s;b.v=v})}}}
const load=o=>{const by=S().by;sel=-1;X.S={...fresh(),...o,by}};$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;X.keep();if(X.play)X.halt(1);load({...EX[k][1](),title:EX[k][0]});X.head=0;X.all();begin()};const begin=async()=>{if(X.eng){clearTimeout(lt);await X.evalCode(TAB())}X.start(0)};
$('#deal').onclick=()=>{const r=rnd(Date.now()%1e6),p=l=>l[Math.floor(r()*l.length)],K=Object.keys(SH).filter(k=>k!=='still'),m=[mot(p(K),p([3,4,5]),p([6,7,8,9])),mot(p(K),p([6,8]),p([0,0,12,16])),mot(p(['leap','near','come']),p([2,3]),p([4,5]),p([0,1]))],bl=[],e=p([1,1.5,2,2.5]),tf=()=>({mx:r()<.45?1:0,my:r()<.25?1:0,bk:r()<.25?1:0,rot:p([0,0,90,180,270])}),L=(v,k,s,x)=>{const d=m[k].len*(x.st||1);if(!bl.some(b=>b.v===v&&b.s<s+d&&b.s+m[b.m].len*b.st>s))bl.push(B(v,k,r3(s),x))};X.keep();if(X.play)X.halt(1);for(let v=0;v<4;v++)L(v,0,v*e,v?tf():{});let t=m[0].len+3*e;for(let i=0;i<3;i++){L(i%4,1,t+i*1.5,tf());L((i+1)%4,2,t+2+i*3,tf())}t+=12;L(3,0,t,{...tf(),st:2});for(let v=0;v<3;v++)L(v,0,t+v*1.5,tf());load({mot:m,bl,vo:V([0,1,2,3].map(v=>[p(['wood','glass','metal','breath','voice','insect'].slice(0,v===3?6:4)),[72,67,60,55][v]+p([0,2,-3]),1])),mel:p(['none','near','front'])});X.head=0;X.all();begin()};
/* the tour. Put on headphones */
const two=(x,y={})=>({mot:[mot('arc',4,8),mot('orbit',8),mot('leap',3,4)],vo:V([['wood',67],['glass',76],['metal',60],['breath',62]]),...y,bl:x}),ST=[['Put on your headphones. This is motive A. It has no melody, always the same tone. What moves is the place: from the left to the right, in front of you.',()=>two([B(0,0,0),B(0,0,4.6)])],['Now a second voice says the same. But it comes later, and its left is your right. This is imitation, with a mirror.',()=>two([B(0,0,0),B(1,0,2,{mx:1}),B(0,0,4.5),B(1,0,6.5,{mx:1})])],['The same motive, turned by half a circle. Now it goes past behind your back.',()=>two([B(0,0,0),B(1,0,4.5,{rot:180})])],['Two voices walk round you, in opposite directions. In counterpoint, this is called contrary motion. Where do they meet?',()=>two([B(0,1,0),B(1,1,0,{mx:1})],{vo:V([['voice',57],['glass',76],['metal',60],['breath',62]])})],['Close, and far away. The same way, once at a third of the distance, and then wide. Listen to how the room answers.',()=>two([B(0,0,0,{sc:.35}),B(0,0,4.6,{sc:1.5})])],['And now a whole fugue. The subject enters in front of you, the answer on the right, and the third voice behind you. Follow one of them only.',()=>EX.fugue[1]()]];let sp=0;
const tour=()=>{$('#tour').hidden=false;$('#tt').textContent=`${sp+1} of ${ST.length}. ${ST[sp][0]}`;$('#tb').classList.toggle('off',!sp);$('#tn').textContent=sp===ST.length-1?'Done':'Next step';if(X.play)X.halt(1);X.keep();load(ST[sp][1]());X.head=0;X.all();begin()};$('#lead').onclick=()=>{sp=0;tour()};$('#tn').onclick=()=>{if(sp===ST.length-1)return $('#tour').hidden=true;sp++;tour()};$('#tb').onclick=()=>{if(sp){sp--;tour()}};
self.SPT={X,A,EX,get EV(){return EV},get END(){return END},code,get sel(){return sel}};load({...EX.fugue[1](),title:EX.fugue[0]});X.init().then(()=>{build();X.all();self.SPT.ok=1});
