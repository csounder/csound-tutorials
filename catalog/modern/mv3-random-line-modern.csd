<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-random-line-modern.csd: A Sine Wave on a Random Line
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1  // Simple sine at 440Hz
  res:a = randi:a(1, p4)
  res = res + 1.2

  k1:k = linen:k(0.854, 0.1, p3, 0.1)
  a1:a = oscili:a(k1, 440 * res, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
//  frequency of randomi
i 1 0         10 .1
</CsScore>
</CsoundSynthesizer>
