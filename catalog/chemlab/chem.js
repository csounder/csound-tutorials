/* Csound ChemLab: elements, a beaker, and a formula that is the piece. Dr.B & Dr.C, December 30, 2026 */
import{$,$$,clamp,r3,mm,say,es,nm,dl,rnd,system,CSD,canvas,at,OUT}from'./core.js';import*as F from'./formula.js';import{midi}from'./voice.js';
const{EL,FAM,CAT,SUB}=F,SC={light:['The light of the elements itself',null],penta:['Pentatonic',[0,2,4,7,9]],minor:['Minor',[0,2,3,5,7,8,10]],lydian:['Lydian',[0,2,4,6,7,9,11]],whole:['Whole tones',[0,2,4,6,8,10]],twelve:['Twelve equal tones',[0,1,2,3,4,5,6,7,8,9,10,11]]};
const fresh=()=>({ch:1,title:'',by:'',room:.35,vol:1,ph:7,pr:45,T:30,G:[],chain:[],sec:16,bpm:92,sc:'light',z:1,log:[]});let X=null,EV=[],SE=[],AT=[];const S_=()=>X.S;
const OCT={h:1,s:1,b:-2,m:1,c:1,n:0,o:0,g:0,d:-1},DUR={h:.5,s:.3,b:.9,m:2.2,c:.12,n:2.6,o:.7,g:.35,d:9};
const quant=f=>{const s=SC[S_().sc][1];if(!s)return f;const k=69+12*Math.log2(f/440);let b=0,d=99;for(let o=Math.floor(k/12)-1;o<k/12+2;o++)for(const x of s){const e=Math.abs(k-o*12-x);if(e<d){d=e;b=o*12+x}}return 440*2**((b-69)/12)};
const euclid=(n,m)=>Array.from({length:n},(_,i)=>Math.floor(i*m/n));
/* the parts of the experiment: at first the mixture, and then what each process makes out of it */
function sections(){const S=S_(),o=[];let G=S.G,tr={rev:0,inv:0,tf:1,up:1,thin:0};o.push({G,tr:{...tr},mode:null,name:'The mixture'});for(const k of S.chain){tr={...tr};let mode=null;if(k==='Rev')tr.rev^=1;else if(k==='Inv')tr.inv^=1;else if(k==='Half')tr.tf*=2;else if(k==='Double')tr.tf/=2;else if(k==='Up')tr.up*=4/3;else if(k==='React'){const r=F.react(G);G=r.G;mode='React'}else mode=k;o.push({G,tr:{...tr},mode,name:CAT[k][0]});if(k==='Distill')tr.thin=1}o.forEach((q,i)=>{q.s=i*S.sec;q.e=(i+1)*S.sec});return o}
const heat=(st,q,u)=>q.mode==='Crystal'?1-u*1.05:st==='s'?.12:st==='l'?.5:st==='g'?.88:S_().T/100;
function build(){const S=S_();SE=sections();EV=[];AT=[];const r=rnd(S.z),ng=Math.max(1,S.G.length),gain=.62/Math.sqrt(ng);
 SE.forEach((q,qi)=>{const tm=q.e-q.s;q.G.forEach((g,gi)=>{const at1=g.flatMap(x=>Array.from({length:x.n},(_,j)=>({el:x.el,ch:x.ch,j}))),atoms=Array.from({length:Math.min(g[0].co||1,Math.max(1,Math.floor(32/at1.length)))},(_,c)=>at1.map(a=>({...a,j:a.j+c}))).flat(),N=atoms.length,fam0=EL[g[0].el][4],lone=g.length===1,st=g[0].st;
  const add=(a,ai,s,d,li,oc,z)=>{const e=EL[a.el],L=F.light(a.el),fam=e[4];let f=L[((li%L.length)+L.length)%L.length]*2**(OCT[fam]+a.ch+oc)*q.tr.up;if(q.tr.inv){const c=500*2**OCT[fam];f=c*c/f}f=clamp(quant(f),28,7000);if(s>=q.e-.02)return;EV.push({id:`${qi}.${gi}.${ai}.${EV.length}`,k:fam,el:a.el,gi,ai,q:qi,s:r3(Math.max(q.s,s)),d:r3(Math.min(d,q.e-s+1.2)),f:r3(f),z:r3(z*gain),pan:r3(clamp(.5+.42*Math.sin(gi*2.4+ai*.9),.05,.95))})};
  /* noble gases: long tones that float */
  if(lone&&fam0==='d'){atoms.slice(0,6).forEach((a,ai)=>{let t=q.s+ai*.7;const h=heat(st,q,0);while(t<q.e-1){const d=h>.67?2+3*r():h>.34?tm*.5:tm-(t-q.s);add(a,ai,t,d+.8,h>.67?Math.floor(r()*9):ai,h>.67&&r()<.3?1:0,.62*(q.mode==='Burn'?1-(t-q.s)/tm*.5:1));t+=d}});return}
  const M=N>16?32:16;let hits=euclid(N,M),seq=atoms.map((_,i)=>i);if(q.tr.rev){hits=hits.map(h=>(M-h)%M).sort((a,b)=>a-b);seq=seq.reverse()}let t=q.s,bar=0;const walk=atoms.map(()=>0);while(t<q.e-.05&&EV.length<6000){const u=(t-q.s)/tm,stp=60/S.bpm/4*2**((45-S.pr)/55)*q.tr.tf*(q.mode==='Burn'?2**(-2*u):1)*(M===32?.5:1),h=heat(st,q,u),stop=q.mode==='Burn'&&u>.82;if(stop)break;hits.forEach((hh,k)=>{const ai=seq[k],a=atoms[ai];if(q.tr.thin&&k%3)return;if(q.mode==='Distill'&&r()<u*.96*(.35+.65*k/N))return;let s=t+hh*stp,li=a.j,oc=0,z=k===0?1:.78,rep=1;if(h>.34){walk[ai]+=r()<(h-.2)*.8?(r()<.5?1:-1):0;li+=walk[ai];s+=(r()-.5)*stp*1.6*Math.min(1,(h-.34)*3)}if(h>.67){const x=(h-.67)*3;s+=(r()*M*stp-hh*stp)*Math.min(1,x*1.4);if(r()<.35*x)oc=r()<.6?1:-1;li=Math.floor(r()*9);z*=.4+.7*r();rep=1+(r()<x*.8?1:0)}if(q.mode==='Burn')oc+=u>.55?1:0;const fam=EL[a.el][4];for(let c=0;c<rep;c++)add(a,ai,s+c*r()*stp*2,DUR[fam]*(fam==='c'||fam==='s'?1:Math.min(2.2,Math.max(.7,stp*7))),li,oc,z*(.85+.3*r()))});t+=M*stp;bar++}
  if(q.mode==='Burn')for(let i=0;i<4;i++)add({el:'O',ch:-i%3,j:0},0,q.s+tm*(.82+i*.035),1.6,i,0,.8-.15*i)})});/* a full beaker and an empty one should be about equally loud */const en={c:.05,s:.06,b:.5,h:.3,m:.7,n:1.2,o:.3,g:.2},P=EV.reduce((p,q)=>p+(q.z*LV[q.k])**2*(en[q.k]??q.d*.8),0)/Math.max(1,SE.length*S.sec);const k=clamp(Math.sqrt(LOUD/Math.max(1e-6,P)),.45,2.2);for(const q of EV)q.z=r3(q.z*k)}
