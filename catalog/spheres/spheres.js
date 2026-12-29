/* Csound Spheres: planets that sing by their speed, stars, moons, pulsars and the noise of space. Dr.B & Dr.C, December 2026 */
import{$,$$,clamp,v,r3,mm,say,nm,rnd,es,system,CSD,canvas,at}from'./core.js';import{writeWav}from'./space.js';import{recorder,peaks}from'./voice.js';import{PL,where,day,iso,hz,key,LOW,OCT}from'./orbit.js';import{STARS}from'./stars.js';
const LN=[['pl','Planets','#d99a1c'],['me','Meetings','#d2452a'],['st','Stars','#4b56c8'],['mo','Moons','#3f7d1e'],['pu','Pulsars','#b5327a'],['no','Noise of space','#5a6472'],['re','Your recording','#0a8f9c']],LK=LN.map(l=>l[0]),NP=33;
/* pulsars: name, period in seconds, what one hears */
const PU=[['B0329+54',.71452,'a locomotive'],['Vela',.0893,'eleven times a second'],['Crab',.0334,'thirty times: a low tone'],['J0437−4715',.005757,'174 times: a bumblebee'],['B1937+21',.001557,'642 times: a high tone'],['B1133+16',1.1879,'very slow'],['B0355+54',.156,'like a machine']];
/* moons and planets elsewhere: periods in days */
const MO={jup:['Four moons of Jupiter',[['Io',1.7691],['Europa',3.5512],['Ganymede',7.1546],['Callisto',16.689]]],sat:['Six moons of Saturn',[['Mimas',.942],['Enceladus',1.3702],['Tethys',1.8878],['Dione',2.7369],['Rhea',4.5175],['Titan',15.945]]],tra:['Seven planets of TRAPPIST-1',[['b',1.5108],['c',2.4219],['d',4.0492],['e',6.101],['f',9.2075],['g',12.3524],['h',18.7729]]]};
const SC={free:['No scale: every tone as it is',null],sky:['The planets’ own chord at that moment','sky'],maj:['G major',[7,9,11,0,2,4,6]],min:['G minor',[7,9,10,0,2,3,5]],pen:['Five tones',[7,9,11,2,4]],who:['Whole tones',[7,9,11,1,3,5]]};
const NO=[['jup','Like Jupiter: bursts and surf'],['sat','Like Saturn: tones that slide'],['cho','Like the dawn chorus of the Earth: chirps'],['win','Like the solar wind']],TB=[['choir','Voices'],['glass','Glass'],['sine','Pure tones']];
const flat=(a)=>Array(NP).fill(a),curve=(...p)=>Array.from({length:NP},(_,i)=>{const u=i/(NP-1)*(p.length-1),k=Math.min(p.length-2,Math.floor(u)),f=u-k,e=f*f*(3-2*f);return r3(p[k]*(1-e)+p[k+1]*e)});
const today=()=>new Date().toISOString().slice(0,10);
const A={key:'drb-spheres',ext:'spheres',name:'my-spheres',film:'The music of the spheres',empty:'Every layer is silent. Draw a line in one of them.',nums:[1,2,3,4,5,6],ks:32,ctl:['room','vol'],room:[.93,8500],w:1800,h:980,
 fresh:()=>({spheres:1,title:'',by:'',room:.35,vol:1,len:180,date:today(),dps:20,base:98,tune:'free',tb:'choir',on:[1,1,1,1,1,1,0,0],oct:[...OCT],meet:'both',sn:90,rev:60,sp:'dec',sl:'mag',ss:'sky',mo:'jup',slow:12,mb:43,pu:[1,0,0,0,0,0,0],px:1,no:'sat',rs:1,l:{pl:curve(0,.7,.8,.8,.8,.7,0),me:flat(.45),st:flat(0),mo:flat(0),pu:flat(0),no:flat(0),re:flat(0)}})};
