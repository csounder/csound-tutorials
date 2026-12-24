<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-cps.csd: Six Slow Chords
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .102, p3/2, p3, p3/2
a1        oscil     k1, p5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0 3 0 440
i 1 0 3 0 146.66
i 1 0 3 0 73.33
i 1 3 3 0 440
i 1 3 3 0 400
i 1 3 3 0 360
i 1 3 3 0 320
i 1 3 3 0 280
i 1 3 3 0 240
i 1 3 3 0 200
i 1 3 3 0 160
i 1 3 3 0 120
i 1 3 3 0 80
i 1 3 3 0 40
i 1 6 3 0 440
i 1 6 3 0 146.66
i 1 6 3 0 73.33
i 1 9 3 0 440
</CsScore>
</CsoundSynthesizer>