const LOUD=.09;self.CHP=()=>EV.reduce((p,q)=>p+q.z,0);
/* ---- Csound: one instrument for each family ---- */
const ORC=`; pH: gkAc goes from 1 (acid: sharp) to -1 (alkaline: soft)
instr 49
gkAc   = (7-gkPh)/7
endin

instr 50                             ; alkali metals: a spark
p3     = max(p3, .3)
anoi   rand 1
anoi   = anoi*expon:a(1, .05, .001)*linseg:a(1, .05, 1, .001, 0)
a1     butterbp anoi, p4*4, p4*1.5
a2     = poscil:a(expon:a(.5, .16, .001), p4*2)
asig   = (a1*1.6+a2)*p5*linseg:a(1, p3-.02, 1, .02, 0)
${OUT('p6')}
endin

instr 51                             ; alkaline earth metals: a string, or a bass
aenv   linsegr 0, .004, 1, max(.01, p3-.05), .7, .2, 0
a1     wgpluck2 .72, .7, p4, .6, .35
a2     vco2 .3, p4, 12
a2     butterlp a2, p4*(5+2.5*gkAc)
asig   = (a1*.7+a2*expon:a(1, max(.3, p3), .1))*aenv*p5*1.5
${OUT('p6')}
endin

instr 52                             ; carbon and silicon: the beat
p3     = .2
a1     = poscil:a(expon:a(1, .07, .001), p4*2*expon:a(1.5, .012, 1))
a2     = poscil:a(expon:a(.4, .025, .001), p4*5.4)
asig   = (a1+a2)*p5*linseg:a(1, .18, 1, .02, 0)
${OUT('p6')}
endin

instr 53                             ; metals: a bell out of two sines
kidx   expseg 4.5, .3, 1.8, max(.4, p3-.3), .1
aenv   expsegr 1, max(.3, p3), .01, .2, .001
a1     foscili .55, p4, 1, 1.414, kidx*(1+.8*gkAc)
a2     foscili .3, p4*2.003, 1, 3.5, kidx*.5
asig   = (a1+a2)*aenv*linseg:a(0, .002, 1, 1, 1)*p5
${OUT('p6')}
endin

instr 54                             ; halogens: friction
aenv   linseg 0, .01, 1, p3*.4, .7, max(.01, p3*.6-.01), 0
a1     vco2 .4, p4
a2     vco2 .4, p4*1.0595
amod   poscil 1, p4*.707
asig   = (a1+a2)*amod
asig   = tanh(asig*(2+2*gkAc))*.55
asig   butterlp asig, p4*(6+4*gkAc)
asig   = asig*aenv*p5
${OUT('p6')}
endin

instr 55                             ; noble gases: they float
aenv   linsegr 0, min(2, p3*.35), 1, max(.1, p3*.5), .9, 1.6, 0
klfo   lfo .3, .07+p6*.09
a1     poscil .4, p4*.9985
a2     poscil .4, p4*1.0015
a3     poscil .12*(1+.8*gkAc), p4*2
a4     poscil .06*(1+gkAc), p4*3.01
asig   = (a1+a2+a3+a4)*(.75+klfo)*aenv*p5*.75
${OUT('p6')}
endin

instr 56                             ; hydrogen: one sine, and nothing else
aenv   linsegr 0, .012, 1, max(.02, p3-.05), .5, .15, 0
asig   poscil aenv*p5*.75, p4
${OUT('p6')}
endin

instr 57                             ; oxygen: breath
aenv   linsegr 0, p3*.3, 1, p3*.6, .2, .15, 0
anoi   rand 1
a1     butterbp anoi, p4*2, p4*.25
a2     butterbp anoi, p4*4.1, p4*.8
asig   = (a1*4+a2)*aenv*p5
${OUT('p6')}
endin

instr 58                             ; nitrogen: a quiet cloud
aenv   linsegr 0, p3*.45, 1, p3*.45, .3, .5, 0
a1     vco2 .3, p4*.996, 12
a2     vco2 .3, p4*1.004, 12
asig   butterlp (a1+a2)*aenv*p5*.8, 900+500*gkAc
${OUT('p6')}
endin`;
const RM=`instr 90                             ; the glass around it: pH, pressure, a room, and out
aL     = gaL
aR     = gaR
kcut   = 1500*2^((1+gkAc)*1.9)       ; alkaline: dark, acid: open
aL     butterlp aL, min(kcut, 17000)
aR     butterlp aR, min(kcut, 17000)
if gkAc > .1 then                    ; acid cuts away the ground
aL     butterhp aL, 30+gkAc*170
aR     butterhp aR, 30+gkAc*170
endif
kdr    = 1+gkPr/100*gkPr/100*3       ; pressure
aL     = tanh(aL*kdr)/(kdr^.75)
aR     = tanh(aR*kdr)/(kdr^.75)
arL, arR reverbsc aL, aR, .86, 7000
aL     = (aL+arL*gkRoom*(1-.35*gkAc))*gkVol
aR     = (aR+arR*gkRoom*(1-.35*gkAc))*gkVol
       outs tanh(aL)*.95, tanh(aR)*.95
gaL    = 0
gaR    = 0
endin`;
const IN={h:56,s:50,b:51,m:53,c:52,n:58,o:57,g:54,d:55},LV={h:.52,s:1.35,b:.75,m:.62,c:1.45,n:.4,o:.62,g:.55,d:.7},rowE=(e,a,c=0)=>`i ${IN[e.k]} ${r3(a)} ${r3(Math.max(.06,e.d-c))} ${e.f} ${r3(e.z*LV[e.k])} ${e.pan}`;
const evs=()=>EV.map(e=>({id:e.id,s:e.s,d:e.d+.2,e,row:(a,c)=>rowE(e,a,c||0)}));
const A={key:'drb-chemlab',ext:'ch',name:'my-substance',film:'Csound ChemLab',empty:'The beaker is empty. Press on an element.',nums:Object.values(IN),ctl:['room','vol','ph','pr'],always:[49],w:1800,h:1100,fresh,events:evs,end:()=>SE.length*S_().sec+1.5,live:()=>`gkPh   init ${S_().ph}\ngkPr   init ${S_().pr}\ngkAc   init 0\n\n${ORC}`,roomCode:RM,
 restore(){build()},csd(){const S=S_();return CSD(S,{what:'Made with Csound ChemLab',roomCode:RM,extra:`; ${line(S)}\n; Each element sounds at the frequencies of its own light, forty octaves lower.\n`,orc:A.live(),score:'i 49 0 .1\n\n'+SE.map((q,i)=>`; ---- ${mm(q.s)} ${q.name}: ${q.G.map(g=>F.term(g)).join(' + ')}\n`+EV.filter(e=>e.q===i).map(e=>rowE(e,e.s)+`   ; ${e.el}`).join('\n')).join('\n\n')+`\n\ni 90 0 ${(A.end()+4).toFixed(2)}   ; the room`})},
 stems:()=>{const u=[...new Set(EV.map(e=>e.k))];return{names:u.map(k=>FAM[k][0]),tag:l=>{const m=/; ([A-Z][a-z]?)$/.exec(l);return m&&EL[m[1]]?u.indexOf(EL[m[1]][4]):-1}}}};
