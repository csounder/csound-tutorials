<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-combinv.csd: Inverse Comb
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kcps      expon     p5, p3, p4
asig      oscil3    0.3, kcps
krvt      =         3.5
ilpt      =         0.1
aleft     combinv   asig, krvt, ilpt
          outs      aleft, asig

          endin
</CsInstruments>
<CsScore>
i 1 0 3 20 2000
e
</CsScore>
</CsoundSynthesizer>
