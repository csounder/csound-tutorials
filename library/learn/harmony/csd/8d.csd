<CsoundSynthesizer>
; Untitled
; Session 8: Mozart turns into Schoenberg. The vocabulary: Mozart, turning into Schoenberg. The voicing: close. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | C | G7/D | C/E | F |
; | G7 | C | Ab in fourths | C/E |
; | D in fourths | G | G in fourths | D in fourths |
; | Eb in fourths | Bb in fourths | Bb in fourths | Eb in fourths |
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
i 11 0 3.04 64 0.698 0.511
i 11 0 3.04 67 0.698 0.526
i 11 0 3.04 72 0.698 0.553
i 11 3 3.04 62 0.698 0.5
i 11 3 3.04 65 0.698 0.516
i 11 3 3.04 67 0.698 0.526
i 11 3 3.04 71 0.698 0.547
i 11 6 3.04 64 0.698 0.511
i 11 6 3.04 67 0.698 0.526
i 11 6 3.04 72 0.698 0.553
i 11 9 3.04 65 0.698 0.516
i 11 9 3.04 69 0.698 0.537
i 11 9 3.04 72 0.698 0.553
i 11 12 3.04 65 0.698 0.516
i 11 12 3.04 67 0.698 0.526
i 11 12 3.04 71 0.698 0.547
i 11 12 3.04 74 0.698 0.563
i 11 15 3.04 67 0.698 0.526
i 11 15 3.04 72 0.698 0.553
i 11 15 3.04 76 0.698 0.574
i 11 18 3.04 66 0.698 0.521
i 11 18 3.04 71 0.698 0.547
i 11 18 3.04 73 0.698 0.558
i 11 18 3.04 76 0.698 0.574
i 11 21 3.04 67 0.698 0.526
i 11 21 3.04 72 0.698 0.553
i 11 21 3.04 76 0.698 0.574
i 11 24 3.04 65 0.698 0.516
i 11 24 3.04 67 0.698 0.526
i 11 24 3.04 72 0.698 0.553
i 11 24 3.04 74 0.698 0.563
i 11 27 3.04 67 0.698 0.526
i 11 27 3.04 71 0.698 0.547
i 11 27 3.04 74 0.698 0.563
i 11 30 3.04 65 0.698 0.516
i 11 30 3.04 67 0.698 0.526
i 11 30 3.04 70 0.698 0.542
i 11 30 3.04 72 0.698 0.553
i 11 33 3.04 65 0.698 0.516
i 11 33 3.04 67 0.698 0.526
i 11 33 3.04 72 0.698 0.553
i 11 33 3.04 74 0.698 0.563
i 11 36 3.04 66 0.698 0.521
i 11 36 3.04 68 0.698 0.532
i 11 36 3.04 73 0.698 0.558
i 11 36 3.04 75 0.698 0.568
i 11 39 3.04 68 0.698 0.532
i 11 39 3.04 70 0.698 0.542
i 11 39 3.04 73 0.698 0.558
i 11 39 3.04 75 0.698 0.568
i 11 42 3.04 68 0.698 0.532
i 11 42 3.04 70 0.698 0.542
i 11 42 3.04 73 0.698 0.558
i 11 42 3.04 75 0.698 0.568
i 11 45 3.04 66 0.698 0.521
i 11 45 3.04 68 0.698 0.532
i 11 45 3.04 73 0.698 0.558
i 11 45 3.04 75 0.698 0.568

; ---- the chords, lower staff
i 11 0 3.04 36 0.698 0.363
i 11 3 3.04 38 0.698 0.374
i 11 6 3.04 40 0.698 0.384
i 11 9 3.04 41 0.698 0.389
i 11 12 3.04 43 0.698 0.4
i 11 15 3.04 48 0.698 0.426
i 11 18 3.04 44 0.698 0.405
i 11 21 3.04 40 0.698 0.384
i 11 24 3.04 38 0.698 0.374
i 11 27 3.04 43 0.698 0.4
i 11 30 3.04 43 0.698 0.4
i 11 33 3.04 38 0.698 0.374
i 11 36 3.04 39 0.698 0.379
i 11 39 3.04 34 0.698 0.353
i 11 42 3.04 34 0.698 0.353
i 11 45 3.04 39 0.698 0.379

i 90 0 52.20   ; the room
e
</CsScore>
</CsoundSynthesizer>
