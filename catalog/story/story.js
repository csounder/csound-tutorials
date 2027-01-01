/* Csound Story Forms: a line on a napkin, five characters made of two sine waves, and what happens to them. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,rnd,es,system,CSD,canvas,at}from'./core.js';
const INK='#14162a',PAPER='#fdfaf2',PI=Math.PI;
/* the kinds of characters: name, color, how long a tone rings (0: as long as the motive says), loudness, the home of its voice */
const TY=[['The Bell','#b8860b',3.4,.62,74],['The Stick','#a0522d',.3,1.15,62],['The Horn','#c62828',0,.5,58],['The Reed','#2e7d32',0,.55,65],['The Singer','#8e24aa',0,.52,62],['The Glass','#0277bd',1.5,.62,86],['The Cricket','#558b2f',0,.55,93],['The Deep One','#37474f',0,.72,41]];
/* what can happen in a scene */
const AC={comes:'Somebody comes in',talk:'They talk, one after the other',quarrel:'They quarrel',one:'They are of one mind',becomes:'One becomes the other',passes:'Somebody rushes past',crowd:'Everybody at once',leaves:'Somebody goes away',think:'A thought: nothing happens',nothing:'Silence',remember:'It comes back from the past',mirror:'The same as before, backward'};
const SCALE=[0,1,3,7,8],deg=n=>SCALE[((n%5)+5)%5]+12*Math.floor(n/5);
const sc=(a,n,w,t=.4,past=0)=>({a,n,w,t,past});
const CH=(l,sd=1)=>l.map(([k,nm,tr=0],i)=>({k,n:nm||TY[k][0],key:TY[k][4]+tr,z:1,sd:sd*10+i}));
const fresh=()=>({sty:1,title:'',by:'',room:.45,vol:1,form:'e',ln:[],ch:CH([[0],[1],[2],[4],[6]]),se:[]});
/* the napkins: points of the line, 0 to 1, y downward */
const FO={dash:['This happened, and then this','dashes, and now and then an exclamation mark',null],trough:['The trough','you are in the scene, you go down to what one has to know, and you come back',[[.04,.34],[.17,.34],[.3,.34],[.37,.8],[.5,.82],[.62,.8],[.69,.34],[.83,.34],[.96,.34]]],e:['The e','it begins near the end, loops back into the past, and then goes on to where it has to go',[[.3,.52],[.5,.53],[.68,.38],[.56,.14],[.34,.18],[.2,.45],[.27,.74],[.48,.87],[.7,.78],[.86,.48],[.96,.14]]],v:['The V','a scene, down to the reasons, up again, and then several lines at the same time',[[.03,.3],[.18,.3],[.31,.84],[.44,.3],[.56,.3]]],hill:['The mountain','everything climbs to one place, and after that one only goes down',[[.03,.88],[.2,.8],[.42,.58],[.62,.28],[.72,.1],[.8,.34],[.96,.62]]],arch:['There, and back the same way','in the middle one turns round, and everything comes once more, backward',[[.04,.88],[.12,.5],[.28,.2],[.5,.1],[.72,.2],[.88,.5],[.96,.88]]],own:['My own line','',[]]};
const EX={e:['The Bell Who Came Back',()=>({form:'e',ch:CH([[0,'The Bell'],[1,'The Stick'],[2,'The Horn'],[4,'The Singer'],[6,'The Cricket']],3),se:[sc('comes',9,[0],.45),sc('quarrel',7,[0,2],.7),sc('think',5,[0],.1),sc('comes',10,[3],.15,1),sc('talk',11,[3,0],.25,1),sc('leaves',8,[3],.15,1),sc('comes',7,[1,0],.5),sc('crowd',12,[0,1,2,4],.95),sc('one',9,[0,3],.3)]})],
trough:['Down into the Cellar',()=>({form:'trough',ch:CH([[3,'The Reed'],[7,'The Deep One'],[5,'The Glass'],[1,'The Stick']],5),se:[sc('comes',8,[0],.5),sc('talk',9,[0,3],.6),sc('comes',12,[1],.1),sc('remember',12,[0],.1,1),sc('talk',10,[1,2],.2),sc('quarrel',8,[0,3],.8),sc('one',9,[0,2],.5)]})],
v:['Three Strangers at a Well',()=>({form:'v',ch:CH([[4,'The one from the east'],[2,'The one from the hills'],[3,'The one who was there'],[7,'The well'],[5,'Water']],8),se:[sc('comes',8,[2],.4),sc('talk',9,[2,4],.45),sc('comes',11,[3],.08,1),sc('comes',8,[2],.5),sc('comes',8,[0,3],.4),sc('comes',8,[1,4],.45),sc('talk',8,[2,0],.5),sc('talk',8,[1,2],.6),sc('one',11,[0,1,2,3],.7)]})],
dash:['It Happened on a Tuesday',()=>({form:'dash',ch:CH([[1,'The Stick'],[6,'The Cricket'],[2,'The Horn'],[0,'The Bell']],2),se:[sc('comes',6,[0],.5),sc('comes',6,[1],.5),sc('talk',7,[0,1],.6),sc('think',5,[3],.1),sc('passes',6,[2,0],.7),sc('quarrel',7,[0,2],.8),sc('comes',6,[1],.4),sc('think',8,[3,2],.1),sc('leaves',7,[0],.3)]})],
hill:['The Mountain and the Fly',()=>({form:'hill',ch:CH([[7,'The Mountain'],[6,'The Fly'],[1,'The Stones'],[2,'The Wind up there',5]],6),se:[sc('comes',11,[0],.1),sc('talk',9,[0,1],.3),sc('quarrel',9,[1,2],.5),sc('crowd',10,[0,1,2],.75),sc('crowd',9,[0,1,2,3],1),sc('think',6,[3],.2),sc('passes',7,[1,0],.4),sc('leaves',9,[1],.1)]})],
arch:['The Same Way Home',()=>({form:'arch',ch:CH([[5,'The Glass'],[3,'The Reed'],[0,'The Bell'],[1,'The Stick']],9),se:[sc('comes',8,[0],.2),sc('talk',9,[0,1],.45),sc('quarrel',9,[1,3],.8),sc('think',7,[2],.3),sc('mirror',9,[1,3],.8),sc('mirror',9,[0,1],.45),sc('mirror',8,[0],.2)]})]};
let X=null,EV=[],BD=[],END=0,si=0;const S=()=>X.S,hz=k=>r3(440*2**((k-69)/12));
/* ---- a motive: three to five tones that belong to this character alone ---- */
const motive=c=>{const R=rnd(c.sd),n=3+Math.floor(R()*3),L=[.5,.5,1,1,1.5,.75],b=[.5,.34,.52,.42,.6,.36,.24,1.1][c.k];let d=Math.floor(R()*3);const o=[];for(let i=0;i<n;i++){o.push([d,L[Math.floor(R()*6)]*b]);d+=[-2,-1,1,2,3,-3][Math.floor(R()*6)];d=clamp(d,-4,6)}o[n-1][1]*=1.7;return o};
const home=i=>{const a=[-52,38,-12,68,14][i]*PI/180,d=[2.6,3,3.6,3.2,2.2][i];return[d*Math.sin(a),d*Math.cos(a)]};
/* ---- the scenes become tones ---- */
function build(){const s=S();EV=[];BD=[];let t0=0;const C=s.ch.map(motive);s.se.forEach((q,i)=>{const R=rnd(i*31+s.ch.reduce((a,c)=>a+c.sd,1)),w=q.w.filter(c=>s.ch[c]),far=q.past?4:1,slow=q.past?1.55:1,T=clamp(q.t,0,1),L=[];
  /* one tone: character, when, how long, which step, and where */
  const add=(c,t,d,st,o={})=>{if(t>=q.n-.05||t<0)return;const h=s.ch[c],y=TY[h.k],[hx,hy]=home(c),r=o.r??1,long=o.d||(y[2]?y[2]*(.7+.6*R()):d*.95),dd=Math.min(long*(y[2]?1:1),q.n-t+(y[2]?1.2:.15)),x0=o.p?o.p[0]:hx*r*far,y0=o.p?o.p[1]:hy*r*far;L.push({c,s:t,d:Math.max(.08,dd),z:h.z*(o.z??1)*(.55+.5*T)*(q.past?.9:1),key:h.key+deg(st)+(o.tr||0),ix:(o.ix??1)*(.45+.9*T)*(q.past?.4:1),p:[x0,y0,...(o.p?[o.p[2],o.p[3]]:[x0,y0])]})};
  /* one motive, in a tempo; returns when it is over */
  const say1=(c,t,o={})=>{const sp=slow*(1.25-.55*T)*(o.sp||1);let st=o.up||0;const m=o.back?[...C[c]].reverse():C[c];for(const[d,l]of m){const g=o.g?o.g(t/q.n):{};if(!(o.skip&&R()<o.skip))add(o.as?.(t/q.n)??c,t,l*sp,(o.inv?-d:d)+st,{...o,...g});t+=l*sp}return t};
  const A0=w[0],B0=w[1]??w[0];if(w.length||q.a==='mirror')switch(q.a){
   case'comes':{w.forEach((c,k)=>{let t=k*1.1+.1,n=0;while(t<q.n-.6){t=say1(c,t,{g:u=>({r:Math.max(1,3.2-5*u)}),up:n%3===2?2:0})+(1.1-.7*T)*(1+R())*slow+(k?.8:0);n++}});break}
   case'talk':{let t=.1,k=0;while(t<q.n-.5){const c=w[k%w.length];t=say1(c,t,{up:k%4===2?1:0,inv:k%4===3})+(.55-.35*T)*slow+.1*R();k++}break}
   case'quarrel':w.forEach((c,k)=>{let t=.1+k*.35,n=0;while(t<q.n-.15){t=say1(c,t,{sp:.72-.3*t/q.n,up:Math.floor(n/2),ix:1+.9*t/q.n,g:u=>({r:1-.55*u})})+.12*R();n++}});break;
   case'one':{let t=.1,n=0;const m=C[A0];while(t<q.n-.5){for(const[d,l]of m){w.forEach((c,k)=>add(c,t+k*.012,l*1.5*slow,d+k*2+(n%2?1:0),{z:.9}));t+=l*1.5*slow}t+=.5*slow;n++}break}
   case'becomes':{let t=.1;while(t<q.n-.4)t=say1(A0,t,{as:u=>R()<(u-.12)*1.3?B0:A0})+.25*slow;break}
   case'passes':{const v=clamp(10+18*T,8,30),x=q.n*v/2,sg=R()<.5?1:-1;add(A0,0,q.n,0,{d:q.n,p:[-sg*x,3.5,sg*x,3.5],z:1.7});add(A0,.02,q.n,2,{d:q.n,p:[-sg*x*1.02,4,sg*x,4],z:1.2});if(w[1]!=null){let t=1.2;while(t<q.n-.5)t=say1(w[1],t,{z:.6})+1.2}break}
   case'crowd':w.forEach((c,k)=>{let t=.1+k*.5*(1-T),n=0;while(t<q.n-.15){t=say1(c,t,{sp:.85-.25*T,up:Math.floor(3*t/q.n)+(n%2),z:.62+.38*t/q.n,ix:.8+.8*t/q.n})+.3*R()*(1-T);n++}});break;
   case'leaves':{let t=.1;while(t<q.n-.4)t=say1(A0,t,{skip:.75*t/q.n,g:u=>({r:1+8*u*u,z:1-.5*u}),sp:1+.6*t/q.n})+.4+1.2*t/q.n;break}
   case'think':w.forEach((c,k)=>{const h=s.ch[c];if(TY[h.k][2])for(let t=.3+k*1.4;t<q.n-1;t+=3.2)add(c,t,1,k*2,{d:Math.min(5,q.n-t+1.5),ix:.5,z:.8,r:.8});else add(c,.4+k*.9,q.n,k*2,{d:q.n-.8-k*.9,ix:.35,z:.75,r:.8})});break;
   case'remember':{const src=BD.find(b=>!b.q.past&&b.q.a!=='think'&&b.q.a!=='nothing'&&b.q.w.some(c=>w.includes(c)));if(src){const k=clamp(q.n/src.d,1.35,2.2);for(const e of src.L)if(e.s*k<q.n-.1)L.push({...e,s:e.s*k,d:Math.min(e.d*k,q.n-e.s*k+1.2),z:e.z*.62,ix:e.ix*.3,p:e.p.map(v=>v*4)})}else{let t=.1;while(t<q.n-.5)t=say1(A0,t)+1}break}
   case'mirror':{const fst=s.se.findIndex(x=>x.a==='mirror'),l=BD.filter(b=>b.i<fst&&!['think','nothing','mirror'].includes(b.q.a)),k=s.se.slice(0,i).filter(x=>x.a==='mirror').length,src=l[l.length-1-k];if(src)for(const e of src.L){const on=e.s,d=TY[s.ch[e.c].k][2]?0:e.d,x=(src.d-on-d)*q.n/src.d;if(x>=0&&x<q.n-.05)L.push({...e,s:x,p:[e.p[2],e.p[3],e.p[0],e.p[1]]})}break}}
  L.sort((a,b)=>a.s-b.s);BD.push({t:t0,d:q.n,q,i,L});for(const e of L)EV.push({...e,s:r3(t0+e.s),d:r3(e.d),z:r3(e.z),id:'e'+EV.length,i});t0+=q.n});END=t0;EV.sort((a,b)=>a.s-b.s)}
