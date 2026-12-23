<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 416a-modern.csd: One Way to Optimize It
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 416                                    // one way to optimize it
  scale:i = 5000 / sqrt(30)                    // all the scaling, done once
  amp:k = expseg(0.001 * scale, 0.5, scale, p3 / 3, 0.8 * scale, p3 / 3, 6 * scale, p3 / 3 - 0.5, 0.001 * scale)
  harm3:a = oscili(amp, 1320, Sine)          // the only harmonic that was used
  mod:a = harm3 * harm3
  late1:a = delay1(mod)
  late2:a = delay1(late1)
  sig:a = oscil(0.3, 440 + mod + late1 + late2, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 416  0     10
</CsScore>
</CsoundSynthesizer>
