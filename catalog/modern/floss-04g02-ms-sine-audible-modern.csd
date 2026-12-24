<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g02-ms-sine-audible-modern.csd: A Weight on a Spring
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr MassSpring
  setksmps 1
  // initial values
  a0:a init 0
  a1:a init 0.05
  ic:i = 0.01  // spring constant
  // calculation of the next value
  a2:a = a1 + (a1 - a0) - ic * a1
  outs a0, a0
  // actualize values for the next step
  a0 = a1
  a1 = a2
endin
</CsInstruments>
<CsScore>
i "MassSpring" 0 10
</CsScore>
</CsoundSynthesizer>
