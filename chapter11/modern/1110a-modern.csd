<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1110a-modern.csd: Three Carrier-to-Modulator Ratios
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i         = ftgen(1, 0, 8192, 10, 1)  // sine wave
FivePartials@global:i = ftgen(2, 0, 8192, 10, 1, .8, .7, .6, .5)  // modulator with 5 harmonics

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
// c/m = 1
//ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  0     2    0.45  300  .3   .3   300     1     2

// c/m = 1.01: beating
//ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  3     2    .     300  .    .    297.03  .     .

// c/m = 1.4142: inharmonic
//ins   strt  dur  amp   car  atk  dec  mod     cfun  mfun
i 1110  6     2    .     300  .    .    212.13  .     .
</CsScore>
</CsoundSynthesizer>
