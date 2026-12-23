<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 120-modern.csd - Simple Chorusing
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Attack1@global:i    = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Attack2@global:i    = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

instr 120
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  below:a = poscil(env, freq * 0.99, wave)
  above:a = poscil(env, freq * 1.01, wave)
  mid:a   = poscil(env, freq, wave)
  outall(below + above + mid)
  display(env, p3)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn
i 120  0     2    -17   6.09  2     .5   1    9
i 120  2     2    -14   6.08  2     .5   1    10
i 120  4     2    -13   6.06  2     .5   1    9
i 120  6     2    -8    6.04  2     .5   1    10
i 120  8     5    -15   5.09  2     .5   1    9
i 120  8.2   5    -16   6.04  2     .5   1    10
i 120  8.4   5    -20   7.01  2     .5   1    9
i 120  8.6   5    -22   8.09  2     .5   1    10

</CsScore>
</CsoundSynthesizer>
