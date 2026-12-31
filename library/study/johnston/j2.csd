<CsoundSynthesizer>
; pure thirds
; Study Room Johnston, Dr.B's Csound Instrument Library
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
i 3 0 0.832 0 0.31 0.62 293.9966 0.832
i 3 0 0.824 0 0.223 0.3 195.9977 0.824
i 3 0 0.824 0 0.167 0.42 244.9971 0.824
i 3 0 0.824 0 0.167 0.78 293.9966 0.824
i 3 0.8 1.664 0 0.31 0.62 391.9954 1.664
i 3 0.8 1.648 0 0.223 0.3 195.9977 1.648
i 3 0.8 1.648 0 0.167 0.42 293.9966 1.648
i 3 0.8 1.648 0 0.167 0.78 244.9971 1.648
i 3 2.4 0.832 0 0.31 0.62 440.9949 0.832
i 3 2.4 0.824 0 0.223 0.3 195.9977 0.824
i 3 2.4 0.824 0 0.167 0.42 293.9966 0.824
i 3 2.4 0.824 0 0.167 0.78 244.9971 0.824
i 3 3.2 1.664 0 0.31 0.62 489.9943 1.664
i 3 3.2 1.648 0 0.223 0.3 163.3314 1.648
i 3 3.2 1.648 0 0.167 0.42 195.9977 1.648
i 3 3.2 1.648 0 0.167 0.78 293.9966 1.648
i 3 4.8 0.832 0 0.31 0.62 440.9949 0.832
i 3 4.8 0.824 0 0.223 0.3 163.3314 0.824
i 3 4.8 0.824 0 0.167 0.42 195.9977 0.824
i 3 4.8 0.824 0 0.167 0.78 293.9966 0.824
i 3 5.6 1.664 0 0.31 0.62 587.9932 1.664
i 3 5.6 1.648 0 0.223 0.3 195.9977 1.648
i 3 5.6 1.648 0 0.167 0.42 244.9971 1.648
i 3 5.6 1.648 0 0.167 0.78 391.9954 1.648
i 3 7.2 0.832 0 0.31 0.62 489.9943 0.832
i 3 7.2 0.824 0 0.223 0.3 195.9977 0.824
i 3 7.2 0.824 0 0.167 0.42 352.7959 0.824
i 3 7.2 0.824 0 0.167 0.78 293.9966 0.824
i 3 8 2.496 0 0.31 0.62 653.3257 2.496
i 3 8 2.472 0 0.223 0.3 130.6651 2.472
i 3 8 2.472 0 0.167 0.42 195.9977 2.472
i 3 8 2.472 0 0.167 0.78 261.3303 2.472
i 90 0 11.5
e
</CsScore>
</CsoundSynthesizer>
