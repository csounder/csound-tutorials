/* The Unanswered Csound: three groups that do not listen to each other, and two bands that meet. After ideas of Charles Ives. Dr.B & Dr.C, December 31, 2026 */
import{$,$$,clamp,r3,say,mm,rnd,nm,system,CSD,canvas,at}from'./core.js';
const calm=matchMedia('(prefers-reduced-motion:reduce)').matches,INK='#14162a',GOLD='#ffd21f',SKY='#7cc0ff',RED='#ff8a6a',F=k=>440*2**((k-69)/12);
/* ---- the sounds ---- */
const S1=[['strings','Strings'],['glass','Glass'],['choir','A choir without words'],['organ','A far organ'],['ice','Slow noise, like wind']],S2=[['trumpet','Trumpet'],['cello','A low string'],['bell','Bell'],['voice','A single voice'],['radio','A tone out of an old radio']],S3=[['flutes','Flutes'],['reeds','Reeds'],['birds','Birds'],['sparks','Sparks'],['laugh','People who talk']],IX=(L,k)=>L.findIndex(x=>x[0]===k);
const fresh=()=>({iv:1,title:'',by:'',room:.45,vol:1,mode:'q',z:5,q:[0,6,3,10,1],qk:69,qd:[1.5,.5,1,1,2],nq:7,every:26,qt:null,qp:50,sp:46,key:55,s1:'strings',s2:'trumpet',s3:'flutes',imp:.75,na:4,wait:.35,pos:{s:[.5,.1],q:[.22,.62],a:[.76,.6]},t1:'yankee',t2:'johnny',b1:112,b2:92,k1:0,k2:6,path:'meet',walk:52,me:[.5,.62],dr:1});
let X=null,EV=[],LEN=60,QS=[],AS=[],CH=[],B=[[],[]];
/* where somebody stands: the listener is at the bottom of the picture. Far away means softer, darker, and more of the room */
const place=(p,me=[.5,1])=>{const dx=p[0]-me[0],dy=(me[1]-p[1]),d=Math.hypot(dx,dy);return{pan:clamp(.5+dx/Math.max(.35,d*1.15)*.5,0,1),z:1/(1+(d/.62)**2.2),cut:Math.round(700+12000*Math.exp(-d*2.1)),wet:clamp(.12+d*.75,0,1)}};
/* ---- the ones who never change: slow chords of three tones, one voice moves at a time ---- */
const SC=[0,2,4,5,7,9,11],deg=(k,d)=>k+12*Math.floor(d/7)+SC[((d%7)+7)%7];
function strings(end){const S=X.S,r=rnd(S.z*7+3),beat=60/S.sp,o=[];let t=.2,V=[0,4,9,14],root=0;const fits=(d,R)=>{const x=(((d-R)%7)+7)%7;return x===0||x===2||x===4};const NX={0:[3,5,4,2],1:[4,6],2:[5,3],3:[0,1,4],4:[0,5],5:[3,1,2],6:[0,2]};CH=[];
 while(t<end){const L=[4,6,8,8,12][Math.floor(r()*5)]*beat*.5+beat*2;CH.push({t,d:L,V:V.map(d=>deg(S.key-12,d))});const R=NX[root][Math.floor(r()*NX[root].length)];/* every voice goes the shortest way to a tone of the next chord */const W=V.map((d,i)=>{if(i===0){const c=[-7,0,7].map(q=>R+q).filter(q=>q>=-5&&q<=5);return c.reduce((a,b)=>Math.abs(b-d)<Math.abs(a-d)?b:a,c[0]??R)}for(const s of r()<.5?[0,1,-1,2,-2,3,-3]:[0,-1,1,-2,2,-3,3])if(fits(d+s,R)&&d+s>V[i-1]-2)return d+s;return d});for(let i=1;i<4;i++){while(W[i]<=W[i-1])W[i]+=1;while(W[i]>i*6+4)W[i]-=7}V=W;root=R;t+=L}
 /* a voice that stays where it is does not play again */for(let i=0;i<4;i++){let a=null;for(const c of CH){if(a&&a.k===c.V[i])a.d=c.t+c.d-a.t;else{if(a)o.push(a);a={g:0,t:c.t+i*.09,d:c.d,k:c.V[i],z:[.5,.42,.4,.46][i]}}}if(a)o.push(a)}
 for(const e of o){e.d=Math.min(e.d+.9,end+3-e.t)}return o}
