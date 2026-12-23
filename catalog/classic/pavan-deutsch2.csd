<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-deutsch2.csd: Deutsch's Scale Illusion
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
iamp      =         ampdbfs(p4)
ifreq1    =         p5
ifreq2    =         p6
ifun      =         p7
kamp      oscili    iamp, 1/p3, ifun
asig1     oscil     kamp, cpspch(p5), 1
asig2     oscil     kamp, cpspch(p6), 1
          outs      asig1, asig2
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 5 .001 40 1 432 1 40 .001

; ins start dur amp freq1 freq2 fun
i 1   0     .25 -10 8.00  9.00  2
i 1   +     .   .   8.11  8.02  .
i 1   +     .   .   8.04  8.09  .
i 1   +     .   .   8.07  8.05  .
i 1   +     .   .   8.05  8.07  .
i 1   +     .   .   8.09  8.04  .
i 1   +     .   .   8.02  8.11  .
i 1   +     .   .   9.00  8.00  .
i 1   +     .   .   8.00  9.00  .
i 1   +     .   .   8.11  8.02  .
i 1   +     .   .   8.04  8.09  .
i 1   +     .   .   8.07  8.05  .
i 1   +     .   .   8.05  8.07  .
i 1   +     .   .   8.09  8.04  .
i 1   +     .   .   8.02  8.11  .
i 1   +     .   .   9.00  8.00  .
</CsScore>
</CsoundSynthesizer>
