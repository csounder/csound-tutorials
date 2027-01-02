<CsoundSynthesizer>
; A single drop, now and then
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
       outs tanh((gaL+awL*0.35)*1.3), tanh((gaR+awR*0.35)*1.3)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.3 .3 1 .5 .5 0
i 1 2.1 .3 1 .5 .5 0
i 1 3.9 .3 1 .5 .5 0
i 1 5.7 .3 1 .5 .5 0
i 90 0 9
e
</CsScore>
</CsoundSynthesizer>
