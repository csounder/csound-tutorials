<CsoundSynthesizer>
; A phrase, and the same again: from far away
; Study Room Humpback whales, Dr.B's Csound Instrument Library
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
giSine ftgen 0, 0, 8192, 10, 1
giCos  ftgen 0, 0, 8192, 11, 1
; the large throat: a buzz with many harmonics, three resonances, and a roughness that comes from every second vibration
opcode Throat, a, kkkk
 kf, krough, kpul, kbr xin
 kja   randi .012+krough*.05, 7, 2
 kf    = limit(kf*(1+kja), 18, 12000)
 kmul  = limit(.42+kbr*.3-kf/9000, .12, .8)
 a1    gbuzz .5, kf, int(limit(9000/kf, 1, 40)), 1, kmul, giCos
 asub  oscili krough*.75, kf*.5, giSine
 as3   oscili krough*.4, kf*.3333, giSine
 a1    = a1*(1+asub+as3)
 anz   rand .5
 anz   butterbp anz, limit(kf*2.2, 40, 14000), limit(kf*1.6, 40, 9000)
 a1    = a1+anz*(.05+krough*.45)
 ; pulses: slow ones are knocks, fast ones are a growl
 apu   gbuzz 1, max(.5, kpul), 6, 0, .75, giCos
 kpon  = limit(kpul/2, 0, 1)
 a1    = a1*(1-kpon+kpon*limit(apu*.45, 0, 1.4))
 ab1   butterbp a1, limit(kf*1.05, 60, 12500), limit(60+kf*.5, 60, 6000)
 ab2   butterbp a1, 420, 260
 ab3   butterbp a1, 1250, 700
 ab4   butterbp a1, 2900, 1500
       xout (ab1*1.1+ab2*.75+ab3*.55+ab4*.3)
endop

instr 1                              ; one call. p9 to p13: the pitch, in half-tones away from p7, at the beginning, at a quarter, in the middle, at three quarters, at the end
; p14 roughness, p15 and p16 pulses in a second at the beginning and at the end, p17 what the water lets through (Hz)
kt     line p4, p3, p4+p3
kx     = min(1, kt/p8)*4
kc     = (kx < 1 ? p9+(p10-p9)*kx : (kx < 2 ? p10+(p11-p10)*(kx-1) : (kx < 3 ? p11+(p12-p11)*(kx-2) : p12+(p13-p12)*(kx-3))))
kc     portk kc, p8*.035, p9
kf     = p7*2^(kc/12)
kpul   = p15*(max(.01, p16)/max(.01, p15))^(kx/4)
a1     Throat kf, p14, p15 > 0 ? kpul : 0, .3
ke     = min(1, kt/min(.12, p8*.25))*min(1, max(0, (p8-kt)/min(.45, p8*.4)))
asig   = a1*interp(ke*ke*(3-2*ke))*1.05
asig   tone asig, p17
aL     = asig
aR     = asig
gaL    = gaL+aL*sqrt(limit(2*(1-p6), 0, 1))*p5
gaR    = gaR+aR*sqrt(limit(2*p6, 0, 1))*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.9, 7000
       outs tanh((gaL+awL*0.35)*0.8), tanh((gaR+awR*0.35)*0.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.3 2.6 0 0.7 0.5 82 2.6 -1 1 2 1 -2 0.12 0 0 9000
i 1 0.64 2.6 0 0.103 0.61 82 2.6 -1 1 2 1 -2 0.12 0 0 4500
i 1 1.11 2.6 0 0.056 0.4 82 2.6 -1 1 2 1 -2 0.12 0 0 3420
i 1 3.35 1.7 0 0.7 0.5 130 1.7 -3 -1 2 6 11 0.1 0 0 9000
i 1 3.69 1.7 0 0.103 0.61 130 1.7 -3 -1 2 6 11 0.1 0 0 4500
i 1 4.16 1.7 0 0.056 0.4 130 1.7 -3 -1 2 6 11 0.1 0 0 3420
i 1 5.5 2 0 0.7 0.5 210 2 -4 2 6 3 -5 0.05 0 0 9000
i 1 5.84 2 0 0.103 0.61 210 2 -4 2 6 3 -5 0.05 0 0 4500
i 1 6.31 2 0 0.056 0.4 210 2 -4 2 6 3 -5 0.05 0 0 3420
i 1 7.95 1.5 0 0.7 0.5 620 1.5 -6 3 5 4 -2 0.03 0 0 9000
i 1 8.29 1.5 0 0.103 0.61 620 1.5 -6 3 5 4 -2 0.03 0 0 4500
i 1 8.76 1.5 0 0.056 0.4 620 1.5 -6 3 5 4 -2 0.03 0 0 3420
i 1 10.5 2.6 0 0.411 0.5 82 2.6 -1 1 2 1 -2 0.12 0 0 823.548
i 1 10.993 2.6 0 0.206 0.61 82 2.6 -1 1 2 1 -2 0.12 0 0 411.774
i 1 11.675 2.6 0 0.113 0.4 82 2.6 -1 1 2 1 -2 0.12 0 0 312.948
i 1 12.602 2.6 0 0.059 0.56 82 2.6 -1 1 2 1 -2 0.12 0 0 214.122
i 1 13.55 1.7 0 0.411 0.5 130 1.7 -3 -1 2 6 11 0.1 0 0 823.548
i 1 14.043 1.7 0 0.206 0.61 130 1.7 -3 -1 2 6 11 0.1 0 0 411.774
i 1 14.725 1.7 0 0.113 0.4 130 1.7 -3 -1 2 6 11 0.1 0 0 312.948
i 1 15.652 1.7 0 0.059 0.56 130 1.7 -3 -1 2 6 11 0.1 0 0 214.122
i 1 15.7 2 0 0.411 0.5 210 2 -4 2 6 3 -5 0.05 0 0 823.548
i 1 16.193 2 0 0.206 0.61 210 2 -4 2 6 3 -5 0.05 0 0 411.774
i 1 16.875 2 0 0.113 0.4 210 2 -4 2 6 3 -5 0.05 0 0 312.948
i 1 17.803 2 0 0.059 0.56 210 2 -4 2 6 3 -5 0.05 0 0 214.122
i 1 18.15 1.5 0 0.411 0.5 620 1.5 -6 3 5 4 -2 0.03 0 0 823.548
i 1 18.643 1.5 0 0.206 0.61 620 1.5 -6 3 5 4 -2 0.03 0 0 411.774
i 1 19.325 1.5 0 0.113 0.4 620 1.5 -6 3 5 4 -2 0.03 0 0 312.948
i 1 20.253 1.5 0 0.059 0.56 620 1.5 -6 3 5 4 -2 0.03 0 0 214.122
i 90 0 21
e
</CsScore>
</CsoundSynthesizer>
