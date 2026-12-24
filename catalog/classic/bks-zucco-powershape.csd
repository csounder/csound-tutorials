<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-powershape.csd: Bend a Sine with a Power
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.7.8_powershape

          instr     1

kshape    linseg    p5, p3/2, p6, p3/2, p5
aosc      oscili    .5, cpspch(p4), 1
aout      powershape aosc, kshape
          outall    aout*1.800e-05

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 1 0 22 6.00 0.1 2.3
</CsScore>
</CsoundSynthesizer>
