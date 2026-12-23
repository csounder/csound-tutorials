<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 115-modern.csd - Sweeping Buzz with Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 115
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8

  env:a       = linen(amp, attack, p3, release)
  harmonics:k = expon(p9, p3, p10)
  sig:a       = buzz(1, freq, harmonics + 1, wave)
  outall(sig * env)                   // the envelope is applied by multiplication
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq    wave  atk  rel  #harm1  #harm2
i 115  0     3    0.3  440    1     1    1    30      2
i 115  4.5   3    0.3  220    1     2    .1   2       30
i 115  8     3    0.3  110    1     .01  .01  20      6
i 115  12    10   0.3  130.8  1     .01  .01  1       15
i 115  12    10   0.3  311.1  1     8    1    33      2
i 115  12    10   0.3  440    1     5    .5   3       11

</CsScore>
</CsoundSynthesizer>
