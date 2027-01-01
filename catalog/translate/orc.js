/* The Translator: the instruments. Dr.B & Dr.C, January 2027 */
const OUT=`aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*p7
endin`;
export const ORC=`; for all of them: p5 how loud, p6 left to right, p7 how much room
instr 1                              ; drums. p4: 0 kick, 1 snare, 2 hi-hat, 3 a click
if p4 == 0 then
 kf    expseg 170, .045, 56, p3, 46
 asig  poscil expseg:a(.95, .28, .01, p3, .001), kf
elseif p4 == 1 then
 asig  butterbp rand:a(1, 2), 1900, 2200
 asi2  poscil .35, 185
 asig  = (asig*1.3+asi2)*expseg:a(1, .16, .01, p3, .001)
elseif p4 == 2 then
 asig  butterhp rand:a(.55, 2), 7000
 asig  = asig*expseg:a(1, .05, .01, p3, .001)
else
 asig  reson mpulse:a(1, 0), 2600, 260, 1
 asig  = asig*40
endif
asig   = asig*p5*linseg:a(0, .001, 1, p3-.02, 1, .019, 0)
${OUT}

instr 2                              ; one tone. p4 which, p8 how bright, p9: 0 synthesizer, 1 plucked, 2 bell, 3 soft
icps   = cpsmidinn(p4)
if p9 == 0 then
 asig  vco2 .5, icps*1.003
 asi2  vco2 .5, icps*.997
 asig  moogladder asig+asi2, limit(expseg:k(400+7000*p8, p3, 200+700*p8), 60, 12000), .2
 asig  = asig*.55*linseg:a(0, .005, 1, p3*.6, .5, p3*.4-.02, 0, .01, 0)
elseif p9 == 1 then
 asig  pluck .8, icps, icps, 0, 1
 asig  tone asig, 700+9000*p8
 asig  = asig*linseg:a(1, p3-.05, .5, .04, 0, .01, 0)
elseif p9 == 2 then
 amod  poscil expseg:k(icps*(1+3*p8), p3, icps*.05), icps*2.76
 asig  poscil expseg:a(.45, p3, .0006), icps+amod
 asig  = asig*linseg:a(0, .003, 1, p3-.03, 1, .027, 0)
else
 asig  poscil .4, icps
 asi2  poscil .16*p8, icps*3.005
 asig  = (asig+asi2)*linseg:a(0, p3*.25, 1, p3*.7-.01, 0, .01, 0)
endif
asig   = asig*p5
${OUT}

instr 3                              ; something that stays. p4 tone, p8 bright at the beginning, p9 bright at the end, p10 where it is loudest, p11 from which tone it comes
kcps   expseg cpsmidinn(p11), p3, cpsmidinn(p4)
asig   vco2 .28, kcps*1.004
asi2   vco2 .28, kcps*.996
asi3   poscil .4, kcps
asig   butterlp asig+asi2+asi3, 120+6500*(line:k(p8, p3, p9))^2
ipk    = limit(p10, .03, .97)*p3
asig   = asig*p5*linseg:a(0, ipk, 1, p3-ipk-.01, 0, .01, 0)
${OUT}

instr 4                              ; wind. p4 and p8: how high, at the beginning and at the end, p9 and p10 how loud
kf     expseg 200+9000*p4*p4, p3, 200+9000*p8*p8
asig   butterbp rand:a(.9, 2), kf, kf*.5
asig   = asig*p5*line:a(p9, p3, p10)*linseg:a(0, .03, 1, p3-.05, 1, .02, 0)*2.2
${OUT}

instr 5                              ; a sound from the world. p4 which, p8 speed, p9 backward, p10 how far away
it     = 20+p4
ilen   = ftlen(it)/sr
if p8 < .35 && p9 == 0 then          ; time nearly stands still
 asig  mincer line:a(.02, p3, ilen*.75), 1, max(p8*2, .3), it, 1, 2048, 8
else
 aph   = (p9 > 0 ? line:a(min(ilen, p3*p8), p3, 0) : line:a(0, p3, p3*p8))
 asig  table3 aph*sr, it
endif
asig   tone asig, 15000*exp(-3*p10)+250
asig   = asig*p5*(1-.55*p10)*linseg:a(0, .003, 1, p3-.03, 1, .025, 0)
${OUT}`;
export const ROOM=`instr 90
aL, aR reverbsc gaW*gkRoom*2, gaW*gkRoom*2, .88, 8000
aL     = (gaL+aL)*gkVol
aR     = (gaR+aR)*gkVol
aL     compress2 aL, aL+aR, -90, -14, -8, 3, .004, .12, .005
aR     compress2 aR, aL+aR, -90, -14, -8, 3, .004, .12, .005
       outs tanh(aL), tanh(aR)
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