/* the question: always the same */
const question=(t,j)=>{const S=X.S,b=60/S.qp,o=[];let x=t;S.q.forEach((h,i)=>{const d=(S.qd[i]??1)*b;o.push({g:1,t:r3(x),d:r3(d*(i===S.q.length-1?1.15:1.04)),k:S.qk+h,z:.62,j});x+=d});return{o,end:x}};
/* an answer: it begins by repeating the question politely. With every time it loses more patience */
function answer(t,j,n){const S=X.S,r=rnd(S.z*31+j*101),u=clamp((j/(Math.max(1,n-1)))*S.imp*1.35,0,1),V=clamp(S.na,1,6),L=5.2-2.2*u,o=[];for(let v=0;v<V;v++){let x=t+v*(.75-.6*u)*(u>.8?r():1),i=0,k=S.qk+7+[0,4,-3,9,-7,12][v],dir=r()<.5?1:-1;while(x<t+L){const step=u<.35?(S.q[(i+v)%S.q.length]-S.q[(i+v+S.q.length-1)%S.q.length]):Math.round((r()-.5)*(4+u*16)),d=clamp((1.05-.98*u)*(.6+r()*.9),.07,1.8);k+=step*(u>.5&&r()<.4?-1:1);while(k>S.qk+27)k-=12;while(k<S.qk-2)k+=12;if(u>.55&&v&&r()<.5)k=o.filter(e=>Math.abs(e.t-x)<.3).at(-1)?.k+(r()<.5?1:-1)||k;if(r()>.12-.1*u)o.push({g:2,t:r3(x),d:r3(Math.min(d*1.02,t+L-x+.15)),k,z:r3((.2+.4*u)*(.8+r()*.3)),b:r3(u),j});x+=d*(1+(r()<.15*(1-u)?1:0));i++}}
 if(u>.9)for(let v=0;v<V;v++)o.push({g:2,t:r3(t+L+.02),d:.35,k:S.qk+12+v,z:.62,b:1,j});return{o,end:t+L+(u>.9?.4:0)}}
/* ---- the two bands: tunes that everybody knows, all older than a hundred years ---- */
const T=(s,u)=>s.trim().split(/\s+/).map(x=>{const[k,d]=x.split(':');return[k==='r'?null:+k,+(d||u)]});
export const TUNES={yankee:{t:'Yankee Doodle',m:4,x:T('0 0 2 4 0 4 2 -5 0 0 2 4 0:2 -1:2 0 0 2 4 5 4 2 0 -1 -5 -3 -1 0:2 0:2 -3:1.5 -1:.5 -3 -5 -3 -1 0:2 -5:1.5 -3:.5 -5 -7 -8:2 -5:2 -3:1.5 -1:.5 -3 -5 -3 -1 0 -3 -5 0 -1 2 0:2 0:2',1),bs:[0,-5]},
 johnny:{t:'When Johnny Comes Marching Home',m:6,x:T('-5 0 0 0 0 2 3:2 2 3:2 0 -2:5 -5 0 0 0 0 2 3:2 5 7:5 3 5 7:2 7 7 5 3 5:2 5 5 3 2 3:2 3 3 2 0 2:2 2 2:2 3 5:2 3 5:2 3 2:3 -2:3 0:3 0:5',1),bs:[0,-2],u:.5},
 battle:{t:'Battle Hymn of the Republic',m:4,x:T('7:.75 7:.25 7:.75 5:.25 4:.75 7:.25 12:.75 14:.25 16:.75 16:.25 16:.75 14:.25 12:1 12:.75 11:.25 9:.75 9:.25 9:.75 11:.25 12:.75 11:.25 12:.75 9:.25 7:.75 9:.25 7:.75 4:.25 7:1 7:.75 7:.25 7:.75 7:.25 7:.75 5:.25 4:.75 7:.25 12:.75 14:.25 16:.75 16:.25 16:.75 14:.25 12:1 12:1 14:1 14:1 12:1 11:1 12:3 r:1',1),bs:[0,-5],lo:-5},
 own:{t:'A march by this page',m:4,x:T('0:1.5 4:.5 7 7 9:1.5 7:.5 4:2 5:1.5 4:.5 2 4 5:3 2 0:1.5 4:.5 7 7 12:1.5 11:.5 9:2 7:1.5 5:.5 4 2 0:3 r:1',1),bs:[0,-5]}};
const PATH={meet:{t:'They walk toward each other, and pass',f:[(u)=>[-.05+1.1*u,.4],(u)=>[1.05-1.1*u,.47]]},round:{t:'They walk around the green, in opposite directions',f:[u=>[.5+.4*Math.cos(6.283*(u*1.5+.5)),.5+.3*Math.sin(6.283*(u*1.5+.5))],u=>[.5+.4*Math.cos(6.283*(-u*1.5)),.5+.3*Math.sin(6.283*(-u*1.5))]]},stand:{t:'One stands and plays, the other one walks by',f:[()=>[.24,.3],u=>[1.05-1.1*u,.55]]}};
const bandAt=(b,t)=>PATH[X.S.path].f[b](clamp(t/X.S.walk,0,1)),near=(b,t)=>{const p=bandAt(b,t),m=X.S.me,d=Math.hypot(p[0]-m[0],(p[1]-m[1])*.62);return{pan:clamp(.5+(p[0]-m[0])/Math.max(.2,d*1.1)*.48,0,1),z:1/(1+(d/.24)**1.8),cut:Math.round(450+11000*Math.exp(-d*4.2)),wet:clamp(.1+d*.7,0,.8),d}};
function band(b){const S=X.S,U=TUNES[S['t'+(b+1)]],q=60/S['b'+(b+1)]*(U.u||1),key=(b?58:60)+S['k'+(b+1)]+(U.lo||0),o=[];let t=.3,i=0,beat=0;while(t<S.walk){const[h,d]=U.x[i%U.x.length];if(h!=null){o.push({g:3+b,t:r3(t),d:r3(d*q*.9),k:key+h,z:.5,w:0});o.push({g:3+b,t:r3(t+.006),d:r3(d*q*.88),k:key+h-(h%12===0||h%12===7||h%12===-5?[5,3][+(h%12!==0)]:3)-0,z:.26,w:0})}t+=d*q;i++}
 const M=U.m===6?3:1;for(let t2=.3,n=0;t2<S.walk;t2+=q*M,n++){if(U.m===6||n%2===0)o.push({g:3+b,t:r3(t2),d:r3(q*M*.6),k:key-24+(n%4<2||U.m===6&&n%2===0?0:U.bs[1]),z:.6,w:1});if(S.dr){o.push({g:3+b,t:r3(t2),d:.22,k:n%2?0:1,z:n%2?.34:.6,w:2});if(U.m!==6&&n%4===3)o.push({g:3+b,t:r3(t2+q*.5),d:.12,k:0,z:.24,w:2})}}return o}
