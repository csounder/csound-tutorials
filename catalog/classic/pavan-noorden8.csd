<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; pavan-noorden8.csd: Van Noorden: Tone in the Gaps of Noise
; Luca Pavan. From The Csound Catalog: Psychoacoustics: Deutsch and Noorden. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
iamp      =         ampdb(p4)
ifreq     =         p5
irate     =         p6
ifun      =         p7

krate     oscili    10, 1/p3, 3
kamp      oscili    iamp, irate + krate, ifun
kfreq     randh     59, p6 + krate
asig1     oscil     kamp, ifreq + kfreq, 1
asig      butterlp  asig1, 1800
          outall    asig/11299
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
f 2 0 512 7 0 30 1 452 1 30 0
f 3 0 512 7 0 512 1
; ins start dur amp freq rate fun
i 1   0     10  80  1000 5    2
</CsScore>
</CsoundSynthesizer>
