<CsoundSynthesizer>
; Beta
; Study Room Carlos, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 0, 0, 16384, 10, 1
giOrg  ftgen 0, 0, 16384, 10, 1, .6, .42, .3, .2, .15, .1, .08, .05, .04
opcode Stand, k, kkii
 kx, ky, ihz, iph xin
 k1    = abs(cos(6.28318*ihz*(kx*7.3)/343+iph))
 k2    = abs(cos(6.28318*ihz*(ky*5.1)/343+iph*1.7))
       xout .05+.95*k1*k2
endop

instr 1                              ; one stroke on a string, with the pedal down. p9 how hard, 0 to 1
kt     line p4, p3, p4+p3
ih     = 1.1+1.3*(p7/500)^.6
ke     = exp(-kt*ih)*min(1, kt*500+.1)*min(1, max(0, (p8-kt)*6))
a1     oscili .5, p7, giSine
a2     oscili .3*exp(-kt*ih*.6), p7*2.0006, giSine
a3     oscili (.1+.25*p9)*exp(-kt*ih), p7*3.002, giSine
a4     oscili (.04+.2*p9)*exp(-kt*ih*1.6), min(15000, p7*4.005), giSine
an     rand .35*p9+.05, 2
an     butterlp an, 900+3000*p9
a1     = (a1+a2+a3+a4+an*exp(-kt*110))*interp(ke)*.85
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; a string that is bowed, without vibrato
kt     line p4, p3, p4+p3
ke     = min(1, kt*9)*min(1, max(0, (p8-kt)*7))
kjt    randi .0006, 5, rnd(1)
a0     vco2 .55, p7*(1+kjt), 0
a2     vco2 .3, p7*(1.0007-kjt), 0
a1     butterlp a0+a2, 900+p7*3*ke
a1     butterhp a1, p7*.6
a1     = a1*interp(ke)*.75
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; a pipe with ten partials, so that one can hear whether it is in tune
kt     line p4, p3, p4+p3
ke     = min(1, kt*30)*min(1, max(0, (p8-kt)*8))*(.45+.55*exp(-kt*1.4))
a1     oscili .5, p7, giOrg
a1     butterlp a1, 5200
a1     = a1*interp(ke)*.75
aL     = a1*sqrt(1-p6)*1.41*p5
aR     = a1*sqrt(p6)*1.41*p5
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.82, 7000
       outs tanh((gaL+awL*0.25)*1), tanh((gaR+awR*0.25)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 4 0 0.26 0 0.42 0.5 261.6256 0.26
i 4 0.24 0.26 0 0.42 0.5 271.4521 0.26
i 4 0.48 0.26 0 0.42 0.5 281.6477 0.26
i 4 0.72 0.26 0 0.42 0.5 292.2263 0.26
i 4 0.96 0.26 0 0.42 0.5 303.2022 0.26
i 4 1.2 0.26 0 0.42 0.5 314.5903 0.26
i 4 1.44 0.26 0 0.42 0.5 326.4062 0.26
i 4 1.68 0.26 0 0.42 0.5 338.6659 0.26
i 4 1.92 0.26 0 0.42 0.5 351.3860 0.26
i 4 2.16 0.26 0 0.42 0.5 364.5839 0.26
i 4 2.4 0.26 0 0.42 0.5 378.2776 0.26
i 4 2.64 0.26 0 0.42 0.5 392.4855 0.26
i 4 2.88 0.26 0 0.42 0.5 407.2271 0.26
i 4 3.12 0.26 0 0.42 0.5 422.5224 0.26
i 4 3.36 0.26 0 0.42 0.5 438.3921 0.26
i 4 3.6 0.26 0 0.42 0.5 454.8579 0.26
i 4 3.84 0.26 0 0.42 0.5 471.9422 0.26
i 4 4.08 0.26 0 0.42 0.5 489.6681 0.26
i 4 4.32 0.26 0 0.42 0.5 508.0599 0.26
i 4 4.56 0.26 0 0.42 0.5 527.1424 0.26
i 4 5.1 2.4 0 0.34 0.35 261.6256 2.4
i 4 5.1 2.4 0 0.34 0.5 326.4062 2.4
i 4 5.1 2.4 0 0.34 0.65 392.4855 2.4
i 4 7.7 2.4 0 0.34 0.35 261.6256 2.4
i 4 7.7 2.4 0 0.34 0.5 314.5903 2.4
i 4 7.7 2.4 0 0.34 0.65 392.4855 2.4
i 90 0 11.5
e
</CsScore>
</CsoundSynthesizer>
