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
       outs tanh((gaL+awL*0.22)*1.15), tanh((gaR+awR*0.22)*1.15)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 0.10 8.00 246.545 0 0.10 .16 5 700 700
i 1 0.95 7.15 246.940 0 0.60 .16 5 960 960
i 1 1.80 6.30 247.335 0 0.20 .16 5 1220 1220
i 1 2.65 5.45 246.150 0 0.70 .16 5 1480 1480
i 1 3.50 4.60 246.940 0 0.30 .16 5 1740 1740
i 1 4.35 3.75 247.730 0 0.80 .16 5 2000 2000
i 1 5.20 2.90 246.545 0 0.40 .16 5 2260 2260
i 1 6.05 2.05 246.940 0 0.90 .16 5 2520 2520
i 1 6.90 1.20 247.335 0 0.50 .16 5 2780 2780
i 90 0 10
e
</CsScore>
</CsoundSynthesizer>
