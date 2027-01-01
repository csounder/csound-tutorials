/* Csound Schillinger: two numbers, and out of them a rhythm, a melody, a scale, harmonies and the form of a piece. After Joseph Schillinger. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,rnd,nm,es,system,CSD,OUT,canvas,at}from'./core.js';
const INK='#14162a',GOLD='#ffd21f',CO={a:'#ff8a6a',b:'#7cc0ff',r:'#ffe98a',m:'#ffd21f',p:'#d7a6ff',s:'#7fe0b0',f:'#8fe3ff'};
/* ---- 1 rhythm: the strokes of two clocks, or his "fractioning", in which the second clock begins again and again ---- */
export const strokes=(a,b,fr)=>{const S=new Set,T=fr?a*a:a*b/gcd(a,b);for(let i=0;i<T;i+=a)S.add(i);if(fr)for(let g=0;g<=a-b;g++)for(let j=0;j<a;j++)S.add(g*a+j*b);else for(let i=0;i<T;i+=b)S.add(i);return[[...S].filter(x=>x<T).sort((x,y)=>x-y),T]},gcd=(x,y)=>y?gcd(y,x%y):x;
export const durs=(a,b,fr)=>{const[s,T]=strokes(a,b,fr);return s.map((x,i)=>(s[i+1]??T)-x)};
/* ---- 5 the scale: the same numbers, as half-tones, until an octave is full ---- */
export const scale=d=>{const o=[0];let s=0;for(let i=0;s<12&&i<40;i++){s+=d[i%d.length];if(s<12)o.push(s)}return o};
const SC={own:['Out of the rhythm',null],pent:['Five tones',[0,2,4,7,9]],dor:['Dorian',[0,2,3,5,7,9,10]],har:['Harmonic minor',[0,2,3,5,7,8,11]],who:['Whole tones',[0,2,4,6,8,10]]};
/* ---- 4 the axes: where the melody is going, compared with its home tone ---- */
const AX={o:['stays at home',x=>0],a:['goes up, away from home',x=>x],b:['comes down, to home',x=>1-x],c:['comes up, to home',x=>x-1],d:['goes down, away from home',x=>-x]};
const PLAN={hill:['A hill',['a','b']],climb:['It climbs, and rests',['o','a','o','b']],val:['A valley',['d','c']],both:['Up, and down through home',['a','b','d','c']],zig:['It never rests',['a','d','b','c']],flat:['Home',['o','o']]};
/* ---- 6 the roots of the harmony: an octave, cut into equal parts ---- */
const ROOT={2:['2 tonics, a tritone apart',6],3:['3 tonics, major thirds',4],4:['4 tonics, minor thirds',3],6:['6 tonics, whole tones',2],12:['12 tonics, fourths',5]},STRU={maj:['major triads',[0,4,7]],min:['minor triads',[0,3,7]],qua:['fourths',[0,5,10]],own:['three tones of your scale',null]};
const PROJ=[['as it is',1,1],['backwards',-1,1],['backwards and upside down',-1,-1],['upside down',1,-1]];
const fresh=()=>({sch:1,title:'',by:'',room:.35,vol:1,a:4,b:3,fr:0,q:5.5,rot:1,pr:1,ex:1,ax:'hill',sc:'own',rt:3,st:'maj',lay:2,form:'sq',home:57,seed:1,on:{r:1,m:1,p:1,s:1,c:1},z:{r:1,m:1,p:.8,s:.9,c:.8}});
let X=null,EV=[],SEC=[],END=0,INF={};const S=()=>X.S;
/* ---- 7 the form: (a + b) to the power of two is a² + ab + ba + b². These four numbers are the lengths ---- */
const FORM={sq:['The square of the seed',(a,b)=>[a*a,a*b,b*a,b*b]],sr:['The same, backwards',(a,b)=>[b*b,b*a,a*b,a*a]],res:['The rhythm itself, as a form',(a,b,f)=>durs(a,b,f)],eq:['Four equal parts',()=>[1,1,1,1]]};
function build(){const s=S(),[st,T]=strokes(s.a,s.b,s.fr),D=durs(s.a,s.b,s.fr),sc=s.sc==='own'?scale(D):SC[s.sc][1],u=1/s.q,n=sc.length,key=k=>{const o=Math.floor(k/n);return s.home+12*o+sc[k-o*n]};EV=[];SEC=[];
 const w=FORM[s.form][1](s.a,s.b,s.fr).slice(0,12),W=w.reduce((a,b)=>a+b,0),bars=Math.max(w.length,Math.min(24,Math.round(75/(T*u)))),L=w.map(x=>Math.max(1,Math.round(x/W*bars)));let bar=0;const all=L.reduce((a,b)=>a+b,0),add=(k,t,d,o)=>EV.push({k,s:r3(t*u),d:r3(d*u),...o,id:`${k}${t}.${o.key??o.n??0}.${o.y??0}`});
 L.forEach((l,i)=>{const at=bar*T,pj=PROJ[s.pr?i%4:0],who={r:1,m:i>0||L.length<3,p:i>0&&i!==2,s:i!==1||L.length<4,c:i===0||i===L.length-1||L.length>4};SEC.push({s:at*u,e:(at+l*T)*u,i,l,pj:pj[0]});
  /* the melody of this part: an axis for each of its halves, thirds ..., and a path around it */
  const ax=PLAN[s.ax][1],N=[];for(let b=0;b<l;b++){const r=s.rot?b%D.length:0,q=D.slice(r).concat(D.slice(0,r));let t=0;for(const d of q){N.push([b*T+t,d]);t+=d}}
  const R=rnd(s.seed*31+7),H=s.fr||T>20?6:5,M=N.map(([t,d],j)=>{const x=t/(l*T),z=Math.min(ax.length-1,Math.floor(x*ax.length)),y=AX[ax[z]][1](x*ax.length-z)*H;return Math.round(y+[0,1,0,-1,0,2,-1,0][(j+Math.floor(R()*2))%8])}),ok=pj[1]<0?[...M].reverse():M;
  N.forEach(([t,d],j)=>{const k=ok[j]*pj[2]*s.ex;if(s.on.r&&who.r)add('r',at+t,1,{z:t%T===0?1:.7,n:0});if(s.on.m&&who.m)add('m',at+t,d*.95,{z:t%T===0?1:.75,key:key(k)});if(s.on.p&&who.p){/* the second voice: the same line in another projection, half as fast */const q=PROJ[(PROJ.indexOf(pj)+2)%4];if(j%2===0){const o=(q[1]<0?[...M].reverse():M)[j>>1]??0;const t2=2*(N[j>>1]?.[0]??0);if(t2<l*T)add('p',at+t2,2*(N[j>>1]?.[1]??1)*.95,{z:.7,key:key(o*q[2]*s.ex)-12})}}});
  if(s.on.c&&who.c)for(let t=0;t<l*T;t++){if(t%T%s.a===0)add('c',at+t,1,{z:.8,n:0,y:0});if(t%T%s.b===0&&!s.fr)add('c',at+t,1,{z:.8,n:1,y:1})}
  if(s.on.s&&who.s)for(let b=0;b<l;b++){const g=bar+b,iv=ROOT[s.rt][1];for(let y=0;y<s.lay;y++){const r=((g+y)*iv)%12,t=STRU[s.st][1]||[0,2,4].map(q=>key(q)-s.home);for(const[j,q]of t.entries()){/* each layer stays in its place: the nearest tone of the chord */const c=s.home-12+y*13+j*4,p=s.home+r+q,k=p+12*Math.round((c-p)/12);add('s',at+b*T,T*.98,{z:.8,key:k,y:y*3+j})}}}
  bar+=l});END=bar*T*u;EV.sort((a,b)=>a.s-b.s);INF={D,T,sc,st,w,key,L}}
