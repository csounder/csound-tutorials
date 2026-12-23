<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 122-modern.csd - Simple Spectral Fusion
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Attack1@global:i    = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Attack2@global:i    = ftgen(10, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

instr 122
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  index1:i    = p10
  index2:i    = p11

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  index:k     = expon(index1, p3, index2)
  harmonics:k = expon(20, p3, 1)

  fm:a      = foscili(env, freq, 1, 1, index, wave)
  pulses:a  = buzz(env, freq * 0.99, harmonics + 1, wave)
  string1:a = pluck(amp, freq * 0.5, freq, 0, 1)
  outall(fm + pulses + string1)
  dispfft(fm + pulses + string1, 0.25, 1024)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  indx1  indx2
i 122  0     4    -20   7.09  1     .01  .2   10     1      30
i 122  4.5   5    -20   7.00  1     1    .1   9      10     60
i 122  10    10   -20   5.09  1     3    2    10     60     3
i 122  13    7    -24   7.04  1     .5   1    9      3      100

</CsScore>
</CsoundSynthesizer>
