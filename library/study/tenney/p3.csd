<CsoundSynthesizer>
; Two tones, thirty hertz apart
; Study Room Tenney, Dr.B's Csound Instrument Library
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
instr 3                              ; a tone like an organ, with soft overtones. p9 seconds to come, p10 the pitch at the end, as a multiple of p7
kt     line p4, p3, p4+p3
ke     = min(1, kt/p9)*min(1, max(0, (p8-kt)/min(p9, 2)))
kf     = p7*(1+(p10-1)*min(1, kt/p8))
a1     oscili .5, kf, giSine
a2     oscili .24, kf*2, giSine
a3     oscili .13, kf*3, giSine
a4     oscili .07, kf*4, giSine
a5     oscili .05, kf*5, giSine
a1     = (a1+a2+a3+a4+a5)*interp(ke*ke*(3-2*ke))*.4
aL     = a1*sqrt(1-p6)*1.41
aR     = a1*sqrt(p6)*1.41
gaL    = gaL+aL*p5
gaR    = gaR+aR*p5
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.15)*1), tanh((gaR+awR*0.15)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 3 0 7 0 0.42 .4 220 7 .4 1
i 3 0 7 0 0.42 .6 250 7 .4 1
i 90 0 8
e
</CsScore>
</CsoundSynthesizer>