function build(){const S=X.S;if(S.mode==='b'){B=[band(0),band(1)];EV=[...B[0],...B[1]];LEN=S.walk+2.5;return}
 QS=[];AS=[];const n=S.qt?S.qt.length:S.nq,first=9;let t=first;const r=rnd(S.z*13+1);for(let j=0;j<n;j++){if(S.qt)t=S.qt[j];const q=question(t,j);QS.push({t,...q});if(j<n-1){const w=Math.max(.3,(4.2-3.4*(j/n))*(.4+S.wait*1.7)),a=answer(q.end+w,j,n-1);AS.push({t:q.end+w,...a});t=S.qt?t:Math.max(a.end+1.5,QS[j].t+S.every*(.85+.3*r()))}}
 const e=(QS.at(-1)?.end||10)+11;LEN=e+4;EV=[...strings(e),...QS.flatMap(q=>q.o),...AS.flatMap(a=>a.o)]}
/* ---- Csound ---- */
export const ORC=`; every tone: p4 key, p5 loudness, p6 left and right, p7 how bright (far away is dark), p8 how much of the room, p9 which sound, p10 for the answers: impatience
opcode Send, 0, aiii                 ; a sound goes to its place
asig, ipan, icut, iwet xin
asig   butterhp asig, 35
asig   butterlp asig, icut
aL, aR pan2 asig*(1-iwet*.55), ipan
gaL    = gaL+aL
gaR    = gaR+aR
gaFar  = gaFar+asig*iwet
endop

instr 1                              ; the ones who never change
icps   = cpsmidinn(p4)
aenv   linsegr 0, 1.4, 1, 1, 1, 2.6, 0
aenv   = aenv*linseg:a(1, max(p3-2, .1), 1, 2, .15)
if p9 == 0 then                      ; strings with mutes: four of each, never quite together
 k1    jitter .004, .2, .7
 k2    jitter .004, .2, .7
 a1    vco2 .1, icps*(1+k1)
 a2    vco2 .1, icps*(1.0021+k2)
 a3    vco2 .1, icps*(.9976-k1)
 asig  butterlp a1+a2+a3, 500+icps*2.2
elseif p9 == 1 then                  ; glass
 asig  = oscili:a(.17, icps)+oscili:a(.05, icps*2.004)+oscili:a(.05, icps*5.41)*oscili:a(1, .23, -1, .3)+oscili:a(.02, icps*8.93)*oscili:a(1, .31)
elseif p9 == 2 then                  ; a choir without words
 kv    jitter .006, 3, 6
 asrc  gbuzz .5, icps*(1+kv), int(5000/icps), 1, .82, 297
 asig  = (reson(asrc, 420, 70, 1)*.5+reson(asrc, 1050, 100, 1)*.24+reson(asrc, 2600, 160, 1)*.1)*5.5
elseif p9 == 3 then                  ; a far organ
 asig  = oscili:a(.12, icps)+oscili:a(.07, icps*2)+oscili:a(.05, icps*3)+oscili:a(.03, icps*4)+oscili:a(.015, icps*6)
else                                 ; wind that has a pitch
 an    pinkish 1
 asig  = reson(an, icps, icps*.006, 2)*.22+reson(an, icps*2, icps*.01, 2)*.07
endif
       Send asig*aenv*p5*.62, p6, p7, p8
endin

instr 2                              ; the one who asks
icps   = cpsmidinn(p4)
kvib   = linseg:k(0, .35, 0, .4, 1)*oscili:k(.006, 5.1)
if p9 == 0 then                      ; a trumpet
 kidx  linsegr .6, .05, 4.2, .2, 2.7, max(p3-.3, .1), 2.4, .12, .4
 asig  foscili .32, icps*(1+kvib), 1, 1, kidx*(.5+p5)
 aenv  linsegr 0, .035, 1, .12, .8, .14, 0
elseif p9 == 1 then                  ; a low string
 a1    vco2 .3, icps*.5*(1+kvib)
 asig  = butterlp(a1, 1400)+reson(a1, 380, 60, 1)*.2
 aenv  linsegr 0, .12, 1, .2, 0
elseif p9 == 2 then                  ; a bell
 asig  = oscili:a(.22, icps)+oscili:a(.14, icps*2.76)*expon:a(1, 1.2, .1)+oscili:a(.1, icps*5.4)*expon:a(1, .5, .01)+oscili:a(.12, icps*.5)
 aenv  linsegr 1, p3, .5, 1.6, 0
elseif p9 == 3 then                  ; a voice
 asrc  gbuzz .6, icps*(1+kvib*1.6), int(8000/icps), 1, .86, 297
 asig  = (reson(asrc, 660, 80, 1)*.42+reson(asrc, 1120, 90, 1)*.3+reson(asrc, 2750, 130, 1)*.18+reson(asrc, 3300, 170, 1)*.1)*8
 aenv  linsegr 0, .09, 1, .18, 0
else                                 ; a tone out of an old radio
 asig  = tanh((oscili:a(.6, icps*(1+kvib))+oscili:a(.4, icps*2.01)+rand:a(.05))*3)*.34
 asig  butterbp asig, 1500, 1700
 aenv  linsegr 0, .02, 1, .05, 0
endif
       Send asig*aenv*p5*.95, p6, p7, p8
endin

instr 3                              ; the ones who answer
icps   = cpsmidinn(p4)
iu     = p10
kvib   = oscili:k(.004+.012*iu, 5+2*iu)*linseg:k(0, .2, 1)
if p9 == 0 then                      ; flutes. With impatience they get breath and teeth
 an    = butterbp(rand:a(1), icps*2, icps*.5)*(.05+.3*iu)
 asig  = oscili:a(.24, icps*(1+kvib))+oscili:a(.06+.1*iu, icps*2*(1+kvib))+oscili:a(.02+.09*iu, icps*3)+an*.24
 asig  = tanh(asig*(1+2.2*iu))/(1+iu)
 aenv  linsegr 0, .05-.035*iu, 1, .07, 0
elseif p9 == 1 then                  ; reeds
 a1    vco2 .2, icps*(1+kvib), 2, .5-.32*iu
 asig  butterlp a1, 900+5200*iu
 aenv  linsegr 0, .03, 1, .06, 0
elseif p9 == 2 then                  ; birds
 kf    expsegr icps*1.5, max(p3*.4, .02), icps*(2+iu), max(p3*.6, .02), icps*1.2, .04, icps
 asig  oscili .24, kf*(1+oscili:k(.03+.1*iu, 18+30*iu))
 aenv  linsegr 0, .015, 1, .04, 0
elseif p9 == 3 then                  ; sparks
 asig  = pluck(.9, icps, icps, 0, 1)+oscili:a(.3, icps*3.01)*expon:a(1, .25, .01)
 aenv  linsegr 1, .3, 0
else                                 ; people who talk
 asrc  = vco2(.4, icps*.5*(1+oscili:k(.05+.08*iu, 3.1+iu*4)))+rand:a(.05+.1*iu)
 kf    jspline 1, 4+5*iu, 9+9*iu
 asig  = (reson(asrc, 520+260*kf, 80, 1)*.5+reson(asrc, 1500+650*kf, 120, 1)*.3+reson(asrc, 2600, 200, 1)*.12)*4.2
 aenv  linsegr 0, .02, 1, .05, 0
endif
       Send asig*aenv*p5*.8, p6, p7, p8
endin

instr 4                              ; a player in a band. p9: 0 a cornet, 1 a tuba, 2 a drum (p4 = 1 the big one, 0 the small one)
if p9 == 2 then
 if p4 > .5 then
  asig = oscili:a(.42, expon:k(110, .12, 48))*expon:a(1, .22, .004)
 else
  an   rand .5
  asig = butterhp(an, 1400)*expon:a(1, .13, .003)+oscili:a(.2, 190)*expon:a(1, .07, .004)
 endif
 aenv  linsegr 1, .02, 0
else
 icps  = cpsmidinn(p4)
 kidx  linsegr .5, .03, (p9 == 0 ? 3.6 : 2), .12, (p9 == 0 ? 2.2 : 1.2), .05, .2
 a1    foscili .22, icps*(1+oscili:k(.003, 5.6)), 1, 1, kidx
 a2    foscili .16, icps*1.006, 1, 1, kidx*.9
 asig  = a1+a2
 aenv  linsegr 0, .02, 1, .1, .75, .05, 0
endif
       Send asig*aenv*p5*2.1, p6, p7, p8
endin

instr 89                             ; the far room: what is far away reaches you mostly from here
aL, aR reverbsc gaFar, gaFar, .9, 5200
gaL    = gaL+aL*.6
gaR    = gaR+aR*.6
gaFar  = 0
endin`;
const PRE0=`gaFar  init 0\ngiBuzz ftgen 297, 0, 16384, 11, 1\n\n`;
const row=(e,a,c=0)=>{const S=X.S,d=Math.max(.05,e.d-c);if(e.g<3){const p=place(S.pos['sqa'[e.g]]),k=e.g===0?IX(S1,S.s1):e.g===1?IX(S2,S.s2):IX(S3,S.s3);return`i ${e.g+1} ${r3(a)} ${r3(d)} ${r3(e.k)} ${r3(e.z*(.35+1.3*p.z))} ${r3(p.pan)} ${p.cut} ${r3(p.wet)} ${k} ${e.b??0}`}
 const p=near(e.g-3,e.t);return`i 4 ${r3(a)} ${r3(d)} ${e.k} ${r3(e.z*p.z*1.25)} ${r3(p.pan)} ${p.cut} ${r3(p.wet)} ${e.w} 0`};
