<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 124-modern.csd - Sweeping Amplitude Modulation
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Attack2@global:i    = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

instr 124
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth1:i = p10
  modDepth2:i = p11
  modFreq1:i  = cpspch(p12)
  modFreq2:i  = cpspch(p13)
  modTab:i    = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  modDepth:k = expon(modDepth1, p3, modDepth2)
  modFreq:k  = line(modFreq1, p3, modFreq2)
  lfo1:a     = poscil(modDepth, modFreq, modTab)
  sig:a      = poscil(lfo1, freq, wave)
  outall(sig * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modp1  modp2  modfr1  modfr2  modfn
i 124  0     .6   -20   8.09  1     .01  .01  10     10     1      9.00    8.09    1
i 124  1     .5   -20   8.07  1     .01  .01  10     10     5      5.00    7.07    1
i 124  2     .4   -20   7.05  1     .02  .02  10     10     8      12.05   6.04    1
i 124  3     .7   -20   6.00  1     .03  .03  10     5      10     4.00    14.00   1

</CsScore>
</CsoundSynthesizer>
