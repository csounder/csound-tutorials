<CsoundSynthesizer>
; A verse, and the same again: everything is a minor third lower
; Study Room Birds, Dr.B's Csound Instrument Library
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

instr 1                              ; one syllable. p9 to p13: the pitch in half-tones away from p7, at five places
; p14 trills in a second, p15 how wide (half-tones), p16 the second voice of the syrinx, so many half-tones away (0: silent), p17 roughness, p18 harmonics
kt     line p4, p3, p4+p3
kx     = min(1, kt/p8)*4
kc     = (kx < 1 ? p9+(p10-p9)*kx : (kx < 2 ? p10+(p11-p10)*(kx-1) : (kx < 3 ? p11+(p12-p11)*(kx-2) : p12+(p13-p12)*(kx-3))))
ktr    oscili p15, p14, giSine
kf     = min(15000, p7*2^((kc+ktr)/12))
a1     oscili .5, kf, giSine
a2     oscili .5*p18, min(16000, kf*2), giSine
a3     oscili .25*p18, min(17000, kf*3), giSine
arg    rand p17
arg    butterlp arg, 900
a1     = (a1+a2+a3)*(1+arg*3)
if p16 != 0 then
 ab    oscili .42, min(15000, kf*2^(p16/12)), giSine
 a1    = a1*.8+ab
endif
ke     = min(1, kt/min(.02, p8*.25))*min(1, max(0, (p8-kt)/min(.05, p8*.4)))
kam    = 1-min(.6, p14*.02)*(p15 > 0 ? .5+.5*oscili:k(1, p14, giSine, .25) : 0)
asig   = a1*interp(ke*ke*(3-2*ke)*kam)*.42
asig   tone asig, p19 > 0 ? p19 : 16000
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
i 1 0.3 0.22 0 0.7 0.5 2300 0.22 0 0 0 0 0 0 0 0 0 0.1 16000
i 1 0.62 0.2 0 0.7 0.5 2900 0.2 -5 0 3 1 -3 0 0 0 0 0.1 16000
i 1 0.92 0.3 0 0.7 0.5 2050 0.3 4 2 0 -3 -6 0 0 0 0 0.1 16000
i 1 1.32 0.45 0 0.7 0.5 2600 0.45 0 0 0 0 -1 16 1.2 0 0 0.1 16000
i 1 1.89 0.16 0 0.7 0.5 3400 0.16 -7 0 5 0 -4 0 0 0 0 0.1 16000
i 1 2.15 0.5 0 0.7 0.5 1750 0.5 0 0.4 0 0 -2 0 0 0 0 0.1 16000
i 1 4 0.22 0 0.7 0.5 1934.062 0.22 0 0 0 0 0 0 0 0 0 0.1 16000
i 1 4.32 0.2 0 0.7 0.5 2438.6 0.2 -5 0 3 1 -3 0 0 0 0 0.1 16000
i 1 4.62 0.3 0 0.7 0.5 1723.838 0.3 4 2 0 -3 -6 0 0 0 0 0.1 16000
i 1 5.02 0.45 0 0.7 0.5 2186.331 0.45 0 0 0 0 -1 16 1.2 0 0 0.1 16000
i 1 5.59 0.16 0 0.7 0.5 2859.048 0.16 -7 0 5 0 -4 0 0 0 0 0.1 16000
i 1 5.85 0.5 0 0.7 0.5 1471.569 0.5 0 0.4 0 0 -2 0 0 0 0 0.1 16000
i 90 0 8.5
e
</CsScore>
</CsoundSynthesizer>