const mute=new Set,events=()=>EV.filter(e=>!mute.has(e.g)).map((e,i)=>({id:e.g+'.'+i,s:e.t,d:e.d,row:(a,c)=>row(e,a,c||0)}));
const WHO=()=>X.S.mode==='b'?`Two bands: ${TUNES[X.S.t1].t} and ${TUNES[X.S.t2].t}.`:`${QS.length} questions, ${AS.length} answers, and silence after the last one.`;
const A={key:'drb-ives',ext:'iv',name:'unanswered',film:'The Unanswered Csound',empty:'Nobody plays.',nums:[1,2,3,4],always:[89],room:[.84,8000],w:2000,h:1000,fresh,events,end:()=>LEN,live:()=>PRE0+ORC,restore(){build()},
 show(){const S=X.S;for(const k of['nq','every','qp','sp','key','imp','na','wait','b1','b2','k1','k2','walk'])if($('#'+k))$('#'+k).value=S[k];for(const k of['s1','s2','s3','t1','t2','path'])$('#'+k).value=S[k];$('#dr').checked=!!S.dr;$$('#mode [data-m]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.m===S.mode));$('#mq').hidden=S.mode!=='q';$('#mb').hidden=S.mode!=='b';$('#qown').hidden=!S.qt;build();draws()},
 csd(){const S=X.S,G=['the ones who never change','the question','the answers','the first band','the second band'];return CSD(S,{what:'Made with The Unanswered Csound',room:A.room,extra:`; ${WHO()} After ideas of Charles Ives. No note of his is in it.\n`,orc:PRE0+ORC,score:[0,1,2,3,4].map(g=>{const l=EV.filter(e=>e.g===g).sort((a,b)=>a.t-b.t);return l.length?`; ---- ${G[g]}\n${l.map(e=>row(e,e.t)).join('\n')}\n`:''}).filter(Boolean).join('\n')+`\ni 89 0 ${(LEN+3).toFixed(2)}   ; the far room\ni 90 0 ${(LEN+3).toFixed(2)}   ; the near room`})},
 draw(t){if(cv.w)(X.S.mode==='b'?green:paper)(cv.g,cv.w,cv.h,t)},paint(g,w,h,t){(X.S.mode==='b'?green:paper)(g,w,h,t??(X.S.mode==='b'?X.S.walk*.42:0),1)}};
/* ---- the picture of the three groups ---- */
const label=(g,t,x,y,c,al='left')=>{g.fillStyle=c;g.textAlign=al;g.fillText(t,x,y)};
function paper(g,w,h,t,plain){g.fillStyle=INK;g.fillRect(0,0,w,h);const small=w<620,x=s=>14+s/LEN*(w-28),H1=h*.36,H2=h*.24,H3=h*.36,y1=k=>H1-14-(k-34)/52*(H1-34),y3=k=>h-12-(k-X.S.qk+4)/34*(H3-30),yq=k=>H1+H2-12-(k-X.S.qk+3)/19*(H2-26);
 g.fillStyle='#ffffff08';g.fillRect(0,H1,w,H2);g.font=`700 ${small?12:14}px Archivo,Arial`;label(g,'They know, and say nothing',14,20,SKY);label(g,'The question',14,H1+18,GOLD);label(g,'The answers',14,H1+H2+20,RED);
 for(const e of EV){if(e.g>2||mute.has(e.g))continue;const a=x(e.t),ww=Math.max(1.5,e.d/LEN*(w-28)),on=t>=e.t&&t<e.t+e.d&&(X.play||plain);if(e.g===0){g.globalAlpha=on?.95:.45;g.fillStyle=SKY;g.beginPath();g.roundRect(a,y1(e.k)-4,ww,8,4);g.fill()}else if(e.g===1){g.globalAlpha=1;g.fillStyle=on?'#fff':GOLD;g.beginPath();g.roundRect(a,yq(e.k)-5,Math.max(4,ww-1),10,3);g.fill()}else{g.globalAlpha=on?1:.75;g.fillStyle=on?'#fff':`hsl(${18-18*e.b},${70+25*e.b}%,${72-14*e.b}%)`;const hh=3+e.b*5;g.fillRect(a,y3(e.k)-hh/2,Math.max(1.6,ww-.5),hh)}}g.globalAlpha=1;
 const last=QS.at(-1);if(last){g.font=`italic 600 ${small?13:16}px Archivo,Arial`;const xx=x(last.end+1.2);label(g,small?'…':'nobody answers',Math.min(xx,w-14-g.measureText('nobody answers').width),h-H3*.45,'#ffffff90')}
 if(!plain||X.play){g.fillStyle='#fff';g.fillRect(x(clamp(t,0,LEN)),0,2,h)}}
/* ---- the green, seen from above ---- */
function green(g,w,h,t,plain){const S=X.S,small=w<620;g.fillStyle='#1d3a2c';g.fillRect(0,0,w,h);g.fillStyle='#2b5a40';g.beginPath();g.ellipse(w/2,h/2,w*.36,h*.27,0,0,7);g.fill();g.fillStyle='#e9d9b0';for(const[a,b,c,d]of[[.06,.1,.1,.12],[.2,.07,.08,.11],[.72,.08,.09,.12],[.86,.12,.09,.1],[.1,.84,.1,.1],[.8,.85,.1,.1]]){g.fillRect(a*w,b*h,c*w,d*h);g.fillStyle='#c65b46';g.beginPath();g.moveTo(a*w-6,b*h);g.lineTo((a+c/2)*w,b*h-h*.05);g.lineTo((a+c)*w+6,b*h);g.fill();g.fillStyle='#e9d9b0'}
 for(let i=0;i<9;i++){const a=i*.7;g.fillStyle='#3f7d56';g.beginPath();g.arc(w*(.5+.27*Math.cos(a)),h*(.5+.19*Math.sin(a)),h*.03,0,7);g.fill()}
 for(const b of[0,1]){g.setLineDash([6,8]);g.strokeStyle=b?'#ff9f8080':'#ffe08080';g.lineWidth=2;g.beginPath();for(let i=0;i<=90;i++){const p=bandAt(b,i/90*S.walk);i?g.lineTo(p[0]*w,p[1]*h):g.moveTo(p[0]*w,p[1]*h)}g.stroke();g.setLineDash([]);if(mute.has(3+b))continue;const p=bandAt(b,t),q=bandAt(b,t+.6),an=Math.atan2((q[1]-p[1])*h,(q[0]-p[0])*w)||0,c=b?RED:GOLD,bp=60/S['b'+(b+1)],hop=X.play&&!calm?Math.abs(Math.sin(t/bp*Math.PI))*3:0;const z=near(b,t).z;if(X.play||plain){g.strokeStyle=c;for(let r=1;r<4;r++){g.globalAlpha=.3/r;g.beginPath();g.arc(p[0]*w,p[1]*h,h*(.05+.045*r+(X.play&&!calm?(t*2%1)*.03:0)),0,7);g.stroke()}g.globalAlpha=1}g.save();g.translate(p[0]*w,p[1]*h);g.rotate(an);for(let i=0;i<3;i++)for(let k=-1;k<2;k++){g.fillStyle=c;g.beginPath();g.arc(-i*15,k*13-hop,5.5,0,7);g.fill()}g.restore();g.font=`700 ${small?12:15}px Archivo,Arial`;label(g,TUNES[S['t'+(b+1)]].t,clamp(p[0]*w,90,w-90),clamp(p[1]*h+(b?44:-32),18,h-10),c,'center')}
 const m=S.me;g.fillStyle='#fff';g.beginPath();g.arc(m[0]*w,m[1]*h,9,0,7);g.fill();g.strokeStyle=INK;g.lineWidth=3;g.stroke();g.font=`700 ${small?13:16}px Archivo,Arial`;label(g,'You',m[0]*w,m[1]*h+28,'#fff','center')}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now()));
