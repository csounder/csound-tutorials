<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hist-mit-delpulse.csd: A Pulse and Its Echo
; MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
k1        init      0
a1        =         (k1 < p5 ? p4 : 0)
a2        delay     a1, p7
          outall    a1 + a2
k1        =         (k1 < p6 ? k1 + .0001 : 0)
          endin
</CsInstruments>
<CsScore>
i 1 0   .5  .854 .0001 .25 .0018
i 1 .5  .   .    .     .   .0015
i 1 1   .   .    .     .   .0012
i 1 1.5 .25 .    .     .   .0015
e
</CsScore>
</CsoundSynthesizer>
