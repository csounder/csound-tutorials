/* Flight: the instruments. First the way, then the sound, then the air. Dr.B & Dr.C, January 2027 */
export const INIT=d=>`gaW    init 0\ngkDop  init ${d}`;
const HEADUDO=`opcode Head, 0, ak                   ; what your two ears notice: time, loudness, and the shadow of the head
asig, kazim xin
ksid   = sin(kazim*.0174533)         ; -1 is left, 1 is right
kbak   = limit(-cos(kazim*.0174533), 0, 1)
asig   butterlp asig, 15000-9500*kbak
aL     vdelay3 asig, a(.05+.33*(1+ksid)), 3
aR     vdelay3 asig, a(.05+.33*(1-ksid)), 3
aL     butterlp aL, 16000-13000*limit(ksid, 0, 1)
aR     butterlp aR, 16000-13000*limit(-ksid, 0, 1)
gaL    = gaL+aL*sqrt(.5-.42*ksid)
gaR    = gaR+aR*sqrt(.5+.42*ksid)
endop

`;
/* p4 loud, p5 Hertz, p6 the table with the way (p6+1: in front and behind), p7 how long the way takes, p8 the nearest point in meters, p9 how high it flies (degrees), p10 glissando in semitones, p11 what is already over */
const WAY=`kway   = limit((timeinsts:k()+p11)/p7, 0, 1)
kxx    tablei kway, p6, 1             ; right and left, in tens of meters
kyy    tablei kway, p6+1, 1           ; in front and behind
kdis   = 10*sqrt(kxx*kxx+kyy*kyy)     ; in meters
kazim  = taninv2(kxx, kyy+.00001)*57.2958
kelev  = p9*sin(3.14159*kway)
kvx    diff kxx
kvy    diff kyy
kfast  portk limit(sqrt(kvx*kvx+kvy*kvy)*10*kr/45, 0, 1), .04, .3   ; 1 is 45 meters per second
kgl    = semitone(p10*kway*kway)
iend   = max(p3-.06, .01)
`;
const AIR=flat=>`
asig   = asig*linseg:a(0, .004, 1, iend-.004, 1, .05, 0)
; the air: a fast sound comes later and later, or earlier and earlier, and so its tone bends (Doppler)
asig   vdelay3 asig, a(.1+limit((kdis-p8)/343*1000*gkDop, 0, 1900)), 2000
asig   butterlp asig, 1500+14000*exp(-kdis*.045)
asig   = asig*p4*1.5/(1+(kdis/5)^1.1)
kwet   = .1+.03*limit(kdis, 0, 25)
${flat?`kplace = .5+.48*sin(kazim*.0174533)
aL, aR pan2 asig, kplace
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*kwet`:`       Head asig, kazim
gaW    = gaW+asig*kwet`}
endin`;
const B=[
[`a jet: the faster, the brighter`,`anoi   pinker
kcf    = (260+p5*.5+5200*kfast*kfast)*kgl
asig   butterbp anoi, kcf, kcf*.7
alow   butterlp anoi, 260
asig   = asig*3.2+alow*1.4*kfast`],
[`a laser: one tone that falls down a well`,`kcp    expseg p5*9, p7*.25, p5*2.2, p7*.75, p5*.45
asig   foscili .5, kcp*kgl, 1, 1.503, expon:k(4, p7, .4)
asig   = (asig+vco2:a(.16, kcp*kgl))*linseg:a(1, p7*.7, .7, p7*.3+.05, 0)`],
[`a spark that crackles: the faster, the denser`,`aexc   mpulse 1, 1/(7+34*kfast)
aexc   = aexc*(.5+.5*rnd:k(1))
asig   = mode(aexc, min(p5*3*kgl, 9000), 26)+mode(aexc, min(p5*7.3*kgl, 12500), 30)*.6
asig   = asig*1.5+butterhp(pinker(), 6000)*.16*kfast`],
[`an engine`,`asig   vco2 .3, p5*.5*kgl
asi2   vco2 .3, p5*.503*kgl, 2, .3
asig   = (asig+asi2)*(.75+.25*poscil:k(1, 17+22*kfast))+pinker()*.35*kfast
asig   butterlp asig, 320+3600*kfast
asig   = asig*1.4`],
[`glass in the wind`,`asig   poscil .2, p5*2*kgl
asig   = asig+poscil:a(.13, p5*5.03*kgl, -1, .3)*(.5+.5*poscil:k(1, 5.3))+poscil:a(.08, p5*8.21*kgl, -1, .6)*(.5+.5*poscil:k(1, 7.9))
asig   = asig*linseg:a(0, min(.05, p3*.2), 1, 1, 1)*1.5`],
[`a knock`,`aexc   mpulse 1, 0
asig   = mode(aexc, p5, 30)+mode(aexc, min(p5*2.57, 9000), 26)*.5+mode(aexc, min(p5*4.9, 12000), 20)*.3
asig   = asig+butterbp(pinker(), 3200, 2600)*expon:a(1, .025, .001)*.5`],
[`a bell, or a piece of iron`,`aexc   mpulse 1, 0
asig   = mode(aexc, p5, 300)+mode(aexc, p5*1.506, 380)*.8+mode(aexc, p5*2.44, 420)*.6+mode(aexc, min(p5*3.91, 12000), 500)*.5
asig   = asig*.65`],
[`a tone that swells`,`asig   vco2 .22, p5*kgl*1.002
asi2   vco2 .22, p5*kgl*.998
asig   butterlp asig+asi2, p5*(1.5+5*kway*kway)+300
asig   = asig*linseg:a(0, p7*.35, .8, p7*.45, 1, p7*.2, .0)*1.5`],
[`the blow: a whole room is pushed`,`asig   poscil expon:a(1.3, .9, .001), expseg:k(140, .08, 48, 1, 32)
anoi   pinker
anoi   butterlp anoi, expseg:k(7000, .5, 200, 1, 120)
asig   = tanh(asig+anoi*expon:a(1.6, 1.1, .001))`]];
export const SN=B.map(b=>b[0]);
export const ORC=(only,flat)=>(flat?'':HEADUDO)+B.map(([n,c],i)=>only&&!only.includes(i+1)?'':`instr ${i+1}                              ; ${n}\n${WAY}; ---- the sound\n${c}${AIR(flat)}`).filter(Boolean).join('\n\n');
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .013), .88, 7500
aL     dcblock2 gaL+aw1*gkRoom*1.5
aR     dcblock2 gaR+aw2*gkRoom*1.5
       outs tanh(aL*gkVol)*.85, tanh(aR*gkVol)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
