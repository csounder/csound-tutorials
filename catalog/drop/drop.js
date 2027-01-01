/* The Drop: what comes before it, what it is, and where it belongs. Dr.B & Dr.C, January 1, 2027 */
import{$,$$,clamp,r3,say,mm,rnd,es,system,CSD,OUT,canvas,at}from'./core.js';import{decode}from'./voice.js';import{writeWav}from'./space.js';
const INK='#14162a',GOLD='#ffd21f';
/* the styles: tempo, chords (root and chord, one for two bars), and how the drop hits */
const ST={tec:['Techno',132,[[33,[57,60,64]],[33,[57,60,65]],[33,[57,60,64]],[31,[55,59,62]]]],tra:['Trance',138,[[33,[57,60,64]],[29,[57,60,65]],[36,[55,60,64]],[31,[55,59,62]]]],dub:['Dubstep: at the drop, everything is half as fast',140,[[33,[57,60,64]],[29,[53,57,60]],[26,[53,57,62]],[28,[52,56,59]]]],pop:['Pop song',112,[[29,[57,60,65]],[31,[59,62,67]],[33,[57,60,64]],[36,[55,60,64]]]]};
/* the sections. which layers play: 1 kick, 2 clap, 3 hats, 4 bass, 5 chords, 6 pad, 7 lead, 8 voice */
const SE={intro:['Intro','#7cc0ff',[1,0,.5,0,0,0,0,0]],groove:['Groove','#7fe0b0',[1,1,1,.8,.5,0,0,0]],verse:['Verse','#7fe0b0',[.8,.7,.5,.7,.5,0,0,.8]],brk:['Break','#d7a6ff',[0,0,0,0,.5,1,.5,.8]],build:['Build','#ffb347',[0,0,.5,0,.7,1,.6,.5]],drop:['Drop','#ff5a4d',[1,1,1,1,1,.7,1,.7]],anti:['Drop with less: only the beat and one sound','#ff9ecb',[1,.6,.3,1,0,0,0,1]],outro:['Outro','#9aa0c0',[1,0,.7,.4,0,0,0,0]]};
const LN=['Kick','Clap','Hats','Bass','Chords','Pad','Lead','Voice'];
const sec=(k,n,x={})=>({k,n,...x}),T=(gap=1,o={})=>({rise:1,roll:1,open:1,gap,hit:1,nobass:1,...o});
const fresh=()=>({drp:1,title:'',by:'',room:.25,vol:1,st:'tec',bpm:132,se:[],tr:T(),on:[1,1,1,1,1,1,1,1]});
const EX={tec:['Warehouse, Four in the Morning',()=>({st:'tec',bpm:132,se:[sec('intro',8),sec('groove',8),sec('brk',8),sec('build',8),sec('drop',16),sec('outro',8)],tr:T(1)})],tra:['Hands in the Air',()=>({st:'tra',bpm:138,se:[sec('groove',8),sec('brk',8),sec('build',8),sec('drop',16),sec('brk',4),sec('build',4),sec('drop',8)],tr:T(2)})],dub:['Half the Speed, Twice the Weight',()=>({st:'dub',bpm:140,se:[sec('intro',8),sec('brk',8),sec('build',8),sec('drop',16),sec('outro',4)],tr:T(2)})],pop:['The Chorus Without Words',()=>({st:'pop',bpm:112,se:[sec('intro',4),sec('verse',8),sec('build',4),sec('drop',8),sec('verse',8),sec('build',4),sec('drop',8),sec('brk',4),sec('drop',8)],tr:T(1)})],less:['Less Is the Shock',()=>({st:'pop',bpm:108,se:[sec('verse',8),sec('brk',4),sec('build',4),sec('anti',8),sec('build',4),sec('drop',8)],tr:T(3)})]};
let X=null,EV=[],BD=[],END=0,si=0,RAW=null;const S=()=>X.S,BT=()=>60/S().bpm,isD=k=>k==='drop'||k==='anti';
/* ---- a section becomes notes ---- */
function build(){const s=S(),b=BT(),C=ST[s.st][2];EV=[];BD=[];let bar=0;const R=rnd(7),add=(l,t,d,z,hz,a=0,c=0)=>{if(s.on[l-1]||l>8)EV.push({l,s:r3(t),d:r3(d),z:r3(z),hz:r3(hz),a:r3(a),c:r3(c),id:'e'+EV.length})},F=k=>440*2**((k-69)/12);
 s.se.forEach((q,i)=>{const t0=bar*4*b,nx=s.se[i+1],pre=nx&&isD(nx.k)&&!isD(q.k),L=SE[q.k][2],half=s.st==='dub'&&isD(q.k),gap=pre?[0,1,2,4][s.tr.gap]:0,tot=q.n*4,stop=tot-gap;BD.push({t:t0,d:tot*b,q,i});
  const ok=(w)=>w<stop-.001;for(let m=0;m<q.n;m++){const[root,ch]=C[Math.floor((bar+m)/2)%C.length],w0=m*4,u=m/Math.max(1,q.n),tt=w=>t0+w*b,op=q.k==='build'&&s.tr.open?.12+.88*((m)/q.n)**1.5:q.k==='brk'?.3:q.k==='intro'?.25:isD(q.k)?1:.5,wb=q.k==='build'&&s.tr.nobass?0:1,last=m===q.n-1&&!pre&&nx;
   if(L[0])for(let k=0;k<4;k++){if(half&&k!==0&&!(k===2&&m%2&&0))continue;if(ok(w0+k)&&!(last&&k===3&&q.k!=='intro'))add(1,tt(w0+k),.4,L[0],half?46:50)}if(half&&L[0]&&ok(w0+1.5)&&m%2)add(1,tt(w0+1.5),.4,.8,46);
   if(L[1]){for(const k of half?[2]:[1,3])if(ok(w0+k))add(2,tt(w0+k),.3,L[1]*(half?1.2:1),190)}
   if(L[2])for(let k=0;k<8;k++){const w=w0+k*.5;if(!ok(w))continue;if(k%2)add(3,tt(w),.2,L[2],8000,1);else add(3,tt(w),.06,L[2]*.5,9000);if(isD(q.k)||q.k==='groove')add(3,tt(w+.25),.05,L[2]*.32,9500)}
   if(L[3]&&wb){if(half){const sy=[[0,.75,2],[1,.5,4],[1.5,.5,6],[2,1,3],[3,.5,8],[3.5,.5,1.5]];for(const[w,d,c]of sy)if(ok(w0+w))add(4,tt(w0+w),d*b*.95,L[3],F(root),op,c)}else if(s.st==='pop'){for(const[w,d]of[[0,.7],[.75,.5],[1.5,.5],[2.5,.5],[3.25,.5]])if(ok(w0+w))add(4,tt(w0+w),d*b,L[3],F(root+12),op)}else for(let k=0;k<4;k++)for(const o of s.st==='tra'?[.25,.5,.75]:[.5,.75])if(ok(w0+k+o))add(4,tt(w0+k+o),b*.22,L[3]*(o===.5?1:.75),F(root+12),op)}
   if(L[4]){const P=s.st==='tra'?[0,.75,1.5,2.25,3,3.5]:s.st==='pop'?[0,1.5,3]:[.75,2.25,3.5];for(const w of P)if(ok(w0+w))for(const n of ch)add(5,tt(w0+w),b*.4,L[4],F(n),op)}
   if(L[5]&&m%2===0){const d=Math.min(8,stop-w0);if(d>0)for(const n of[...ch,ch[0]+12])add(6,tt(w0),d*b,L[5],F(n),op)}
   if(L[6]){const A=s.st==='pop'?[[0,0],[.5,1],[1,2],[1.75,1],[2.5,2],[3.25,0]]:[...Array(8).keys()].map(k=>[k*.5+(k%2&&s.st==='tec'?.25:0),[0,2,1,2,0,1,2,1][k]]);for(const[w,n]of A)if(ok(w0+w))add(7,tt(w0+w),b*.3,L[6],F(ch[n]+12),op)}
   if(L[7]){const V=q.k==='brk'?[[0,0,2]]:isD(q.k)?[[0,0,.3],[.75,1,.3],[1.5,2,.5],[2.75,1,.3],[3.25,0,.4]]:[[0,2,1.2],[2,1,1]];if(q.k!=='build'||m%2===0)for(const[w,n,d]of V)if(ok(w0+w))add(8,tt(w0+w),d*b,L[7],ch[n]+(s.st==='pop'&&isD(q.k)?12:0),op)}}
  if(q.k==='build'||pre){const d=Math.min(stop,16)*b,e=t0+stop*b;if(s.tr.rise)add(9,e-d,d,.8,300,1);if(s.tr.roll){const n=Math.min(8,stop);let w=stop-n;while(w<stop-.01){const u=(w-(stop-n))/n,st=u<.5?.5:u<.75?.25:.125;add(10,t0+w*b,.12,.25+.6*u,180+160*u);w+=st}}}
  if(isD(q.k)&&s.tr.hit&&!(i&&isD(s.se[i-1].k)))add(11,t0,3.2,1,55);bar+=q.n});END=bar*4*b;EV.sort((a,b)=>a.s-b.s)}
