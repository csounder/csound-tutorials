/* Csoundstück XX, the second sheet: textures. Six curves play the inside of an instrument: height, color, motion, depth, loudness, place. The first nine are after the instruments of Trapped in Convert by Richard Boulanger (1979, 1986). Dr.B & Dr.C, December 2026 */
import{clamp,r3,OUT}from'./core.js';
export const NP=33,PAR=[['Height','low','high'],['Color','dark','bright'],['Motion','slow','fast'],['Depth','calm','wild'],['Loudness','silent','full'],['Place','left','right']];
export const READ=[['smooth','the curve is rounded'],['as drawn','nothing is changed'],['exaggerated','high is higher, low is lower'],['in steps','six steps, no slopes'],['upside down','up becomes down'],['trembling','an unsteady hand']];
const G=`giT1   ftgen 201, 0, 8192, 10, 1
giT2   ftgen 202, 0, 2048, 10, 10, 8, 0, 6, 0, 4, 0, 1
giT3   ftgen 203, 0, 2048, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1
giT4   ftgen 204, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1
giT9   ftgen 209, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1
giT10  ftgen 210, 0, 2048, 10, 10, 0, 9, 0, 8, 0, 7, 0, 6, 0, 5
giT11  ftgen 211, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1
giT12  ftgen 212, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3
giT13  ftgen 213, 0, 2048, 10, 10, 0, 0, 0, 0, 3, 1
giT14  ftgen 214, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180
giCos  ftgen 215, 0, 8192, 9, 1, 1, 90
giT19  ftgen 219, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1
giT20  ftgen 220, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0
giT21  ftgen 221, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0, 0
giBell ftgen 230, 0, 1024, 20, 2

opcode Curve, k, kiik            ; one curve, read the way that the sign before the cell says
kph, ifn, iread, kint xin
kx     tablei  kph*${NP-1}, ifn
if iread == 2 then
 kx    = .5+(kx-.5)*1.8
elseif iread == 3 then
 kx    = int(limit(kx, 0, .999)*6)/5
elseif iread == 4 then
 kx    = 1-kx
elseif iread == 5 then
 kj    jspline .16, 5, 11
 kx    = kx+kj
endif
kx     = limit(.5+(kx-.5)*kint, 0, 1)
kx     portk   kx, (iread == 0 ? .25 : .012), i(kx)
       xout    kx
endop`;
/* p4 the middle of the cell in Hz, p5 how many octaves the curve spans, p6 loudness, p7 the first of six tables, p8 reading, p9 how strongly, p10 1 or -1: forward or backward, p11 where in the cell it begins, p12 how much of the cell */
const READER=`iatt   = min(.08, p3*.2)
irel   = min(p13, p3*.45)
aenv   linsegr 0, iatt, 1, p3-iatt-irel, 1, irel, 0, .1, 0
kph    line    p11, p3, p11+p12
kph    = (p10 < 0 ? 1-kph : kph)
kph    = limit(kph, 0, 1)
kint   = p9*gkInten
kp     Curve   kph, p7, p8, kint
kc     Curve   kph, p7+1, p8, kint
km     Curve   kph, p7+2, p8, kint
kd     Curve   kph, p7+3, p8, kint
kl     tablei  kph*${NP-1}, p7+4
kl     portk   kl, .02, i(kl)
kl     = kl^(.6+.8*kint)
kw     Curve   kph, p7+5, (p8 == 4 ? 1 : p8), kint
kcps   = p4*2^((kp-.5)*p5)
kcps   = limit(kcps, 18, 9000)`;
const END=`aL, aR pan2    asig*aenv*a(kl)*p6, .06+.88*kw
gaL    = gaL+aL
gaR    = gaR+aR`;
/* [key, name, what the curves do, code, trim] */
export const TEX=[
['ivory','Ivory, from Trapped','Gliding tones that lie a hair apart. Motion is their vibrato, depth is how far it swings.',`kv     = .3+9*km*km
kdev   = kcps*.09*kd*kd
k1     poscil  kdev, kv, giT1
k2     poscil  kdev, kv*.9, giT1, .4
k3     poscil  kdev, kv*1.2, giT1, .7
k4     poscil  kdev, kv*1.4, giT1, .2
a1     poscil  .5, kcps+k1, giT1
a2     poscil  .25*kc, kcps*1.002+k2, giT9, .2
a3     poscil  .3*(1-kc)+.1, kcps*.9985+k3, giT13, .3
a4     poscil  .3*kc, kcps*1.004+k4, giT11, .5
a5     poscil  .22, kcps*.997+k2, giT12, .8
asig   = a1+a2+a3+a4+a5`],
['blue','Blue, from Trapped','A bundle of harmonics that sweeps through itself. Color opens it, motion lets it shimmer.',`kvib   poscil  kcps*.02*kd, 4.7, giT1
klfo   poscil  .5, .3+13*km*km, giT1
krd    randi   kd*.45, 30
kmul   = limit(.12+.62*kc+klfo*.3*(.2+kd)+krd*.3, .02, .93)
klow   = 1+int(5*kc*kd)
asig   gbuzz   .8, kcps+kvib, 28, klow, kmul, giCos
asig   = asig*(1-kmul*.5)`],
['violet','Violet, from Trapped','Three voices that are thrown about at random. Depth is how far, motion is how often.',`krt    = 1+38*km*km
kdev   = kcps*(.01+.75*kd*kd)
k1     randh   kdev, krt, .5
k2     randh   kdev, krt*.77, .3
k3     randh   kdev, krt*1.31, .2
a1     poscil  .45, limit(kcps*1.05+k1, 20, 12000), giT1
a2     buzz    .45, limit(kcps+k2, 20, 12000), 1+int(1+12*kc), giT1
a3     poscil  .22*kc+.05, limit(kcps*1.1+k3, 20, 12000), giT14
asig   = a1+a2+a3`],
['black','Black, from Trapped','Noise that whistles through a filter, with a dark tone under it. Color narrows it to a tone.',`anz    rand    .8
kbw    = kcps/(1.2+38*kc*kc)
kwob   randi   kcps*.7*kd*kd, 1+20*km
kf     = limit(kcps*2+kwob, 40, 12000)
a1     reson   anz, kf, kbw, 1
a1     reson   a1, kf, kbw*2, 1
ktr    poscil  .4*kd, 1+14*km, giT1
a2     poscil  .3*(1+ktr), kcps*.5, giT1
asig   = a1*.5+a2`],
['green','Green, from Trapped','Two tones that modulate each other while chance pulls at them. Color is the index.',`krd    randh   (.2+7*kd), 1.5+24*km
kind   = 10*kc*kc+krd*kc
krat   = 1+int(kd*3.99)*.501
kwob   poscil  kcps*.03*kd, 1.5+24*km, giT1, .3
a1     foscil  .5, kcps+kwob, 1, krat, abs(kind), giT1
a2     poscil  .3, kcps*1.001, giT1
asig   = a1+a2`],
['red','Red, from Trapped','Bursts of filtered noise in a pattern of sixteen steps. Motion is their speed.',`anz    rand    .8
kph2   phasor  .12+2.4*km*km
kq1    tablei  kph2*16, giT20, 0, 0, 1
kph3   phasor  .19+3*km*km
kq2    tablei  kph3*16, giT21, 0, 0, 1
kf2    = kcps*(1.5+3*kc)
a1     reson   anz, kcps*1.5, 6+(1-kc)*kcps*.4+kq1*kcps/160, 1
a2     reson   anz, limit(kf2, 30, 13000), 9+(1-kc)*kcps*.5+kq2*kcps/90, 1
kg1    randh   1, .7+22*km
kg2    randh   1, .9+27*km
kg1    portk   (1-kd)+kd*abs(kg1), .006
kg2    portk   (1-kd)+kd*abs(kg2), .006
asig   = a1*kg1*.6+a2*kg2*.5`],
['sand','Sand, from Trapped','Four tones that crumble. With little depth it is a chord, with much it is a swarm.',`krt    = .6+45*km*km
kdev   = kcps*(.002+.6*kd*kd)
k2     randh   kdev, krt, .1
k3     randh   kdev*.98, krt*.91, .2
k4     randh   kdev*1.2, krt*.96, .3
k5     randh   kdev*.9, krt*1.3, .6
a1     poscil  .4, limit(kcps+k2, 20, 12000), giT1, .2
a2     poscil  .36*(.2+kc), limit(kcps*1.003+k3, 20, 12000), giT2, .3
a3     poscil  .34*(.2+kc), limit(kcps*1.498+k4, 20, 12000), giT3, .5
a4     poscil  .3*kc, limit(kcps*2.005+k5, 20, 12000), giT4, .8
asig   = a1+a2+a3+a4`],
['copper','Copper, from Trapped','A filter that walks up and down eight steps through noise, like water in a pipe.',`anz    rand    .8
kph2   phasor  .3+13*km*km
kst    table   kph2*8, giT19
kst    = 1+(kst*10-1)*kd
kst    portk   kst, .004+.03*(1-km)
kf     = limit(kcps*kst, 40, 14000)
a1     reson   anz, kf, kf/(2+42*kc*kc), 1
asig   = a1*.7`],
['foam','Foam, from Trapped','Tones that lose their way while they climb. Depth pulls the voices away from one another.',`kv     = .4+8*km*km
kde    = .5*kd*kd
k1     poscil  kde, kv, giT1
k2     poscil  kde, kv*.9, giT1, .1
k3     poscil  kde, kv*1.1, giT1, .5
a1     poscil  .4, kcps*2^k1, giT1
a2     poscil  .3*(.2+kc), kcps*2^(k2+.009*1.2), giT4, .2
a3     poscil  .25*(.2+kc), kcps*2^(k3-.02-kd*.33), giT2, .4
a4     poscil  .25, kcps*2^(-k1+.013+kd*.5), giT1, .6
asig   = a1+a2+a3+a4`],
['riser','The big riser','Seven saws and a filter. Draw all curves upward, and the roof comes off.',`kdet   = .0006+.022*kd*kd
ktr    poscil  .5*kd, .5+11*km*km, giT1
a1     vco2    .2, kcps
a2     vco2    .2, kcps*(1+kdet)
a3     vco2    .2, kcps*(1-kdet*.93)
a4     vco2    .2, kcps*(1+kdet*2.1)
a5     vco2    .2, kcps*(1-kdet*1.9)
a6     vco2    .2, kcps*.5
a7     vco2    .14, kcps*1.5*(1-kdet)
anz    rand    .25*kc
asig   = a1+a2+a3+a4+a5+a6+a7+anz
kcut   = limit(140*2^(kc*6.6)*(1+ktr*.5), 60, 14000)
asig   moogladder asig, kcut, .1+.5*kd`],
['grain','A cloud of grains','Hundreds of little bells. Motion is how many, depth is how widely they are strewn.',`kdens  = 6+260*km*km
kgd    = .012+.12*(1-km)
kpd    = kcps*.9*kd*kd
a1     grain   .3, kcps, kdens, 0, kpd, kgd, giT1, giBell, .3
a2     grain   .3*kc, kcps*2.01, kdens*.7, 0, kpd*2, kgd*.7, giT2, giBell, .3
a3     grain   .2*(1-kc)+.05, kcps*.5, kdens*.4, 0, kpd*.5, kgd*1.6, giT1, giBell, .3
asig   = (a1+a2+a3)/sqrt(1+kdens*kgd)*1.4`],
['metal','Metal under the bow','Five resonances, stirred by noise and sparks. Color is how long they ring.',`anz    pinker
kdu    = 1+34*km*km
asp    dust    1, kdu
kfl    randi   .5, 1+12*km
aex    = anz*(.02+.06*kd)*(.6+kfl)+asp*(.15+.5*kd)
kq     = 25+500*kc*kc
a1     mode    aex, limit(kcps, 20, 9000), kq
a2     mode    aex, limit(kcps*2.32, 20, 11000), kq*.8
a3     mode    aex, limit(kcps*3.85, 20, 12000), kq*.7
a4     mode    aex, limit(kcps*5.13, 20, 13000), kq*.6
a5     mode    aex, limit(kcps*7.67, 20, 14000), kq*.5
asig   = (a1+a2*.8+a3*.6*kc+a4*.5*kc+a5*.4*kc)*(.25+25/kq)
asig   dcblock2 asig
asig   = tanh(asig)`],
['endless','The endless stairs','A Shepard glissando: motion decides how fast it climbs, and it never arrives.',`kst    phasor  .01+.35*km*km
asig   = 0
ki     = 0
kf0    = kcps*(1+.0*kd)
aa     init    0
#define SH(N) #kx     = frac(kst+$N/8)
kfq    = limit(kf0*2^((kx-.5)*7), 18, 15000)
kg     = sin(kx*$M_PI)^2
ab     poscil  kg*.22, kfq*(1+.0*kc), giT1
ac     poscil  kg*.12*kc, kfq*(1.003+.02*kd), giT9
asig   = asig+ab+ac#
$SH(0)
$SH(1)
$SH(2)
$SH(3)
$SH(4)
$SH(5)
$SH(6)
$SH(7)`],
['growl','The growl','FM that bites into its own tail. Depth is the bite.',`krd    jspline .3*kd, 1+4*km, 3+12*km
afb    init    0
kmod   = .5+5*kc
am     poscil  kcps*kmod*(1+krd), kcps*.5
ktr    poscil  .5*kd, 2+30*km*km, giT1
atn    phasor  a(kcps)+am+afb*kcps*2.6*kd
a1     = sin(2*$M_PI*atn)
afb    tone    a1, 3000
a2     poscil  .4, kcps*.5, giT1
asig   = (a1*.6*(1+ktr*.8)+a2)
asig   tone    asig, limit(400*2^(kc*5), 200, 14000)`]];
const TR={ivory:0.75,blue:1.11,violet:0.912,black:1.53,green:0.653,red:13.6,sand:0.785,copper:21.9,foam:0.832,riser:1.88,grain:1.63,metal:2.12,endless:1.23,growl:0.589};
export const N0=61,ix=k=>Math.max(0,TEX.findIndex(t=>t[0]===k)),nums=TEX.map((_,i)=>N0+i);
const one=i=>`instr ${N0+i}                             ; ${TEX[i][1]}\n${READER}\n${TEX[i][3]}\nasig   = tanh(asig*${TR[TEX[i][0]]})\n${END}\nendin`;
export const orc=ks=>`${G}\n\n${(ks?[...new Set(ks.map(ix))].sort((a,b)=>a-b):TEX.map((_,i)=>i)).map(one).join('\n\n')}`;
export const tabs=(c,no)=>c.w.map((w,p)=>`f ${no+p} 0 -${NP} -2 ${w.map(x=>+x.toFixed(2)).join(' ')}`).join('\n');
/* the same reading in JavaScript, for the drawing and for the swarm of notes */
export function read(c,p,x,how=1,z=1,back=0){if(back)x=1-x;const w=c.w[p],q=clamp(x,0,1)*(NP-1),i=Math.min(NP-2,Math.floor(q));let y=w[i]+(w[i+1]-w[i])*(q-i);if(p===4)return clamp(y,0,1)**(.6+.8*z);if(p===5&&how===4)how=1;if(how===2)y=.5+(y-.5)*1.8;else if(how===3)y=Math.floor(clamp(y,0,.999)*6)/5;else if(how===4)y=1-y;else if(how===5)y+=.1*Math.sin(x*97+p)+.07*Math.sin(x*41+p*2);return clamp(.5+(y-.5)*z,0,1)}
/* shapes that a curve can take */
export const SHAPES={rise:x=>x,fall:x=>1-x,arch:x=>Math.sin(x*Math.PI),valley:x=>1-Math.sin(x*Math.PI),surge:x=>x**3.2,plunge:x=>x<.72?.25+.95*x:.93*(1-x)/.28,wave:x=>.5+.45*Math.sin(x*18),steps:x=>Math.floor(x*5.999)/5,flat:()=>.5,full:()=>.92};
/* a cell: one of six lengths and one of six gestures. The other curves follow, contradict or ignore the gesture */
const LEN=[3,4.5,6.5,9,12,16],GEST=['rise','fall','arch','surge','plunge','wave'];
export function cell(S,row,col,r,tones,pick){const g=SHAPES[GEST[row]],w=[],jit=(f,a)=>{const p1=r()*6,p2=r()*6,k1=1+r()*3,k2=4+r()*7;return x=>clamp(f(x)+a*(.6*Math.sin(x*6.28*k1+p1)+.4*Math.sin(x*6.28*k2+p2)),0,1)},mk=f=>[...Array(NP)].map((_,i)=>+f(i/(NP-1)).toFixed(3)),sc=(f,a,b)=>x=>a+(b-a)*f(x),names=Object.keys(SHAPES).slice(0,7),any=()=>SHAPES[names[Math.floor(r()*names.length)]];
 w.push(mk(jit(sc(g,.5-.5*(.35+.65*r()),.5+.5*(.35+.65*r())),.05*S.dens*2)));w.push(mk(jit(sc(r()<.6?g:any(),.1+r()*.2,.65+r()*.35),.08)));w.push(mk(jit(sc(r()<.45?g:any(),r()*.25,.35+S.dens*.65),.07)));w.push(mk(jit(sc(any(),r()*.2,.3+S.dens*.7),.1)));
 const L=row===3?sc(g,.3,1):row===4?sc(g,.25,1):row===0?sc(g,.4,1):row===1?sc(g,.35,1):sc(SHAPES.arch,.35,1);w.push(mk(jit(L,.06)));const a=r(),b=r();w.push(mk(jit(x=>a+(b-a)*x,.1)));const T=tones,pc=T[Math.floor(r()*T.length)];
 return{w,sec:LEN[col],b:36+12*Math.floor(r()*3.4)+pc,sp:+(.4+S.leap*r()*4.2).toFixed(2),z:1,tx:pick||''}}
