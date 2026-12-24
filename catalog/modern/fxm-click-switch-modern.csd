<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-click-switch-modern.csd: Which Side Is It?
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

gtap@global:k init 0
gtap2@global:k init 0

instr 2
  env:k = expon:k(1, p3, 0.00001)
  a1:a = oscil:a(0.458 * env, 440, 1)
  a2:a = oscil:a(0, 2200, 1)
  gtap = lfo:k(1, 2, 3)
  if gtap2 == 0 kgoto out1
  if gtap2 == 1 kgoto out2
out1:
  outs a1, a2
out2:
  outs a2, a1

endin
</CsInstruments>
<CsScore>
i 2 0 8

e
</CsScore>
</CsoundSynthesizer>
