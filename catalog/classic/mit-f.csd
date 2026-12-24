<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-f.csd: One FOF, One Vibrato
; Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpspch(p5)

k1        oscil     icps/30, 4.6, 1
a1        fof       3.36, icps+k1, 500, 1, 120, .003, .02, .077, 10, 1, 1, 2, 0
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 1 0 2 0 6.09
i 1 2 2 0 7.09
e
</CsScore>
</CsoundSynthesizer>
