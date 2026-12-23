<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 113-modern.csd - Simple Oscil with Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

instr 113
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  attack:i  = p7
  release:i = p8

  env:a = linen(amp, attack, p3, release)
  sig:a = poscil(env, freq, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq    wave  atk  rel
i 113  0     2    0.3  440    1     1    1
i 113  2.5   2    0.3  220    2     .01  1.99
i 113  5     4    0.3  110    2     3.9  .1
i 113  10    10   0.3  138.6  2     9    1
i 113  10    10   0.3  329.6  1     5    5
i 113  10    10   0.3  440    1     1    9

</CsScore>
</CsoundSynthesizer>
