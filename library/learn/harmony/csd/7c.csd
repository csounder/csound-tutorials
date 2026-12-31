<CsoundSynthesizer>
; Untitled
; Session 7: The bass moves, nothing else. The vocabulary: Steve Reich. The voicing: close. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | Cmaj9 | Cmaj9/A | Cmaj9/F | Cmaj9/D |
; | Cmaj9 |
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
i 11 0 3.657 64 0.605 0.511
i 11 0 3.657 67 0.605 0.526
i 11 0 3.657 71 0.605 0.547
i 11 0 3.657 74 0.605 0.563
i 11 3.636 3.657 64 0.605 0.511
i 11 3.636 3.657 67 0.605 0.526
i 11 3.636 3.657 71 0.605 0.547
i 11 3.636 3.657 74 0.605 0.563
i 11 7.273 3.657 64 0.605 0.511
i 11 7.273 3.657 67 0.605 0.526
i 11 7.273 3.657 71 0.605 0.547
i 11 7.273 3.657 74 0.605 0.563
i 11 10.909 3.657 64 0.605 0.511
i 11 10.909 3.657 67 0.605 0.526
i 11 10.909 3.657 71 0.605 0.547
i 11 10.909 3.657 74 0.605 0.563
i 11 14.545 3.657 64 0.605 0.511
i 11 14.545 3.657 67 0.605 0.526
i 11 14.545 3.657 71 0.605 0.547
i 11 14.545 3.657 74 0.605 0.563

; ---- the chords, lower staff
i 11 0 3.657 36 0.605 0.363
i 11 3.636 3.657 33 0.605 0.347
i 11 7.273 3.657 41 0.605 0.389
i 11 10.909 3.657 38 0.605 0.374
i 11 14.545 3.657 36 0.605 0.363

i 90 0 22.38   ; the room
e
</CsScore>
</CsoundSynthesizer>
