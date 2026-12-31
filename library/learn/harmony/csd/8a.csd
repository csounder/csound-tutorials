<CsoundSynthesizer>
; Untitled
; Session 8: A band of half steps. The vocabulary: Penderecki. The voicing: as it was thought. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | Cm | Bm(maj7) | Bb (016) | Ebm |
; | Abm | Gm | Cm(maj7) | C |
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkRoom init 0.25
gkVol  init 1
gaL    init 0
gaR    init 0

giSF   sfload "sf_GrandPiano.sf2"
       sfpassign 0, giSF

instr 11                             ; a grand piano, recorded
aenv  = linseg:a(0, .0012, 1, max(p3-0.12-.0013, .001), 1, 0.12, 0)
ihz   = cpsmidinn(p4)
a1, a2 sfplay3 int(20+105*p5), int(p4+.5), .55*p5, cpsmidinn(p4)/cpsmidinn(int(p4+.5)), 0, 0
asig  = (a1+a2)/32768*aenv*1.5
asig  = asig*1.7
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, 0.82, 8500
       outs tanh((gaL+awL*gkRoom)*gkVol*.8), tanh((gaR+awR*gkRoom)*gkVol*.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
; ---- the chords, upper staff
i 11 0 5.191 63 0.698 0.505
i 11 0 5.191 72 0.698 0.553
i 11 5.217 5.191 58 0.698 0.479
i 11 5.217 5.191 62 0.698 0.5
i 11 5.217 5.191 71 0.698 0.547
i 11 10.435 5.191 59 0.698 0.484
i 11 10.435 5.191 70 0.698 0.542
i 11 15.652 5.191 58 0.698 0.479
i 11 15.652 5.191 66 0.698 0.521
i 11 20.87 5.191 59 0.698 0.484
i 11 20.87 5.191 68 0.698 0.532
i 11 26.087 5.191 58 0.698 0.479
i 11 26.087 5.191 67 0.698 0.526
i 11 31.304 5.191 60 0.698 0.489
i 11 31.304 5.191 67 0.698 0.526
i 11 36.522 5.191 64 0.698 0.511

; ---- the chords, lower staff
i 11 0 5.191 55 0.698 0.463
i 11 0 5.191 36 0.698 0.363
i 11 5.217 5.191 54 0.698 0.458
i 11 5.217 5.191 35 0.698 0.358
i 11 10.435 5.191 52 0.698 0.447
i 11 10.435 5.191 34 0.698 0.353
i 11 15.652 5.191 51 0.698 0.442
i 11 15.652 5.191 39 0.698 0.379
i 11 20.87 5.191 51 0.698 0.442
i 11 20.87 5.191 44 0.698 0.405
i 11 26.087 5.191 50 0.698 0.437
i 11 26.087 5.191 43 0.698 0.4
i 11 31.304 5.191 47 0.698 0.421
i 11 31.304 5.191 51 0.698 0.442
i 11 31.304 5.191 36 0.698 0.363
i 11 36.522 5.191 48 0.698 0.426
i 11 36.522 5.191 55 0.698 0.463
i 11 36.522 5.191 36 0.698 0.363

i 90 0 45.94   ; the room
e
</CsScore>
</CsoundSynthesizer>