X=system(A);X.S=fresh();
/* ---- small pictures: the question, and the places ---- */
const cq=canvas($('#cq'),()=>drawQ()),cp=canvas($('#cp'),()=>drawP());function draws(){drawQ();drawP()}
const qw=()=>{const S=X.S,T=S.q.reduce((a,_,i)=>a+(S.qd[i]??1),0);let x=0;return S.q.map((h,i)=>{const d=S.qd[i]??1,a=x;x+=d;return[14+a/T*(cq.w-28),d/T*(cq.w-28),h]})},qy=h=>cq.h-20-(h+2)/16*(cq.h-40);
function drawQ(){if(!cq.w||!X)return;const g=cq.g,w=cq.w,h=cq.h;g.fillStyle=INK;g.fillRect(0,0,w,h);g.strokeStyle='#ffffff16';for(let k=-2;k<=14;k++){g.beginPath();g.moveTo(14,qy(k));g.lineTo(w-14,qy(k));g.stroke()}g.font='700 13px Archivo,Arial';for(const[a,ww,k]of qw()){g.fillStyle=GOLD;g.beginPath();g.roundRect(a+1,qy(k)-9,ww-3,18,5);g.fill();g.fillStyle=INK;g.textAlign='center';g.fillText(nm(X.S.qk+k),a+ww/2,qy(k)+5)}}
{let dr=null;const el=$('#cq');el.onpointerdown=e=>{const[x,y]=at(el,e),l=qw(),i=l.findIndex(q=>x>=q[0]&&x<q[0]+q[1]);if(i<0)return;e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();dr={i,e:Math.abs(x-(l[i][0]+l[i][1]))<12?'d':'k',x,d0:X.S.qd[i],m:0};mv(e)};const mv=e=>{if(!dr)return;const[x,y]=at(el,e);if(dr.e==='d'){const T=X.S.qd.reduce((a,b)=>a+b,0),d=clamp(Math.round((dr.d0+(x-dr.x)/(cq.w-28)*T)*4)/4,.25,4);if(d!==X.S.qd[dr.i]){X.S.qd[dr.i]=d;drawQ()}}else{const k=clamp(Math.round((cq.h-20-y)/(cq.h-40)*16-2),-2,14);if(k!==X.S.q[dr.i]||!dr.m){X.S.q[dr.i]=k;dr.m=1;drawQ();one({g:1,d:.5,k:X.S.qk+k,z:.6})}}};el.onpointermove=mv;el.onpointerup=el.onpointercancel=()=>{if(!dr)return;dr=null;if(X.play)X.halt();build();X.done()}}
const one=e=>X.eng?X.read(row({t:0,...e},0)):0;
const GP={s:['They know',SKY],q:['The question',GOLD],a:['The answers',RED]};
function drawP(){if(!cp.w||!X)return;const g=cp.g,w=cp.w,h=cp.h;g.fillStyle=INK;g.fillRect(0,0,w,h);for(let i=1;i<5;i++){g.strokeStyle='#ffffff18';g.beginPath();g.arc(w/2,h-14,i*h*.24,Math.PI,0);g.stroke()}g.font='700 14px Archivo,Arial';g.textAlign='center';for(const k in GP){const[x,y]=X.S.pos[k];g.fillStyle=GP[k][1];g.beginPath();g.arc(x*w,14+y*(h-42),13,0,7);g.fill();g.fillText(GP[k][0],clamp(x*w,46,w-46),14+y*(h-42)-20<12?14+y*(h-42)+32:14+y*(h-42)-20)}g.fillStyle='#fff';g.beginPath();g.arc(w/2,h-14,7,0,7);g.fill();g.textAlign='left';g.fillText('You',w/2+14,h-9)}
const drag=(id,c,get,put,done)=>{let k=null;const el=$(id);const mv=e=>{if(k==null)return;const[x,y]=at(el,e);put(k,x,y)};el.onpointerdown=e=>{const[x,y]=at(el,e);k=get(x,y);if(k==null)return;e.preventDefault();el.setPointerCapture(e.pointerId);X.keep();mv(e)};el.onpointermove=mv;el.onpointerup=el.onpointercancel=()=>{if(k!=null){k=null;done()}}};
drag('#cp',cp,(x,y)=>{let b=null,m=40;for(const k in GP){const d=Math.hypot(X.S.pos[k][0]*cp.w-x,14+X.S.pos[k][1]*(cp.h-42)-y);if(d<m){m=d;b=k}}return b},(k,x,y)=>{X.S.pos[k]=[r3(clamp(x/cp.w,.03,.97)),r3(clamp((y-14)/(cp.h-42),0,.96))];drawP()},()=>X.done());
drag('#cv',cv,(x,y)=>{if(X.S.mode==='b')return'me';X.head=clamp((x-14)/(cv.w-28)*LEN,0,LEN);if(X.play)X.start(X.head);else A.draw(X.head);return null},(k,x,y)=>{X.S.me=[r3(clamp(x/cv.w,.02,.98)),r3(clamp(y/cv.h,.03,.95))];if(!X.play)A.draw(X.now())},()=>X.done());
$('#cv').addEventListener('keydown',e=>{const d={ArrowLeft:[-.03,0],ArrowRight:[.03,0],ArrowUp:[0,-.04],ArrowDown:[0,.04]}[e.key];if(!d||X.S.mode!=='b')return;e.preventDefault();X.S.me=X.S.me.map((v,i)=>r3(clamp(v+d[i],.02,.98)));A.draw(X.now())});
/* ---- controls ---- */
const change=f=>{X.keep();const t=X.now(),p=!!X.play;if(p)X.halt();f();build();X.done();draws();if(p)X.start(Math.min(t,LEN-1))};
for(const k of['nq','every','qp','sp','key','imp','na','wait','b1','b2','k1','k2','walk'])$('#'+k).onchange=e=>change(()=>X.S[k]=+e.target.value);for(const k of['s1','s2','s3','t1','t2','path'])$('#'+k).onchange=e=>change(()=>X.S[k]=e.target.value);$('#dr').onchange=e=>change(()=>X.S.dr=+e.target.checked);
const mode=m=>{if(LV)stopLive();if(X.play)X.halt(1);X.keep();X.S.mode=m;mute.clear();X.head=0;X.all();mb()};$('#mode').onclick=e=>{const b=e.target.closest('[data-m]');if(b)mode(b.dataset.m)};
$('#again').onclick=()=>change(()=>X.S.z=1+Math.floor(Math.random()*9999));$('#qrnd').onclick=()=>change(()=>{const r=rnd(Math.floor(Math.random()*1e5)),n=4+Math.floor(r()*3);let k=Math.floor(r()*5);X.S.q=Array.from({length:n},()=>{const x=k;k=clamp(k+[6,-3,7,-9,5,-4,8,-1,1,-7][Math.floor(r()*10)],-2,14);if(k===x)k=x>6?x-5:x+5;return x});X.S.qd=X.S.q.map((_,i)=>i===n-1?2:[.5,1,1,1.5][Math.floor(r()*4)])});$('#qhear').onclick=()=>{X.hear(question(.05,0).o.map(e=>row(e,e.t)).join('\n'),'The question. It stays the same until the end.')};$('#qown').onclick=()=>change(()=>{X.S.qt=null});$('#qown').addEventListener('click',()=>X.all());
const mb=()=>$$('#who [data-g]').forEach(b=>{const g=+b.dataset.g;b.hidden=(X.S.mode==='b')!==(g>2);b.setAttribute('aria-pressed',!mute.has(g))});$('#who').onclick=e=>{const b=e.target.closest('[data-g]');if(!b)return;const g=+b.dataset.g;mute.has(g)?mute.delete(g):mute.add(g);mb();if(X.play)X.start(X.now());else A.draw(X.now())};
/* ---- you ask: a performance ---- */
let LV=null;const lt=()=>X.eng.ac.currentTime-LV.t0,lrow=(e,d)=>row(e,Math.max(0,e.t-d));
function stopLive(q){if(!LV)return;clearInterval(LV.iv);const Q=LV.Q;LV=null;X.quiet();$('#ask').disabled=true;$('#go').textContent='Begin';if(q&&Q.length>1){change(()=>{X.S.qt=Q.map(r3)});X.head=0;X.all();$('#ls').textContent=`You asked ${Q.length} times. Your performance is on the paper above now: play it, change it, save it.`}else $('#ls').textContent='Press Begin.'}
$('#go').onclick=async()=>{if(LV)return stopLive(1);if(X.S.mode!=='q')mode('q');if(X.play)X.halt();say('Csound is loading. This happens only once.');try{await X.ready()}catch{return}say('');await X.eng.ac.resume();const st=strings(600);LV={t0:X.eng.ac.currentTime+.4,Q:[],E:st.map(e=>({...e})),busy:0,n:0};$('#go').textContent='Stop, and keep it';$('#ask').disabled=false;$('#ask').focus({preventScroll:true});$('#ls').textContent='Listen first. When you think it is time, ask.';const me=LV;LV.iv=setInterval(()=>{if(LV!==me)return;const t=lt(),l=LV.E.filter(e=>!e.x&&e.t<t+.3);for(const e of l)e.x=1;if(l.length)X.read(l.map(e=>lrow(e,t)).join('\n'));const p=LV.E.some(e=>e.g===2&&t>=e.t&&t<e.t+e.d);$('#ls').dataset.a=p?1:0},90)};
$('#ask').onclick=()=>{if(!LV)return;const t=lt();if(t<LV.qe)return;const q=question(t+.06,LV.n);LV.Q.push(t);LV.E.push(...q.o);LV.qe=q.end;const j=LV.n++;const S=X.S,N=S.nq;if(j>=N-1){$('#ls').textContent='Nobody answers any more. Listen to how the others go on, as if nothing had happened. Then stop.';return}
 LV.E=LV.E.filter(e=>!(e.g===2&&!e.x));const w=Math.max(.3,(4.2-3.4*(j/N))*(.4+S.wait*1.7));LV.E.push(...answer(q.end+w,j,N-1).o);$('#ls').textContent=['They think about it, politely.','They have another idea.','They begin to disagree.','They get louder.','They have had enough of you.','They shout, and make fun of your question.','They are beside themselves.'][Math.min(6,Math.floor(j/(N-1)*6.99))]};
