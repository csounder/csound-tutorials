<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1110-modern.csd: A Modulator with Five Harmonics
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i         = ftgen(1, 0, 4096, 10, 1)  // sine wave
FivePartials@global:i = ftgen(2, 0, 4096, 10, 1, .95, .86, .77, .68)  // modulator with 5 harmonics

instr 1110
  amp:i = p4
  freq:i = p5                          // carrier
  attack:i = p6
  decay:i = p7
  modFreq:i = p8
  carTable:i = p9
  modTable:i = p10

  env:k = linen(amp, attack, p3, decay)
  carrier:a = poscil(1, freq, carTable)
  modulator:a = poscil(1, modFreq, modTable)
  outall(env * carrier * modulator)
endin
</CsInstruments>
<CsScore>
// 440 Hz carrier, 110 Hz modulator: pitched
//ins   strt  dur  amp   car  atk  dec  mod  cfun  mfun
i 1110  0     2    0.45  440  .3   .3   110  1     2

// 440 Hz carrier, 134 Hz modulator: not pitched
//ins   strt  dur  amp   car  atk  dec  mod  cfun  mfun
i 1110  3     2    0.45  440  .3   .3   134  1     2
</CsScore>
</CsoundSynthesizer>
