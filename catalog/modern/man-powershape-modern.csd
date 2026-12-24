<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-powershape-modern.csd: Powershape
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1
  maxamp:i = 0.854
  shapeamt:k = line:k(p5, p3, p6)
  osc:a = oscili:a(1.0, cpspch(p4), 1)
  aout:a = powershape(osc, shapeamt)
  declick:a = linseg:a(0.0, 0.01, 1.0, p3 - 0.06, 1.0, 0.05, 0.0)

  outall aout * declick * maxamp
endin
</CsInstruments>
<CsScore>
i 1 0 1   7.00 0.000001 0.8
i 1 + 0.5 7.02 0.01     1.0
i 1 + .   7.05 0.5      1.0
i 1 + .   7.07 4.0      1.0
i 1 + .   7.09 1.0      10.0
i 1 + 2   7.06 1.0      25.0

e
</CsScore>
</CsoundSynthesizer>
