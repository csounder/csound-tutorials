<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-random-melody.csd: Random Melody
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.15_random melody
          instr     1
k1        randomh   60, 1200, 6
a1        oscil     .7, k1, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 40
</CsScore>
</CsoundSynthesizer>