let REC=null;
const lane=(k,t)=>{const p=X.S.l[k],x=clamp(t/X.S.len,0,1)*(NP-1),i=Math.min(NP-2,Math.floor(x));return p[i]+(p[i+1]-p[i])*(x-i)},any=k=>X.S.l[k].some(x=>x>.01)&&(k!=='re'||REC);
/* ---- the notes ---- */
const D0=()=>day(X.S.date),dayAt=t=>D0()+t*X.S.dps,tones=(d,S=X.S)=>S.on.map((o,p)=>o?key(hz(p,d,S.base,S.oct[p])):null),fold=(k,a,b)=>{while(k<a)k+=12;while(k>b)k-=12;return k};
const snap=(k,s,t)=>{const c=SC[s][1];if(!c)return k;const L=c==='sky'?tones(dayAt(t)).filter(x=>x!=null):c;if(!L.length)return k;let b=null;for(const x of L)for(let o=-10;o<=10;o++){const z=c==='sky'?x+12*o:x+12*(o+5);if(b==null||Math.abs(z-k)<Math.abs(b-k))b=z}return b};
const sorted={};const starList=n=>sorted[n]||=STARS.slice(0,n);
const src=(k,s)=>k==='dec'?(s[2]+65)/140:k==='ci'?1-(s[4]+.3)/2.1:k==='dist'?1-clamp(Math.log10(Math.max(4,s[5]||1500))-.6,0,2.8)/2.8:1-(s[3]+1.5)/5.4;
function starNotes(S){const o=[];if(!any('st'))return o;for(let r=0;r*S.rev<S.len;r++)starList(S.sn).forEach((s,i)=>{const t=(r+s[1]/24)*S.rev;if(t>=S.len)return;const a=lane('st',t),x=clamp(src(S.sl,s),0,1),l=a*(.1+.9*x*x);if(l<.015)return;const k=snap(43+clamp(src(S.sp,s),0,1)*50,S.ss,t);o.push({id:`s${r}-${i}`,k:'st',i,s:t,d:r3(1+5*(1-src('dist',s))),key:r3(k),l:r3(l),pan:r3(.5+.45*Math.sin(s[2]*.06+i)),c:r3(clamp(1-(s[4]+.3)/2.1,0,1))})});return o}
function meetNotes(S){const o=[];if(!any('me')||S.dps<=0)return o;const P=S.on.map((x,i)=>x?i:-1).filter(i=>i>=0),n=Math.ceil(S.len*S.dps/1),st=Math.max(1,n/40000);let prev=null;const pan=l=>r3(.5+.42*Math.sin(l*Math.PI/180));for(let d=0;d<=S.len*S.dps;d+=st){const L=[];P.forEach(p=>L[p]=where(p,D0()+d).lon);if(prev){const t=d/S.dps,a=lane('me',t);if(a>.02){if(S.meet!=='year')for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){const f=q=>((q[P[i]]-q[P[j]]+540)%360)-180,u=f(prev),w=f(L);if(u*w<=0&&Math.abs(u)<90&&Math.abs(w)<90)for(const p of[P[i],P[j]])o.push({id:`m${P[i]}${P[j]}${p}-${o.length}`,k:'me',pr:[P[i],P[j]],s:t,d:4,key:r3(key(hz(p,D0()+d,S.base,S.oct[p]))+12),l:r3(a*.8),pan:pan(L[p]),c:.7})}if(S.meet!=='line')for(const p of P){const T=(D0()+d)/36525,q=PL[p],w=((q[5]+q[9]*T)%360+360)%360,f=x=>((x-w+540)%360)-180,u=f(prev[p]),z=f(L[p]);if(u<0&&z>=0&&z-u<90)o.push({id:`y${p}-${o.length}`,k:'me',yr:p,s:t,d:5,key:r3(key(hz(p,D0()+d,S.base,S.oct[p]))),l:r3(a),pan:pan(L[p]),c:.25})}}}prev=L}return o}
function moonNotes(S){const o=[];if(!any('mo'))return o;const M=MO[S.mo][1],P=M[M.length-1][1];M.forEach(([n,p],i)=>{const T=S.slow*p/P;for(let j=0;j*T<S.len;j++){const t=j*T,a=lane('mo',t);if(a>.02)o.push({id:`o${i}-${j}`,k:'mo',i,s:t,d:Math.min(3,T*1.5+.4),key:r3(S.mb+12*Math.log2(P/p)),l:r3(a*.75),pan:r3(.15+.7*i/(M.length-1)),c:.5})}});return o}
const LONG=()=>{const S=X.S,o=[];if(any('pl'))S.on.forEach((x,p)=>x&&o.push({id:'p'+p,k:'pl',p,s:0,d:S.len}));if(any('pu'))S.pu.forEach((x,p)=>x&&o.push({id:'u'+p,k:'pu',p,s:0,d:S.len}));if(any('no'))o.push({id:'no',k:'no',s:0,d:S.len});if(any('re'))o.push({id:'re',k:'re',s:0,d:S.len});return o};
const row=(e,s,cut)=>{const S=X.S,h=`${s.toFixed(3)} ${Math.max(.05,e.d-cut).toFixed(3)}`,T=r3(e.s+cut);switch(e.k){case'pl':return`i 1.${e.p+1} ${h} ${e.p} ${r3(D0())} ${S.dps} ${r3(2**S.oct[e.p])} ${S.base} ${TB.findIndex(q=>q[0]===S.tb)} ${T}`;case'pu':return`i 3.${e.p+1} ${h} ${r3(PU[e.p][1]*1e6)/1e6/S.px} ${r3(.2+.6*((e.p*.37)%1))} ${T}`;case'no':return`i 4 ${h} ${NO.findIndex(q=>q[0]===S.no)} ${T}`;case're':return`i 5 ${h} ${S.rs} ${T}`}return`i 2 ${h} ${e.key} ${e.l} ${e.pan} ${e.c}`};
let memo=['',null];const EV=()=>{const S=X.S,k=JSON.stringify([S.len,S.date,S.dps,S.base,S.on,S.oct,S.meet,S.sn,S.rev,S.sp,S.sl,S.ss,S.mo,S.slow,S.mb,S.pu,S.no,S.l,!!REC]);if(memo[0]!==k)memo=[k,[...LONG(),...starNotes(S),...meetNotes(S),...moonNotes(S)].map(e=>({...e,row:(s,c)=>row(e,s,c)}))];return memo[1]};A.events=EV;A.end=()=>X.S.len+1;
/* ---- Csound ---- */
const snapTab=()=>{const c=SC[X.S.tune][1],o=[];for(let k=0;k<128;k++){let b=k;if(Array.isArray(c)){b=null;for(let z=0;z<128;z++)if(c.includes(z%12)&&(b==null||Math.abs(z-k)<Math.abs(b-k)))b=z}o.push(b)}return o},CUR=()=>LK.map((k,i)=>`gi${11+i} ftgen ${11+i}, 0, -${NP}, -2, ${X.S.l[k].join(', ')}`).join('\n'),TAB=()=>`; ${PL.length} planets: half axis, eccentricity, longitude, longitude of the perihelion, and what they change in a century (JPL)\ngiOrb  ftgen 1, 0, -64, -2, ${PL.map(q=>q.slice(2).join(', ')).join(', \\\n       ')}\n; the scale of the planets\ngiSca  ftgen 2, 0, -128, -2, ${snapTab().join(', ')}\n; how loud every layer is, from the beginning to the end\n${CUR()}\ngiLen  init ${X.S.len}\ngiFree init ${X.S.tune==='free'?1:0}\n`;
const LANE=n=>`klane  tablei limit((iabs+timeinsts())/giLen, 0, 1)*${NP-1}, ${n}\nklane  portk klane*klane, .05`;
const ORC=()=>`${TAB()}
instr 1                              ; a planet. p4 which one, p5 the day at the beginning, p6 days in a second, p7 octave, p8 lowest tone, p9 its voice, p10 time in the piece
iabs   = p10
ip     = p4*8
kday   = p5+(iabs+timeinsts())*p6
kcy    = limit(kday/36525, -20, 20)
kax    = table:i(ip, 1)+table:i(ip+4, 1)*kcy
kec    = table:i(ip+1, 1)+table:i(ip+5, 1)*kcy
kper   = table:i(ip+3, 1)+table:i(ip+7, 1)*kcy
kman   = frac((table:i(ip+2, 1)+table:i(ip+6, 1)*kday/36525-kper)/360+1000)*2*$M_PI
kan    = kman+kec*sin(kman)          ; the equation of Kepler. Five steps of Newton are enough
kstep  = 0
while kstep < 5 do
 kan   = kan-(kan-kec*sin(kan)-kman)/(1-kec*cos(kan))
 kstep += 1
od
krad   = kax*(1-kec*cos(kan))        ; the distance from the Sun
kang   = .9856076686*sqrt(kax*(1-kec*kec))/(krad*krad)       ; degrees in a day, seen from the Sun
klon   = 2*taninv2(sqrt(1+kec)*sin(kan/2), sqrt(1-kec)*cos(kan/2))+kper*$M_PI/180
khz    = p8*kang/${LOW.toFixed(8)}*p7
if giFree == 0 then
 kkey  = 69+12*log2(khz/440)
 ksca  table limit(round(kkey), 0, 127), 2
 khz   = 440*2^((ksca-69)/12)
 khz   portk khz, .06, 1
endif
${LANE(11)}
kvib   lfo .0035, 4.6+p4*.13
kloud  = klane*(.75+.5*(kax/krad-1)/max(kec, .001)*.5)       ; near the Sun it is a little louder
if p9 == 0 then
 kfa   = 380+260*sin(klon)
 a0    vco2 .5, khz*(1+kvib)
 a1    = reson(a0, kfa+khz*.5, 90, 1)+reson(a0, 1080+khz*.4, 120, 1)*.5+reson(a0, 2700, 200, 1)*.16
 a2    poscil .5, khz*(1+kvib)
 asig  = a1*.16+a2*.5
elseif p9 == 1 then
 a1    poscil 1, khz
 a2    poscil .35, khz*2.756
 a3    poscil .14, khz*5.404
 ktrem lfo .3, .21+p4*.037
 asig  = (a1+(a2+a3)*(.5+ktrem))*.42
else
 asig  poscil .6, khz
endif
asig   = asig*a(kloud)*.42*linsegr:a(0, .08, 1, .12, 0)*(.6+.4*limit(220/khz, .2, 1.4))
aL, aR pan2 asig, .5+.42*sin(klon)   ; where it stands around the Sun
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; a star, a moon or a meeting. p4 key, p5 loudness, p6 place, p7 color: 0 red and soft, 1 blue and bright
ihz    = 440*2^((p4-69)/12)
idec   = min(p3, 6)
a1     poscil 1, ihz
a2     poscil .5*p7+.08, ihz*2.003
a3     poscil .45*p7*p7, ihz*(3+p7*1.2)
asig   = a1*expseg:a(1, idec*.9, .02, 1, .001)+a2*expseg:a(1, idec*.45, .02, 1, .001)+a3*expseg:a(1, idec*.16+.02, .02, 1, .001)
asig   = asig*linseg:a(0, .002+.03*(1-p7), 1, max(p3-.1, .001), 1, .06, 0)*p5*.3
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; a pulsar. p4 its period in seconds, p5 place, p6 time in the piece
iabs   = p6
aph    phasor 1/p4, frac(iabs/p4)
apul   = exp(-1*((aph-.5)*22)^2)     ; the beam passes by once in every turn
anoi   rand .5, 2, 1
anoi   butterbp anoi, 1400, 1800
iton   = limit((1/p4-20)/60, 0, 1)   ; above 20 turns a second we hear a tone
atn    butterhp apul, 25
asig   = apul*anoi*2.2*(1-iton*.75)+atn*.5*iton
${LANE(15)}
asig   = asig*a(klane)*1.1*linsegr:a(0, .02, 1, .05, 0)
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; the noise of space, imitated. p4 which, p5 time in the piece
iabs   = p5
${LANE(16)}
a1     noise .5, 0
a2     noise .5, 0
if p4 == 0 then                      ; short bursts, one after the other, and a slow surf
 krnd  randh .5, 9, 2, 0, .5
 kbur  = (krnd > .72 ? 1 : 0)
 kbur  portk kbur, .03
 ksur  rspline .05, .5, .12, .5
 kfc   rspline 900, 3600, .3, 1.7
 asig  = butterbp(a1, kfc, 700)*kbur*2.2+butterlp(a2, 500+900*ksur)*ksur*1.3
elseif p4 == 1 then                  ; bands that rise and fall
 k1    rspline 8.2, 11, .15, .7
 k2    rspline 7.6, 10.6, .1, .5
 k3    rspline 9, 11.8, .2, 1.1
 kg1   rspline .1, 1, .2, .9
 kg2   rspline .1, 1, .15, .7
 kg3   rspline 0, .7, .3, 1.5
 asig  = reson(a1, 2^k1, 2^k1*.012, 2)*kg1*.55+reson(a2, 2^k2, 2^k2*.02, 2)*kg2*.55+reson(a1, 2^k3, 2^k3*.01, 2)*kg3*.4
 asig  = asig+butterlp(a2, 300)*.25
elseif p4 == 2 then                  ; chirps that rise, many at once, like birds in the morning
 kc1   phasor 2.3+lfo(.9, .31)
 kc2   phasor 3.1+lfo(1.2, .23)
 kc3   phasor 1.7+lfo(.6, .17)
 kr1   randh .5, 2.3, 2, 0, .5
 kr2   randh .5, 3.1, 2, 0, .5
 aw1   poscil 1, 700+900*kr1+1100*kc1*kc1
 aw2   poscil 1, 1000+900*kr2+1400*kc2*kc2
 aw3   poscil 1, 500+700*kr1+800*kc3*kc3
 asig  = aw1*sin($M_PI*kc1)^3*.22*kr1+aw2*sin($M_PI*kc2)^3*.18*kr2+aw3*sin($M_PI*kc3)^3*.2+butterbp(a1, 1500, 1200)*.05
else                                 ; a wind without air
 k1    rspline 80, 420, .1, .6
 k2    rspline .2, 1, .1, .5
 k3    rspline 500, 1500, .07, .4
 asig  = butterbp(a1, k1, k1*.5)*k2*3.2+butterbp(a2, k3, 260)*(1.2-k2)*.6
endif
asig   = asig*a(klane)*1.1*linsegr:a(0, .1, 1, .15, 0)
aside  delay asig, .013
gaL    = gaL+asig*.8+aside*.3
gaR    = gaR+aside*.8+asig*.3
endin
${REC?RI():''}`;
const RF='your-recording.wav',RI=()=>`giRec  ftgen 801, 0, 0, 1, "${RF}", 0, 0, 1

instr 5                              ; your recording, round and round. p4 speed, p5 time in the piece
iabs   = p5
idur   = ftlen(801)/ftsr(801)
aph    phasor p4/idur, frac(iabs*p4/idur)
asig   tablei aph, 801, 1
aedge  = limit((1-aph)*idur*20, 0, 1)*limit(aph*idur*20, 0, 1)
${LANE(17)}
asig   = asig*aedge*a(klane)*.9*linsegr:a(0, .05, 1, .08, 0)
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
endin
`;
A.live=ORC;A.files=async()=>REC?[[RF,writeWav([REC],44100)]]:[];A.own=()=>!!REC&&any('re');
const deg=k=>`${nm(k)}${(c=>Math.abs(c)<8?'':` ${c>0?'+':'−'}${Math.abs(c)}`)(Math.round((k-Math.round(k))*100))}`;
A.csd=()=>{const S=X.S,l=[...EV()].sort((a,b)=>a.s-b.s);return CSD(S,{what:'Composed in Csound Spheres',extra:`; It begins on ${S.date}, and in every second ${S.dps} days go by\n${tones(D0()).map((k,p)=>k==null?'':`;   ${PL[p][0]}: ${deg(k)}\n`).join('')}; The orbits: E. M. Standish, JPL. The stars: HYG Database, David Nash, CC BY-SA 4.0\n`,room:A.room,orc:ORC(),score:`${l.map(e=>e.row(e.s,0)).join('\n')}\n\ni 90 0 ${S.len+6}   ; the room`})};
A.stems=()=>{const N=['planets','stars moons and meetings','pulsars','noise of space','your recording'],u=[...new Set(EV().map(e=>+e.row(0,0).match(/^i (\d)/)[1]))].sort();return{names:u.map(n=>N[n-1]),tag:l=>Math.max(0,u.indexOf(+l.trim().match(/^i\s+(\d)/)[1]))}};
/* ---- pictures ---- */
const sv=$('#sky'),cv=$('#sheet'),INK='#14162a',F=(g,s,b=600)=>g.font=`${b} ${s}px Archivo,Arial`,col=c=>c<.12?'#a9c4ff':c<.45?'#eef3ff':c<.85?'#ffe9b8':c<1.25?'#ffc479':'#ff9a66';
function sky(g,w,h,t){const S=X.S,T=t??0,d=dayAt(T),wide=w>760,R=Math.min(h*.46,w*(wide?.22:.45)),cx=wide?w*.24:w/2,cy=wide?h/2:h*.31;g.fillStyle='#0c0e1c';g.fillRect(0,0,w,h);
 /* the planets from above. The distances are drawn closer together than they are */
 const rr=r=>R*(.16+.84*Math.log(r/.28)/Math.log(32/.28));for(let p=0;p<8;p++){if(!S.on[p]&&p>5)continue;g.strokeStyle=S.on[p]?'#ffffff2e':'#ffffff12';g.lineWidth=1;g.beginPath();for(let i=0;i<=72;i++){const q=PL[p],nu=i/72*2*Math.PI,r=q[2]*(1-q[3]*q[3])/(1+q[3]*Math.cos(nu)),a=nu+q[5]*Math.PI/180,x=cx+rr(r)*Math.cos(a),y=cy-rr(r)*Math.sin(a);i?g.lineTo(x,y):g.moveTo(x,y)}g.stroke()}
 g.fillStyle='#ffd21f';g.beginPath();g.arc(cx,cy,R*.06,0,7);g.fill();const ks=tones(d);
 const hot=t==null?[]:EV().filter(e=>e.k==='me'&&T>=e.s&&T<e.s+1.2);for(const e of hot)if(e.pr){const q=where(e.pr[1],d),a=q.lon*Math.PI/180;g.strokeStyle='#ffd21f';g.globalAlpha=1-(T-e.s)/1.2;g.lineWidth=3;g.beginPath();g.moveTo(cx,cy);g.lineTo(cx+rr(q.r)*Math.cos(a),cy-rr(q.r)*Math.sin(a));g.stroke();g.globalAlpha=1}
 for(let p=0;p<8;p++){if(!S.on[p])continue;const q=where(p,d),a=q.lon*Math.PI/180,x=cx+rr(q.r)*Math.cos(a),y=cy-rr(q.r)*Math.sin(a),yr=hot.find(e=>e.yr===p),z=(p>3?7.5:5.5)*(wide?1:.85);if(yr){g.fillStyle='#ffffff55';g.beginPath();g.arc(x,y,z+22*(T-yr.s),0,7);g.fill()}g.fillStyle=PL[p][1];g.beginPath();g.arc(x,y,z,0,7);g.fill();g.fillStyle='#fff';F(g,13);g.textBaseline='middle';const lft=x>cx+R*.75;g.textAlign=lft?'right':'left';g.fillText(PL[p][0],x+(lft?-z-5:z+5),y)}
 g.fillStyle='#fff';g.textAlign='left';g.textBaseline='top';F(g,20,800);g.fillText(new Date(Date.UTC(2000,0,1,12)+d*864e5).toLocaleDateString('en-US',{year:'numeric',month:'long',day:'numeric',timeZone:'UTC'}),14,12);
 /* the chord */
 const x0=wide?w*.5:14,y0=wide?14:h*.61,W=w-x0-14;const l=ks.map((k,p)=>[k,p]).filter(q=>q[0]!=null).sort((a,b)=>b[0]-a[0]),cw=W/Math.max(1,l.length);l.reverse().forEach(([k,p],i)=>{const x=x0+i*cw;g.fillStyle=PL[p][1];g.fillRect(x,y0,cw-4,5);g.fillStyle='#fff';g.textAlign='left';F(g,cw>74?19:14,800);g.fillText(nm(k),x,y0+12);F(g,cw>74?12:10);g.fillStyle='#c3c8e4';g.fillText(cw>74?PL[p][0]:PL[p][0].slice(0,4),x,y0+36);const c=Math.round((k-Math.round(k))*100);g.fillText(`${c>=0?'+':'−'}${Math.abs(c)}`,x,y0+52)});
 /* the stars */
 const Y=y0+76,H=h-Y-10,XX=ra=>x0+W*(1-ra/24),YY=dc=>Y+H*(1-(dc+90)/180);g.fillStyle='#121530';g.fillRect(x0,Y,W,H);g.fillStyle='#ffffff18';g.fillRect(x0,YY(0),W,1);const n=S.sn,ra=(T/S.rev%1)*24,act=any('st');STARS.forEach((s,i)=>{const o=i<n,r=Math.max(.6,3.7-s[3]*.72);let gl=0;if(act&&t!=null&&o){const a=((ra-s[1])%24+24)%24/24*S.rev;if(a<1.6)gl=1-a/1.6}g.globalAlpha=o?1:.3;g.fillStyle=col(s[4]);g.beginPath();g.arc(XX(s[1]),YY(s[2]),r+gl*7,0,7);g.fill();if((s[3]<.5||gl>.35&&s[3]<1.9)&&wide){F(g,11);g.textAlign=s[0]==='Procyon'?'right':s[0]==='Rigel'?'right':'center';g.textBaseline='bottom';g.fillStyle=gl?'#fff':'#ffffff88';g.fillText(s[0],clamp(XX(s[1]),x0+40,x0+W-40),YY(s[2])-r-2)}g.globalAlpha=1});if(act&&t!=null){g.fillStyle='#ffd21f';g.fillRect(XX(ra)-1,Y,2,H)}}
