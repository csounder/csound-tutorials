<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-ericwelsh-modern.csd: Two Choruses Multiplied
// Eric Welsh. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 4096, 10, 2, .5, 0, 0, .2, .3, .6, .1)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, .2, .3, .4, .5, .6)
Tab4@global:i = ftgen(4, 0, 4096, 10, 3, 0, .5, 0, .4, 0, .3, 0, .2, .7)
Tab5@global:i = ftgen(5, 0, 4096, 10, 20, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)

// toot4.orc

instr 4

  duration:i = p3
  amp:i = ampdb(p4)
  scaledamp:i = amp / 6
  note:i = cpspch(p5)
  attacktime:i = p6
  releasetime:i = p7
  waveshape1:i = p8
  waveshape2:i = p9

  env:k = linen:k(scaledamp, attacktime, duration, releasetime)
  a3:a = oscil:a(env, note * 0.996, waveshape1)
  a2:a = oscil:a(env, note * 1.004, waveshape2)
  a1:a = oscil:a(env, note, waveshape1)
  sig1:a = a1 + a2 + a3

  env = linen:k(scaledamp, attacktime, duration, releasetime)
  a6:a = oscil:a(env, note * 0.996, waveshape2)
  a5:a = oscil:a(env, note * 1.004, waveshape1)
  a4:a = oscil:a(env, note, waveshape2)
  sig2:a = (a4 + a5 + a6) * p10

  outall (sig1 * sig2) / 13107
endin
</CsInstruments>
<CsScore>
// toot4.sco

t 0 15
//ins strt dur amp freq attack release waveshape1 waveshape2 modscale
i 4   0    1   75  8.04 .1     .7      1          1          .001
i 4   1    1   70  8.02 .07    .6      2
i 4   2    4   75  8.00 .05    .9      3
i 4   3    5   70  8.02 .05    .4      4
i 4   4    6   55  8.04 .1     .9      5
i 4   5    1   60  8.02 .05    .5      4
i 4   6    2   70  8.00 .03    1       5
s
t 0 45
//  ins strt dur amp  freq attack release waveshape1 waveshape2
i 4 0   1    75  8.04 .1   .7     1       1          .002
i 4 1   4    70  8.02 .07  .6     2
i 4 2   1    75  8.00 .05  .5     3
i 4 3   5    70  8.02 .05  .4     4
i 4 4   1    55  8.04 .1   .5     5
i 4 5   3    70  8.02 .05  .5     1
i 4 6   2    60  8.00 .03  1      5
s
t 0 120
//  ins strt dur amp  freq attack release waveshape1 waveshape2
i 4 0   1    75  8.04 .1   .7     1       3          .003
i 4 1   1    70  8.02 .07  .6     2
i 4 2   1    75  8.00 .05  .5     3
i 4 3   3    70  8.02 .05  .4     4
i 4 4   6    65  8.04 .1   .5     5
i 4 5   2    50  8.02 .05  .5     4
i 4 6   2    70  8.00 .03  1      5

e
</CsScore>
</CsoundSynthesizer>
