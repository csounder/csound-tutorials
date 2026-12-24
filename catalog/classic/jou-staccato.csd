<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-staccato.csd: Expression: Staccato
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; expseg to create staccato
kenv      expseg    1, p3*0.20, 0.001, p3*0.80, 0.001
kcps      =         cpspch(p4)
asig      oscili    1, kcps, 1
          outs      (asig * kenv)*.85, (asig * kenv)*.85
          endin
</CsInstruments>
<CsScore>
; sine
f 1 0 1024 10 1

i 1 0 2 8.00
i 1 + 2 8.02
i 1 + 2 8.03
i 1 + 2 8.05
e
</CsScore>
</CsoundSynthesizer>
