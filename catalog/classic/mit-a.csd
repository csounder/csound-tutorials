<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-a.csd: Now and Then a Vibrato
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp      linseg    .854, 36, .854, 70, 0
kwidth    linseg    0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 10, 2.25, 0, 2.25, 10, \
                      2.25, 0, 2.25, 10, 2.25, 0, 2.25, 0, 2.25, 0, 2.25, 0, 70, 0
kvib      oscil     kwidth, 4, 1
a1        oscil     kamp, 440+kvib, 1
a2        tone      a1, 440
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0 106
e
</CsScore>
</CsoundSynthesizer>
