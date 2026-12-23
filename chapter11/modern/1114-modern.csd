<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1114-modern.csd: Static FM with Five Index Values
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1114
  amp:i = p4
  freq:i = p5
  car:i = p6                           // carrier = freq * car
  mod:i = p7                           // modulator = freq * mod
  index:i = p8
  table:i = p9

  env:k = linen(amp, 0.1, p3, 0.1)
  sig:a = foscili(env, freq, car, mod, index, table)
  outall(sig)
endin
</CsInstruments>
<CsScore>
// carrier 100 Hz, modulator 212 Hz, index 0 to 4
//ins   strt  dur  amp   frq  car  mod   ndx  fun
i 1114  0     2    0.45  100  1    2.12  0    1
i 1114  3     .    .     .    .    .     1    .
i 1114  6     .    .     .    .    .     2    .
i 1114  9     .    .     .    .    .     3    .
i 1114  12    .    .     .    .    .     4    .
</CsScore>
</CsoundSynthesizer>
