<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-pulse-train-modern.csd: Workbench: a Pulse Train
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1                                              // pitched pulse train
  harm:i = int(48000 / (p4 > p5 ? p4 : p5) / 2) - 1  // max harm w/o alias
  a1:a = linseg:a(0, 0.05, 0.916, p3 - 0.1, 0.916, 0.05, 0, 1, 0)
  freq:a = expon:a(p4, p3, p5)
  a2:a = buzz(1, freq, harm, 1, -1)
  outall a1 * a2
endin
</CsInstruments>
<CsScore>
i 1 0 2 1 1
s
i 1 0 6 10 20
e
</CsScore>
</CsoundSynthesizer>
