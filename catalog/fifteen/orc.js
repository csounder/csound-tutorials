/* five sounds for two labs. p4 loudness, p5 Hz, p6 left and right, p7 how soft the beginning is (0 to 1). Dr.B & Dr.C, January 1, 2027 */
const OUT=`aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
gaW    = gaW+asig*`;
export const ORC=`gaW    init 0

instr 1                                ; a calm tone
iat    = .015+p7*min(p3*.45, 2)
kenv   linsegr 0, iat, 1, max(.01, p3-2*iat), .8, iat, 0, .15, 0
asig   = poscil(1, p5*(1+poscil:k(.0025, 4.7)))+poscil(.3*kenv, p5*2)+poscil(.12*kenv, p5*3)
asig   = asig*kenv*p4*.82
${OUT}.4
endin

instr 2                                ; a small bell
kenv   expsegr 1, p3+.6, .001, .3, .001
amod   poscil p5*1.4*2.2*kenv, p5*1.4
asig   poscil kenv, p5+amod
asig   = asig*p4*.95
${OUT}.5
endin

instr 3                                ; breath: noise around a pitch
iat    = .01+p7*p3*.45
kenv   linsegr 0, iat, 1, max(.01, p3-2*iat), .8, iat, 0, .15, 0
asig   = butterbp(rand:a(1), p5, p5*.35)
asig   = (asig+butterbp(rand:a(1), p5*2.4, p5*.5)*.5)*kenv*p4*1.5
${OUT}.5
endin

instr 4                                ; strings, far below or far away
iat    = .04+p7*min(p3*.4, 4)
kenv   linsegr 0, iat, 1, max(.01, p3-2*iat), .85, iat, 0, .3, 0
asig   = vco2(.5, p5)+vco2(.5, p5*1.004)
asig   butterlp asig, 220+p5*2.2+700*kenv
asig   = asig*kenv*p4*.82
${OUT}.5
endin

instr 5                                ; wood, and anything that is short and hard
kenv   expon 1, max(.03, p3), .001
asig   = (poscil(1, p5*(1+.3*kenv^6))+butterbp(rand:a(1), p5*3, p5)*.8)*kenv*p4*1.2
${OUT}.3
endin`;
export const RC=`instr 90                             ; the room, and out
aw1, aw2 reverbsc gaW, delay(gaW, .019), .87, 6500
       outs tanh((gaL+aw1*gkRoom*1.4)*gkVol*1.3)*.85, tanh((gaR+aw2*gkRoom*1.4)*gkVol*1.3)*.85
gaL    = 0
gaR    = 0
gaW    = 0
endin`;
export const CO=['','#8fe3ff','#ffd21f','#d8d4c8','#7f8cff','#ff9f8a'];
