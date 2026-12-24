<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-pridebell-modern.csd: Bell That Pans Itself
// Pride. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1, 1, .9, .7, .5, .3, .1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, .9, .9, .7, .7, .5, .5, .3, .3, .1, .1)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, .1, .3, .5, .7, .9)
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 1, 1, 1, .5, .5, .5)

instr 1                        // AM tone auto pan with reverb

  // p8 is balance volume l or r
  ireverb:i = p9
  ac1:a = oscil:a(p4, p5, 2)
  ac2:a = oscil:a(p4 * 1.5, p5 * 2, 2)
  ac3:a = oscil:a(p4 * 3, p5 * 3, 2)

  a1:a = oscil:a(ac1, p5 * 0.5, 4)
  a2:a = oscil:a(ac2, p5 * 1.5, 5)
  a3:a = oscil:a(ac3, p5 * 1, 6)
  apitch:a = a1 + a2 + a3

  ksound:k = linen:k(p4, p6, p3, p7)
  asound:a = oscil:a(ksound, apitch, 1)
  // auto pan section
  nap:k = oscil:k(p8, p10, 1)  // p10 is rate of pan l>r r<l
  outs (asound * nap) / 86232, (asound * (1 - nap)) / 86232
  grvbsig@global:a = asound * p9
endin

// reverb
instr 99
  grvbsig init 0
  dur:i = p3
  ireverb:i = p4
  sig:a = reverb(grvbsig, ireverb)
  outs sig / 86232, sig / 86232
endin
</CsInstruments>
<CsScore>
// instr strt dur amp freq (p6) (p7) (p8) (p9)
// i1

// instr strt dur amp freq (p6) (p7)(p8)(p9)(p10)
i 1 0 5 5000 10000 01 .4 .8 1.3 .3

//instr strt dur amp  freq (p6) (p7) (p8) (p9) (p10)
i 1     0    5   5000 5000 01   .7   1    .3   .15

//instr strt dur amp  freq (p6) (p7) (p8) (p9) (p10)
i 1     8.5  5   2000 7000 1    1.3  1    4    .9

//  instr strt dur  amp  freq (p6) (p7) (p8) (p9)
i 1 8.5   5    2000 3500 1    1.3  1    1    .5

//   instr strt dur  amp   freq (p6) (p7) (p8) (p9)
i 1  2     3    1000 10000 1.3  1.3  0    1.4  2
i 1  2     3    1000 12000 1.3  1.3  .3   1.2  1
i 1  5     3    4000 16000 1.3  1.3  .7   1.2  .5
i 1  5     3    4000 18000 1.3  1.3  1    1.4  .1
i 1  13    6    4000 16000 1.3  1.3  .7   1.2  .5
i 1  13    6    4000 18000 1.3  1.3  1    1.4  .1
i 99 0     20   2.6
e
</CsScore>
</CsoundSynthesizer>