const row=(e,a,c=0)=>`i ${e.l} ${r3(a)} ${r3(Math.max(.03,e.d-c))} ${e.z} ${e.hz} ${e.a} ${e.c}`;
/* p4 how loud, p5 how high, p6 how open the filter is, p7 how often a wobble turns in one second */
const ORC=[`instr 1                              ; the kick. Everything else bows before it: gkDuck
kenv   = expseg:k(1, .012, .5, p3, .3)
asig   poscil expseg:a(1, .09, .7, .28, .001), p5*(1+5*expon:k(1, .03, .001)+.6*expon:k(1, .11, .001))
aclk   butterhp rand:a(.5)*expon:a(1, .006, .001), 2500
asig   = (tanh(asig*1.8)*.62+aclk*.25)*p4*.62*linseg:a(1, p3-.02, 1, .02, 0)
gkDuck = timeinstk() == 1 ? 1 : gkDuck
${OUT('.5')}
endin`,`instr 2                              ; the clap: four times very quickly, and then a tail
aenv   = expseg:a(1, .009, .15, .001, 1, .009, .15, .001, 1, .01, .25, .2, .001)
asig   butterbp pinker()*3, 1500, 1500
asig   = asig*aenv*p4*.95*linseg:a(1, p3-.02, 1, .02, 0)
${OUT('.5')}
endin`,`instr 3                              ; hats: p6 is 1 for an open one
asig   butterhp rand:a(.5, 2, 1), p5*.9
asig   = asig*expon:a(1, p6 == 1 ? .17 : .035, .001)*p4*.5*linseg:a(1, p3-.005, 1, .005, 0)
${OUT('.56')}
endin`,`instr 4                              ; the bass. With p7 above zero it wobbles
asaw   vco2 .5, p5
asq    vco2 .4, p5*.995, 10
asub   poscil .55, p5 > 60 ? p5*.5 : p5
if p7 > 0 then
 kwob  = .5-.5*cos(2*$M_PI*phasor:k(p7/60*gkBpm))
 afl   moogladder2 tanh((asaw+asq)*2.5), 90+kwob*kwob*3200, .5
 asig  = tanh(afl*1.6)*.55+asub*.75
else
 afl   moogladder2 asaw+asq, 120+p6*900*expon:k(1, .16, .2), .3
 asig  = tanh(afl*1.5)*.5+asub*.5
endif
asig   = asig*p4*.62*linseg:a(0, .004, 1, max(p3-.024, .001), 1, .02, 0)*(1-.8*gkPump)
${OUT('.5')}
endin`,`instr 5                              ; chords: short, and they open with the filter
a1     vco2 .2, p5*1.004
a2     vco2 .2, p5*.996
asig   moogladder2 a1+a2, 200+p6*5200*expon:k(1, .2, .25), .25
asig   = asig*p4*.55*expon:a(1, p3, .08)*linseg:a(0, .003, 1, p3-.013, 1, .01, 0)*(1-.55*gkPump)
${OUT('.32+.36*((p5*7)%1)')}
endin`,`instr 6                              ; the pad: five saws next to each other
a1     vco2 .1, p5
a2     vco2 .1, p5*1.006
a3     vco2 .1, p5*.994
a4     vco2 .08, p5*2.003
a5     vco2 .08, p5*1.011
kcut   linseg 250+p6*3000, p3, 250+p6*4200
asig   butterlp a1+a2+a3+a4+a5, kcut
asig   = asig*p4*.48*linseg:a(0, min(.3, p3*.3), 1, max(p3-min(.3, p3*.3)-.15, .001), 1, .15, 0)*(1-.85*gkPump)
${OUT('.15+.7*((p5*13)%1)')}
endin`,`instr 7                              ; the lead: sour, like an old silver box
asaw   vco2 .5, p5
asig   moogladder2 asaw, 300+p6*3800*expon:k(1, .13, .12), .62
asig   = tanh(asig*1.8)*.3*p4*linseg:a(0, .003, 1, max(p3-.023, .001), 1, .02, 0)*(1-.35*gkPump)
gaDl   = gaDl+asig*.4
${OUT('.5')}
endin`,`instr 8                              ; a real singer. She sang one single A, and the sampler makes a melody out of it
kpit   = semitone(p5-69)
asig   diskin2 "ahh.wav", kpit, 0, 1
asig   butterhp asig, 220
asig   butterlp asig, 900+p6*9000
asig   = asig*p4*.5*linseg:a(0, .006, 1, max(p3-.066, .001), 1, .06, 0)*(1-.3*gkPump)
gaDl   = gaDl+asig*.35
${OUT('.5')}
endin`,`instr 9                              ; the riser: noise and a saw that climb
kpos   line 0, p3, 1
anoi   butterbp pinker()*2.4, 300*32^kpos, 200+2600*kpos
asaw   vco2 .12, 110*2^(kpos*2)
asaw   butterlp asaw, 400+5000*kpos
asig   = (anoi+asaw)*kpos*kpos*p4*.42*linseg:a(1, p3-.01, 1, .01, 0)
${OUT('.5+.35*poscil:k(1, .5+4*kpos)')}
endin`,`instr 10                             ; the roll: a snare that gets faster and higher
asig   = poscil(.4, p5)*expon:a(1, .05, .001)+butterhp:a(rand:a(.5, 2, 1), 1400)*expon:a(1, .07, .001)
asig   = asig*p4*.5*linseg:a(1, p3-.01, 1, .01, 0)
${OUT('.5')}
endin`,`instr 11                             ; the impact: a fall, and a cymbal
asub   poscil expon:a(.8, 1.4, .001), 30+p5*expon:k(1, .5, .05)
acym   butterhp rand:a(.5, 2, 1), 3500
asig   = (tanh(asub*1.5)*.5+acym*expon:a(1, 1.9, .001)*.45)*p4*.6*linseg:a(1, p3-.05, 1, .05, 0)
${OUT('.5')}
endin`];
const PRE='gkDuck init 0\ngkPump init 0\ngaDl   init 0\n';
const GLOB=`instr 80                             ; the pump: after each kick, all others come back slowly
gkPump = gkDuck
kdec   = 1/(kr*.16)
gkDuck = max(0, gkDuck-kdec*(gkDuck > .999 ? .35 : 1))
adl    init 0
adl    delay gaDl+butterlp:a(adl, 2600)*.42, .75*60/i(gkBpm)
aL, aR pan2 adl, .5+.42*poscil:k(1, .2)
gaL    = gaL+aL*.5
gaR    = gaR+aR*.5
gaDl   = 0
endin`;
const code=(live,use)=>`gkBpm  init ${S().bpm}\n${PRE}\n${ORC.filter((_,i)=>!use||use.includes(i+1)).join('\n\n')}\n\n${GLOB}`;
const NM=[...LN,'Riser','Roll','Impact'],A={key:'drb-drop',ext:'drp',name:'my-drop',film:'The Drop',empty:'There is no section yet. Begin with one of the examples.',nums:[1,2,3,4,5,6,7,8,9,10,11],always:[80],ctl:['room','vol'],room:[.72,7000],w:1800,h:1000,fresh,before:async()=>{RAW||=await decode(await(await fetch(new URL('ahh.flac',import.meta.url))).arrayBuffer())},files:async()=>{await A.before();return[['ahh.wav',writeWav([RAW],44100)]]},events:()=>EV.map(e=>({...e,row:(a,c)=>row(e,a,c||0)})),end:()=>END+2,live:()=>code(1),
 csd(){const u=[...new Set(EV.map(e=>e.l))].sort((a,b)=>a-b);return CSD(S(),{what:'Made with The Drop',room:A.room,extra:`; ${S().se.map(q=>`${SE[q.k][0].split(':')[0]} ${q.n}`).join(', ')} bars, ${S().bpm} beats in a minute.\n`,orc:code(0,u),score:u.map(l=>`; ---- ${NM[l-1]}\n`+EV.filter(e=>e.l===l).map(e=>row(e,e.s)).join('\n')).join('\n\n')+`\n\ni 80 0 ${r3(END+3)}\ni 90 0 ${r3(END+4)}`})},
 stems(){const u=[...new Set(EV.map(e=>e.l))].sort((a,b)=>a-b);return{names:u.map(l=>NM[l-1]),tag:(l,h)=>u.findIndex(q=>h.startsWith(`; ---- ${NM[q-1]}`))}},
 show(){si=clamp(si,0,Math.max(0,S().se.length-1));build();panel();if(X.eng)X.evalCode(`gkBpm init ${S().bpm}`)},draw(t){if(cv.w)plan(cv.g,cv.w,cv.h,t)},paint:(g,w,h,t)=>plan(g,w,h,t??0,1)};
