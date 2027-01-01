export const KIT=`gaW    init 0
gkSalt init .12
gkPepper init .03
gkButter init .12
gkStir init .12
`;
export const ORC=`giGain ftgen 0, 0, -12, -2, .65, 3.6, 2.4, 1.3, .95, .9, 2.6, 3.4, 2.2, 1.6, 1.7, 1.6 ; so that no sound shouts

instr 1                                ; one of the two machines. p6 is its voice, p7 its place
ip     = p5
kenv   linseg 0, .012, 1, max(p3-.1, .01), .85, .088, 0
kvib   = 1+(.0025+gkStir*.011)*poscil:k(linseg:k(0, .35, 1), 4.9)
kf     = ip*kvib
asig   init 0
if p6 == 0 then                         ; a clarinet next door
 asig  = poscil:a(1, kf)+poscil:a(.3, kf*3)+poscil:a(.1, kf*5)
 asig  butterlp asig, 2600
elseif p6 == 1 then                     ; somebody sings
 asr   vco2 1, kf
 asig  = (reson(asr, 520+120*poscil:k(1, .31), 80, 1)+reson(asr, 1100, 110, 1)*.5+reson(asr, 2700, 160, 1)*.3)*.45
elseif p6 == 2 then                     ; a plucked wire
 asig  pluck 1, ip, ip, 0, 1
 asig  butterlp asig, 4200
elseif p6 == 3 then                     ; glass under water
 kd    expseg 1, max(p3, .8), .08
 asig  = poscil:a(kd, ip+ip*3.5*poscil:a(1.1*kd, ip*3.5))*.7+poscil:a(kd*.35, ip*1.006+ip*2*poscil:a(.5*kd, ip*2))
 asig  = asig*(1+.25*poscil:a(1, 3.3))*.9
elseif p6 == 4 then                     ; the breath of an old organ
 asig  = poscil:a(.7, kf)+poscil:a(.35, kf*2.003)+poscil:a(.2, kf*2.997)+poscil:a(.12, kf*4.01)
 abr   reson noise(1, 0), ip*2, ip*.4, 2
 asig  = asig*.8+abr*.16*expseg:k(1, .25, .25, max(p3, .3), .2)
elseif p6 == 5 then                     ; rust
 kd    expseg 1, max(p3, .5), .15
 am    poscil ip*1.414*(3.2*kd+.4), ip*1.414+poscil:k(1.5, .7)
 asig  = poscil:a(1, ip+am)*.55+poscil:a(.5, ip)
elseif p6 == 6 then                     ; bowed light
 a1    vco2 .35, kf*.997
 a2    vco2 .35, kf*1.004
 a3    vco2 .25, kf*2.001
 asig  moogladder2 a1+a2+a3, 900+2400*linseg:k(0, max(p3*.6, .05), 1, max(p3*.4, .05), .2), .25
 asig  = asig*linseg:a(0, min(.16, p3*.4), 1, p3, 1)*1.25
elseif p6 == 7 then                     ; a paper lantern, struck with a finger
 aim   mpulse 1, 0
 aim   = aim+noise(.12, 0)*expon:a(1, .03, .001)
 asig  = mode(aim, ip, 90)+mode(aim, ip*3.93, 60)*.35+mode(aim, min(ip*9.2, 9000), 40)*.12
 asig  = tanh(asig*.06)*1.1+poscil:a(expon:a(.45, .5, .001), ip)
elseif p6 == 8 then                     ; a wolf in the radio
 asy   = phasor:a(kf*(1.5+1.2*(1+poscil:k(1, .43))), 0)
 asr   vco2 .5, kf, 2, .5+.35*poscil:k(1, .9)
 asig  = reson(asr+asy*.3, 600+900*(1+poscil:k(1, 1.7)), 130, 1)*.5+butterlp(asr, 900)*.5
elseif p6 == 9 then                     ; a kettle that wants to say something
 an    noise 1, 0
 asig  = (reson(an, kf, 9, 2)+reson(an, kf*2, 14, 2)*.35)*.5*linseg:a(0, min(.07, p3*.3), 1, p3, 1)+poscil:a(.28, kf)
elseif p6 == 10 then                    ; a swarm
 asig  = vco2(.22, ip*(1+.011*jitter:k(1, 2, 5)))+vco2(.22, ip*(1+.011*jitter:k(1, 2, 5)))+vco2(.22, ip*(1+.011*jitter:k(1, 3, 6)))+vco2(.22, ip*.5*(1+.008*jitter:k(1, 2, 4)))
 asig  butterlp asig, 1500+ip*2
else                                    ; a tin toy
 kd    expon 1, max(p3, .35), .03
 asig  = (poscil:a(1, ip)+poscil:a(.6, ip*2.76)*kd+poscil:a(.4, ip*5.4)*kd*kd+poscil:a(.2, min(ip*8.93, 12000))*kd*kd)*kd*.7
endif
asig   = asig*table:i(p6, giGain)
; ---- the kitchen. Nobody tells you when it is enough
asalt  butterhp tanh(asig*5), 2200      ; salt: it brings out what is there already
asig   = asig+asalt*gkSalt*.55
apep   butterbp noise(1, 0), min(ip*5, 7000), ip*3 ; pepper: it bites at the beginning
apep   = apep*expon:a(1, .07, .001)+dust2:a(.6, 14)
asig   = asig+apep*gkPepper*.9
abut   butterlp asig, 650               ; butter: round, warm, and soon too heavy
asig   = butterlp(asig, 14000*(.12^gkButter))+abut*gkButter*.8
ast    vdelay3 asig, 9+5*poscil:a(1, .6), 40 ; stir: it begins to move
ast2   vdelay3 asig, 14+6*poscil:a(1, .83), 40
asig   = asig*kenv*p4
aL     = asig+ast*kenv*p4*gkStir*.7
aR     = asig+ast2*kenv*p4*gkStir*.7
gaL    = gaL+aL*cos(p7*1.5708)*1.15
gaR    = gaR+aR*sin(p7*1.5708)*1.15
gaW    = gaW+asig*.3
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

instr 6                                ; the clock of learning. One beat, one step
kenv   expon 1, p3, .001
asig   poscil kenv, 46+90*expon:k(1, .05, .01)
ahi    noise kenv*kenv*.25*p6, 0
asig   = (asig+butterhp:a(ahi, 5000))*p4
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*.05
endin`;
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .019), .86, 7000
       outs tanh((gaL+aw1*gkRoom*1.4)*gkVol*1.75)*.85, tanh((gaR+aw2*gkRoom*1.4)*gkVol*1.75)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