const NUM={r:1,m:2,p:3,s:4,c:5},NA={r:'The rhythm',m:'The melody',p:'Its projection',s:'The strata',c:'The two clocks'},hz=k=>r3(440*2**((k-69)/12)),V={r:.5,m:.5,p:.42,s:.2,c:.5},PN={r:.55,m:.42,p:.66,s:.5,c:.5};
const row=(e,a,c=0)=>`i ${NUM[e.k]} ${r3(a)} ${r3(Math.max(.06,e.k==='r'?.2:e.k==='c'?.3:e.d+(e.k==='m'?.25:.1)-c))} ${r3(e.z*V[e.k]*(S().z[e.k]??1))} ${e.k==='r'?1240:e.k==='c'?(e.n?165:98):hz(e.key)} ${e.k==='s'?r3(.15+.7*((e.y*5%9)/8)):e.k==='c'?(e.n?.72:.28):PN[e.k]}`;
const ORC=ks=>[`instr 1                              ; the rhythm: a piece of wood
asig   = poscil(p4, p5)*expon:a(1, .09, .001)+poscil(p4*.5, p5*2.71)*expon:a(1, .04, .001)
asig   = asig*linseg:a(0, .001, 1, p3-.02, 1, .019, 0)
${OUT('p6')}
endin`,`instr 2                              ; the melody: a string with a little metal
kenv   expsegr 1, p3+.6, .03, .1, .01
asig   = pluck(p4*.8, p5, p5, 0, 1)+foscili(p4*.35, p5, 1, 2, 2*kenv)*kenv
asig   = asig*linsegr:a(0, .003, 1, .08, 0)
${OUT('p6')}
endin`,`instr 3                              ; its projection: a reed
kvib   = 1+.005*linseg:k(0, .3, 1)*lfo:k(1, 5)
asig   = vco2(p4*.6, p5*kvib, 2, .3)
asig   butterlp asig, 500+p5*3*linseg:k(.4, .08, 1, p3, .5)
asig   = asig*linsegr:a(0, .03, 1, .1, 0)
${OUT('p6')}
endin`,`instr 4                              ; the strata: soft strings
asig   = vco2(p4*.5, p5*(1+.002*rnd(1)))+vco2(p4*.5, p5*1.005)
asig   butterlp asig, 350+p5*2.2
asig   = asig*linsegr:a(0, .25, 1, .4, 0)
${OUT('p6')}
endin`,`instr 5                              ; the two clocks: a deep drum and a higher one
asig   = poscil(p4, p5*expseg:k(1.7, .03, 1, 1, 1))*expon:a(1, .28, .001)
asig   = asig*linseg:a(0, .001, 1, p3-.02, 1, .019, 0)
${OUT('p6')}
endin`].filter((_,i)=>!ks||ks.includes(Object.keys(NUM)[i])).join('\n\n');
const A={key:'drb-schillinger',ext:'sch',name:'two-numbers',film:'Csound Schillinger',empty:'Everybody is silent. Switch somebody on.',nums:[1,2,3,4,5],ctl:['room','vol'],room:[.86,8000],w:2000,h:1100,fresh,events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+1.5,live:()=>ORC(),
 csd(){const s=S(),k=Object.keys(NUM).filter(k=>EV.some(e=>e.k===k));return CSD(s,{what:'Made with Csound Schillinger',room:A.room,extra:`; The seed: ${s.a} and ${s.b}. Everything follows from it.\n; The rhythm: ${INF.D.join(' ')}. The scale, in half-tones: ${INF.sc.join(' ')}. The parts, in rounds: ${INF.L.join(' ')}.\n`,orc:ORC(k),score:k.map(q=>`; ---- ${NA[q]}\n`+EV.filter(e=>e.k===q).map(e=>row(e,e.s)).join('\n')).join('\n\n')+`\n\ni 90 0 ${r3(END+4)}`})},
 stems(){const N=Object.keys(NUM).filter(k=>EV.some(e=>e.k===k));return{names:N.map(k=>NA[k]),tag:(l,h)=>N.findIndex(k=>h.startsWith(`; ---- ${NA[k]}`))}},
 show(){build();panel()},draw(t){if(cv.w)paper(cv.g,cv.w,cv.h,t);if(ro.w)round(t)},paint:(g,w,h,t)=>paper(g,w,h,t??0,1)};
