<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-powershape-sine.csd: Powershape on a Sine
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     Powershape
iAmp      =         0.2
iFreq     =         300
aIn       poscil    iAmp, iFreq
ifullscale =         iAmp
kShapeAmount linseg    1, 1.5, 1, .5, p4, 1.5, p4, .5, p5
aOut      powershape aIn, kShapeAmount, ifullscale
          outs      aOut*4.3, aOut*4.3
          endin
</CsInstruments>
<CsScore>
i "Powershape" 0 6 2.5 50
i "Powershape" 7 6 0.5 0.1
</CsScore>
</CsoundSynthesizer>