/* the drawing: height is the line, loudness its thickness, color its color, and motion and depth the threads around it */
const mix=x=>{const P=[[24,28,74],[40,76,168],[150,40,120],[214,59,47],[240,150,30]],q=clamp(x,0,1)*(P.length-1),i=Math.min(P.length-2,Math.floor(q));return'rgb('+P[i].map((a,k)=>Math.round(a+(P[i+1][k]-a)*(q-i))).join()+')'};
export function draw(c,i){const W=Math.round(150+c.sec*30),H=230,n=90,y=x=>H-34-(H-68)*read(c,0,x),t=x=>2+26*read(c,4,x),up=[],dn=[];for(let k=0;k<=n;k++){const x=k/n;up.push(`${(8+x*(W-16)).toFixed(1)} ${(y(x)-t(x)).toFixed(1)}`);dn.unshift(`${(8+x*(W-16)).toFixed(1)} ${(y(x)+t(x)).toFixed(1)}`)}
 const st=[...Array(9)].map((_,k)=>`<stop offset="${k/8}" stop-color="${mix(read(c,1,k/8))}"/>`).join('');let th='';for(let j=-2;j<=2;j++){if(!j)continue;let ph=j*1.3,p='';const M=Math.round(W/2.2);for(let k=0;k<=M;k++){const x=k/M,m=read(c,2,x),d=read(c,3,x);ph+=(.05+.9*m*m)*(1+j*.05);p+=`${k?'L':'M'}${(8+x*(W-16)).toFixed(1)} ${(y(x)+j*t(x)*.55+Math.sin(ph)*d*(6+t(x)*.9)).toFixed(1)}`}th+=`<path d="${p}" fill="none" stroke="url(#g${i})" stroke-width="1.6" opacity=".75"/>`}
 return`<svg viewBox="0 0 ${W} ${H}" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="g${i}" gradientUnits="userSpaceOnUse" x1="8" y1="0" x2="${W-8}" y2="0">${st}</linearGradient></defs><path d="M${up.join('L')}L${dn.join('L')}Z" fill="url(#g${i})" opacity=".62"/>${th}</svg>`}