addEventListener('keydown',e=>{if(LV&&e.code==='Space'&&!/INPUT|TEXTAREA|SELECT|BUTTON/.test(e.target.tagName)){e.preventDefault();$('#ask').click()}});$('#play').addEventListener('click',()=>LV&&stopLive(),true);
/* ---- beginnings ---- */
const PRE={first:()=>({title:'Seven Times the Same Question'}),night:()=>({title:'Glass, Bell, and Birds at Night',s1:'glass',s2:'bell',s3:'birds',q:[7,1,8,2,-1],qd:[1,1,1.5,.5,2],qk:67,key:57,sp:40,every:22,nq:6,imp:.6,na:3,z:21,room:.6}),party:()=>({title:'A Party on the Radio',s1:'choir',s2:'radio',s3:'laugh',q:[0,7,-1,6],qd:[.5,.5,1,2.5],qk:62,key:53,every:18,nq:6,imp:1,na:5,z:44,wait:.15,pos:{s:[.5,.25],q:[.5,.75],a:[.8,.45]}}),green:()=>({mode:'b',title:'Two Bands on the Green',room:.25}),round:()=>({mode:'b',title:'Around and Around',t1:'battle',t2:'own',b1:104,b2:122,k1:-2,k2:3,path:'round',walk:60,me:[.5,.86],room:.25})};
$('#pre').onclick=async e=>{const b=e.target.closest('[data-p]');if(!b)return;if(LV)stopLive();X.keep();if(X.play)X.halt(1);mute.clear();X.head=0;X.S={...fresh(),...PRE[b.dataset.p](),by:X.S.by,vol:X.S.vol};build();X.all();mb();X.start(0)};
self.IV={X,A,PRE,TUNES,build,ORC,PRE0,live:()=>LV,get EV(){return EV},get LEN(){return LEN},get QS(){return QS},get AS(){return AS}};
(async()=>{X.S={...fresh(),...PRE.first()};build();await X.init();mb();self.IV.ok=1})();