/* ---- energy: how much is there at every moment? low tones count double ---- */
const W=[2.2,1,.9,2.2,1,.8,.9,.7,.8,.6,1.4];let EN=[];const energy=()=>{const n=300;EN=Array(n).fill(0);const last=Array(n).fill(0);for(const e of EV){const a=Math.floor(e.s/END*n),z=Math.ceil((e.s+Math.max(e.d,.25))/END*n);for(let i=a;i<z&&i<n;i++)last[i]+=W[e.l-1]*e.z*(e.l===9?(i-a)/(z-a+1):1)*(e.l===5||e.l===6?.34:1)*(.35+.65*(e.a||1))}for(let i=0;i<n;i++){let m=0;for(let j=-1;j<2;j++)m+=last[clamp(i+j,0,n-1)]/3;EN[i]=m}const M=Math.max(...EN,1);EN=EN.map(x=>x/M)};
function plan(g,w,h,t,plain){const s=S(),x=q=>8+q/(END||1)*(w-16);g.fillStyle=INK;g.fillRect(0,0,w,h);if(!BD.length){g.fillStyle='#fff';g.font='700 19px Archivo,Arial';g.fillText('Begin with one of the examples.',20,h/2);return}const hE=Math.round(h*.36),y0=44+hE,rh=(h-y0-26)/11;
 BD.forEach(({t:a,d,q,i})=>{const X0=x(a),W0=x(a+d)-X0;g.fillStyle=SE[q.k][1];g.globalAlpha=i===si&&!plain?1:.85;g.fillRect(X0+1,6,W0-2,30);g.globalAlpha=isD(q.k)?.16:.07;g.fillRect(X0,36,W0,h-58);g.globalAlpha=1;g.save();g.beginPath();g.rect(X0+3,6,W0-6,30);g.clip();g.fillStyle=INK;g.font='800 14px Archivo,Arial';g.fillText(SE[q.k][0].split(':')[0].replace(' with less',' (less)')+' '+q.n,X0+7,26);g.restore();if(i===si&&!plain){g.strokeStyle='#fff';g.lineWidth=2.5;g.strokeRect(X0+2,7,W0-4,28)}});
 g.beginPath();g.moveTo(x(0),44+hE);EN.forEach((e,i)=>g.lineTo(x(i/300*END),44+hE-e*(hE-12)));g.lineTo(x(END),44+hE);g.fillStyle='#ffd21f2e';g.fill();g.beginPath();EN.forEach((e,i)=>{const X0=x(i/300*END),Y=44+hE-e*(hE-12);i?g.lineTo(X0,Y):g.moveTo(X0,Y)});g.strokeStyle=GOLD;g.lineWidth=3;g.stroke();g.fillStyle='#ffffffa0';g.font='600 12px Archivo,Arial';g.fillText('Energy',12,58);
 for(const e of EV){const r=e.l-1;g.fillStyle=X.play&&t>=e.s&&t<e.s+Math.max(.12,e.d)?'#fff':['#ff8a6a','#ffb347','#ffe98a','#7cc0ff','#7fe0b0','#8fe3ff','#d7a6ff','#fff','#ff9ecb','#ffb347','#ff5a4d'][r];g.globalAlpha=.35+.6*Math.min(1,e.z);g.fillRect(x(e.s),y0+r*rh+2,Math.max(1.2,(x(e.s+e.d)-x(e.s))*.9),Math.max(2,rh-4))}g.globalAlpha=1;if(w>560){g.font='600 11px Archivo,Arial';NM.forEach((n,i)=>{g.fillStyle=INK+'c0';g.fillRect(8,y0+i*rh+1,44,rh-2);g.fillStyle='#ffffffd0';g.fillText(n,11,y0+i*rh+rh/2+4)})}
 BD.filter(({q,i})=>isD(q.k)&&!(i&&isD(s.se[i-1].k))).forEach(({t:a})=>{g.fillStyle='#ff5a4d';g.fillRect(x(a)-1.5,36,3,h-58);g.font='800 13px Archivo,Arial';g.fillText(mm(a),x(a)+6,h-7)});g.fillStyle='#fff';g.fillRect(x(clamp(t,0,END))-1,0,2.5,h-22)}
