<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 118-modern.csd - Loscil with Oscil Envelope
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)
Voice@global:i      = ftgen(5, 0, 0, 1, "hellorcb.aif", 0, 0, 0)
GateEnv@global:i    = ftgen(6, 0, 1024, 7, 0, 10, 1, 1000, 1, 14, 0)
LinearADSR@global:i = ftgen(7, 0, 1024, 7, 0, 128, 1, 128, .6, 512, .6, 256, 0)
ExponADSR@global:i  = ftgen(8, 0, 1024, 5, .001, 256, 1, 192, .5, 256, .5, 64, .001)

instr 118
  amp:i    = p4
  freq:i   = p5
  sample:i = p6
  envTab:i = p7

  env:a   = poscil(amp, 1/p3, envTab)          // one cycle per note
  pitch:k = expseg(freq, p3/3, p8, p3/3, p9, p3/3, freq)
  sig:a   = loscil:a(1, pitch, sample, 440)
  outall(sig * env)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur   amp  frq1   sample  envfn  frq2  frq3
i 118  0     2.31  0.9  440    4       7      430   450
i 118  3     4.62  0.9  220    4       8      225   215
i 118  8     2.28  0.3  442    5       6      444   438
i 118  8.3   2.28  0.3  438    5       6      441   435
i 118  8.8   2.1   0.3  450    5       6      460   445
i 118  11    4.62  0.3  219    4       3      221   218
i 118  11    4.62  0.3  440    4       7      438   442
i 118  11.5  2.31  0.3  554.4  4       8      550   560
i 118  12    2.31  0.3  659.2  4       7      640   666
i 118  14    3     0.6  440    5       6      439   441

</CsScore>
</CsoundSynthesizer>