/* ---- the sheet: squared paper, as he used it ---- */
const X0=8,sx=(w,t)=>X0+t/(END||1)*(w-2*X0);
function paper(g,w,h,t,plain){const s=S(),top=30,lo=Math.min(...EV.filter(e=>e.key).map(e=>e.key),s.home-14),hi=Math.max(...EV.filter(e=>e.key).map(e=>e.key),s.home+14),B=h-112,Y=k=>top+8+(hi-k)/(hi-lo+1)*(B-top-16);g.fillStyle=INK;g.fillRect(0,0,w,h);g.textAlign='left';g.textBaseline='alphabetic';const u=1/s.q,z=(w-2*X0)/(END*s.q);
 SEC.forEach((q,i)=>{g.fillStyle=i%2?'#1d2142':'#191c36';g.fillRect(sx(w,q.s),top,sx(w,q.e)-sx(w,q.s),h-top);g.fillStyle='#fff';g.font=`700 ${w<620?10:14}px Archivo,Arial`;g.save();g.beginPath();g.rect(sx(w,q.s),0,sx(w,q.e)-sx(w,q.s)-4,top);g.clip();g.fillText(`${q.l}${s.pr?' · '+q.pj:''}`,sx(w,q.s)+5,20);g.restore()});
 if(z>2.2){g.fillStyle='#ffffff12';for(let i=0;i<=END*s.q;i++)g.fillRect(X0+i*z,top,i%INF.T===0?0:1,h)}g.fillStyle='#ffffff40';for(let i=0;i<=END*s.q;i+=INF.T)g.fillRect(X0+i*z,top,1,h);g.fillStyle='#ffffff30';g.fillRect(0,Y(s.home),w,1);
 for(const e of EV){const x=sx(w,e.s),d=Math.max(2,sx(w,e.s+e.d)-x-1),on=t>=e.s&&t<e.s+Math.max(.12,e.d)&&(X.play||plain);g.globalAlpha=on?1:e.k==='s'?.34:.85;g.fillStyle=on?'#fff':e.k==='c'?(e.n?CO.b:CO.a):CO[e.k];if(e.key){const y=Y(e.key),q=Math.max(3,(B-top)/(hi-lo+1)*.8);g.fillRect(x,y-q/2,d,e.k==='s'?q*.7:q)}else if(e.k==='r')g.fillRect(x,B+6,Math.max(2,z*.7),22);else g.fillRect(x,B+(e.n?66:40),Math.max(2,z*.7),18)}g.globalAlpha=1;if(!plain||t>0){g.fillStyle=GOLD;g.fillRect(sx(w,clamp(t,0,END))-1,top,3,h-top)}}
