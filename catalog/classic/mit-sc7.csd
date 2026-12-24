<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-sc7.csd: Stretched Partials in a Stretched Scale
; Sprouse. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .211, .2, p3, .3
a1        oscil     k1, p5, 1
a1        oscil     k1, p5, 2
a1        oscil     k1, p5, 3
a1        oscil     k1, p5, 4
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 2049 09 1 3.7752 0  ; DEFINE TUNING FOR PARTIALS
f 2 0 2049 09 1.8876 2.8314 0
f 3 0 2049 09 2.8314 1.8876 0
f 4 0 2049 09 3.7752 1 0

i 1 0 .5 0 220  ; BEGIN 12 NOTE PSEUDO SCALE
i 1 + .  . 232
i . + .  . 244.6
i . + .  . 257.9
i . + .  . 271.9
i . + .  . 286.7
i . + .  . 302.3
i . + .  . 318.7
i . + .  . 336
i . + .  . 354.3
i . + .  . 373.5
i . + .  . 393.9
i . + .  . 415.3
s  ; BEGIN "DIATONIC MAJOR SCALE"
i 1 0 .5 0 220
i . + .  . 244.6
i . + .  . 271.9
i . + .  . 286.7
i . + .  . 318.7
i . + .  . 354.3
i . + .  . 393.9
i . + .  . 415.3

s  ; BEGIN CHORDS
i 1 0    1 0 220  ; "I"
i . 0    1 0 271.9
i . .    . . 318.7
i . .    . . 415.3
i . 1.25 1 0 244.6  ; "V7"
i . .    . . 286.7
i . .    . . 318.7
i . .    . . 393.9
i . 2.5  . . 220  ; I
i . .    . . 271.9
i . .    . . 318.7
i . .    . . 415.3
i . 3.75 . . 244.6  ; "IIDIM7"
i . .    . . 286.7
i . .    . . 336
i . .    . . 393.9
i . 5    . . 220  ; "I"
i . .    . . 271.9
i . .    . . 318.7
i . .    . . 415.3
e
</CsScore>
</CsoundSynthesizer>
