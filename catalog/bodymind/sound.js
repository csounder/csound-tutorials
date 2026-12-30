/* Csound Body & Mind, the instruments. A curve lies in a table, ten numbers for each second, and the instrument reads it while it plays. Dr.B & Dr.C, December 30, 2026 */
import{OUT}from'./core.js';
const RD=`kon    timeinsts
if p10 == 0 then
kcol   tablei (p9+kon)*10, p7
kamt   tablei (p9+kon)*10, p8
else
Sc     sprintf "f%d", p7
Sa     sprintf "f%d", p8
kcol   chnget Sc
kamt   chnget Sa
endif
kcol   port limit(kcol, 0, 1), .25, i(kcol)
kamt   port limit(kamt, 0, 1), .25, i(kamt)
iup    = min(4, p3*.4)
aenv   = linseg:a(0, iup, 1, max(p3-2*iup, .01), 1, iup, 0)
alev   interp p5*(.18+.82*kamt)`;
export const TX={pad:['Warm strings',51,`; how bright it is, follows the first curve
a1     vco2 .3, p4*(1+.0018*jspline:k(1, .1, .3))
a2     vco2 .3, p4*1.0031
a3     vco2 .3, p4*.9966
asig   moogladder2 a1+a2+a3, limit(p4*1.2+180*2^(kcol*4.6), 60, 14000), .12
asig   = asig*alev*aenv*.3`],voice:['Voices, from oo to ah',52,`; the mouth opens with the first curve
ksrc   = p4*(1+.006*poscil:k(1, 4.8+.4*p6)+.004*jspline:k(1, .3, .9))
a0     buzz 1, ksrc, int(min(60, 15000/p4)), -1
a0     = tone:a(a0, 1800)*3+rand:a(.02)
af1    reson a0, 300+430*kcol, 70, 1
af2    reson a0, 780+370*kcol, 90, 1
af3    reson a0, 2300+180*kcol, 140, 1
asig   = balance:a(af1+af2*(.35+.4*kcol)+af3*(.08+.25*kcol), poscil:a(.2, p4))
asig   = asig*alev*aenv*.62`],glass:['Glass',53,`; more and more partials join in
#define GP(n'r'w) #poscil:a(limit(kcol*6-$n, 0, 1)*$w*(.55+.45*jspline:k(1, .2, 1.1)), min(p4*$r, 17000), -1, rnd(1))#
asig   = poscil:a(.5, p4)+$GP(0'2.005'.34)+$GP(1'2.99'.26)+$GP(2'4.21'.2)+$GP(3'5.4'.15)+$GP(4'6.8'.11)+$GP(5'9.1'.07)
asig   = asig*alev*aenv*.2`],wind:['Wind and waves',54,`; the first curve moves the wind up and down
an     pinker
kf     = p4*2^(kcol*3)
a1     butterbp an, kf, kf*.12+20
a2     butterbp an, kf*2.01, kf*.2+20
a3     butterlp an, 200+kf
asig   = (a1*3.4+a2*2+a3*.12)*alev*aenv*.62`],low:['A deep tone',55,`; the first curve makes it rougher
asig   foscili 1, p4, 1, 1, .15+3.2*kcol
asig   = (asig*.6+poscil:a(.5, p4*.5))*alev*aenv*.36`]};
export const HT={thump:['A heart',56,`; two sounds, as a heart makes them
idel   = .13
a1     = poscil:a(expsegr:a(1, .16, .01, .02, .001), 48+34*expon:k(1, .045, .02))
a2     = poscil:a(transegr:a(0, idel, 0, 0, .004, 0, .6, .13, -5, .001, .02, 0, 0), 62)
asig   = tone:a(a1+a2, 420)*p5*.85`],drop:['A drop of water',57,`asig   = poscil:a(expon:a(1, .16, .001), p4*2^(linseg:k(0, .05, .55, .1, .7)))
asig   = asig*p5*.55`],tick:['A small wooden click',58,`asig   = mode:a(mpulse:a(1, 0), limit(p4*2, 60, 9000), 26)+mode:a(mpulse:a(.5, 0), limit(p4*5.4, 60, 15000), 20)
asig   = tanh(asig*2.2)*p5*.55*linseg:a(1, p3-.02, 1, .02, 0)`],gong:['A soft gong',59,`aenv   = expon:a(1, p3, .001)
asig   = poscil:a(.5, p4)+poscil:a(.36*expon:k(1, p3*.6, .01), p4*1.483)+poscil:a(.3*expon:k(1, p3*.4, .01), p4*2.13)+poscil:a(.22*expon:k(1, p3*.25, .01), p4*3.37)+poscil:a(.12*expon:k(1, p3*.12, .01), p4*4.71)
asig   = asig*aenv*linseg:a(0, .012, 1, 1, 1)*p5*.4`]};
export const HD={thump:.6,drop:.3,tick:.4,gong:7},NUM=[...Object.values(TX),...Object.values(HT)].map(x=>x[1]);
/* instrument 50 lets the visitor, or Csound itself, hear any curve as a tone that rises and falls */
export const orc=used=>[...Object.values(TX).map(x=>[x,`${RD}\n${x[2]}\n${OUT('p6')}`]),...Object.values(HT).map(x=>[x,`${x[2]}\n${OUT('p6')}`])].filter(([x])=>!used||used.has(x[1])).map(([x,b])=>`instr ${x[1]}                             ; ${x[0].toLowerCase()}\n${b}\nendin`).join('\n\n');