/* ---- one round of the two clocks, as a wheel: what is the same forwards and backwards, one sees here ---- */
function round(t){const g=ro.g,w=ro.w,h=ro.h,s=S(),T=INF.T,R=Math.min(w,h)/2-26,cx=w/2,cy=h/2,P=(i,r)=>[cx+r*Math.sin(i/T*6.28319),cy-r*Math.cos(i/T*6.28319)];g.fillStyle=INK;g.fillRect(0,0,w,h);g.strokeStyle='#ffffff30';g.lineWidth=1;for(const r of[R,R*.72,R*.5]){g.beginPath();g.arc(cx,cy,r,0,7);g.stroke()}
 g.strokeStyle=CO.r;g.fillStyle=CO.r+'22';g.lineWidth=2;g.beginPath();INF.st.forEach((i,k)=>{const p=P(i,R);k?g.lineTo(...p):g.moveTo(...p)});g.closePath();g.fill();g.stroke();const now=X.play?Math.floor(t*s.q+.02)%T:-1,dot=(i,r,c,z)=>{const p=P(i,r);g.fillStyle=i===now?'#fff':c;g.beginPath();g.arc(...p,i===now?z*1.5:z,0,7);g.fill()};for(let i=0;i<T;i++)dot(i,R,'#ffffff50',2);for(const i of INF.st)dot(i,R,CO.r,T>40?4:7);for(let i=0;i<T;i+=s.a)dot(i,R*.72,CO.a,6);if(!s.fr)for(let i=0;i<T;i+=s.b)dot(i,R*.5,CO.b,6);g.fillStyle='#fff';g.font='700 14px Archivo,Arial';g.textAlign='center';if(T<=36)INF.D.forEach((d,k)=>{const p=P(INF.st[k]+d/2,R+14);g.fillText(d,p[0],p[1]+5)});g.font='800 26px Archivo,Arial';g.fillText(`${s.a} : ${s.b}`,cx,cy+9)}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now())),ro=canvas($('#ro'),()=>X&&INF.D&&round(X.now()));
