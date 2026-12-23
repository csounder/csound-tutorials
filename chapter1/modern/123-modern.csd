<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 123-modern.csd - Amplitude Modulation
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Attack1@global:i    = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Triangle@global:i   = ftgen(16, 0, 513, 7, 0, 256, 1, 256, 0)
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)
OnePulse@global:i   = ftgen(18, 0, 513, 7, 0, 10, 1, 502, 0)

instr 123
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth:i  = p10
  modFreq:i   = p11
  modTab:i    = p12

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  tremolo:a = poscil(modDepth, modFreq, modTab)
  sig:a     = poscil(tremolo, freq, wave)
  outall(sig * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn
i 123  0     2    -10   8.09  2     .01  .01  9      1       4       16
i 123  3     2    -10   8.07  2     .01  .01  9      1       4       17
i 123  6     10   -10   8.05  2     .01  .01  9      1       3       16
i 123  8     8    -10   8.00  2     .01  .01  9      1       4       18
i 123  10    6    -10   7.09  2     .01  .01  9      1       5       17
i 123  12    4    -10   6.05  2     .01  .01  9      1       2       18

</CsScore>
</CsoundSynthesizer>
