<CsoundSynthesizer>
; The same drop at many speeds: a melody
; Study Room Before the Synthesizer, Dr.B's Csound Instrument Library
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
instr 1                              ; one drop, and the speed of the tape. p4: speed, p5: loudness, p6: left to right, p7: 1 = backward
iv     = p4
it     = .22/iv
p3     = it+.02
ku     line 0, it, 1
ku     = (p7 > 0 ? 1-ku : ku)
kf     = iv*(420+900*limit((ku-.12)*1.6, 0, 1)^1.6)
ka     = (ku < .12 ? .12*exp(-ku*60) : exp(-(ku-.12)*5.5))*limit((1-ku)*12, 0, 1)
an     pinker
an     butterbp an, 2500*iv, 1800*iv
as     poscil ka*limit((ku-.1)*60, 0, 1), kf
asig   = (as+an*.5*exp(-ku*45))*p5*linseg(0, .002, 1, it, 1, .002, 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.3)*1.1), tanh((gaR+awR*0.3)*1.1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.30 .3 1.0000 .5 0.3 0
i 1 0.63 .3 1.1225 .5 0.7 0
i 1 0.96 .3 1.2599 .5 0.3 0
i 1 1.29 .3 1.4983 .5 0.7 0
i 1 1.62 .3 1.6818 .5 0.3 0
i 1 1.95 .3 2.0000 .5 0.7 0
i 1 2.28 .3 2.2449 .5 0.3 0
i 1 2.61 .3 2.5198 .5 0.7 0
i 1 2.94 .3 2.0000 .5 0.3 0
i 1 3.27 .3 1.6818 .5 0.7 0
i 1 3.60 .3 1.4983 .5 0.3 0
i 1 3.93 .3 1.2599 .5 0.7 0
i 1 4.26 .3 1.1225 .5 0.3 0
i 1 4.59 .3 1.0000 .5 0.7 0
i 1 4.92 .3 0.8409 .5 0.3 0
i 1 5.25 .3 0.7492 .5 0.7 0
i 1 5.58 .3 1.6818 .5 0.3 0
i 1 5.91 .3 2.0000 .5 0.7 0
i 1 6.24 .3 2.2449 .5 0.3 0
i 1 6.57 .3 2.5198 .5 0.7 0
i 1 6.90 .3 2.0000 .5 0.3 0
i 1 7.23 .3 1.6818 .5 0.7 0
i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
