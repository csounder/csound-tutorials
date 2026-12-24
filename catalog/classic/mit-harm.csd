<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-harm.csd: How a Harmonizer Works
; MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
atime     line      0, p3, p3*sr
audio     table     atime, 2
          outall    audio
          endin

          instr     2
kcps      line      1, p3, 50
aphs1     phasor    kcps, 0
aphs2     phasor    kcps, .5
asin1     table     aphs1, 1, 1
asin2     table     aphs2, 1, 1
atime     line      0, p3, p3*sr
atran     line      0, p3, .5*sr
ashift    =         atran/kcps
audio1    table     atime+aphs1*ashift, 2
audio2    table     atime+aphs2*ashift, 2
          outall    audio1*asin1 + audio2*asin2
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 9 .5 1 0
f 2 0 16384 -1 5 0 4 0
i 1 0 3
i 2 4 3
e
</CsScore>
</CsoundSynthesizer>
