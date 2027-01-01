/* Csound Zero One: sine waves, clicks, one-bit noise, filters and dust. Dr.B & Dr.C, January 1, 2027 */
export const ORC=(bits)=>`giBits ftgen 210, 0, -${bits.length}, -2, ${bits.join(',')}
; everywhere: p4 loudness, p5 left and right, p6 the pitch or the speed, p7 the second knob

instr 1                                ; a sine wave, and nothing else. p7 = 0: it is switched on and off, and one hears the switch
kenv   linsegr 0, (p7 < .5 ? .0004 : p3*.3), 1, .001, 0
asig   oscili p4*.5*limit((700/p6)^.22, .5, 1.9), p6
asig   = asig*kenv
aenv   linsegr 1, (p7 < .5 ? .0005 : .08), 0
asig   = asig*aenv
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                                ; a click: one or a few waves of a sine, and it is over
idur   = (1+int(p7*9))/p6
asig   oscili p4*.95, p6
aenv   linseg 1, idur, 1, .0001, 0, 1, 0
asig   = asig*aenv
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                                ; a burst of white noise, with a sharp edge. p6: everything below it is gone
asig   rand .55, .001+rnd(.998), 1
asig   butterhp asig, p6
aenv   linsegr 1, .0006, 0
asig   = asig*aenv*p4*(1+p6/9000)
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                                ; the sub. p7: how hard it begins
kfr    = p6*(1+p7*5*expon:k(1, .035, .01))
asig   oscili p4*.9, kfr
aenv   linsegr 0, .002, 1, max(.02, p3-.01), .35, .03, 0
asig   = asig*aenv
aL, aR pan2 asig, .5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 5                                ; one-bit noise. There are only two numbers, 1 and -1. p6: how often one throws the coin, p7: how often it is heads
an     randh 1, p6, .001+rnd(.998), 1
asig   = limit((an+p7*2-1)*100000, -1, 1)
asig   dcblock2 asig
aenv   linsegr 1, .0006, 0
asig   = asig*aenv*p4*.34
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 6                                ; your text. Each letter is eight bits, each bit is a 1 or a 0, and p6 tells how many bits are read in a second
andx   phasor p6/ftlen(210)
asig   table andx, 210, 1
asig   dcblock2 asig*2-1
asig   butterlp asig, 1500+p7*14000
aenv   linsegr 1, .001, 0
asig   = asig*aenv*p4*.32
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 7                                ; the filter space: white noise through one thin slit
ibw    = p6*(.004*(120^p7))
asig   rand .5, .001+rnd(.998), 1
asig   butterbp asig, p6, ibw
asig   butterbp asig, p6, ibw
asig   = tanh(asig*sqrt(16000/ibw)*.8)
aenv   linsegr 0, .0015, 1, .012, 0
asig   = asig*aenv*p4*1.5*limit((900/p6)^.25, .55, 1.6)
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

opcode Grain, aa, iikkii               ; single grains of dust. Each one has its own pitch and its own place
iv, iall, kden, kfr, ispr, iring xin
ktr    dust 1, kden/iall
kp     init .5
kf     init 2000
ken    init 0
kdec   = exp(-1/(kr*(.0007+iring*iring*.16)))
ken    = ken*kdec
if ktr > 0 then
 ken   = random:k(.25, 1)
 kp    = random:k(0, 1)
 kf    = limit(kfr*2^(random:k(-1, 1)*ispr), 60, 15000)
endif
kf     = (kf < 20 ? 2000 : kf)
ax     oscili interp(ken), kf
ax     = ax*.3
aL     = ax*a(sqrt(1-kp))
aR     = ax*a(sqrt(kp))
if iv < iall-1 then
 aM, aN Grain iv+1, iall, kden, kfr, ispr, iring
 aL    = aL+aM
 aR    = aR+aN
endif
       xout aL, aR
endop

instr 8                                ; a cloud of dust. p6, p7: the middle, from and to. p8: how wide, in octaves. p9, p10: grains per second, from and to. p11: how long they ring
kfr    expon p6, p3, p7
kden   expon p9, p3, p10
aU, aV Grain 0, 6, kden, kfr, p8, p11
aenv   linsegr 0, min(.4, p3*.2), 1, .3, 0
kg     = 1/sqrt(1+kden*(.004+p11*p11*.3))  ; many grains are not louder, only denser
aenv   = aenv*a(kg)
aL, aR pan2 tanh(aU*aenv*p4*2.6), 0
gaL    = gaL+aL
gaR    = gaR+aR
aL, aR pan2 tanh(aV*aenv*p4*2.6), 1
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 9                                ; the hum of the wall: the mains, and its odd harmonics
a1     oscili .5, p6
a2     oscili .28, p6*2
a3     oscili .2*p7, p6*3
a4     oscili .16*p7, p6*5
a5     oscili .11*p7*p7, p6*9
a6     oscili .08*p7*p7, p6*15
asig   = a1+a2+a3+a4+a5+a6
aenv   linsegr 0, .004, 1, .006, 0
asig   = asig*aenv*p4*.42
aL, aR pan2 asig, p5
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
