/* FrankenSounds and SoniMorfs: the instruments. Dr.B & Dr.C, January 2027 */
export const ORC=`instr 1                              ; one bit of tape. p4 which sound, p5 how loud, p6 how fast (below zero: backward), p7 left to right, p8 begin there (seconds)
aph    line p11, p3, p11+p3          ; p11 is the time that is already over, p12 the whole length of the bit
apos   = p8+aph*p6
asig   table3 apos*44100, p4
ain    = sin(1.5708*limit(aph/p9, 0, 1))         ; the splice: the knife cuts at an angle, so one bit goes while the next one comes
aout   = sin(1.5708*limit((p12-aph)/p10, 0, 1))
if p13 > 0 then                      ; a filter with two positions, more there was not
 asig  butterhp asig, 1800
elseif p13 < 0 then
 asig  butterlp asig, 700
endif
asig   = asig*ain*aout*p5
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; 1957: one tape recorder. p6 its speed, p8 where the stroke is, p9 how much tape there is, p10 1 = backward, toward the stroke
aph    line p11, p3, p11+p3
ats    = (p10 == 1 ? p12-aph : aph)*p6
aw     wrap ats, 0, p9               ; a tape loop: when it is over, it begins again
awow   = .0005*poscil:a(1, .7)+.00012*poscil:a(1, 6.3)
asig   table3 (p8+aw+awow)*44100, p4
aspl   = limit(aw*120, 0, 1)*limit((p9-aw)*120, 0, 1)
asig   = asig*aspl
kx     line p11/p12, p3, (p11+p3)/p12
kx     = (p10 == 1 ? kx : 1-kx)
asig   butterhp asig, p13
asig   butterlp asig, p14
asig   = tanh(asig*p5*2.2)*.5*a(sin(1.5708*limit(kx, 0, 1)))
asig   = asig+butterlp:a(rand:a(.0011), 7000)*a(limit(kx*6, 0, 1))   ; every machine adds its breath
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; 2027: from one sound into the next. p4 p5 the two sounds, p6 to p7 the way through the first one, p8 to p9 through the second one
kt     line p11, p3, p11+p3
kx     = limit(kt/p12, 0, 1)
kpi    = semitone(p13+(p14-p13)*kx)
atA    = interp(p6+(p7-p6)*kx)
atB    = interp(p8+(p9-p8)*kx)
a1     mincer atA, p15, kpi, p4, 1, 2048, 8      ; time and pitch have nothing to do with each other any more
a2     mincer atB, p16, kpi, p5, 1, 2048, 8
f1     pvsanal a1, 2048, 512, 2048, 1
f2     pvsanal a2, 2048, 512, 2048, 1
km     = kx*kx*(3-2*kx)
fm     pvsmorph f1, f2, km, km       ; loudness goes to loudness, and frequency to frequency
fb     pvsblur fm, p17, 2
asig   pvsynth fb
if p18 > .01 then                    ; the same once more, an octave lower
 fd    pvscale fb, .5
 asig  = asig+pvsynth(fd)*p18
endif
kout   = limit((p12-kt)/.3, 0, 1)
kin    = limit((kt-.06)/.3, 0, 1)
asig   = asig*interp(sin(1.5708*kin)*sin(1.5708*kout))
asig   = tanh(asig*p10)*.7
ad     vdelay3 asig, a(14+9*poscil:k(1, .13)), 40
kpan   = .5+(p19+(p20-p19)*kx-.5)
aL, aR pan2 asig, kpan
aL2, aR2 pan2 ad, 1-kpan
gaL    = gaL+aL*.8+aL2*.5
gaR    = gaR+aR*.8+aR2*.5
endin`;
