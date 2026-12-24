<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-shepard.csd: Endless Fall
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; RISSET'S DESIGN FROM COMPUTER SOUND CATALOG

          instr     1
i1overdur =         1/100
iamp      =         p4
iphase    =         p6*.1
k1        oscili    iamp, i1overdur, 2, iphase
k2        oscili    p5, i1overdur, 3, iphase
a1        oscil     k1, k2, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1025 8 .000064 332 .000064 1 .000064 179 1 179 .000064 1 .000064 333 .000064
f 3 0 1025 5 1 1025 .0009765625

i 1 0 20 .305 8000 0
i 1 . .  .    .    1
i 1 . .  .    .    2
i 1 . .  .    .    3
i 1 . .  .    .    4
i 1 . .  .    .    5
i 1 . .  .    .    6
i 1 . .  .    .    7
i 1 . .  .    .    8
i 1 . .  .    .    9
e
</CsScore>
</CsoundSynthesizer>
