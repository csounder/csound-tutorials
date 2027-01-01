/* Rock Music: one stone, one sound. All layers are made of the same twelve tones, the tones of the stone. Dr.B & Dr.C, December 31, 2026 */
export const ORC=`; table 200: the twelve tones of the stone, in Hz. Table 201: how loud each of them is
; tables 101 to 107: how much of each layer one sees, 111 to 117: where it stands, 120: how near the eye is
giFib  ftgen 202, 0, -34, -2, 1,1,1,0,1,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0

opcode Look, kkk, iii                  ; what does the eye see now? p4: where the piece begins, p5: how long it is. 0: the hand leads
iL, ioff, itot xin
if itot > 0 then
 kx    = (timeinsts()+ioff)/itot
 klev  tablei kx, 100+iL, 1
 kpan  tablei kx, 110+iL, 1
 knear tablei kx, 120, 1
else
 klev  chnget sprintf("l%d", iL)
 kpan  chnget sprintf("p%d", iL)
 knear chnget "near"
endif
klev   portk klev, .12
kpan   portk kpan, .12
knear  portk knear, .12
       xout klev, kpan, knear
endop

opcode Tone, i, i                      ; one of the twelve tones
indx xin
       xout tab_i(indx, 200)
endop

opcode Ring, a, aiiii                  ; the stone is struck, and some of its tones ring. iq: how long
ain, indx, iend, iq, itr xin
a1     mode ain, min(15000, Tone(indx)*itr), iq*(1+indx*.25)
a1     = a1*tab_i(indx, 201)
if indx < iend then
 a2    Ring ain, indx+1, iend, iq, itr
 a1    = a1+a2
endif
       xout a1
endop

opcode Bowed, a, iik                   ; and here it is rubbed, for ever: every tone breathes by itself
indx, iend, kbright xin
kam    randomi .15, 1, .11+indx*.06, 3
a1     oscili kam, Tone(indx)*.5
a2     oscili kam*.7, Tone(indx)*.5013
a1     = (a1+a2)*tab_i(indx, 201)/(1+indx*(1-kbright)*2.2)
if indx < iend then
 a3    Bowed indx+1, iend, kbright
 a1    = a1+a3
endif
       xout a1
endop

opcode Bumps, a, iik                   ; six bumps, and each one has its own tone and its own time
indx, iend, krate xin
atr    dust .9, krate/(iend-indx+1)*(.7+indx*.1)
a1     mode atr, Tone(indx*2%12)*2, 46
a1     = a1*(.6+.4*tab_i(indx*2%12, 201))
if indx < iend then
 a2    Bumps indx+1, iend, krate
 a1    = a1+a2
endif
       xout a1
endop

instr 1                                ; the whole stone, from far away
kl, kp, kn Look 1, p4, p5
asig   Bowed 0, 6, kn
asig   butterlp asig, 350+3600*kn
asig   = asig*kl*.26*linsegr:a(0, .5, 1, .5, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                                ; the rough side: noise, and it scratches
kl, kp, kn Look 2, p4, p5
knz    randomh 0, 1, 24+30*kn
ano    rand .5, 2
ano    = ano*a(portk(knz*knz, .006))
a1     reson ano, Tone(2), Tone(2)*.12, 1
a2     reson ano, Tone(4), Tone(4)*.1, 1
a3     reson ano, Tone(6), Tone(6)*.1, 1
a4     reson ano, Tone(9), Tone(9)*.12, 1
asig   = tanh((a1+a2*.9+a3*.8+a4*.7)*kl*4)*.8*linsegr:a(0, .1, 1, .2, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                                ; the white line: one single tone at a time, and it walks along
kl, kp, kn Look 3, p4, p5
kwalk  oscili 3.4, .043
kix    = int(5.5+kwalk)
kfr    tab kix, 200
kfr    portk kfr, .09, i(kfr)
a1     oscili .5, kfr*2
a2     oscili .12, kfr*4.003
a3     oscili .2, kfr*2.004
asig   = (a1+a2+a3)*kl*.17*linsegr:a(0, .3, 1, .4, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                                ; the hole: air, deep inside, and sometimes a drop
kl, kp, kn Look 4, p4, p5
ano    rand .3, 2
kbr    = .5+.5*lfo:k(1, .16)
ano    butterlp ano*a(.25+kbr*.75), 900
a1     Ring ano, 0, 2, 60, .5
atr    dust 1, .7
a2     Ring atr, 1, 5, 90, 1
adl    delay a2, .31
a3     Ring butterlp:a(a2, 1800)*.02, 0, 3, 200, .5
asig   = tanh(a1*.05+(a2+adl*.5)*.16+a3*.1)*kl*.68*linsegr:a(0, .3, 1, .6, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 5                                ; the warts: small, irregular, everywhere
kl, kp, kn Look 5, p4, p5
asig   Bumps 0, 5, 4+14*kn
asig   = tanh(asig*1.3)*kl*.9*linsegr:a(0, .05, 1, .3, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 6                                ; the notch: one strikes the stone, with the gaps 1, 1, 2, 3, 5, 8
kl, kp, kn Look 6, p4, p5
ktk    metro 6.5
kct    init -1
kct    = (ktk == 1 ? (kct+1)%34 : kct)
khit   = (ktk == 1 && tab:k(max(0, kct), 202) == 1 ? 1 : 0)
atr    = a(khit)
asig   Ring atr, 0, 9, 34, 1
anz    rand .3, 2
aclk   = anz*a(portk(khit*12, .004))
asig   = tanh(asig*.026+butterhp:a(aclk, 2500)*.25)*kl*1.5*linsegr:a(0, .01, 1, .3, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 7                                ; where it shines: the highest tones, and they twinkle
kl, kp, kn Look 7, p4, p5
k1     randomh 0, 1, 7.1
k2     randomh 0, 1, 9.3
k3     randomh 0, 1, 11.7
a1     oscili a(portk(k1^3, .05)), Tone(8)*2
a2     oscili a(portk(k2^3, .05)), Tone(9)*2
a3     oscili a(portk(k3^3, .05)), Tone(11)*2
a4     oscili .1, Tone(7)*2.001
asig   = (a1+a2*.8+a3*.6+a4)*kl*.18*linsegr:a(0, .3, 1, .5, 0)
aL, aR pan2 asig, kp
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
