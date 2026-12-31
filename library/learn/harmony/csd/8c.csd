<CsoundSynthesizer>
; Untitled
; Session 8: A sieve. The vocabulary: Iannis Xenakis. The voicing: as it was thought. Made with Csound Harmonies, Dr.B's Csound Instrument Library
; | 4 from the sieve | 5 from the sieve | 5 from the sieve | 5 from the sieve |
; | 4 from the sieve | 5 from the sieve | 6 from the sieve | 7 from the sieve |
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
i 11 0 2.775 58 0.605 0.479
i 11 0 2.775 60 0.605 0.489
i 11 2.727 2.775 58 0.605 0.479
i 11 2.727 2.775 60 0.605 0.489
i 11 2.727 2.775 65 0.605 0.516
i 11 2.727 2.775 66 0.605 0.521
i 11 5.455 2.775 58 0.605 0.479
i 11 5.455 2.775 60 0.605 0.489
i 11 5.455 2.775 65 0.605 0.516
i 11 5.455 2.775 66 0.605 0.521
i 11 5.455 2.775 71 0.605 0.547
i 11 8.182 2.775 58 0.605 0.479
i 11 8.182 2.775 60 0.605 0.489
i 11 8.182 2.775 65 0.605 0.516
i 11 8.182 2.775 66 0.605 0.521
i 11 10.909 2.775 65 0.605 0.516
i 11 10.909 2.775 66 0.605 0.521
i 11 10.909 2.775 71 0.605 0.547
i 11 10.909 2.775 72 0.605 0.553
i 11 13.636 2.775 66 0.605 0.521
i 11 13.636 2.775 71 0.605 0.547
i 11 13.636 2.775 72 0.605 0.553
i 11 13.636 2.775 78 0.605 0.584
i 11 13.636 2.775 79 0.605 0.589
i 11 16.364 2.775 72 0.605 0.553
i 11 16.364 2.775 78 0.605 0.584
i 11 16.364 2.775 79 0.605 0.589
i 11 16.364 2.775 82 0.605 0.605
i 11 16.364 2.775 84 0.605 0.616
i 11 16.364 2.775 86 0.605 0.626
i 11 19.091 2.775 72 0.605 0.553
i 11 19.091 2.775 78 0.605 0.584
i 11 19.091 2.775 79 0.605 0.589
i 11 19.091 2.775 82 0.605 0.605
i 11 19.091 2.775 84 0.605 0.616
i 11 19.091 2.775 86 0.605 0.626
i 11 19.091 2.775 90 0.605 0.647

; ---- the chords, lower staff
i 11 0 2.775 51 0.605 0.442
i 11 0 2.775 54 0.605 0.458
i 11 2.727 2.775 54 0.605 0.458
i 11 8.182 2.775 54 0.605 0.458

i 90 0 26.02   ; the room
e
</CsScore>
</CsoundSynthesizer>
