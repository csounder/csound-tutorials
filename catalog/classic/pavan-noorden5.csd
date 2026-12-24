<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-noorden5.csd: Van Noorden: Same Pitch, Two Colors
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         ampdbfs(p4)
ifreq     =         p5
irate     =         p6
ifun      =         p7
ifun2     =         p8

kamp      oscili    iamp, irate, ifun
asig      oscil     kamp, ifreq, ifun2
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 5 .001 103 1 50 1 103 .001 256 .001
f 3 0 512 5 .001 256 .001 103 1 50 1 103 .001
f 4 0 512 10 3 4 5 6 7 8 9 10 11 12
; ins start dur amp  freq rate fun fun2
i 1   0     10  -1.4 200  5    2   1
i 1   0     10  -1.4 200  5    3   4
</CsScore>
</CsoundSynthesizer>
