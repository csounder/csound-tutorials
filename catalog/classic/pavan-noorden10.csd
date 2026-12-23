<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-noorden10.csd: Van Noorden: Short Pairs of Tones
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
iamp      =         ampdbfs(p4)
ifreq     =         p5
ifun      =         p6
kamp      oscili    iamp, 1/p3, ifun
asig      oscil     kamp, ifreq, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 7 0 30 1 452 1 30 0
; ins start dur  amp freq fun
i 1   0     .1   -10 1059 2
i 1   +     .    .   1000 .
i 1   1     .045 .   440  .
i 1   +     .    .   466  .
i 1   2     .    .   1271 .
i 1   +     .    .   1200 .
</CsScore>
</CsoundSynthesizer>
