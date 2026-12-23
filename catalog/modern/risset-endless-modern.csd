<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-endless-modern.csd: Risset's Endless Glissando
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1)
Tab3@global:i = ftgen(3, 0, 2049, 1, "bellfunc.aif", 0, 0, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, 1, 512, .0009766)

// dodge/risset endless glissando instrument
// an implementation of jean claude risset's synthesis design for the
// "endless glissando," reprinted in the dodge/jerse textbook.
// note: you must run the bellfunc.orc to generate soundin.10 (used in
// endless.sco) first.
// russell pinkston

instr 1
  freq:i = p5
  if (freq >= 20) igoto resume
  freq = cpspch(p5)  // p5 must be in oct.pch
resume:
  phase:k = phasor:k(1 / p6)
  envlp:k = linen:k(p4, 1, p3, 1)

  amp1:k = table:k(phase, 3, 1, 0, 1)
  cps1:k = tablei:k(phase, 4, 1, 0, 1)
  sig1:a = oscili:a(amp1, cps1 * freq, 1)

  amp2:k = table:k(phase + 0.1, 3, 1, 0, 1)
  cps2:k = tablei:k(phase + 0.1, 4, 1, 0, 1)
  sig2:a = oscili:a(amp2, cps2 * freq, 1)

  amp3:k = table:k(phase + 0.2, 3, 1, 0, 1)
  cps3:k = tablei:k(phase + 0.2, 4, 1, 0, 1)
  sig3:a = oscili:a(amp3, cps3 * freq, 1)

  amp4:k = table:k(phase + 0.3, 3, 1, 0, 1)
  cps4:k = tablei:k(phase + 0.3, 4, 1, 0, 1)
  sig4:a = oscili:a(amp4, cps4 * freq, 1)

  amp5:k = table:k(phase + 0.4, 3, 1, 0, 1)
  cps5:k = tablei:k(phase + 0.4, 4, 1, 0, 1)
  sig5:a = oscili:a(amp5, cps5 * freq, 1)

  amp6:k = table:k(phase + 0.5, 3, 1, 0, 1)
  cps6:k = tablei:k(phase + 0.5, 4, 1, 0, 1)
  sig6:a = oscili:a(amp6, cps6 * freq, 1)

  amp7:k = table:k(phase + 0.6, 3, 1, 0, 1)
  cps7:k = tablei:k(phase + 0.6, 4, 1, 0, 1)
  sig7:a = oscili:a(amp7, cps7 * freq, 1)

  amp8:k = table:k(phase + 0.7, 3, 1, 0, 1)
  cps8:k = tablei:k(phase + 0.7, 4, 1, 0, 1)
  sig8:a = oscili:a(amp8, cps8 * freq, 1)

  amp9:k = table:k(phase + 0.8, 3, 1, 0, 1)
  cps9:k = tablei:k(phase + 0.8, 4, 1, 0, 1)
  sig9:a = oscili:a(amp9, cps9 * freq, 1)

  amp10:k = table:k(phase + 0.9, 3, 1, 0, 1)
  cps10:k = tablei:k(phase + 0.9, 4, 1, 0, 1)
  sig10:a = oscili:a(amp10, cps10 * freq, 1)

  asum:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8 + sig9 + sig10

  outall asum * envlp

endin
</CsInstruments>
<CsScore>
// Generate 15 seconds of endless glissando with a 120 second cycle time
i 1 0 15 .458 6000 120
e
</CsScore>
</CsoundSynthesizer>
