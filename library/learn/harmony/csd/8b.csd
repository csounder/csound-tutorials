<CsoundSynthesizer>
; Untitled
; Session 8: Two chords at once. The vocabulary: Igor Stravinsky. The voicing: as it was thought. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | F# + E | F# + E | Eb + G | Eb + G |
; | F# + E | F# + E | Eb + G | F# + E |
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
i 11 0 3.04 59 0.494 0.484
i 11 0 3.04 66 0.494 0.521
i 11 0 3.04 70 0.494 0.542
i 11 0 3.04 73 0.494 0.558
i 11 3 3.04 59 0.494 0.484
i 11 3 3.04 66 0.494 0.521
i 11 3 3.04 70 0.494 0.542
i 11 3 3.04 73 0.494 0.558
i 11 6 3.04 63 0.494 0.505
i 11 6 3.04 67 0.494 0.526
i 11 6 3.04 70 0.494 0.542
i 11 9 3.04 63 0.494 0.505
i 11 9 3.04 67 0.494 0.526
i 11 9 3.04 70 0.494 0.542
i 11 12 3.04 59 0.494 0.484
i 11 12 3.04 66 0.494 0.521
i 11 12 3.04 70 0.494 0.542
i 11 12 3.04 73 0.494 0.558
i 11 15 3.04 59 0.494 0.484
i 11 15 3.04 66 0.494 0.521
i 11 15 3.04 70 0.494 0.542
i 11 15 3.04 73 0.494 0.558
i 11 18 3.04 63 0.494 0.505
i 11 18 3.04 67 0.494 0.526
i 11 18 3.04 70 0.494 0.542
i 11 21 3.04 59 0.494 0.484
i 11 21 3.04 66 0.494 0.521
i 11 21 3.04 70 0.494 0.542
i 11 21 3.04 73 0.494 0.558

; ---- the chords, lower staff
i 11 0 3.04 52 0.494 0.447
i 11 0 3.04 56 0.494 0.468
i 11 3 3.04 52 0.494 0.447
i 11 3 3.04 56 0.494 0.468
i 11 6 3.04 43 0.494 0.4
i 11 6 3.04 47 0.494 0.421
i 11 6 3.04 50 0.494 0.437
i 11 9 3.04 43 0.494 0.4
i 11 9 3.04 47 0.494 0.421
i 11 9 3.04 50 0.494 0.437
i 11 12 3.04 52 0.494 0.447
i 11 12 3.04 56 0.494 0.468
i 11 15 3.04 52 0.494 0.447
i 11 15 3.04 56 0.494 0.468
i 11 18 3.04 43 0.494 0.4
i 11 18 3.04 47 0.494 0.421
i 11 18 3.04 50 0.494 0.437
i 11 21 3.04 52 0.494 0.447
i 11 21 3.04 56 0.494 0.468

i 90 0 28.20   ; the room
e
</CsScore>
</CsoundSynthesizer>
