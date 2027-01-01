export const ORC=`gaW    init 0

instr 1                                ; the Teacher: round and sure, like a clarinet in the next room
kenv   linseg 0, .025, 1, max(p3-.1, .01), .8, .075, 0
kv     = 1+.003*poscil:k(linseg:k(0, .4, 1), 4.8)
a1     poscil kenv, p5*kv
a2     poscil kenv*.3, p5*3*kv
a3     poscil kenv*.1*kenv, p5*5*kv
asig   butterlp a1+a2+a3, 2600
asig   = asig*p4
aL, aR pan2 asig, .34
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.3
endin

instr 2                                ; the Student. p6 is how sure it is, from 0 to 1. Doubt makes it rough, out of tune and breathy
kdo    linseg 1-p6, min(.25, p3), (1-p6)*.7, 1, (1-p6)*.7
kenv   expseg .001, .004+.03*(1-p6), 1, .18, .62, max(p3-.2, .01), .4
kenv   = kenv*linseg:k(1, max(p3-.05, .001), 1, .05, 0)
kwob   jspline kdo*.045, 3, 9
kf     = p5*(1+kwob)
amod   poscil kf*(1.1+2.2*p6*expon:k(1, .7, .25)+kdo*3.2), kf*(1+kdo*.413)
a1     poscil kenv, kf+amod
a2     poscil kenv*.35*p6, p5*2
ano    rand kenv*kdo*1.1
ano    butterbp ano, p5*2, p5
asig   = a1*(1-.3*kdo)+a2+ano
asig   butterlp asig, 1500+7000*p6
asig   = asig*p4
aL, aR pan2 asig, .62
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.35
endin

instr 3                                ; one of its 32 neurons. p4 is how much it is excited
kenv   linseg 0, p3*.4, 1, p3*.6, 0
a1     poscil kenv*p4, p5*(1+.0015*poscil:k(1, .2+p6*.4))
a2     poscil kenv*p4*.3, p5*2.003
asig   = a1+a2
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.9
endin

instr 4                                ; the ground. It comes only when there is something to stand on
kenv   linsegr 0, .01, 1, max(p3-.08, .01), .55, .07, 0
a1     vco2 kenv, p5, 12
asig   moogladder2 a1, 260+500*expon:k(1, .3, .05), .2
asig   = asig*p4
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.03
endin

instr 5                                ; the Memory: an earlier tone that matters now
kenv   expon 1, p3, .002
amod   poscil p5*2.4*kenv, p5*3.5
asig   poscil kenv, p5+amod
asig   = asig*p4
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.8
endin

instr 6                                ; the clock of learning. One beat, one step
kenv   expon 1, p3, .001
asig   poscil kenv, 46+90*expon:k(1, .05, .01)
ahi    noise kenv*kenv*.25*p6, 0
asig   = (asig+butterhp:a(ahi, 5000))*p4
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.05
endin

instr 7                                ; the error. p6: 0 a storm, 1 a clash. The more wrong, the louder
kenv   linseg 0, .012, 1, max(p3-.1, .01), .35, .08, 0
if p6 == 0 then
 asig  = reson(noise:a(1, 0), p5*(1+.25*jitter:k(1, 3, 8)), p5*.5, 1)*.8+butterlp(noise:a(1, 0), 260)*.9
else
 asig  = (vco2(.34, p5*1.0595)+vco2(.34, p5*.9439)+poscil:a(.3, p5*1.498))
 asig  butterlp asig, 2400
endif
asig   = asig*kenv*p4
aL, aR pan2 asig, .5+.4*jitter:k(1, .5, 2)
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.5
endin

instr 8                                ; glass: whoever walks. p6 is where
kenv   expon 1, max(p3, .25), .01
amod   poscil p5*1.6*kenv, p5*2
asig   = (poscil:a(1, p5+amod)+poscil:a(.3, p5*3.01)*kenv)*kenv*linseg:a(0, .004, 1, max(p3-.034, .01), 1, .03, 0)*p4
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.55
endin`;
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .019), .86, 7000
       outs tanh((gaL+aw1*gkRoom*1.4)*gkVol*1.75)*.85, tanh((gaR+aw2*gkRoom*1.4)*gkVol*1.75)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
