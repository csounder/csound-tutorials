<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 416-modern.csd: An Instrument for You to Optimize
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 416                                    // needing user optimization
  amp:k = expseg(0.001, 0.5, 1, p3 / 3, 0.8, p3 / 3, 6, p3 / 3 - 0.5, 0.001)
  freq:k = 440
  harm1:a = oscili(amp * 5000, freq, Sine)
  harm2:a = oscili(amp * 5000, freq * 2, Sine)
  harm3:a = oscili(amp * 5000, freq * 3, Sine)
  squared:a = harm3 * harm3
  late1:a = delay1(squared)                  // remove some high frequencies
  late2:a = delay1(late1)
  mod:a = squared / 3 + late1 / 3 + late2 / 3
  sig:a = oscil(0.3, 440 + mod / 10, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 416  0     10
</CsScore>
</CsoundSynthesizer>
