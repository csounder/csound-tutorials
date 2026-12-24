<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-schapfm.csd: FM at 40 Hz
; Schaphor. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        linen     .916, 10, 20, 10
k2        linseg    0, 10, 6, 10, 0
a1        foscil    k1, 40, 1, 2, k2, 1
a2        tone      a1, 440
          outall    a2
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