X=system(A);
const ch=f=>{X.keep();f();build();if(X.play){const P=X.play,t=X.now();P.l=A.events();P.done=new Set(P.l.filter(e=>e.s<t+.02).map(e=>e.id))}X.done();panel();A.draw(X.now())};
function panel(){const s=S();for(const k of['a','b','fr','rot','pr','ex','ax','sc','rt','st','lay','form','home','q'])$('#'+k).value=s[k];for(const k in NUM){$('#on-'+k).checked=!!s.on[k];$('#z-'+k).value=s.z[k]}
 const pal=INF.D.every((d,i)=>d===INF.D[INF.D.length-1-i]),sum=INF.D.reduce((a,b)=>a+b,0);$('#t1').textContent=`${INF.D.join(' ')}. Together ${sum} units.${pal?' It is the same forwards and backwards.':''}`;
 $('#t2').textContent=INF.D.slice(0,12).map((_,k)=>INF.D.slice(k).concat(INF.D.slice(0,k)).join(' ')).slice(0,3).join('  |  ')+' …';$('#t5').textContent=`${s.sc==='own'?'The numbers of the rhythm, as half-tones: ':''}${INF.sc.map(k=>nm(s.home+k).replace(/-?\d+$/,'')).join(' ')}. ${INF.sc.length} tones in an octave.`;
 $('#t4').textContent=PLAN[s.ax][1].map(k=>AX[k][0]).join('. Then it ')+'.';$('#t4').textContent='It '+$('#t4').textContent;const r=[];let k=0;do{r.push(nm(s.home+k).replace(/-?\d+$/,''));k=(k+ROOT[s.rt][1])%12}while(k&&r.length<12);$('#t6').textContent=`The roots: ${r.join(', ')}, and back to ${r[0]}.`;
 $('#t7').textContent=s.form==='sq'||s.form==='sr'?`(${s.a} + ${s.b})² = ${INF.w.join(' + ')}. In rounds: ${INF.L.join(', ')}. The piece lasts ${mm(END)}.`:`In rounds: ${INF.L.join(', ')}. The piece lasts ${mm(END)}.`;$('#t3').textContent=s.pr?'Part 1 as it is, part 2 backwards, part 3 backwards and upside down, part 4 upside down.':'All parts are as they are.'}
