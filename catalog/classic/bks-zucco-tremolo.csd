<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-tremolo.csd: Tremolo that Speeds Up
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.9_tremolo

          instr     1

kenv      linseg    0, p3/2, 8, p3/2, 0
k1        poscil    .3, kenv, 1
iamp      =         p4
ifreq     =         cpspch(p5)
a1        poscil    iamp*(k1+1), ifreq, 1
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 0 1

i 1 0 20 .6 7.00
</CsScore>
</CsoundSynthesizer>