const line=S=>`${F.write(S)} | T ${S.T} P ${S.pr} pH ${S.ph}`;
/* ---- the beaker ---- */
const C1=canvas($('#cv'),()=>X&&A.draw(X.now())),mix=(a,b,u)=>{const p=s=>[1,3,5].map(i=>parseInt(s.slice(i,i+2),16)),x=p(a),y=p(b);return`rgb(${x.map((v,i)=>Math.round(v+(y[i]-v)*u)).join()})`},LQ=ph=>ph<7?mix('#d6335a','#1f9d8f',ph/7):mix('#1f9d8f','#4338b8',(ph-7)/7);
const lay=g=>{const at=g.flatMap(x=>Array.from({length:x.n},()=>x.el)),hv=[],hy=[];at.forEach((e,i)=>(e==='H'&&at.some(q=>q!=='H')?hy:hv).push(i));const P=[],B=[],m=hv.length;hv.forEach((i,k)=>{if(m===1)P[i]=[0,0];else if(m===2)P[i]=[k?1:-1,0].map(v=>v*.62);else if(m<=8){const a=k/m*6.283-1.57;P[i]=[Math.cos(a)*(.5+m*.14),Math.sin(a)*(.5+m*.14)]}else{const c=k%2,a=k/m*6.283-1.57,r=c?.62+m*.105:.5+m*.05;P[i]=[Math.cos(a)*r,Math.sin(a)*r]}if(m>1)B.push([i,hv[(k+1)%m]])});if(m===2)B.pop();if(m===3&&g.length===2)B.pop();hy.forEach((i,k)=>{const h=hv[k%Math.max(1,m)],[x,y]=P[h],n=Math.ceil(hy.length/Math.max(1,m)),q=Math.floor(k/Math.max(1,m)),b=m===1?0:Math.atan2(y,x),a=m===1?q/n*6.283+.6:b+(q-(n-1)/2)*.95;P[i]=[x+Math.cos(a)*.95,y+Math.sin(a)*.95];B.push([h,i])});return{at,P,B}};
A.paint=(g,w,h,t,plain)=>{const S=S_(),tt=t??0,qi=Math.min(SE.length-1,Math.max(0,Math.floor(tt/S.sec))),q=SE[qi];g.fillStyle='#0f1322';g.fillRect(0,0,w,h);if(!q)return;const u=(tt-q.s)/S.sec,ht=q.mode==='Crystal'?clamp(1-u*1.05,0,1):q.mode==='Burn'?clamp(S.T/100+u,0,1):S.T/100,cl=performance.now()/1000,T=t==null?cl*.6:tt;
 const bw=Math.min(w*.62,h*1.02),x0=(w-bw)/2,x1=x0+bw,yb=h*.95,yt=h*.1,sf=yt+h*(.1+.2*S.pr/100),rr=bw*.07;const path=()=>{g.beginPath();g.moveTo(x0,yt);g.lineTo(x0,yb-rr);g.quadraticCurveTo(x0,yb,x0+rr,yb);g.lineTo(x1-rr,yb);g.quadraticCurveTo(x1,yb,x1,yb-rr);g.lineTo(x1,yt)};
 g.save();path();g.clip();const wv=x=>sf+Math.sin(x*.018+T*2.2)*h*.012*(ht*1.6)+Math.sin(x*.041-T*3.1)*h*.006*ht,co=LQ(S.ph),L=g.createLinearGradient(0,sf,0,yb);L.addColorStop(0,co);L.addColorStop(1,'#12162b');g.globalAlpha=.78;g.fillStyle=L;g.beginPath();g.moveTo(x0,yb);for(let x=x0;x<=x1+4;x+=5)g.lineTo(x,wv(x));g.lineTo(x1,yb);g.fill();g.globalAlpha=1;
 if(ht<.34){g.strokeStyle='#ffffff'+Math.round((.34-ht)*150).toString(16).padStart(2,'0');g.lineWidth=1;g.beginPath();const c=bw/11;for(let x=x0-h;x<x1+h;x+=c){g.moveTo(x,yb);g.lineTo(x+(yb-sf)*.577,sf);g.moveTo(x,yb);g.lineTo(x-(yb-sf)*.577,sf)}g.stroke()}
 const nb=Math.round(ht*ht*46);for(let i=0;i<nb;i++){const p=(T*(.12+.1*ht+(i%7)*.013)+i*.6180339)%1,x=x0+bw*((i*.3819+.04*Math.sin(T*2+i))%1),y=yb-(yb-sf)*p,r=(2+i%5)*(.6+p)*h/620;g.strokeStyle='#ffffff'+(p>.93?'22':'66');g.lineWidth=1.2;g.beginPath();g.arc(x,y,r,0,7);g.stroke()}
 /* molecules and atoms */const GG=q.G.flatMap((g,gi)=>{const m=g.reduce((s,x)=>s+x.n,0);return Array.from({length:Math.min(g[0].co||1,Math.max(1,Math.floor(32/m)),6)},(_,c)=>({g,gi,o:c*m}))}),n=GG.length,hot={};if(t!=null)for(const e of EV){if(e.s>tt)break;if(tt<e.s+Math.max(.22,Math.min(e.d,e.k==='d'?99:.6))){const k=e.gi+'.'+e.ai,v=e.k==='d'?.55:1-(tt-e.s)/.6;hot[k]=Math.max(hot[k]||0,v)}}
 const H=yb-sf,cols=n<=2?n:n<=6?Math.min(3,n):n<=12?4:6,rows=Math.ceil(n/cols);GG.forEach(({g:gr,gi:g0,o},gi)=>{const M=lay(gr),N=M.at.length,noble=gr.length===1&&EL[gr[0].el][4]==='d',ext=Math.max(.9,...M.P.map(p=>Math.hypot(...p)+.45)),cell=Math.min(bw/cols,H/rows),R=Math.min(cell*.44/ext,h*.075),c=gi%cols,ro=Math.floor(gi/cols),sp=.25+ht*2.4,am=.04+ht*.16,cx=x0+bw*(c+.5+(rows>1&&ro%2&&n%cols?.0:0))/cols+Math.sin(T*sp*.7+gi*2.1)*bw*am*.6/Math.sqrt(cols),cy=sf+H*(ro+.52)/rows+Math.cos(T*sp*.9+gi*1.3)*H*am*.5/rows,ro_=ht<.2?0:Math.sin(T*sp*.35+gi)*(.3+ht*1.2),lone=gr.length===1,pt=i=>{const[px,py]=M.P[i],j=lone&&ht>.3?ht*.5:0,a=ro_,sx=px+Math.sin(T*sp*1.7+i*2.7)*j,sy=py+Math.cos(T*sp*1.3+i*1.9)*j;return[clamp(cx+(sx*Math.cos(a)-sy*Math.sin(a))*R,x0+R*.5,x1-R*.5),clamp(cy+(sx*Math.sin(a)+sy*Math.cos(a))*R,sf+R*.3,yb-R*.4)]};
  if(noble){for(let i=0;i<Math.min(N,6);i++){const[px,py]=pt(i),v=hot[g0+'.'+(i+o)]||0,rad=R*(1.9+v*.7),Gd=g.createRadialGradient(px,py,0,px,py,rad);Gd.addColorStop(0,FAM.d[2]+'cc');Gd.addColorStop(1,FAM.d[2]+'00');g.globalAlpha=.35+.5*v;g.fillStyle=Gd;g.beginPath();g.arc(px,py,rad,0,7);g.fill();g.globalAlpha=1}}
  else if(!lone){g.strokeStyle='#fffdf6aa';g.lineWidth=Math.max(2,R*.13);for(const[a,b]of M.B){const p=pt(a),z=pt(b);g.beginPath();g.moveTo(...p);g.lineTo(...z);g.stroke()}}
  M.at.forEach((el,i)=>{if(noble&&i>5)return;const[px,py]=pt(i),fam=EL[el][4],v=hot[g0+'.'+(i+o)]||0,rad=R*(el==='H'?.3:.43)*(1+v*.35);if(v>.02&&!noble){g.globalAlpha=v*.5;g.fillStyle=FAM[fam][2];g.beginPath();if(fam==='s'){for(let k=0;k<8;k++){const a=k*.785+i,l=rad*(1.6+(1-v)*2.2);g.moveTo(px+Math.cos(a)*rad,py+Math.sin(a)*rad);g.arc(px+Math.cos(a)*l,py+Math.sin(a)*l,rad*.17,0,7)}}else g.arc(px,py,rad*(1.35+(1-v)*.9),0,7);g.fill();g.globalAlpha=1}g.fillStyle=FAM[fam][2];g.beginPath();if(fam==='m'){for(let k=0;k<6;k++)g[k?'lineTo':'moveTo'](px+Math.cos(k*1.047+.52)*rad*1.08,py+Math.sin(k*1.047+.52)*rad*1.08);g.closePath()}else g.arc(px,py,rad,0,7);g.fill();if(rad>7){g.fillStyle='#14162a';g.font=`800 ${Math.round(rad*.92)}px Archivo,Arial`;g.textAlign='center';g.textBaseline='middle';g.fillText(el,px,py+1)}})});
 g.restore();g.strokeStyle='#dfe7ff';g.lineWidth=Math.max(3,h*.007);path();g.stroke();g.beginPath();g.moveTo(x0-bw*.03,yt);g.lineTo(x0,yt);g.moveTo(x1+bw*.03,yt);g.lineTo(x1,yt);g.stroke();if(S.pr>8){const py=sf-h*.03;g.fillStyle='#c9d2ea';g.fillRect(x0+4,py-h*.018,bw-8,h*.018);g.fillRect((x0+x1)/2-h*.008,yt-h*.06,h*.016,py-yt+h*.045)}
 g.fillStyle='#fffdf6';g.textAlign='left';g.textBaseline='alphabetic';g.font=`700 ${Math.round(clamp(h/32,13,30))}px Archivo,Arial`;if(q.name&&SE.length>1)g.fillText(`${qi+1}. ${q.name}`,14,h*.06+4);if(!S.G.length){g.textAlign='center';g.fillText('Press on an element, and it falls into the beaker.',w/2,h*.55)}g.textAlign='right';g.fillText(ht<.34?'solid':ht<.67?'liquid':'gas',w-14,h*.06+4)};
