<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1109b-modern.csd: Amplitude Modulation Beside Ring Modulation
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1108                           // plain sine waves, to compare
  amp:i = p4
  freq:i = p5
  attack:i = p6
  decay:i = p7
  table:i = p8

  env:k = linen(amp, attack, p3, decay)
  sig:a = poscil(env, freq, table)
  outall(sig)
endin

instr 1109                           // amplitude modulation: the carrier remains
  amp:i = p4
  freq:i = p5
  attack:i = p6
  decay:i = p7
  modFreq:i = p8
  table:i = p9

  env:k = linen(amp, attack, p3, decay)
  carrier:a = poscil(1, freq, table)
  modulator:a = poscil(0.5, modFreq, table) + 0.5    // runs from 0 to 1
  outall(env * carrier * modulator)
endin
</CsInstruments>
<CsScore>
// carrier 500 Hz, then modulated at 100 Hz
//ins   strt  dur  amp   frq  atk  dec  fun
i 1108  0     2    0.45  500  .3   .3   1
//ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  3     2    0.75  500  .3   .3   100  1
s
// modulator 10 Hz
//ins   strt  dur  amp   frq  atk  dec  fun
i 1108  3     2    0.45  10   .3   .3   1
//ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  6     2    0.75  400  .3   .3   10   1
s
// carrier 400 Hz, modulator 170 Hz
//ins   strt  dur  amp   frq  atk  dec  fun
i 1108  1     2    0.45  400  .3   .3   1
i 1108  4     2    0.45  170  .3   .3   1
//ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  7     2    0.75  400  .3   .3   170  1
s
// carrier 400 Hz, modulator 385 Hz
//ins   strt  dur  amp   frq  atk  dec  fun
i 1108  1     2    0.45  400  .3   .3   1
i 1108  4     2    0.45  385  .3   .3   1
//ins   strt  dur  amp   car  atk  dec  mod  fun
i 1109  7     2    0.75  400  .3   .3   385  1
</CsScore>
</CsoundSynthesizer>
