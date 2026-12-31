<CsoundSynthesizer>
; Untitled
; Session 8: A band of half steps. The vocabulary: Penderecki. The voicing: as it was thought. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | whole steps | 6 half steps | 8 half steps | 7 half steps |
; | whole steps | 7 half steps | 7 half steps | C |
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
i 11 0 5.191 73 0.494 0.558
i 11 0 5.191 75 0.494 0.568
i 11 0 5.191 77 0.494 0.579
i 11 0 5.191 79 0.494 0.589
i 11 0 5.191 81 0.494 0.6
i 11 0 5.191 83 0.494 0.611
i 11 5.217 5.191 73 0.494 0.558
i 11 5.217 5.191 74 0.494 0.563
i 11 5.217 5.191 75 0.494 0.568
i 11 5.217 5.191 76 0.494 0.574
i 11 5.217 5.191 97 0.494 0.684
i 11 5.217 5.191 99 0.494 0.695
i 11 10.435 5.191 62 0.494 0.5
i 11 10.435 5.191 63 0.494 0.505
i 11 10.435 5.191 64 0.494 0.511
i 11 10.435 5.191 65 0.494 0.516
i 11 10.435 5.191 66 0.494 0.521
i 11 10.435 5.191 67 0.494 0.526
i 11 10.435 5.191 86 0.494 0.626
i 11 10.435 5.191 87 0.494 0.632
i 11 15.652 5.191 58 0.494 0.479
i 11 15.652 5.191 59 0.494 0.484
i 11 15.652 5.191 60 0.494 0.489
i 11 15.652 5.191 61 0.494 0.495
i 11 15.652 5.191 82 0.494 0.605
i 11 20.87 5.191 70 0.494 0.542
i 11 20.87 5.191 72 0.494 0.553
i 11 20.87 5.191 74 0.494 0.563
i 11 26.087 5.191 59 0.494 0.484
i 11 26.087 5.191 60 0.494 0.489
i 11 26.087 5.191 61 0.494 0.495
i 11 26.087 5.191 62 0.494 0.5
i 11 26.087 5.191 63 0.494 0.505
i 11 26.087 5.191 64 0.494 0.511
i 11 26.087 5.191 65 0.494 0.516
i 11 31.304 5.191 65 0.494 0.516
i 11 31.304 5.191 66 0.494 0.521
i 11 31.304 5.191 67 0.494 0.526
i 11 31.304 5.191 68 0.494 0.532
i 11 31.304 5.191 69 0.494 0.537
i 11 31.304 5.191 70 0.494 0.542
i 11 31.304 5.191 71 0.494 0.547
i 11 36.522 5.191 64 0.494 0.511
i 11 36.522 5.191 72 0.494 0.553

; ---- the chords, lower staff
i 11 15.652 5.191 57 0.494 0.474
i 11 36.522 5.191 55 0.494 0.463
i 11 36.522 5.191 36 0.494 0.363

i 90 0 45.94   ; the room
e
</CsScore>
</CsoundSynthesizer>
