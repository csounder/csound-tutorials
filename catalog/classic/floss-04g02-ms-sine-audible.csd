<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04g02-ms-sine-audible.csd: A Weight on a Spring
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     MassSpring
          setksmps  1
; initial values
a0        init      0
a1        init      0.05
ic        =         0.01  ; spring constant
; calculation of the next value
a2        =         a1+(a1-a0) - ic*a1
          outs      a0, a0
; actualize values for the next step
a0        =         a1
a1        =         a2
          endin
</CsInstruments>
<CsScore>
i "MassSpring" 0 10
</CsScore>
</CsoundSynthesizer>