const LH=h=>{const u=h/(LN.length+2.2);return LN.map((_,i)=>i?[u*(2.2+i),u]:[0,u*3.2])};
function plan(g,w,h,t,plain){const S=X.S,x0=Math.min(130,w*.24),W=w-x0,XX=s=>x0+s/S.len*W;g.fillStyle='#fffdf6';g.fillRect(0,0,w,h);const L=LH(h);
 LN.forEach(([k,n,c],i)=>{const[y,H]=L[i],Yy=x=>y+H-4-x*(H-9);g.fillStyle=i%2?'#f6f1e0':'#fffdf6';g.fillRect(0,y,w,H);
  if(k==='pl'){const lo=26,hi=94;S.on.forEach((o,p)=>{if(!o)return;g.strokeStyle=PL[p][1];const n=Math.min(1400,Math.max(200,W));let px=null;for(let j=0;j<=n;j++){const s=j/n*S.len,ky=clamp(key(hz(p,dayAt(s),S.base,S.oct[p])),lo,hi),Y=y+H-6-(ky-lo)/(hi-lo)*(H-12);g.globalAlpha=.25+.75*lane('pl',s);g.lineWidth=2.2;if(px!=null){g.beginPath();g.moveTo(XX((j-1)/n*S.len),px);g.lineTo(XX(s),Y);g.stroke()}px=Y}});g.globalAlpha=1}
  g.fillStyle=c;for(const e of EV()){if(e.k!==k||k==='pl'||k==='pu'||k==='no'||k==='re')continue;const Y=y+H-6-(clamp(e.key,30,105)-30)/75*(H-12);g.globalAlpha=.25+.6*e.l;const on=t!=null&&t>=e.s&&t<e.s+.3;g.beginPath();g.arc(XX(e.s),Y,on?5:1.6+2*e.l,0,7);g.fill()}g.globalAlpha=1;
  if(k==='re'&&!REC){g.fillStyle='#8d90a5';F(g,13);g.textAlign='left';g.textBaseline='middle';g.fillText('Open a sound file below',x0+12,y+H/2)}else{g.beginPath();g.moveTo(x0,y+H);S.l[k].forEach((q,j)=>g.lineTo(x0+j/(NP-1)*W,Yy(q)));g.lineTo(w,y+H);g.globalAlpha=k==='pl'?.08:.16;g.fillStyle=c;g.fill();g.globalAlpha=1;g.strokeStyle=c;g.lineWidth=k==='pl'?1.4:2.2;g.setLineDash(k==='pl'?[5,4]:[]);g.beginPath();S.l[k].forEach((q,j)=>j?g.lineTo(x0+j/(NP-1)*W,Yy(q)):g.moveTo(x0,Yy(q)));g.stroke();g.setLineDash([])}
  g.fillStyle='#fffdf6';g.fillRect(0,y,x0,H);g.fillStyle=c;g.fillRect(0,y+3,5,H-6);g.fillStyle=INK;F(g,w<600?12:15,700);g.textAlign='left';g.textBaseline='middle';const wd=n.split(' ');if(w<600&&wd.length>1){g.fillText(wd.slice(0,-1).join(' '),11,y+H/2-7);g.fillText(wd[wd.length-1],11,y+H/2+8)}else g.fillText(n,13,y+H/2)});
 g.fillStyle='#14162a14';const st=[5,10,15,30,60,120].find(z=>S.len/z<=12)||300;for(let s=st;s<S.len;s+=st)g.fillRect(XX(s),0,1,h);if(t!=null){g.fillStyle='#d63b2f';g.fillRect(XX(t)-1,0,2.5,h)}}
