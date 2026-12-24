<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-gbuzz-modern.csd: Noise That Opens a Buzz
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 512, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 2048, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)
Tab5@global:i = ftgen(5, 0, 2048, 10, 5, 3, 2, 1, 0)
Tab6@global:i = ftgen(6, 0, 2048, 10, 8, 10, 7, 4, 3, 1)
Tab7@global:i = ftgen(7, 0, 2048, 10, 7, 9, 11, 4, 2, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 2048, 10, 0, 0, 0, 0, 7, 0, 0, 0, 0, 2, 0, 0, 0, 1, 1)
Tab9@global:i = ftgen(9, 0, 2048, 10, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)
Tab10@global:i = ftgen(10, 0, 2048, 10, 10, 0, 9, 0, 8, 0, 7, 0, 6, 0, 5)
Tab11@global:i = ftgen(11, 0, 2048, 10, 10, 10, 9, 0, 0, 0, 3, 2, 0, 0, 1)
Tab12@global:i = ftgen(12, 0, 2048, 10, 10, 0, 0, 0, 5, 0, 0, 0, 0, 0, 3)
Tab13@global:i = ftgen(13, 0, 2048, 10, 10, 0, 0, 0, 0, 3, 1)
Tab14@global:i = ftgen(14, 0, 512, 9, 1, 3, 0, 3, 1, 0, 9, .333, 180)
Tab15@global:i = ftgen(15, 0, 8192, 9, 1, 1, 90)
Tab16@global:i = ftgen(16, 0, 2048, 9, 1, 3, 0, 3, 1, 0, 6, 1, 0)
Tab17@global:i = ftgen(17, 0, 9, 5, .1, 8, 1)
Tab18@global:i = ftgen(18, 0, 17, 5, .1, 10, 1, 6, .4)
Tab19@global:i = ftgen(19, 0, 16, 2, 1, 7, 10, 7, 6, 5, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, 0, 30, 40, 45, 50, 40, 30, 20, 10, 5, 4, 3, 2, 1, 0, 0, 0)
Tab21@global:i = ftgen(21, 0, 16, -2, 0, 20, 15, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, 0)
Tab22@global:i = ftgen(22, 0, 9, -2, .001, .004, .007, .003, .002, .005, .009, .006)

instr 2                                         // p6 = amp
  freq:i = cpspch(p5)                           // p7 = reverb send factor
  // p8 = lfo freq
  k1:k = randi:k(1, 30)                         // p9 = number of harmonic
  k2:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // p10 = sweep rate
  k3:k = linseg:k(0.005, p3 * 0.71, 0.015, p3 * 0.29, 0.01)
  k4:k = oscil:k(k2, p8, 1, 0.2)
  k5:k = k4 + 2

  sweep:k = linseg:k(p9, p3 * p10, 1, p3 * (p3 - (p3 * p10)), 1)

  env:k = expseg:k(0.001, p3 * 0.01, p6, p3 * 0.99, 0.001)
  sig:a = gbuzz(env, freq + k3, k5, sweep, k1, 15)

  outs sig / 1092, sig / 1092

endin
</CsInstruments>
<CsScore>
// i2: p6=amp,p7=rvbsnd,p8=lfofrq,p9=num of harmonics,p10=sweeprate

i 2 0 9 0 7.077 930 0.8 26 21 0.23
i 2 + 8 0 8.077 830 0.7 24 19 0.13
</CsScore>
</CsoundSynthesizer>
