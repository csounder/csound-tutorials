<CsoundSynthesizer>
; Untitled
; Session 8: Two chords at once. The vocabulary: Igor Stravinsky. The voicing: as it was thought. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | Db7 + C | Db7 + C | Db7 + C | Bb + Dm |
; | Bb + Dm | Db7 + C | Db7 + C | Db7 + C |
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
i 11 0 3.04 61 0.457 0.495
i 11 0 3.04 65 0.457 0.516
i 11 0 3.04 68 0.457 0.532
i 11 0 3.04 71 0.457 0.547
i 11 3 3.04 61 0.457 0.495
i 11 3 3.04 65 0.457 0.516
i 11 3 3.04 68 0.457 0.532
i 11 3 3.04 71 0.457 0.547
i 11 6 3.04 61 0.457 0.495
i 11 6 3.04 65 0.457 0.516
i 11 6 3.04 68 0.457 0.532
i 11 6 3.04 71 0.457 0.547
i 11 9 3.04 70 0.457 0.542
i 11 9 3.04 74 0.457 0.563
i 11 9 3.04 77 0.457 0.579
i 11 12 3.04 70 0.457 0.542
i 11 12 3.04 74 0.457 0.563
i 11 12 3.04 77 0.457 0.579
i 11 15 3.04 61 0.457 0.495
i 11 15 3.04 65 0.457 0.516
i 11 15 3.04 68 0.457 0.532
i 11 15 3.04 71 0.457 0.547
i 11 18 3.04 61 0.457 0.495
i 11 18 3.04 65 0.457 0.516
i 11 18 3.04 68 0.457 0.532
i 11 18 3.04 71 0.457 0.547
i 11 21 3.04 61 0.457 0.495
i 11 21 3.04 65 0.457 0.516
i 11 21 3.04 68 0.457 0.532
i 11 21 3.04 71 0.457 0.547

; ---- the chords, lower staff
i 11 0 3.04 48 0.457 0.426
i 11 0 3.04 52 0.457 0.447
i 11 0 3.04 55 0.457 0.463
i 11 3 3.04 48 0.457 0.426
i 11 3 3.04 52 0.457 0.447
i 11 3 3.04 55 0.457 0.463
i 11 6 3.04 48 0.457 0.426
i 11 6 3.04 52 0.457 0.447
i 11 6 3.04 55 0.457 0.463
i 11 9 3.04 50 0.457 0.437
i 11 9 3.04 53 0.457 0.453
i 11 9 3.04 57 0.457 0.474
i 11 12 3.04 50 0.457 0.437
i 11 12 3.04 53 0.457 0.453
i 11 12 3.04 57 0.457 0.474
i 11 15 3.04 48 0.457 0.426
i 11 15 3.04 52 0.457 0.447
i 11 15 3.04 55 0.457 0.463
i 11 18 3.04 48 0.457 0.426
i 11 18 3.04 52 0.457 0.447
i 11 18 3.04 55 0.457 0.463
i 11 21 3.04 48 0.457 0.426
i 11 21 3.04 52 0.457 0.447
i 11 21 3.04 55 0.457 0.463

i 90 0 28.20   ; the room
e
</CsScore>
</CsoundSynthesizer>