A.paint=(g,w,h,t,plain)=>{const a=Math.round(h*.55);g.save();g.beginPath();g.rect(0,0,w,a);g.clip();sky(g,w,a,t);g.restore();g.save();g.translate(0,a);g.beginPath();g.rect(0,0,w,h-a);g.clip();plan(g,w,h-a,t,plain);g.restore()};
/* ---- the desk ---- */
A.draw=t=>{const on=X.play||X.head>0;if(K.w)sky(K.g,K.w,K.h,on?t:null);if(P.w)plan(P.g,P.w,P.h,on?t:null);$('#n').textContent=X.play?`${mm(t)} of ${mm(X.S.len)}`:`${mm(X.S.len)}, ${iso(D0())} to ${iso(D0()+X.S.len*X.S.dps)}`};
const X=system(A),K=canvas(sv,()=>A.draw(X.now())),P=canvas(cv,()=>A.draw(X.now()));
const years=x=>x<60?`${Math.round(x)} days`:x<900?`${(x/30.44).toFixed(0)} months`:`${(x/365.25).toFixed(x<3653?1:0)} years`;
const show=()=>{const S=X.S;for(const k of['date','dps','len','base','tune','tb','meet','sn','rev','sp','sl','ss','mo','slow','mb','px','no','rs'])if($('#'+k))$('#'+k).value=k==='dps'?Math.log2(Math.max(.25,S.dps)):S[k];$('#dps-t').textContent=S.dps<1?`${Math.round(S.dps*24)} hours`:`${Math.round(S.dps)} ${Math.round(S.dps)===1?'day':'days'}`;$('#len-t').textContent=mm(S.len)+', '+years(S.len*S.dps);$('#sn-t').textContent=S.sn;$('#rev-t').textContent=S.rev;$('#slow-t').textContent=S.slow;$('#mb-t').textContent=nm(S.mb);$('#rs-t').textContent=(+S.rs).toFixed(2);$$('#pon input').forEach((x,i)=>x.checked=!!S.on[i]);$$('#pon select').forEach((x,i)=>x.value=S.oct[i]);$$('#pus input').forEach((x,i)=>x.checked=!!S.pu[i]);$('#mol').textContent=MO[S.mo][1].map(m=>m[0]).join(', ')};A.show=show;
let wt=0;const live=()=>{clearTimeout(wt);wt=setTimeout(async()=>{if(!X.eng)return;await X.evalCode(TAB());if(X.play)X.start(X.now())},180)},set=(f,t)=>{X.keep();const r=f(X.S);show();X.done();live();if(t||r)say(t||r)};
A.restore=async()=>{live()};
$('#pon').innerHTML=PL.map((q,p)=>`<div><label class="ck"><input type="checkbox" data-p="${p}"> <i style="background:${q[1]}"></i>${q[0]}</label><select aria-label="${q[0]}: its octave" data-p="${p}">${[-5,-4,-3,-2,-1,0,1,2,3].map(o=>`<option value="${o}">${o===0?'as it is':o<0?`${-o} lower`:`${o} higher`}</option>`).join('')}</select></div>`).join('');$('#pon').onchange=e=>{const p=+e.target.dataset.p;set(S=>{if(e.target.type==='checkbox')S.on[p]=+e.target.checked;else S.oct[p]=+e.target.value})};
$('#pus').innerHTML=PU.map((q,p)=>`<label class="ck"><input type="checkbox" data-p="${p}"> ${q[0]}<small>${q[2]}</small></label>`).join('');$('#pus').onchange=e=>set(S=>{S.pu[+e.target.dataset.p]=+e.target.checked;if(S.l.pu.every(x=>x<.02))S.l.pu=flat(.6)});
const fill=(k,x)=>S=>{if(S.l[k].every(q=>q<.02))S.l[k]=flat(x)};
$('#date').onchange=()=>{const q=$('#date').value;if(q)set(S=>{S.date=q;X.head=0})};$('#dps').oninput=()=>$('#dps-t').textContent=(x=>x<1?`${Math.round(x*24)} hours`:`${Math.round(x)} days`)(2**$('#dps').value);$('#dps').onchange=()=>set(S=>{S.dps=r3(2**$('#dps').value)});
for(const k of['len','sn','rev','slow','mb','rs'])$('#'+k).onchange=()=>set(S=>{S[k]=v(k);if(k==='len')X.head=Math.min(X.head,S.len-1);if(k==='sn'||k==='rev')fill('st',.6)(S);if(k==='slow'||k==='mb')fill('mo',.6)(S)});for(const k of['sn','rev','slow'])$('#'+k).oninput=()=>$('#'+k+'-t').textContent=$('#'+k).value;$('#len').oninput=()=>$('#len-t').textContent=mm(v('len'));$('#mb').oninput=()=>$('#mb-t').textContent=nm(v('mb'));$('#rs').oninput=()=>$('#rs-t').textContent=v('rs').toFixed(2);
for(const[k,l,a]of[['base',0],['tune',0],['tb',0],['meet','me',.5],['sp','st',.6],['sl','st',.6],['ss','st',.6],['mo','mo',.6],['px','pu',.6],['no','no',.5]])$('#'+k).onchange=()=>set(S=>{const x=$('#'+k).value;S[k]=k==='base'||k==='px'?+x:x;if(l)fill(l,a)(S)});
/* the chord of a day */
const chord=(d,sec=6)=>{const S=X.S;if(X.play)X.halt();const l=S.on.map((o,p)=>o?`i 1.${p+1} 0 ${sec} ${p} ${r3(d)} 0 ${r3(2**S.oct[p])} ${S.base} ${TB.findIndex(q=>q[0]===S.tb)} ${r3(S.len*S.l.pl.indexOf(Math.max(...S.l.pl))/(NP-1))}`:'').filter(Boolean).join('\n');X.hear(l,`${iso(d)}: ${tones(d).map((k,p)=>k==null?'':PL[p][0]+' '+deg(k)).filter(Boolean).join(', ')}`)};
$('#now').onclick=()=>{if(X.S.l.pl.every(x=>x<.05)){X.S.l.pl=flat(.7);show();X.done()}chord(dayAt(X.play?X.now():X.head))};$('#today').onclick=()=>set(S=>{S.date=today();X.head=0},'Today.');
/* Kepler's question: when do they sing one chord together? */
export function harmony(S,from,dir,tol){const P=S.on.map((x,p)=>x?p:-1).filter(p=>p>=0);if(P.length<3)return null;const T=[['major',[0,3.863,7.02]],['minor',[0,3.156,7.02]]];for(let i=1;i<73050;i++){const d=from+dir*i,k=P.map(p=>key(hz(p,d,S.base,S.oct[p])));for(const[m,iv]of T)for(const z of iv){const root=k[k.length-1]-z;let ok=1,has=[0,0,0];for(const x of k){const c=((x-root)%12+12)%12;let b=9,w=0;iv.forEach((q,j)=>{const e=Math.min(Math.abs(c-q),12-Math.abs(c-q));if(e<b){b=e;w=j}});if(b*100>tol){ok=0;break}has[w]=1}if(ok&&has[0]&&has[1]&&has[2])return{d,m,root:nm(root).replace(/-?\d+$/,'')}}}return null}
const find=dir=>{if(X.S.on.filter(Boolean).length<3)return say('For a chord one needs three planets.',1);const q=harmony(X.S,D0()+X.head*X.S.dps,dir,v('tol'));if(!q)return say('In 200 years there is no such day. Allow them to be more out of tune, or take one planet away.',1);if(X.play)X.halt();set(S=>{S.date=iso(q.d);X.head=0;fill('pl',.7)(S)});chord(q.d,8);setTimeout(()=>say(`${iso(q.d)}: ${q.root} ${q.m}. ${tones(q.d).map((k,p)=>k==null?'':PL[p][0]+' '+deg(k)).filter(Boolean).join(', ')}`),300)};$('#next').onclick=()=>find(1);$('#prev').onclick=()=>find(-1);
/* one layer alone */
const alone={st:()=>{const S=X.S,l=starList(S.sn).map((s,i)=>[s,i]).sort((a,b)=>a[0][1]-b[0][1]).slice(0,28);return l.map(([s],i)=>`i 2 ${(i*.16).toFixed(2)} 2.5 ${r3(snap(43+clamp(src(S.sp,s),0,1)*50,S.ss,0))} ${r3(.15+.6*clamp(src(S.sl,s),0,1)**2)} ${r3((i%7)/7)} ${r3(clamp(1-(s[4]+.3)/2.1,0,1))}`).join('\n')},mo:()=>{const S=X.S,M=MO[S.mo][1],P=M[M.length-1][1];return M.flatMap(([n,p],i)=>{const o=[],T=S.slow*p/P;for(let t=0;t<Math.min(12,S.slow);t+=T)o.push(`i 2 ${t.toFixed(3)} 1.6 ${r3(S.mb+12*Math.log2(P/p))} .6 ${r3(.15+.7*i/(M.length-1))} .5`);return o}).join('\n')}};
$('#hst').onclick=()=>X.hear(alone.st(),'Twenty-eight stars, one after the other, from west to east.');$('#hmo').onclick=()=>X.hear(alone.mo(),'One round of the slowest one.');
const loud=async(k,rows,t)=>{if(X.S.l[k].every(x=>x<.3)){set(S=>{S.l[k]=flat(.6)});await new Promise(r=>setTimeout(r,250))}X.hear(rows(),t)},top=k=>r3(X.S.len*X.S.l[k].indexOf(Math.max(...X.S.l[k]))/(NP-1));$('#hpu').onclick=()=>{if(!X.S.pu.some(Boolean))return say('Choose a pulsar first.',1);loud('pu',()=>X.S.pu.map((o,p)=>o?`i 3.${p+1} 0 5 ${r3(PU[p][1]*1e6)/1e6/X.S.px} .5 ${top('pu')}`:'').filter(Boolean).join('\n'),'This is how they turn.')};$('#hno').onclick=()=>loud('no',()=>`i 4 0 7 ${NO.findIndex(q=>q[0]===X.S.no)} ${top('no')}`,'An imitation. The real ones are linked below.');
/* draw the loudness */
let act=null;const put=e=>{const[x,y]=at(cv,e),x0=Math.min(130,P.w*.24),L=LH(P.h),[a,H]=L[act.i],i=clamp(Math.round((x-x0)/(P.w-x0)*(NP-1)),0,NP-1),q=r3(clamp((a+H-4-y)/(H-9),0,1)),l=X.S.l[LK[act.i]];if(act.p!=null){const[j,z]=act.p,n=Math.abs(i-j);for(let k=1;k<n;k++)l[j+(i>j?k:-k)]=r3(z+(q-z)*k/n)}l[i]=q;act.p=[i,q];A.draw(X.now())};
cv.onpointerdown=e=>{e.preventDefault();cv.focus({preventScroll:true});const[x,y]=at(cv,e),x0=Math.min(130,P.w*.24),i=LH(P.h).findIndex(([a,H])=>y>=a&&y<a+H);if(i<0)return;if(x<x0){return set(S=>{const k=LK[i],on=S.l[k].some(q=>q>.02);S.l[k]=flat(on?0:.6);return`${LN[i][1]}: ${on?'silent':'on, from the beginning to the end'}.`})}if(LK[i]==='re'&&!REC)return say('Open a sound file first.',1);act={i,was:JSON.stringify(X.S)};try{cv.setPointerCapture(e.pointerId)}catch{}put(e)};cv.onpointermove=e=>{if(act)put(e)};cv.onpointerup=cv.onpointercancel=()=>{if(!act)return;X.undo.push(act.was);X.redo=[];act=null;X.done();live()};
cv.onkeydown=e=>{if(e.key===' '){e.preventDefault();$('#play').click()}if(/^Arrow(Left|Right)$/.test(e.key)){e.preventDefault();const t=clamp(X.now()+(e.key==='ArrowLeft'?-5:5),0,X.S.len-1);if(X.play)X.start(t);else{X.head=t;A.draw(t)}}};sv.onpointerdown=e=>{const[x]=at(sv,e);if(!X.play)$('#now').click()};
/* a recording */
const put2=async x=>{REC=x;if(X.eng){await X.write(RF,writeWav([x],44100));await X.evalCode(RI())}set(S=>{fill('re',.7)(S)},'Your recording has a line of its own now. Draw when it should sound.')};recorder('#mic','#file',90,put2);
/* examples */
const EX={six:()=>({title:'Six Voices, 1619',by:'Dr.B & Dr.C',date:'1619-01-01',dps:22,len:150,on:[1,1,1,1,1,1,0,0],l:{...A.fresh().l,pl:curve(0,.75,.8,.8,.8,.75,0),me:curve(0,.2,.4,.5,.4,.3,0)},meet:'line',room:.5}),night:()=>({title:'Night over the Orchard',by:'Dr.B & Dr.C',date:'2026-12-29',dps:6,len:170,rev:85,sn:140,on:[0,0,1,1,1,1,1,1],tb:'glass',ss:'sky',mo:'jup',slow:16,mb:43,pu:[1,0,0,0,0,0,0],no:'win',l:{pl:curve(0,.35,.5,.55,.6,.5,.2,0),me:flat(0),st:curve(0,.5,.7,.75,.7,.6,.45,0),mo:curve(0,0,0,.45,.55,.3,0,0),pu:curve(.5,.35,0,0,0,.3,.5,.4),no:curve(.3,.35,.2,.1,.15,.25,.4,0),re:flat(0)},room:.55}),clock:()=>({title:'Seven Around a Red Star',by:'Dr.B & Dr.C',date:'2026-12-29',dps:40,len:120,on:[0,0,0,0,1,1,1,1],tb:'sine',mo:'tra',slow:8,mb:38,pu:[1,1,0,0,0,0,1],no:'jup',rev:40,sn:60,ss:'pen',l:{pl:curve(.2,.4,.5,.5,.4,0),me:flat(0),st:curve(0,0,.3,.6,.5,.2,0),mo:curve(.3,.6,.7,.75,.7,.5,0),pu:curve(0,.2,.45,.5,.3,.1,0),no:curve(0,0,.15,.25,.35,.2,0),re:flat(0)},room:.3})};
$('#exs').onchange=()=>{const k=$('#exs').value;$('#exs').value='';if(!k)return;X.keep();if(X.play)X.halt();X.S={...A.fresh(),...EX[k]()};X.head=0;X.all();say('');$('#desk').scrollIntoView({block:'nearest'});(async()=>{if(X.eng)await X.evalCode(TAB());X.start(0)})()};
X.init();self.SPH=X;X.A=A;X.EV=EV;X.where=where;
