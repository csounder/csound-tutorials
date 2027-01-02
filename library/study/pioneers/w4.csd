<CsoundSynthesizer>
; The drop, very slowly and backward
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
awL, awR reverbsc gaL, gaR, 0.88, 7000
       outs tanh((gaL+awL*0.5)*1.2), tanh((gaR+awR*0.5)*1.2)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.2 3 0.14 .7 0.3 1
i 1 2.2 3 0.105 .7 0.7 1
i 1 4.6 3 0.18 .7 0.5 1
i 1 6.2 3 0.12 .7 0.4 1
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
