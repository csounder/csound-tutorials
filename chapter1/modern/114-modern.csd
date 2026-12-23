<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 114-modern.csd - Sweeping FM with Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)

instr 114
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8
  carrier:i = p9
  mod:i     = p10

  env:a   = linen(amp, attack, p3, release)
  index:k = line(p11, p3, p12)
  sig:a   = foscili(env, freq, carrier, mod, index, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq    wave  atk  rel  fc  fm  indx1  indx2
i 114  0     3    0.3  440    1     1    1    1   1   6      1
i 114  3.5   3    0.3  220    1     .1   2.9  1   .5  1      6
i 114  7     3    0.3  110    1     .1   .1   1   3   10     1
i 114  11    10   0.3  130.8  1     9    1    1   9   1      7
i 114  11    10   0.3  329.6  1     1    9    1   1   9      1
i 114  11    10   0.3  440    1     5    5    .5  1   3      2

</CsScore>
</CsoundSynthesizer>
