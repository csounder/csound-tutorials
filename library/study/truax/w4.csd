<CsoundSynthesizer>
; A loop
; Study Room Barry Truax, Dr.B's Csound Instrument Library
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
giBird ftgen 1, 0, 0, 1, "bird.wav", 0, 0, 1
giWin  ftgen 2, 0, 4097, 20, 2
instr 1                              ; p4 speed: 1 as it was, .25 a tape at a quarter of the speed
a1     tablei line:a(0, p3, p3*p4*sr), 1
a1     = a1*linseg:a(0, .02, 1, p3-.12, 1, .1, 0)*p5
gaL    = gaL+a1
gaR    = gaR+a1
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.7, 7000
       outs tanh((gaL+awL*0.08)*1), tanh((gaR+awR*0.08)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.0 1.2 1 .22
i 1 1.2 1.2 1 .22
i 1 2.4 1.2 1 .22
i 1 3.6 1.2 1 .22
i 1 4.8 1.2 1 .22
i 1 6.0 1.2 1 .22
i 1 7.2 1.2 1 .22
i 1 8.4 1.2 1 .22
i 1 9.6 1.2 1 .22
i 1 10.8 1.2 1 .22
i 1 12.0 1.2 1 .22
i 1 13.2 1.2 1 .22
i 90 0 15.5
e
</CsScore>
</CsoundSynthesizer>
