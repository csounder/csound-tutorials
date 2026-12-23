<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 119-modern.csd - Retriggering FM with Oscil Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
LinearADSR@global:i = ftgen(7, 0, 1024, 7, 0, 128, 1, 128, .6, 512, .6, 256, 0)
ExponADSR@global:i  = ftgen(8, 0, 1024, 5, .001, 256, 1, 192, .5, 256, .5, 64, .001)

instr 119
  amp:i     = p4
  freq:i    = p5
  wave:i    = p6
  envTab:i  = p7
  repeats:i = p8                      // envelopes per note
  carrier:i = p9
  mod:i     = p10

  env:a   = poscil(amp, repeats/p3, envTab)
  index:k = line(p11, p3, p12)
  sig:a   = foscili(env, freq, carrier, mod, index, wave)
  outall(sig)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp   frq    wave  envfn  repeat  fc  fm  indx1  indx2
i 119  0     3    0.3   440    1     8      30      1   1   10     1
i 119  4     3    0.3   220    1     7      15      1   .5  1      10
i 119  8     3    0.3   110    1     2      12      1   3   20     1
i 119  12    20   0.15  110.9  1     8      100     1   1   3      20
i 119  14    12   0.15  329.6  1     7      94      1   1   15     6
i 119  16    12   0.15  659.2  1     2      70      1   .5  3      14
i 119  18    12   0.15  329.6  1     7      67      4   1   10     2
i 119  20    12   0.15  130.8  1     8      56      1   1   1      11
i 119  22    10   0.15  440    1     2      41      1   2   20     3

</CsScore>
</CsoundSynthesizer>