for(const k of['a','b','fr','rot','pr','ex','rt','lay','home','q'])$('#'+k).onchange=e=>ch(()=>{const s=S();s[k]=+e.target.value;if((k==='a'||k==='b')){if(s.a===s.b)s[k==='a'?'b':'a']=s[k]===2?3:s[k]-1;if(s.a<s.b)[s.a,s.b]=[s.b,s.a]}});for(const k of['ax','sc','st','form'])$('#'+k).onchange=e=>ch(()=>S()[k]=e.target.value);
for(const k in NUM){$('#on-'+k).onchange=e=>ch(()=>S().on[k]=e.target.checked?1:0);$('#z-'+k).onpointerdown=()=>X.keep();$('#z-'+k).oninput=e=>{S().z[k]=+e.target.value;X.done()}}
/* hear one thing by itself */
const Q=()=>1/S().q,KEY=k=>INF.key(k),EAR={1:()=>INF.st.flatMap((t,i)=>[[1,t,1,.6,1240,.5]]).concat([...Array(INF.T).keys()].flatMap(t=>[...(t%S().a===0?[[5,t,1,.45,98,.25]]:[]),...(t%S().b===0&&!S().fr?[[5,t,1,.45,165,.75]]:[])])),
2:()=>{let t=0;const o=[];for(let b=0;b<3;b++){const q=INF.D.slice(b).concat(INF.D.slice(0,b));q.forEach((d,i)=>{o.push([2,t,d,i===0?.55:.38,hz(KEY(i%5)),.5]);t+=d})}return o},
3:()=>{const M=[0,1,2,4,3,5,4,7];let t=0;const o=[];for(const p of PROJ){(p[1]<0?[...M].reverse():M).forEach(k=>{o.push([2,t,1,.5,hz(KEY(k*p[2]*S().ex)),.5]);t++});t+=2}return o},
4:()=>{const ax=PLAN[S().ax][1],o=[],n=24;for(let i=0;i<n;i++){const z=Math.floor(i/n*ax.length),y=AX[ax[z]][1](i/n*ax.length-z)*5;o.push([2,i,1,.5,hz(KEY(Math.round(y+[0,1,0,-1][i%4]))),.5]);if(i%4===0)o.push([3,i,4,.2,hz(S().home-12),.5])}return o},
5:()=>[...INF.sc,12].map((k,i)=>[2,i*1.5,1.5,.55,hz(S().home+k),.5]),6:()=>{const o=[],n=Math.min(7,{2:3,3:4,4:5,6:7,12:7}[S().rt]);for(let g=0;g<n;g++)EV0(g).forEach(k=>o.push([4,g*5,4.9,.2,hz(k),.5]));return o},7:()=>{let t=0;const o=[];INF.w.forEach((l,i)=>{o.push([5,t,2,.6,98,.5],[2,t,l,.5,hz(KEY(i*2)),.5]);for(let j=0;j<l;j++)o.push([1,t+j,1,.25,1240,.5]);t+=l});return o}};
const EV0=g=>{const s=S(),o=[];for(let y=0;y<s.lay;y++){const r=((g+y)*ROOT[s.rt][1])%12,t=STRU[s.st][1]||[0,2,4].map(q=>KEY(q)-s.home);t.forEach((q,j)=>{const c=s.home-12+y*13+j*4,p=s.home+r+q;o.push(p+12*Math.round((c-p)/12))})}return o};
const HEAR={1:'The two clocks, and the wood that strikes along with both.',2:'The same durations three times. Each time, the first one goes to the end.',3:'Eight tones, seen from four sides.',4:'The path around its home tone. You hear this tone below.',5:'The scale.',6:'The chords. Each voice goes to the nearest tone.',7:'The form as a rhythm. One tick is one unit.'};
$('#rooms').onclick=e=>{const k=e.target.closest('[data-h]')?.dataset.h;if(!k)return;if(X.play)X.halt();X.hear(()=>EAR[k]().map(([i,t,d,z,f,p])=>`i ${i} ${r3(.05+t*Q())} ${r3(Math.max(.12,d*Q()+.1))} ${z} ${f} ${p}`).join('\n'),HEAR[k])};
$('#cv').onpointerdown=e=>{const[x]=at($('#cv'),e),t=clamp((x-X0)/(cv.w-2*X0),0,1)*END;X.head=t;X.play?X.start(t):A.draw(t)};
const PRE={one:['Four and Three',{a:4,b:3,ax:'hill',rt:3,st:'maj'}],night:['Five and Two at Night',{a:5,b:2,q:4.5,ax:'both',rt:4,st:'min',home:55}],street:['A Street in Seven',{a:7,b:4,q:8,ax:'zig',rt:12,st:'qua',sc:'dor',lay:2}],frac:['Broken Three',{a:3,b:2,fr:1,q:6,ax:'climb',rt:6,st:'maj',sc:'own',lay:3}],glass:['Nine Panes',{a:9,b:8,q:11,ax:'val',rt:2,st:'own',sc:'har',home:60,lay:2}]};
const load=k=>{const by=S().by;X.S={...fresh(),...PRE[k][1],title:PRE[k][0],by}};$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;X.keep();if(X.play)X.halt(1);load(k);X.head=0;X.all();X.start(0)};
$('#deal').onclick=()=>{const r=rnd(Date.now()%1e6),p=l=>l[Math.floor(r()*l.length)];if(X.play)X.halt(1);ch(()=>{const s=S(),b=2+Math.floor(r()*5),a=b+1+Math.floor(r()*4);Object.assign(s,{a,b,fr:a<7&&r()>.7?1:0,q:r3(4+r()*6),ax:p(Object.keys(PLAN)),sc:r()>.5?'own':p(Object.keys(SC)),rt:+p(Object.keys(ROOT)),st:p(Object.keys(STRU)),lay:1+Math.floor(r()*3),home:53+Math.floor(r()*9),seed:Math.floor(r()*99),title:`${a} and ${b}`})});X.head=0;X.all();X.start(0)};
/* step by step: one layer after another */
const ST=[['Two clocks. The deep drum strikes every '+'§a'+' units, and the higher one every '+'§b'+'. Nobody has an idea yet.',{c:1}],['A piece of wood strikes along with both. This is a rhythm, and nobody has invented it. Look at the wheel: it is a mirror.',{c:1,r:1}],['The same numbers again, now as pitches: a melody that goes around an axis.',{r:1,m:1}],['The same melody, seen from another side, half as fast: a second voice.',{r:1,m:1,p:1}],['The octave is cut into equal parts, and chords walk from one to the next.',{r:1,m:1,p:1,s:1}],['And the lengths of the parts are the square of the seed. Now everything is there. Change the first number, and it is another piece.',{c:1,r:1,m:1,p:1,s:1}]];let sp=-1;
const step=d=>{sp=clamp(sp+d,0,ST.length-1);$('#tour').hidden=false;$('#tt').textContent=`${sp+1} of ${ST.length}. ${ST[sp][0].replace('§a',S().a).replace('§b',S().b)}`;$('#tn').textContent=sp===ST.length-1?'Done':'Next step';if(X.play)X.halt(1);ch(()=>S().on={...ST[sp][1]});/* the place at which all of these are playing */const q=SEC.find(q=>Object.keys(ST[sp][1]).every(k=>EV.some(e=>e.k===k&&e.s>=q.s&&e.s<q.e)))||SEC[0];X.start(q.s)};$('#lead').onclick=()=>{sp=-1;step(1)};$('#tn').onclick=()=>{if(sp===ST.length-1){$('#tour').hidden=true;sp=-1}else step(1)};$('#tb').onclick=()=>step(-1);
self.SCH={X,A,strokes,durs,scale,get EV(){return EV},get INF(){return INF},get SEC(){return SEC}};load('one');X.init().then(()=>{build();X.all();self.SCH.ok=1});
