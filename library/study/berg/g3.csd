<CsoundSynthesizer>
; One tone, B, grows for eight seconds
; Study Room Alban Berg, Dr.B's Csound Instrument Library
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
instr 1                              ; one player: p4 pitch, p5 color (0 soft .. 1 brassy), p6 place, p7 loudness at the end, p8 how much it grows
kup   linseg 0, p3-.12, 1, .12, 1
kamp  = p7*ampdb(-p8*(1-kup))*linseg:k(0, .5, 1, p3-.62, 1, .12, 0)
kvib  = 1+.004*linseg:k(0, 1, 1, 1, 1)*oscili:k(1, 5.1+p6)
asig  = vco2(.5, p4*kvib)+vco2(.3, p4*kvib*1.003, 2, .4)
kcut  = p9*(p10/p9)^kup
asig  = butterlp(tone(asig, kcut), kcut*2)
gaL   = gaL+asig*kamp*cos(p6*1.57)
gaR   = gaR+asig*kamp*sin(p6*1.57)
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.8, 7000
       outs tanh((gaL+awL*0.22)*1.1), tanh((gaR+awR*0.22)*1.1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.10 8.00 246.940 0 0.30 0.3 5 1600 1600
i 1 1.60 6.50 123.470 0 0.40 0.26 5 1600 1600
i 1 3.10 5.00 493.880 0 0.50 0.14 5 1600 1600
i 1 4.60 3.50 61.735 0 0.60 0.3 5 1600 1600
i 1 6.10 2.00 987.760 0 0.70 0.07 5 1600 1600
i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
