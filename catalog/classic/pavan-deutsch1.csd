<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-deutsch1.csd: Deutsch's Octave Illusion
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         ampdbfs(p4)
ifreq1    =         p5
ifreq2    =         p6
ifun      =         p7

kamp      oscili    iamp, 1/p3, ifun
asig1     oscil     kamp, ifreq1, 1
asig2     oscil     kamp, ifreq2, 1
          outs      asig1, asig2
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 7 0 30 1 452 1 30 0

; ins start dur amp freq1 freq2 fun
i 1   0     .25 -10 800   400   2
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
i 1   +     .   .   800   400
i 1   +     .   .   400   800
</CsScore>
</CsoundSynthesizer>
