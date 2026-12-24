<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-powershape.csd: Powershape
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
imaxamp   =         .854
kshapeamt line      p5, p3, p6
aosc      oscili    1.0, cpspch(p4), 1
aout      powershape aosc, kshapeamt
adeclick  linseg    0.0, 0.01, 1.0, p3 - 0.06, 1.0, 0.05, 0.0

          outall    aout * adeclick * imaxamp
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1

i 1 0 1   7.00 0.000001 0.8
i 1 + 0.5 7.02 0.01     1.0
i 1 + .   7.05 0.5      1.0
i 1 + .   7.07 4.0      1.0
i 1 + .   7.09 1.0      10.0
i 1 + 2   7.06 1.0      25.0

e
</CsScore>
</CsoundSynthesizer>
