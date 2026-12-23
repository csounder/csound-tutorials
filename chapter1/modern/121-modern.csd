<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 121-modern.csd - Two Samples through an Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Piano@global:i      = ftgen(11, 0, 0, 1, "piano.aif", 0, 0, 0)
Marimba@global:i    = ftgen(12, 0, 0, 1, "marimba.aif", 0, 0, 0)
Brass@global:i      = ftgen(13, 0, 0, 1, "brass.aif", 0, 0, 0)
Violin@global:i     = ftgen(14, 0, 0, 1, "violin.aif", 0, 0, 0)
Decay@global:i      = ftgen(15, 0, 512, 5, 1, 64, .7, 136, .65, 312, .001)

instr 121
  amp:i     = p4
  freq:i    = cpspch(p5)
  envTab:i  = p6
  sample1:i = p7
  gain1:i   = p8
  sample2:i = p9
  gain2:i   = p10
  middleC:i = cpspch(8.00)            // the pitch of the recordings

  env:a  = poscil(amp, 1/p3, envTab)
  one:a  = loscil:a(gain1, freq, sample1, middleC)
  two:a  = loscil:a(gain2, freq * 1.02, sample2, middleC)
  outall((one + two) * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  frq   envfn  wav1  gain1  wav2  gain2
i 121  0     .4   .1   8.09  15     11    1      12    1
i 121  0.3   .4   .2   8.07  15     11    1      12    .9
i 121  0.6   .4   .3   8.05  15     11    1      12    .8
i 121  0.9   .4   .4   8.04  15     11    1      12    .7
i 121  1.2   .4   .1   8.02  15     14    1      12    .6
i 121  1.5   .4   .2   8.04  15     14    1      12    1
i 121  1.8   .4   .3   8.05  15     14    1      12    .9
i 121  2.1   .4   .4   8.08  15     14    1      12    .8
i 121  2.4   .4   .1   8.09  15     13    1      12    .7
i 121  2.7   .4   .2   8.04  15     13    1      12    .6
i 121  3     .4   .3   8.00  15     13    1      12    1
i 121  3.3   .4   .4   7.09  15     13    1      12    .9
i 121  4     .7   .2   6.09  15     11    1      12    .8
i 121  4.1   .6   .2   7.04  15     13    1      12    .7
i 121  4.2   .5   .2   8.00  15     14    1      12    .6
i 121  4.3   .4   .2   8.09  15     14    1      12    1

</CsScore>
</CsoundSynthesizer>