const cv=canvas($('#cv'),()=>X&&A.draw(X.now()));X=system(A);
const go=()=>{build();if(X.play){const P=X.play,t=X.now();P.l=A.events().sort((a,b)=>a.s-b.s);P.done=new Set(P.l.filter(e=>e.s<t+.02).map(e=>e.id));if(t>END)X.halt(1)}X.done();panel();A.draw(X.now())},ch=f=>{X.keep();f();go()};
function look(){const s=S(),D=BD.filter(({q,i})=>isD(q.k)&&!(i&&isD(s.se[i-1].k))),o=[];if(!BD.length)return o;if(!D.length)return['There is no drop in this plan. That is allowed. Much good techno has none, and changes one small thing every eight bars.'];o.push(`${D.length===1?'One drop':D.length+' drops'}, at ${D.map(d=>mm(d.t)).join(', ')}. The first one comes after ${Math.round(100*D[0].t/END)} percent of the track.`);const mean=(a,b)=>{const l=EN.filter((_,i)=>i/300*END>=a&&i/300*END<b);return l.reduce((x,y)=>x+y,0)/(l.length||1)};D.forEach((d,k)=>{const p=d.i?BD[d.i-1]:null;if(!p){o.push('The first drop stands at the very beginning. Nobody can have waited for it.');return}const b=4*BT(),a=mean(Math.max(0,d.t-b),d.t),z=mean(d.t,d.t+2*b),q=a>.01?z/a:99;if(k===0||d.q.k==='anti')o.push(d.q.k==='anti'?`At ${mm(d.t)}, less comes than before. Here the surprise is the empty space.`:q>1.6?`At ${mm(d.t)}, the energy jumps to ${q>20?'many':r3(q).toFixed(1)} times what it was in the last bar.`:`At ${mm(d.t)}, hardly more comes than in the bar before. Take the bass away before it, or make the silence longer.`)});const w=BD.findIndex(x=>isD(x.q.k)),pr=BD.slice(0,w).reverse();let l=0;for(const p of pr){if(p.q.k!=='brk'&&p.q.k!=='build')break;l+=p.q.n}if(l)o.push(`Before the first drop, the listener waits for ${l} bars, ${Math.round(l*4*BT())} seconds.`);if(s.se.some(q=>q.n%4))o.push('One section is not 4, 8 or 16 bars long. Dancers count in fours without knowing it. They will stumble, and perhaps this is what you want.');return o}
function panel(){const s=S(),q=s.se[si];energy();$('#ed').classList.toggle('off',!q);if(q){$('#sl').textContent=`Section ${si+1}: ${SE[q.k][0]}, ${q.n} bars`;$('#kd').value=q.k;$('#nb').value=q.n}$('#sty').value=s.st;$('#bpm').value=s.bpm;$('#bpm-t').textContent=s.bpm;for(const k of['rise','roll','open','hit','nobass'])$('#t-'+k).checked=!!s.tr[k];$('#t-gap').value=s.tr.gap;$('#ana').innerHTML=look().map(x=>`<li>${es(x)}</li>`).join('');$('#lay').innerHTML=LN.map((n,i)=>`<button type="button" data-l="${i}" aria-pressed="${!!s.on[i]}">${n}</button>`).join('');$('#n').textContent=s.se.length?`${s.se.reduce((a,b)=>a+b.n,0)} bars, ${mm(END)}`:''}
$('#cv').onpointerdown=e=>{const[x,y]=at($('#cv'),e),t=clamp((x-8)/(cv.w-16),0,1)*END,i=BD.findIndex(b=>t>=b.t&&t<b.t+b.d);if(i<0)return;if(y<38){si=i;panel();A.draw(X.now());return}X.head=t;X.play?X.start(t):A.draw(t)};$('#cv').onkeydown=e=>{if(e.key===' '){e.preventDefault();$('#play').click()}else if(e.key==='ArrowLeft'||e.key==='ArrowRight'){e.preventDefault();si=clamp(si+(e.key==='ArrowLeft'?-1:1),0,S().se.length-1);panel();A.draw(X.now())}};
$('#kd').onchange=e=>ch(()=>S().se[si].k=e.target.value);$('#nb').onchange=e=>ch(()=>S().se[si].n=+e.target.value);$('#lf').onclick=()=>{if(si>0)ch(()=>{const l=S().se;[l[si-1],l[si]]=[l[si],l[si-1]];si--})};$('#rt').onclick=()=>{if(si<S().se.length-1)ch(()=>{const l=S().se;[l[si+1],l[si]]=[l[si],l[si+1]];si++})};$('#ad').onclick=()=>{if(S().se.length>23)return say('Twenty-four sections are enough.');ch(()=>{const q=S().se[si];S().se.splice(si+1,0,q?{...q}:sec('groove',8));si=Math.min(si+1,S().se.length-1)})};$('#rm').onclick=()=>{if(S().se.length)ch(()=>{S().se.splice(si,1);si=Math.max(0,si-1)})};
$('#sty').onchange=e=>ch(()=>{S().st=e.target.value;S().bpm=ST[e.target.value][1];if(X.eng)X.evalCode(`gkBpm init ${S().bpm}`)});$('#bpm').onpointerdown=()=>X.keep();$('#bpm').oninput=e=>{S().bpm=+e.target.value;if(X.eng)X.evalCode(`gkBpm init ${S().bpm}`);go()};for(const k of['rise','roll','open','hit','nobass'])$('#t-'+k).onchange=e=>ch(()=>S().tr[k]=e.target.checked?1:0);$('#t-gap').onchange=e=>ch(()=>S().tr.gap=+e.target.value);$('#lay').onclick=e=>{const l=e.target.dataset.l;if(l!=null)ch(()=>S().on[+l]=S().on[+l]?0:1)};
const todrop=()=>{const d=BD.find(({q,i})=>isD(q.k)&&i>=0&&q);if(!d)return say('There is no drop in this plan.');const t=Math.max(0,d.t-8*BT()*(S().st==='pop'?1:2));X.head=t;X.start(t);say('Two or four bars before the drop. Here it comes.')};$('#td').onclick=todrop;
/* the same drop, and one thing is missing */
$('#test').onclick=()=>{const k=['rise','roll','open','gap','hit','nobass'][Math.floor(Math.random()*6)];X.keep();const s=S();s.tr=T(2);if(k==='gap')s.tr.gap=0;else s.tr[k]=0;go();$('#q').hidden=false;$('#qa').textContent='One of the six means is switched off now. Which one? Listen first, and then press.';$('#q').dataset.k=k;todrop()};$('#q').onclick=e=>{const k=e.target.dataset.a;if(!k)return;const ok=k===$('#q').dataset.k,N={rise:'the riser',roll:'the roll',open:'the filter that opens',gap:'the silence before the drop',hit:'the impact',nobass:'taking the bass away'};$('#qa').textContent=ok?`Yes. It was ${N[k]}.`:`No, ${N[k]} ${k==='gap'?'is there':'was there'}. Listen once more.`;if(ok)setTimeout(()=>{$('#q').hidden=true},6000)};
const load=o=>{const by=S().by;si=0;X.S={...fresh(),...o,by}};$('#pre').onclick=e=>{const k=e.target.closest('[data-p]')?.dataset.p;if(!k)return;if(X.play)X.halt(1);X.keep();load({...EX[k][1](),title:EX[k][0]});X.head=0;X.all();X.start(0)};
const Q=(a,tr,x={})=>({st:'tec',bpm:132,se:a,tr,...x}),Z=[sec('brk',4),sec('build',4),sec('drop',8)],NO={rise:0,roll:0,open:0,gap:0,hit:0,nobass:0},TR=[['Four bars of a break, four more, and then everything comes in. But nobody has prepared it. Is this a drop?',()=>Q([sec('brk',4),sec('brk',4),sec('drop',4)],NO)],['First rule: take the bass and the kick away. Only what was missing can come back.',()=>Q([sec('groove',4),sec('build',4),sec('drop',8)],{...NO,nobass:1})],['Second: something climbs. A riser, a filter that opens, a roll that gets faster. Everybody in the room knows what is coming now.',()=>Q(Z,{...NO,nobass:1,rise:1,roll:1,open:1})],['Third: one beat of nothing. The silence is the smallest part, and it does the most.',()=>Q(Z,T(1,{hit:0}))],['And a whole bar of nothing. Can you bear it?',()=>Q(Z,T(3))],['The same in a pop song. The chorus has no words: the voice has become an instrument.',()=>EX.pop[1]()]];let sp=0;const tour=()=>{$('#tour').hidden=false;$('#tt').textContent=`${sp+1} of ${TR.length}. ${TR[sp][0]}`;$('#tb').classList.toggle('off',!sp);$('#tn').textContent=sp===TR.length-1?'Done':'Next step';if(X.play)X.halt(1);X.keep();load(TR[sp][1]());X.head=0;X.all();X.start(0)};$('#lead').onclick=()=>{sp=0;tour()};$('#tn').onclick=()=>{if(sp===TR.length-1)return $('#tour').hidden=true;sp++;tour()};$('#tb').onclick=()=>{if(sp){sp--;tour()}};
self.DRP={X,A,EX,get EV(){return EV},get END(){return END},look};load({...EX.tec[1](),title:EX.tec[0]});X.init().then(()=>{build();X.all();self.DRP.ok=1});
