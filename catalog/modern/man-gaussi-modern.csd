<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gaussi-modern.csd: Random Lines with a Bell Curve
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  lambda:k = gaussi:k(100, 1, 3)
  aout:a = oscili:a(0.8, 440 + lambda, 1)  // & listen
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