A.draw=t=>{if(!C1.w||!SE.length)return;A.paint(C1.g,C1.w,C1.h,X.play||t>0?t:null);$('#n').textContent=X.play?mm(t):`${EV.length} tones, ${mm(A.end())}`;const i=X.play||t>0?Math.min(SE.length-1,Math.floor(t/S_().sec)):-1;if(i!==A.li){A.li=i;$$('#chain li').forEach((l,j)=>l.classList.toggle('on',j===i))}};
setInterval(()=>{if(X?.play||document.hidden||!C1.w)return;const r=$('#cv').getBoundingClientRect();if(r.bottom>0&&r.top<innerHeight&&!(X.head>0))A.draw(0)},60);
/* ---- the table, the drawer ---- */
const wl=n=>{/* a color for a wavelength in nanometers */const f=n<440?[(440-n)/60,0,1]:n<490?[0,(n-440)/50,1]:n<510?[0,1,(510-n)/20]:n<580?[(n-510)/70,1,0]:n<645?[1,(645-n)/65,0]:[1,0,0],s=n<420?.45+.55*(n-380)/40:n>700?Math.max(.25,.3+.7*(780-n)/80):1;return`rgb(${f.map(v=>Math.round(255*clamp(v,0,1)*clamp(s,.25,1))).join()})`};
const COLS=[1,2,8,11,14,15,16,17,18];$('#tab').innerHTML=Object.entries(EL).map(([k,e])=>`<button type="button" data-e="${k}" style="grid-column:${COLS.indexOf(e[2])+1};grid-row:${e[3]===6?5:e[3]};--c:${FAM[e[4]][2]}" aria-label="${e[0]}"><small>${e[1]}</small><b>${k}</b><span>${e[0]}</span></button>`).join('');let cur='Na';
const card=k=>{cur=k;const e=EL[k];$('#el-h').textContent=`${e[0]}, ${k}`;$('#el-f').textContent=`${FAM[e[4]][0]}: ${FAM[e[4]][1]}. Number ${e[1]}.`;$('#el-t').textContent=e[7];$('#el-s').innerHTML=e[6].map(n=>`<i style="left:${clamp((n-380)/(815-380)*100,0,99.4).toFixed(1)}%;background:${wl(n)}"></i>`).join('');$('#el-l').innerHTML=e[6].map(n=>`<button type="button" data-nm="${n}">${n} nm<small>${Math.round(F.hz(n))} Hz</small></button>`).join('');$$('#tab button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.e===k))};
const hearEl=k=>{const e=EL[k],L=F.light(k),fam=e[4];X.hear(()=>`i 49 0 .1\n`+L.slice(0,5).map((f,i)=>rowE({k:fam,f:r3(quant(f*2**OCT[fam])),d:fam==='d'?2.6:DUR[fam]*(fam==='n'?.7:1),z:.7,pan:.3+.1*i},fam==='d'?i*.3:i*.2)).join('\n'),'')};
$('#tab').onclick=e=>{const b=e.target.closest('[data-e]');if(!b)return;card(b.dataset.e);if($('#drop').checked){put(b.dataset.e)}else hearEl(b.dataset.e)};$('#el-l').onclick=e=>{const b=e.target.closest('[data-nm]');if(b)X.hear(`i 56 0 1.6 ${r3(F.hz(+b.dataset.nm))} .5 .5`,'')};$('#el-a').onclick=()=>hearEl(cur);$('#el-p').onclick=()=>put(cur);
const put=k=>{edit(()=>{const G=S_().G,x=G.find(g=>g.length===1&&g[0].el===k&&!g[0].ch);if(x)x[0].n=Math.min(32,x[0].n+({c:4,s:2,m:1,b:1,h:2}[EL[k][4]]||1));else{if(G.length>=10)return say('The beaker is full.',1);G.push([{el:k,n:{c:4,s:3,m:3,b:2,h:4,g:2,o:2,n:2,d:2}[EL[k][4]],ch:0}])}},`${EL[k][0]} into the beaker`);if(!X.play)hearEl(k)};
/* ---- the formula, the notebook ---- */
const book=t=>{const S=S_(),f=line(S);if(S.log[0]?.f===f)return;S.log.unshift({t,f});S.log.length=Math.min(S.log.length,40)};
function redo(){build();const S=S_();$('#fo').innerHTML=S.G.length?F.write(S,1):'<span>The beaker is empty</span>';if(document.activeElement!==$('#ft'))$('#ft').value=F.write(S);$('#things').innerHTML=S.G.map((g,i)=>{const k=F.known(g),x=g[0];return`<li><b>${F.term(g,1)}</b> <span>${k?`${k[1][0]}. ${k[1][1]}`:g.length===1?`${EL[x.el][0]}: ${FAM[EL[x.el][4]][1]}`:'A molecule that nobody knows yet'}</span><span class="tb"><button type="button" data-i="${i}" data-a="n-" aria-label="less">−</button><button type="button" data-i="${i}" data-a="n+" aria-label="more">+</button><button type="button" data-i="${i}" data-a="lo">Lower</button><button type="button" data-i="${i}" data-a="hi">Higher</button><button type="button" data-i="${i}" data-a="st">${{s:'Solid',l:'Liquid',g:'Gas'}[x.st]||'As the room'}</button>${i?`<button type="button" data-i="${i}" data-a="bo">Bind it to the one above</button>`:''}${g.length>1?`<button type="button" data-i="${i}" data-a="sp">Split it</button>`:''}<button type="button" data-i="${i}" data-a="x">Take it out</button></span></li>`}).join('');$('#chain').innerHTML=SE.map((q,i)=>`<li><b>${mm(q.s)}</b> ${q.name}${i?` <button type="button" data-c="${i-1}">Take it away</button>`:''}</li>`).join('');$('#log').innerHTML=S.log.map((l,i)=>`<li><b>${es(l.t)}</b> <code>${es(l.f)}</code> <button type="button" data-l="${i}">Take it again</button></li>`).join('');A.li=-2;if(X.play){const t=X.now();if(t<A.end()-1){X.play.l=evs().filter(q=>q.s>t-.02);X.play.done=new Set}else X.halt(1)}X.done()}
const edit=(f,t)=>{X.keep();f();book(t);redo()};
$('#things').onclick=e=>{const b=e.target.closest('[data-a]');if(!b)return;const i=+b.dataset.i,a=b.dataset.a,S=S_(),g=S.G[i],nme=F.term(g);edit(()=>{if(a==='n+'){if(g.length>1)g[0].co=Math.min(8,(g[0].co||1)+1);else g[0].n=Math.min(32,g[0].n+1)}else if(a==='n-'){if(g.length>1||g[0].co>1)g[0].co=Math.max(1,(g[0].co||1)-1);else g[0].n=Math.max(1,g[0].n-1)}else if(a==='lo'||a==='hi')for(const x of g)x.ch=clamp(x.ch+(a==='hi'?1:-1),-2,2);else if(a==='st'){const n={undefined:'s',s:'l',l:'g',g:undefined}[g[0].st];for(const x of g)n?x.st=n:delete x.st}else if(a==='bo'){const p=S.G[i-1],st=p[0].st;for(const x of g){const y=p.find(q=>q.el===x.el&&q.ch===x.ch);if(y)y.n=Math.min(32,y.n+x.n);else p.push(st?{...x,st}:(({st,...r})=>r)(x))}S.G.splice(i,1)}else if(a==='sp')S.G.splice(i,1,...g.map(x=>[x]));else S.G.splice(i,1)},{'n+':'More of ','n-':'Less of ',lo:'Lower: ',hi:'Higher: ',st:'Another state for ',bo:'Bound: ',sp:'Split: ',x:'Taken out: '}[a]+nme)};
$('#chain').onclick=e=>{const b=e.target.closest('[data-c]');if(b)edit(()=>S_().chain.splice(+b.dataset.c,1),'One process less')};$('#cats').innerHTML=Object.entries(CAT).map(([k,q])=>`<button type="button" data-k="${k}" title="${q[1]}">${q[0]}</button>`).join('');$('#cats').onclick=e=>{const b=e.target.closest('[data-k]');if(!b)return;if(S_().chain.length>=8)return say('Eight processes are enough for one evening.',1);const k=b.dataset.k;edit(()=>S_().chain.push(k),CAT[k][0]);say(CAT[k][1]);if(k==='React')tell()};
const tell=()=>{const r=F.react(S_().G);say(r.said.length?r.said.map(([f,t])=>`${f}: ${t}`).join(' '):'Nothing happens. These do not want each other. That is chemistry, too.')};$('#rea').onclick=()=>{const r=F.react(S_().G);tell();if(r.said.length)edit(()=>S_().G=r.G,'They reacted: '+r.said.map(x=>x[0]).join(', '))};
$('#log').onclick=e=>{const b=e.target.closest('[data-l]');if(b)type(S_().log[+b.dataset.l].f,'Once more')};
const type=(s,t)=>{try{const p=F.parse(s);edit(()=>{const S=S_();S.G=p.G;S.chain=p.chain;if(p.T!=null)S.T=clamp(p.T,0,100);if(p.P!=null)S.pr=clamp(p.P,0,100);if(p.pH!=null)S.ph=clamp(p.pH,0,14)},t);sync();const u=p.G.map(F.known).filter(Boolean);say(u.length?u.map(k=>`${k[1][0]}: ${k[1][1]}`).join(' '):'');return 1}catch(e){say(e.message,1)}};$('#ft').onkeydown=e=>{if(e.key==='Enter'){e.preventDefault();$('#ft').blur();go1()}};const go1=()=>{if(type($('#ft').value,'A formula, written by hand')&&!X.play){X.head=0;X.start(0)}};$('#fgo').onclick=go1;$('#subs').innerHTML=Object.entries(SUB).map(([k,q])=>`<button type="button" data-s="${k}">${q[0]} <small>${F.term(F.parse(k).G[0],1)}</small></button>`).join('');$('#subs').onclick=e=>{const b=e.target.closest('[data-s]');if(b){const k=b.dataset.s;edit(()=>{if(S_().G.length>=10)S_().G.shift();S_().G.push(F.parse(k).G[0])},SUB[k][0]);say(`${SUB[k][0]}. ${SUB[k][1]}`)}};
const sync=()=>{const S=S_();for(const k of['T','ph','pr','sec','bpm'])$('#'+k).value=S[k];if(X.eng)for(const k of['ph','pr'])X.eng.cs.setControlChannel(k,S[k]);lab()},lab=()=>{const S=S_();$('#T-t').textContent=S.T<34?'solid':S.T<67?'liquid':'gas';$('#pr-t').textContent=S.pr<30?'much room':S.pr<65?'normal':'packed';$('#ph-t').textContent=`${S.ph}, ${S.ph<6?'acid':S.ph>8?'alkaline':'neutral'}`;$('#sec-t').textContent=S.sec+' s';$('#bpm-t').textContent=S.bpm};
A.show=()=>{const S=S_();$('#sc').innerHTML=Object.entries(SC).map(([k,q])=>`<option value="${k}"${k===S.sc?' selected':''}>${q[0]}</option>`).join('');sync();redo()};let tm=0;X=system(A);
for(const k of['T','sec','bpm','pr'])$('#'+k).oninput=()=>{const S=S_();S[k]=+$('#'+k).value;lab();if(k==='pr')X.eng?.cs.setControlChannel('pr',S.pr);clearTimeout(tm);tm=setTimeout(()=>{book({T:'Temperature',sec:'Another length',bpm:'Another tempo',pr:'Pressure'}[k]);redo()},180)};$('#ph').oninput=()=>{const S=S_();S.ph=+$('#ph').value;X.eng?.cs.setControlChannel('ph',S.ph);lab();if(!X.play)A.draw(0);clearTimeout(tm);tm=setTimeout(()=>{book('pH');redo()},300)};$('#sc').onchange=()=>edit(()=>S_().sc=$('#sc').value,'Another tuning');$('#z').onclick=()=>edit(()=>S_().z=1+Math.floor(Math.random()*9999),'Shaken');
$('#mid').onclick=()=>{if(!X.some())return;const fam=Object.keys(IN);dl(X.fn('.mid'),new Blob([midi(EV.map(e=>({s:e.s,d:e.d,key:69+12*Math.log2(e.f/440),loud:clamp(e.z*1.4,.1,1),ch:e.k==='c'||e.k==='s'?9:fam.indexOf(e.k)})),60)],{type:'audio/midi'}));say(`Saved: ${X.fn('.mid')}. Sparks and beat are on channel 10. MIDI rounds the colors of light to the nearest key.`)};
const PRE={salt:['The Salt on Your Table','Na3 + Cl2 + C8 + Ar2 -> React -> Up -> Distill | T 28 P 45 pH 6',{bpm:96}],ice:['Ice, Water, Steam','3H2O + 2NH3+ + He3 -> Half -> Inv | T 20 P 40 pH 9',{bpm:80,sec:18}],coffee:['Caffeine','C8H10N4O2 + Ca3- + Ne2 -> Double -> Rev -> Burn | T 42 P 55 pH 5',{bpm:104}],gold:['What the Alchemists Wanted','Fe5 + Cu3 + Mg2- + Ar3 -> Crystal -> Up | T 80 P 30 pH 8',{bpm:72,sec:22}]};
const EXPS={1:'He2 + Ne2 + Ar | T 0 P 20 pH 8',2:'C8 + Fe3 | T 5 P 45 pH 7',3:'Cl4 + Br3 | T 30 P 80 pH 1',4:'C5 + Cu4 + Na2 -> Inv | T 30 P 45 pH 7',5:'C8 + Na3 + Ca2- + Fe3 + Cl2 + Ar | T 45 P 60 pH 5',6:null};$('#exps').onclick=e=>{const b=e.target.closest('[data-x]');if(!b)return;let f=EXPS[b.dataset.x];if(!f){const k=Object.keys(EL).sort(()=>Math.random()-.5).slice(0,2);f=`${k[0]}${2+Math.floor(Math.random()*6)} + ${k[1]}${1+Math.floor(Math.random()*5)} | T ${Math.floor(Math.random()*100)} P ${20+Math.floor(Math.random()*60)} pH ${Math.floor(Math.random()*14)}`}if(X.play)X.halt(1);X.head=0;type(f,'Experiment '+b.dataset.x);X.start(0);$('#desk').scrollIntoView({behavior:'smooth'})};
const pre=k=>{const[t,f,o]=PRE[k];X.keep();if(X.play)X.halt(1);X.head=0;const p=F.parse(f);X.S={...fresh(),by:X.S.by,log:X.S.log,title:t,z:7,...o,G:p.G,chain:p.chain,T:p.T,pr:p.P,ph:p.pH};book(t);X.all()};$('#pre').onclick=e=>{const b=e.target.closest('[data-p]');if(b){pre(b.dataset.p);X.start(0)}};
self.CH={X,A,F,pre,type,put,EV:()=>EV,SE:()=>SE,line};card('Na');(async()=>{const p=F.parse(PRE.salt[1]);X.S={...fresh(),title:PRE.salt[0],z:7,...PRE.salt[2],G:p.G,chain:p.chain,T:p.T,pr:p.P,ph:p.pH};await X.init();self.CH.ok=1})();
