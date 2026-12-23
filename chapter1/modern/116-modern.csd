<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 116-modern.csd - Bending Strings with Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 116
  amp:i     = p4
  freq:i    = p5
  start:i   = p6
  attack:i  = p7
  release:i = p8
  method:i  = p9
  bend:i    = p10

  env:k   = linen(amp, attack, p3, release)
  pitch:k = linseg(freq, p3/2, bend, p3/2, freq)
  sig:a   = pluck(env, pitch, freq, start, method)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq    wave  atk  rel  meth  bend
i 116  0     3    0.9  440    0     .6   .1   1     329.6
i 116  3.5   3    0.9  220    0     1    .1   1     138.6
i 116  6     3    0.3  110    0     .05  1    1     220
i 116  10    10   0.9  138.6  0     .2   1    1     220
i 116  10    10   0.9  329.6  0     .3   1    1     220
i 116  10    10   0.9  440    0     .4   .1   1     220

</CsScore>
</CsoundSynthesizer>