const row=(e,a,c=0)=>{const k=S().ch[e.c].k,f=c/e.d,p=e.p,x=p[0]+(p[2]-p[0])*f,y=p[1]+(p[3]-p[1])*f;return`i ${k+1} ${r3(a)} ${r3(Math.max(.05,e.d-c))} ${r3(e.z*TY[k][3]*.5)} ${hz(e.key)} ${r3(e.ix)} ${r3(x)} ${r3(y)} ${r3(p[2])} ${r3(p[3])}`};
/* ---- Csound: eight times the same idea, two sine waves ---- */
const PLACE=`; ---- where is it? From p7 p8 to p9 p10, in meters. p7 and p9 are left and right, p8 and p10 are how far in front
kx     line p7, p3, p9
ky     line p8, p3, p10
kdis   = sqrt(kx*kx+ky*ky)
kazim  = taninv2(kx, ky+.0001)*57.2958
kelev  = 0
asig   vdelay3 asig*linseg:a(1, max(p3-.03, .001), 1, .03, 0), a(.1+kdis/343*1000), 1000   ; the way through the air: this is the Doppler effect
asig   butterlp asig, 1200+14000*exp(-kdis*.08)
asig   = asig*p4*1.6/(1+(kdis/4)^1.1)
kwet   = .12+.035*min(kdis, 14)
kplace = .5+.46*sin(kazim*.0174533)
aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*kwet
endin`;
const IN=[`instr 1                              ; the Bell. Carrier 1, modulator 1.4: the partials do not fit together
aenv   expon 1, p3, .001
kidx   expon 5*p6+.1, p3, .1
amod   poscil kidx*p5*1.4, p5*1.4
asig   poscil aenv, p5+amod`,
`instr 2                              ; the Stick. The index is large for 30 milliseconds, and then it is gone
aenv   expon 1, p3, .001
kidx   expseg 12*p6+.1, .03, 1, p3, .01
amod   poscil kidx*p5*.6875, p5*.6875
asig   poscil aenv, p5+amod`,
`instr 3                              ; the Horn. 1 to 1, and the louder it is, the brighter it is. This is what makes it brass
kenv   linseg 0, min(.07, p3*.3), 1, max(p3*.5, .01), .75, max(p3*.2, .02), 0
amod   poscil kenv*4.5*p6*p5, p5
asig   poscil kenv, p5*(1+.004*poscil:k(linseg:k(0, .3, 1), 5.4))+amod`,
`instr 4                              ; the Reed. 3 to 2: every second partial is missing
kenv   linseg 0, min(.05, p3*.3), 1, max(p3-.15, .01), .85, min(.1, p3*.4), 0
kidx   linseg 1, min(.1, p3*.4), 2.6*p6+.3, p3, 1.8*p6+.2
amod   poscil kidx*p5*2, p5*2
asig   poscil kenv, p5*3+amod`,
`instr 5                              ; the Singer. One modulator, and two carriers: the second one is her formant
kvib   = 1+.011*poscil:k(linseg:k(0, min(.35, p3*.5), 1), 5.2)+.003*jitter(1, 2, 6)
kenv   linseg 0, min(.14, p3*.3), 1, max(p3*.5, .01), .9, max(p3*.25, .03), 0
ifor   = int(2700/p5+.5)
amod   poscil (.35+.5*p6)*p5, p5*kvib
a1     poscil kenv, p5*kvib+amod
a2     poscil kenv*.16*(.6+p6), p5*ifor*kvib+amod*1.5
a3     poscil kenv*.25, p5*2*kvib+amod
asig   = a1+a2+a3`,
`instr 6                              ; the Glass. 1 to 3.5, and a small index
aenv   expon 1, p3, .001
kidx   expon 2.2*p6+.1, p3*.5, .05
amod   poscil kidx*p5*3.5, p5*3.5
asig   poscil aenv, p5+amod`,
`instr 7                              ; the Cricket. The modulator is so slow that one hears it as a rattle
kenv   linseg 0, min(.01, p3*.2), 1, max(p3*.6, .01), .8, max(p3*.2, .01), 0
amod   poscil (3+5*p6)*p5*.043, p5*.043
asig   poscil kenv*(.55+.45*poscil:k(1, 27)), p5+amod`,
`instr 8                              ; the Deep One. The index opens and closes very slowly
kenv   linseg 0, min(.5, p3*.3), 1, max(p3*.4, .01), 1, max(p3*.3, .05), 0
kidx   linseg .2, p3*.55, 4.5*p6+.3, p3*.45, .2
amod   poscil kidx*p5*1.4142, p5*1.4142
a1     poscil kenv, p5+amod
a2     poscil kenv*.6, p5*1.004+amod
asig   = a1+a2`];
const RC=`instr 90                             ; the room, and out. There is no other effect in this piece
aw1, aw2 reverbsc gaW, delay(gaW, .017), .88, 6500
       outs tanh((gaL+aw1*gkRoom*1.5)*gkVol)*.85, tanh((gaR+aw2*gkRoom*1.5)*gkVol)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
const ORC=u=>'gaW    init 0\n\n'+IN.map((t,i)=>u&&!u.includes(i+1)?'':t+'\n'+PLACE).filter(Boolean).join('\n\n');
const used=()=>S().ch.map((_,i)=>i).filter(i=>EV.some(e=>e.c===i)),VN=i=>`${i+1}. ${S().ch[i].n.replace(/[\r\n;]/g,' ')}`;
const A={key:'drb-story',ext:'sty',name:'my-story',film:'Csound Story Forms',empty:'The napkin is empty. Begin with one of the stories.',nums:[1,2,3,4,5,6,7,8],ctl:['room','vol'],roomCode:RC,w:1800,h:1350,fresh,events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+3,live:()=>ORC(),
 csd(){const u=used();return CSD(S(),{what:'Made with Csound Story Forms',roomCode:RC,extra:`; The form: ${FO[S().form][0]}\n${S().se.map((q,i)=>`; ${mm(BD[i].t)}  ${AC[q.a]}${q.w.length&&q.a!=='nothing'?': '+q.w.map(c=>S().ch[c]?.n).join(', '):''}${q.past?' (long ago)':''}`).join('\n').replace(/\r/g,' ')}\n; Two sine waves for each tone, a room, and the Doppler effect. Nothing else.\n`,orc:ORC([...new Set(u.map(i=>S().ch[i].k+1))]),score:u.map(i=>`; ---- ${VN(i)}\n`+EV.filter(e=>e.c===i).map(e=>row(e,e.s)).join('\n')).join('\n\n')+`\n\ni 90 0 ${r3(END+5)}`})},
 stems(){const u=used();return{names:u.map(i=>S().ch[i].n),tag:(l,h)=>u.findIndex(i=>h.startsWith(`; ---- ${i+1}. `))}},
 show(){si=clamp(si,0,Math.max(0,S().se.length-1));build();panel()},draw(t){if(np.w&&!pen)napkin(np.g,np.w,np.h,t);if(cv.w)score(cv.g,cv.w,cv.h,t)},paint(g,w,h,t,plain){const q=Math.round(h*.55);g.save();napkin(g,w,q,t??-1,1);g.restore();g.save();g.translate(0,q);score(g,w,h-q,t??-1,1);g.restore()}};
/* ---- the signs ---- */
function icon(g,k,x,y,r,col,a=1){g.save();g.translate(x,y);g.globalAlpha*=a;g.fillStyle=g.strokeStyle=col;g.lineWidth=Math.max(1.5,r*.24);g.lineCap=g.lineJoin='round';g.beginPath();
 if(k===0){g.moveTo(-r,r*.6);g.quadraticCurveTo(-r*.6,r*.3,-r*.55,-r*.2);g.arc(0,-r*.25,r*.55,PI,0);g.quadraticCurveTo(r*.6,r*.3,r,r*.6);g.closePath();g.fill();g.beginPath();g.arc(0,r*.85,r*.2,0,7);g.fill()}
 else if(k===1){g.rotate(.5);g.fillRect(-r*.22,-r,r*.44,r*2)}
 else if(k===2){g.moveTo(-r,-r*.15);g.lineTo(r*.1,-r*.25);g.lineTo(r,-r*.9);g.lineTo(r,r*.9);g.lineTo(r*.1,r*.25);g.lineTo(-r,r*.15);g.closePath();g.fill()}
 else if(k===3){g.ellipse(0,0,r*.38,r,.35,0,7);g.fill()}
 else if(k===4){g.arc(0,0,r*.85,0,7);g.stroke();g.beginPath();g.ellipse(0,r*.2,r*.25,r*.36,0,0,7);g.fill()}
 else if(k===5){g.moveTo(0,-r);g.lineTo(r*.75,0);g.lineTo(0,r);g.lineTo(-r*.75,0);g.closePath();g.fill()}
 else if(k===6){for(let i=0;i<7;i++)g.lineTo(-r+i*r/3,i%2?-r*.55:r*.55);g.stroke()}
 else{for(let j=0;j<2;j++){g.moveTo(-r,(j-.4)*r*.7);g.bezierCurveTo(-r*.4,(j-1.3)*r*.7,r*.4,(j+.5)*r*.7,r,(j-.4)*r*.7)}g.stroke()}g.restore()}
/* ---- the line, and the place of a moment on it ---- */
const cr=(p,n=14)=>{const o=[];for(let i=0;i<p.length-1;i++){const a=p[Math.max(0,i-1)],b=p[i],c=p[i+1],d=p[Math.min(p.length-1,i+2)];for(let j=0;j<n;j++){const t=j/n,f=q=>.5*(2*b[q]+(c[q]-a[q])*t+(2*a[q]-5*b[q]+4*c[q]-d[q])*t*t+(3*b[q]-a[q]-3*c[q]+d[q])*t*t*t);o.push([f(0),f(1)])}}o.push(p.at(-1));return o};
const pts=()=>{const s=S();return s.form==='own'?s.ln:FO[s.form][2]?cr(FO[s.form][2]):[]};
const walk=(p,u)=>{let L=0;const l=[0];for(let i=1;i<p.length;i++)l.push(L+=Math.hypot(p[i][0]-p[i-1][0],p[i][1]-p[i-1][1]));const q=clamp(u,0,1)*L;let i=1;while(i<p.length-1&&l[i]<q)i++;const f=(q-l[i-1])/((l[i]-l[i-1])||1);return[p[i-1][0]+(p[i][0]-p[i-1][0])*f,p[i-1][1]+(p[i][1]-p[i-1][1])*f,p[i][0]-p[i-1][0]]};
const spot=(t,b)=>{const s=S(),u=t/(END||1);if(s.form==='dash')return[.03+.94*u,.46];if(s.form==='v'){const k=.58;if(u<k)return walk(pts(),u/k);const i=b?.i??BD.findIndex(x=>t>=x.t&&t<x.t+x.d);return[.58+.39*(u-k)/(1-k),[.16,.32,.48][(i<0?0:i)%3]]}const p=pts();return p.length>1?walk(p,u):[.05+.9*u,.5]};
function napkin(g,w,h,t,plain){const s=S(),P=([x,y])=>[x*w,26+y*(h-56)];g.fillStyle=PAPER;g.fillRect(0,0,w,h);g.strokeStyle='#e6dcc0';g.lineWidth=2;g.setLineDash([7,6]);g.strokeRect(9,9,w-18,h-18);g.setLineDash([]);g.strokeStyle=INK;g.lineWidth=Math.max(3.5,w/260);g.lineCap=g.lineJoin='round';const p=pts(),str=l=>{g.beginPath();l.forEach((q,i)=>{const[x,y]=P(q);i?g.lineTo(x,y):g.moveTo(x,y)});g.stroke()};
 if(!BD.length&&s.form!=='own'){g.fillStyle=INK;g.font='700 19px Archivo,Arial';g.fillText('Begin with one of the stories.',28,h/2);return}if(s.form==='own'&&p.length<2){g.fillStyle='#14162a99';g.font='700 19px Archivo,Arial';g.fillText('Draw the line of your story here, in one stroke.',28,h/2);return}
 if(s.form==='dash')for(const b of BD){const a=spot(b.t,b),z=spot(b.t+b.d,b);if(b.q.a==='think'){const x=(a[0]+z[0])/2;str([[x,.2],[x,.52]]);g.beginPath();const[X0,Y0]=P([x,.64]);g.arc(X0,Y0,w/220+2,0,7);g.fillStyle=INK;g.fill()}else str([[a[0]+.008,.46],[z[0]-.008,.46]])}else{if(p.length>1)str(p);if(s.form==='v'){str([[.56,.3],[.58,.16],[.97,.16]]);str([[.56,.3],[.58,.32],[.97,.32]]);str([[.56,.3],[.58,.48],[.97,.48]])}}
 BD.forEach((b,i)=>{const c=spot(b.t+b.d/2,b),[x,y]=P(c),on=t>=b.t&&t<b.t+b.d&&t>0,W=b.q.a==='nothing'?[]:b.q.w.filter(c=>s.ch[c]),R=clamp(w/85,9,20),up=c[1]>.72?-1:1,d0=s.form==='dash'?[0,0]:spot(b.t+b.d*.45,b),d1=s.form==='dash'?[1,0]:spot(b.t+b.d*.55,b),dx=(d1[0]-d0[0])*w,dy=(d1[1]-d0[1])*(h-56),steep=Math.abs(dy)>Math.abs(dx)*.55&&!(s.form==='v'&&i>5),hw=Math.max(1,W.length)*R*1.05+R*1.2,yy=s.form==='dash'?y+R*3:steep?y+R*.1:y+up*R*2.1+(up>0?2:0),xx=steep?clamp(x+(c[0]>.5?-1:1)*hw,hw,w-hw):x;if(i===si&&!plain||on){g.fillStyle=on?'#ffd21f':'#ffd21f66';const l=Math.max(1,W.length)*R*2.1;g.beginPath();g.roundRect(xx-l/2-5,yy-R*1.3,l+10,R*2.6,R);g.fill()}W.forEach((c,k)=>icon(g,s.ch[c].k,xx+(k-(W.length-1)/2)*R*2.1,yy,R*.85,TY[s.ch[c].k][1],b.q.past?.5:1));g.fillStyle='#fff';g.strokeStyle=INK;g.lineWidth=2;g.beginPath();g.arc(x,y,R*.72,0,7);g.fill();g.stroke();g.fillStyle=INK;g.font=`800 ${Math.round(R*.85)}px Archivo,Arial`;g.textAlign='center';g.textBaseline='middle';g.fillText(i+1,x,y+1);g.textAlign='left';g.textBaseline='alphabetic'});
 if(END&&t>0&&t<=END){const[x,y]=P(spot(t));g.fillStyle='#e53935';g.beginPath();g.arc(x,y,clamp(w/120,7,13),0,7);g.fill()}}
/* ---- the score with its signs ---- */
let LX=120;const tx=(t,w)=>LX+t/(END||1)*(w-LX-10);
function score(g,w,h,t,plain){const s=S(),N=s.ch.length;LX=w<620?40:150;g.fillStyle=INK;g.fillRect(0,0,w,h);if(!BD.length)return;const top=34,eh=Math.round((h-top)*.2),H=(h-top-eh-22)/N;for(const b of BD){const x=tx(b.t,w),W=tx(b.t+b.d,w)-x;g.fillStyle=b.q.past?'#c9a86a26':b.i%2?'#ffffff0e':'#ffffff05';g.fillRect(x,top,W,h-top-22);g.fillStyle=b.q.past?'#c9a86a':'#8fa3ff';g.globalAlpha=b.i===si&&!plain?1:.55;g.fillRect(x+1,5,W-2,24);g.globalAlpha=1;g.save();g.beginPath();g.rect(x+2,5,W-4,24);g.clip();g.fillStyle=INK;g.font='800 13px Archivo,Arial';g.fillText(`${b.i+1} ${AC[b.q.a].split(',')[0].split(':')[0]}`,x+6,22);g.restore()}
 s.ch.forEach((c,i)=>{const y=top+H*(i+.5);g.fillStyle='#ffffff14';g.fillRect(LX,y,w-LX-10,1);icon(g,c.k,20,y,clamp(H*.28,7,13),lite(c.k));if(w>=620){g.fillStyle='#fff';g.font='700 13px Archivo,Arial';g.save();g.beginPath();g.rect(38,y-12,LX-44,24);g.clip();g.fillText(c.n,40,y+5);g.restore()}});
 for(const e of EV){const c=s.ch[e.c],x=tx(e.s,w),y=top+H*(e.c+.5)-clamp((e.key-c.key)/16,-1,1)*H*.34,on=X.play&&t>=e.s&&t<e.s+Math.min(e.d,.4),dist=Math.hypot(e.p[0],e.p[1]),a=clamp(1.15-dist/22,.3,1);g.fillStyle=lite(c.k);g.globalAlpha=.3*a;g.fillRect(x,y-1.5,Math.max(1,tx(Math.min(END,e.s+e.d),w)-x),3);g.globalAlpha=1;icon(g,c.k,x,y,(on?1.5:1)*clamp(3.5+5*e.z,4,10)*(plain?1.3:1),on?'#fff':lite(c.k),on?1:a)}
 const y0=h-22,n=240;g.beginPath();g.moveTo(tx(0,w),y0);EN.forEach((v,i)=>g.lineTo(tx(i/n*END,w),y0-v*(eh-6)));g.lineTo(tx(END,w),y0);g.fillStyle='#ffd21f40';g.fill();g.beginPath();EN.forEach((v,i)=>{const a=tx(i/n*END,w),b=y0-v*(eh-6);i?g.lineTo(a,b):g.moveTo(a,b)});g.strokeStyle='#ffd21f';g.lineWidth=2.5;g.stroke();g.fillStyle='#ffffffb0';g.font='600 12px Archivo,Arial';if(w>=620)g.fillText('Energy',40,y0-8);for(const b of BD)if(tx(b.t+b.d,w)-tx(b.t,w)>38)g.fillText(mm(b.t),tx(b.t,w)+3,h-7);if(t>=0){g.fillStyle='#ff5a4d';g.fillRect(tx(clamp(t,0,END),w)-1,0,2.5,h-20)}}
const lite=k=>['#ffd66b','#f0a070','#ff8a80','#8fdc93','#dba4ff','#7fd0ff','#c5e86c','#b0c4d4'][k];
let EN=[];const energy=()=>{const n=240;EN=Array(n).fill(0);for(const e of EV){const d=Math.hypot(e.p[0],e.p[1]),a=Math.floor(e.s/END*n),z=Math.min(n,Math.ceil((e.s+Math.min(e.d,2.5))/END*n));for(let i=a;i<z;i++)EN[i]+=e.z*(.5+.5*e.ix)/(1+d/5)}EN=EN.map((_,i)=>{let m=0,c=0;for(let j=-3;j<4;j++)if(EN[i+j]!=null){m+=EN[i+j];c++}return m/c});const M=Math.max(...EN,.01);EN=EN.map(x=>x/M)};
const np=canvas($('#np'),()=>X&&A.draw(X.now())),cv=canvas($('#cv'),()=>X&&A.draw(X.now()));X=system(A);
const go=()=>{build();if(X.play){const P=X.play,t=X.now();P.l=A.events().sort((a,b)=>a.s-b.s);P.done=new Set(P.l.filter(e=>e.s<t+.02).map(e=>e.id));if(t>END)X.halt(1)}X.done();panel();A.draw(X.now())},ch=f=>{X.keep();f();go()};
/* ---- what does this story do? And which of the fifteen properties can one measure? ---- */
function look(){const s=S(),o=[],pc=x=>Math.round(100*x/END);if(!BD.length)return{o,p:[]};const act=used();o.push(`${act.length} ${act.length===1?'character':'characters'}, ${s.se.length} scenes, ${mm(END)}. ${act.length>4?'That is a large cast. Will one know them all after one minute?':act.length<2?'One alone. Everything must happen inside of it.':'One can learn to know all of them.'}`);const n=act.map(c=>[c,EV.filter(e=>e.c===c).reduce((a,e)=>a+Math.min(e.d,1.5),0)]).sort((a,b)=>b[1]-a[1]),sum=n.reduce((a,x)=>a+x[1],0),top=n[0];if(top){const f=BD.find(b=>b.q.w.includes(top[0])),l=[...BD].reverse().find(b=>b.q.w.includes(top[0]));o.push(`It is the story of ${s.ch[top[0]].n}: most of the time belongs to this one. ${f.i===l.i?'':f.i===0&&l.i===BD.length-1?'This one stands at the beginning, and also at the end.':l.i===BD.length-1?'This one does not stand at the beginning, but has the last word.':'But somebody else has the last word.'}`)}const past=BD.filter(b=>b.q.past).reduce((a,b)=>a+b.d,0);if(past){const f=BD.find(b=>b.q.past);o.push(`At ${mm(f.t)}, the story looks back. ${pc(past)} percent of it happened long ago.`)}const M=EN.indexOf(Math.max(...EN))/240;o.push(`The strongest moment comes after ${Math.round(M*100)} percent, at ${mm(M*END)}. ${M<.35?'That is early. What keeps one listening after that?':M>.9?'Right at the end. Is there still time to breathe out?':M>.55&&M<.72?'Near the golden section, whether you wanted this or not.':''}`);const th=BD.filter(b=>['think','nothing'].includes(b.q.a));o.push(th.length?`There ${th.length===1?'is one place':`are ${th.length} places`} at which nothing happens. There, one understands what has happened.`:'There is no place at which one can think about it. Do you want this?');
 const D=BD.map(b=>b.d),se=s.se,jump=se.some((q,i)=>i&&Math.abs(q.t-se[i-1].t)>=.4),grad=se.some((q,i)=>i>1&&q.t>se[i-1].t&&se[i-1].t>se[i-2].t)||se.some((q,i)=>i>1&&q.t<se[i-1].t&&se[i-1].t<se[i-2].t),ret=se.some((q,i)=>['remember','mirror'].includes(q.a)||i>1&&q.w.some(c=>!se[i-1].w.includes(c)&&se.slice(0,i-1).some(z=>z.w.includes(c)))),alt=se.some(q=>q.a==='talk'||q.a==='mirror')||se.length>3&&se.slice(2).filter((q,i)=>q.a===se[i].a&&q.a!==se[i+1].a).length>1;
 return{o,p:[['Levels of scale',Math.max(...D)/Math.min(...D)>=1.7,'Long and short scenes stand side by side.'],['A strong center',top&&top[1]/sum>.36,'One character holds the others together.'],['Boundaries',th.length>0,'Something separates what came before from what comes after.'],['Alternating repetition',alt,'Two things take turns.'],['Local symmetries',se.some(q=>q.a==='mirror')||se.some(q=>q.a==='talk'),'Something is answered, or comes back mirrored.'],['Contrast',jump,'Between two neighbors, the tension jumps.'],['Gradients',grad,'Over three scenes, it goes step by step in one direction.'],['Echoes',ret,'Somebody comes back whom one had nearly forgotten.'],['The void',th.some(b=>b.d>=5),'For five seconds or more, there is hardly anything.'],['Simplicity',act.length<5&&act.length>0,'Nobody in it is superfluous.']]}}
function panel(){const s=S(),q=s.se[si];energy();$$('#fo [data-f]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.f===s.form));$('#fx').textContent=s.form==='own'?'High is tense, and low is calm. Where your line goes back to the left, the story looks back into the past.':FO[s.form][0]+': '+FO[s.form][1]+'.';$('#ed').classList.toggle('off',!q);if(q){$('#sl').textContent=`Scene ${si+1} of ${s.se.length}, at ${mm(BD[si].t)}`;$('#ac').value=q.a;$('#sn').value=q.n;$('#sn-t').textContent=q.n+' seconds';$('#st').value=q.t;$('#pa').checked=!!q.past;$('#wh').innerHTML=s.ch.map((c,i)=>`<button type="button" data-w="${i}" aria-pressed="${q.w.includes(i)}">${es(c.n)}</button>`).join('')}
 $('#who').innerHTML=s.ch.map((c,i)=>`<li data-c="${i}"><canvas width="96" height="96" aria-hidden="true"></canvas><div><input type="text" maxlength="40" value="${es(c.n)}" aria-label="Name"><label>What is it? <select data-k>${TY.map((y,j)=>`<option value="${j}"${j===c.k?' selected':''}>${y[0]}</option>`).join('')}</select></label><label>Lower or higher <input type="range" data-y min="-19" max="19" step="1" value="${c.key-TY[c.k][4]}"></label><label>Softer or louder <input type="range" data-z min=".3" max="1.6" step=".05" value="${c.z}"></label><div class="bar"><button type="button" data-h>Hear it</button><button type="button" data-n>Another motive</button></div></div></li>`).join('');$$('#who canvas').forEach((c,i)=>{const g=c.getContext('2d');icon(g,s.ch[i].k,48,46,30,TY[s.ch[i].k][1])});
 const l=look();$('#ana').innerHTML=l.o.map(x=>`<li>${es(x)}</li>`).join('');$('#pro').innerHTML=l.p.map(([n,y,x])=>`<li class="${y?'ok':''}"><b>${n}</b><span>${y?x:'Not in this story.'}</span></li>`).join('');$('#n').textContent=BD.length?`${s.se.length} scenes, ${mm(END)}`:''}
/* ---- hands ---- */
$('#fo').onclick=e=>{const f=e.target.closest('[data-f]')?.dataset.f;if(!f||f===S().form)return;if(f==='own'){ch(()=>{S().form='own';S().ln=[]});say('Now draw your line on the napkin, in one stroke.');return}ch(()=>{S().form=f;const t=EX[f][1]();S().se=t.se.map(q=>({...q,w:q.w.filter(c=>c<S().ch.length)}));si=0});say('Your characters, and another form. The scenes come with it.')};
let pen=null;{const el=$('#np'),P=e=>{const[x,y]=at(el,e);return[clamp(x/np.w,.01,.99),clamp((y-26)/(np.h-56),0,1)]};el.onpointerdown=e=>{if(S().form!=='own'){let b=-1,m=1e9;BD.forEach((q,i)=>{const c=spot(q.t+q.d/2,q),p=P(e),d=Math.hypot((c[0]-p[0])*np.w,(c[1]-p[1])*np.h);if(d<m){m=d;b=i}});if(m<60){si=b;panel();A.draw(X.now())}return}e.preventDefault();el.setPointerCapture?.(e.pointerId);if(X.play)X.halt();pen=[P(e)]};el.onpointermove=e=>{if(!pen)return;const p=P(e),l=pen.at(-1);if(Math.hypot(p[0]-l[0],p[1]-l[1])<.008)return;pen.push(p);const k=S().ln;S().ln=pen;const se=BD;BD=[];napkin(np.g,np.w,np.h,-1,1);BD=se;S().ln=k};el.onpointerup=el.onpointercancel=()=>{if(!pen)return;const l=pen;pen=null;if(l.length<6){const t=l[0];let b=-1,m=1e9;BD.forEach((q,i)=>{const c=spot(q.t+q.d/2,q),d=Math.hypot((c[0]-t[0])*np.w,(c[1]-t[1])*np.h);if(d<m){m=d;b=i}});if(m<60){si=b;panel()}return A.draw(X.now())}ch(()=>{const s=S();s.ln=l.map(p=>p.map(r3));if(!s.se.length||!s.own2){s.se=deal(7)}s.own2=1;let T=s.se.reduce((a,q)=>a+q.n,0),t=0;END=T;for(const q of s.se){const p=walk(s.ln,(t+q.n/2)/T);q.t=r3(clamp(1-p[1],.05,1));q.past=p[2]<-.0005?1:0;t+=q.n}});const k=S().se.filter(q=>q.past).length;say(`The line has decided: ${k?`${k} ${k===1?'scene lies':'scenes lie'} in the past, and `:''}the highest place is the most tense one.`)}}
$('#np').onkeydown=$('#cv').onkeydown=e=>{if(e.key===' '){e.preventDefault();$('#play').click()}else if(/^Arrow(Left|Right)$/.test(e.key)){e.preventDefault();si=clamp(si+(e.key==='ArrowLeft'?-1:1),0,Math.max(0,S().se.length-1));panel();A.draw(X.now())}};
$('#cv').onpointerdown=e=>{const[x,y]=at($('#cv'),e);if(!BD.length)return;const t=clamp((x-LX)/(cv.w-LX-10),0,1)*END,i=BD.findIndex(b=>t>=b.t&&t<b.t+b.d);if(y<34&&i>=0){si=i;panel();return A.draw(X.now())}X.head=t;X.play?X.start(t):A.draw(t)};
const se=()=>S().se[si];$('#ac').onchange=e=>ch(()=>{se().a=e.target.value;if(!se().w.length)se().w=[0]});$('#pa').onchange=e=>ch(()=>se().past=e.target.checked?1:0);for(const[i,k]of[['sn','n'],['st','t']]){$('#'+i).onpointerdown=()=>X.keep();$('#'+i).oninput=e=>{se()[k]=+e.target.value;go()}}
$('#wh').onclick=e=>{const c=e.target.closest('[data-w]')?.dataset.w;if(c==null)return;ch(()=>{const w=se().w,i=w.indexOf(+c);i<0?w.push(+c):w.length>1?w.splice(i,1):0})};
$('#lf').onclick=()=>{if(si>0)ch(()=>{const l=S().se;[l[si-1],l[si]]=[l[si],l[si-1]];si--})};$('#rt').onclick=()=>{if(si<S().se.length-1)ch(()=>{const l=S().se;[l[si+1],l[si]]=[l[si],l[si+1]];si++})};$('#ad').onclick=()=>{if(S().se.length>15)return say('Sixteen scenes are enough for a napkin.');ch(()=>{S().se.splice(si+1,0,sc('comes',7,[S().se.length%S().ch.length],.4));si=Math.min(si+1,S().se.length-1)})};$('#rm').onclick=()=>{if(S().se.length>1)ch(()=>{S().se.splice(si,1);si=Math.max(0,si-1)})};$('#hs').onclick=()=>{if(BD[si]){X.head=BD[si].t;X.start(BD[si].t)}};
const ci=e=>+e.target.closest('[data-c]')?.dataset.c;$('#who').onchange=e=>{const c=S().ch[ci(e)];if(!c)return;if(e.target.matches('[data-k]'))ch(()=>{const o=TY[c.k][0];c.k=+e.target.value;if(c.n===o)c.n=TY[c.k][0];c.key=TY[c.k][4]});else if(e.target.type==='text')ch(()=>c.n=e.target.value.trim()||TY[c.k][0]);else if(e.target.matches('[data-y]'))ch(()=>c.key=TY[c.k][4]+ +e.target.value);else ch(()=>c.z=+e.target.value)};
$('#who').onclick=e=>{const i=ci(e),c=S().ch[i];if(!c)return;const hr=()=>{if(X.play)X.halt();let t=.05;const y=TY[c.k],[hx,hy]=home(i);X.hear(motive(c).map(([d,l])=>{const r=`i ${c.k+1} ${r3(t)} ${r3(y[2]||l)} ${r3(c.z*y[3]*.4)} ${hz(c.key+deg(d))} .9 ${r3(hx)} ${r3(hy)} ${r3(hx)} ${r3(hy)}`;t+=l;return r}).join('\n'),c.n+'.')};if(e.target.matches('[data-h]'))hr();if(e.target.matches('[data-n]')){ch(()=>c.sd=(c.sd*7+13)%9973);hr()}};
/* ---- deal a story ---- */
function deal(n){const r=Math.random,N=S().ch.length,K=['comes','talk','quarrel','one','passes','crowd','leaves','becomes','think'],o=[];let last='';for(let i=0;i<n;i++){let a=i?K[Math.floor(r()*K.length)]:'comes';while(a===last||i<3&&(a==='crowd'||a==='leaves')||i===n-1&&a==='passes')a=K[Math.floor(r()*K.length)];last=a;const w=[...Array(N).keys()].sort(()=>r()-.5).slice(0,a==='crowd'?N:['comes','leaves','think'].includes(a)?1:2);o.push(sc(a,a==='think'?5:6+Math.floor(r()*6),w,r3(.2+.7*r())))}return o}
$('#deal').onclick=()=>{X.keep();if(X.play)X.halt(1);const r=Math.random,F=Object.keys(EX),f=F[Math.floor(r()*F.length)],k=[...Array(8).keys()].sort(()=>r()-.5).slice(0,5),by=S().by;const t=EX[f][1]();X.S={...fresh(),...t,ch:CH(k.map(q=>[q]),Math.floor(r()*900)),by};X.S.se=t.se.map(q=>({...q,n:clamp(q.n+Math.round(r()*4-2),4,16)}));si=0;X.head=0;X.all();X.start(0);say(`${FO[f][0]}. Who are these five? Give them names.`)};
const load=o=>{const by=S().by;si=0;X.S={...fresh(),...o,by}};$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;if(X.play)X.halt(1);X.keep();load({...EX[k][1](),title:EX[k][0]});X.head=0;X.all();X.start(0)};
const C3=()=>CH([[0,'The Bell'],[2,'The Horn'],[6,'The Cricket']],3),TR=[['First you meet somebody. This is the Bell. Two sine waves, nothing more. Learn its motive, you will need it.',()=>({form:'dash',ch:C3(),se:[sc('comes',9,[0],.4)]})],['Somebody else comes, and they talk. Now there are two, and you take sides. Did you notice when?',()=>({form:'dash',ch:C3(),se:[sc('comes',6,[0],.4),sc('comes',6,[1],.5),sc('talk',9,[0,1],.55)]})],['And then? They quarrel, and then there is a thought: an exclamation mark on the napkin. Nothing happens there, and it is the most important place.',()=>({form:'dash',ch:C3(),se:[sc('comes',6,[0],.4),sc('talk',7,[0,1],.55),sc('quarrel',7,[0,1],.85),sc('think',7,[0],.1)]})],['The same events, in another order. Now we begin in the middle of the quarrel, and only then hear what happened long ago: far away, slower, without sharp edges. This is the “e”.',()=>({form:'e',ch:C3(),se:[sc('quarrel',7,[0,1],.75),sc('think',4,[0],.1),sc('comes',8,[0],.2,1),sc('talk',9,[0,1],.3,1),sc('crowd',9,[0,1,2],.95),sc('one',8,[0,1],.3)]})],['A whole story. Follow the red point on the napkin, and the signs in the score. Whose story is it?',()=>EX.e[1]()]];
let sp=0;const tour=()=>{$('#tour').hidden=false;$('#tt').textContent=`${sp+1} of ${TR.length}. ${TR[sp][0]}`;$('#tb').classList.toggle('off',!sp);$('#tn').textContent=sp===TR.length-1?'Done':'Next step';if(X.play)X.halt(1);X.keep();load(TR[sp][1]());X.head=0;X.all();X.start(0)};$('#lead').onclick=()=>{sp=0;tour()};$('#tn').onclick=()=>{if(sp===TR.length-1)return $('#tour').hidden=true;sp++;tour()};$('#tb').onclick=()=>{if(sp){sp--;tour()}};
self.STY={X,A,EX,TY,get EV(){return EV},get END(){return END},look};load({...EX.e[1](),title:EX.e[0]});X.init().then(()=>{build();X.all();self.STY.ok=1});
