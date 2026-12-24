<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-millerfinal-modern.csd: Final Project for Five Instruments
// Scott Miller. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // F1-F6 FOR I1+I2
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 512, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 512, 0, 1, 0)
Tab4@global:i = ftgen(4, 0, 513, 5, .001, 512, 1, 1, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, .001, 1, .001)
Tab6@global:i = ftgen(6, 0, 513, 5, 1, 512, .01, 1, .01)
Tab7@global:i = ftgen(7, 0, 4096, 10, 0, 1, .7, .5, 0, 0, 0, .5, .7, 1)  // MUTANT WAVE FOR I3
Tab8@global:i = ftgen(8, 0, 4096, 10, 1, 0, .7, 0, .5, 0, .8)  // SQUAREISH MUTANT FOR I3
Tab9@global:i = ftgen(9, 0, 4096, 10, 1)  // SINE WAVE
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 0, 0, .7, 0, 0, .5, 0, 0, .3, 0, 0, .1)  // TRIMUTANT

// final project

instr 1
  ibalance:i = p7
  note:i = cpspch(p5)                   // p5 pitch, p3 duration
  rpch:a = randi:a(400, 1)
  prand:a = rpch + note                 // p4 amplitude
  k1:k = linseg:k(0, p3 * 0.20, 1 * p4, p3 * 0.80, 0)
  k2:k = linseg:k(0, p3 * 0.005, 1 * p4, p3 * 0.80, 0.8 * p4, p3 * 0.195, 0)
  a1:a = oscil:a(k1, prand, p6)
  a2:a = oscil:a(k2, prand * 0.5, p6)
  a3:a = pluck(p4, note, note, 0, 1)
  a1 = a1 + a2 + a3 * 0.333
  outs a1 * ibalance, a1 * (1 - ibalance)
endin

instr 2                                 // first origional instrament

  note:i = cpspch(p5)
  k1:k = linseg:k(0, 0.1 * p3, 1 * p4, 0.1 * p3, 0.6 * p4, 0.75 * p3, 1 * p4, 0.5 * p3, 0)
  k2:k = linseg:k(0, 0.9 * p3, 1 * p4, 0.1 * p3, 0) // p3 = duration
  k3:k = linseg:k(0, 0.5 * p3, 1 * p4, 0.5 * p3, 0)
  k4:k = linseg:k(0, p3 * 0.25, 1, p3 * 0.25, 0, p3 * 0.25, 1, p3 * 0.25, 0)
  kbalance:k = k4
  a1:a = oscil:a(k1, note, p6)          // p5 = pitch
  a2:a = oscil:a(k2, note * 0.997, p6)  // p4 = amplitude
  a3:a = oscil:a(k3, note * 1.003, p6)  // p6 = wave #
  a4:a = pluck(p4, note, note, 0, 1)
  a1 = (a1 + a2 + a3 + a4) * 0.25
  outs a1 * kbalance, a1 * (1 - kbalance)
endin

instr 3                                 // 3ed inster

  amp:i = ampdbfs(p4)                   // convert db's to linear amp p3 = total duration
  ibalance:i = p9
  iscale:i = amp * 0.1666               // scale amplitude at init p4 = total amplitude;
  atkti:i = (p3 * 0.75)                 // attack time p5 = pitch
  atklev:i = p4                         // attack level
  relti:i = (p3 * 0.25)                 // release time
  note:i = cpspch(p5)                   // p7 = waveform #
  note2:i = cpspch(p6)                  // 1 8va down
  note3:i = cpspch(p7)                  // 2 8va down

  k1:k = linseg:k(0.8, atkti, 1, relti, 0)
  k2:k = linseg:k(0, p3 * 0.60, 1, p3 * 0.40, 1)
  k3:k = linseg:k(2, p3 * 0.60, 1, p3 * 0.40, 0)
  k4:k = linseg:k(0, p3 * 0.60, 2, p3 * 0.40, 2)
  k5:k = linseg:k(3, p3 * 0.60, 1, p3 * 0.40, 0)
  a1:a = oscil:a(k1 * iscale, note, p8)
  a2:a = oscil:a(k1 * iscale, note * k2, p8)
  a3:a = oscil:a(k1 * iscale, note2 * k3, p8)
  a4:a = oscil:a(k1 * iscale, note * k4, p8)
  a5:a = oscil:a(k1 * iscale, note3 * k5, p8)

  a1 = (a1 + a2 + a3 + a4 + a5)
  outs a1 * ibalance, a1 * (1 - ibalance)
endin

instr 4
  dur:i = p3                            // p3 = duration
  iamp:i = ampdbfs(p4)                  // p4 = amplitude
  ibalance:i = p6
index:
  ndx:k = envlpx:k(1, 0.001, 0.002, 0.001, 2, 1, 0.001)
  kamp:k = envlpx:k(iamp, 0.001, dur, (dur * 0.92), 2, 1, 0.001)
  sig1:a = foscili(kamp, cpspch(p5), 1, 4.5, ndx, 1) // p5 = pitch
  sig2:a = foscili(kamp, cpspch(p5 - 1), 1, 4.5, ndx, 1)
  sig3:a = foscili(kamp, cpspch(p5 - 2), 1, 4.5, ndx, 1)
  sig4:a = foscili(kamp, cpspch(p5 - 3), 1, 4.5, ndx, 1)
  sig:a = (sig1 + sig2 + sig3 + sig4) * 0.25
  outs sig * ibalance, sig * (1 - ibalance)
endin

instr 5
  dur:i = p3                            // p3 = duration
  iamp:i = ampdbfs(p4)                  // p4 = amplitude
  ibalance:i = p6
index:
  ndx:k = envlpx:k(1, 0.001, 0.002, 0.001, 2, 1, 0.001)
  kamp:k = envlpx:k(iamp, 0.001, dur, (dur * 0.92), 2, 1, 0.001)
  sig1:a = foscili(kamp, cpspch(p5), 1, 4.5, ndx, 1) // p5 = pitch
  sig2:a = foscili(kamp, cpspch(p5 - 1), 1, 4.5, ndx, 1)
  sig3:a = foscili(kamp, cpspch(p5 - 2), 1, 4.5, ndx, 1)
  sig4:a = foscili(kamp, cpspch(p5 - 0.5), 1, 4.5, ndx, 1)
  sig5:a = foscili(kamp, cpspch(p5 - 1.5), 1, 4.5, ndx, 1)
  sig6:a = foscili(kamp, cpspch(p5 - 3), 1, 4.5, ndx, 1)
  sig:a = (sig1 + sig2 + sig3 + sig4 + sig5 + sig6) * 0.166
  outs sig * ibalance, sig * (1 - ibalance)
endin
</CsInstruments>
<CsScore>
// SCORE FOR FINAL PROJECT

//inst strt dur amp   ptch1 wave balance
i 1    0    5   .0723 8.00  9    0
i 1    5    3   .0603 8.07  9    .3
i 1    8    2   .0844 9.00  9    .5
i 1    10   2   .0723 8.07  10   .7
i 1    12   3   .0964 8.00  9    1
//inst strt dur amp  ptch wave#
i 2    0    15  .145 4.0  9
i 2    5    10  .157 2.0  9
i 2    10   5   .169 8.0  9
s
//inst strt dur amp ptch1 8vadwn 8vadwn2 wave# balance
i 3    0    8   -22 8.00  7.00   6.00    7     .9
//ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
i 4   1.50  0.50   -12 8.10
i 4   1.50  0.50   -2  8.05
i 4   4.00  0.30   -7  8.11
i 4   4.25  0.34   -12 8.10
i 4   4.50  0.45   -2  8.05
i 4   5.50  0.50   -12 8.10
i 4   5.50  0.50   -2  8.05
//inst strt dur  amp  ptch wave#
i 2    6.00 2    .145 4.0  9
i 4    6.50 0.50 -12  8.10
i 4    6.50 0.50 -2   8.05
i 4    7.50 0.50 -12  8.10
i 4    7.50 0.50 -2   8.05
s
i 3 0 4 -22 8.05 7.05 6.05 8 .1
//ins start length amp ptch balance
i 4   0.00  0.30   -7  9.04 .9
i 4   0.25  0.34   -12 9.03
i 4   0.50  0.45   -2  8.10
i 4   1.50  0.50   -12 9.03
i 4   1.50  0.50   -2  8.10
s
i 3 0 4 -22 8.00 7.00 6.00 8 .9
//ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
i 4   1.50  0.50   -12 8.10
i 4   1.50  0.50   -2  8.05
//inst strt dur amp  ptch wave#
i 2    1    1   .145 4.0  9
s
i 3 0 4 -22 8.07 7.07 6.07 7
i 3 4 4 -22 8.05 7.05 6.05 7 .5
//ins start length amp ptch balance
i 4   0.00  0.30   -7  9.06 .5
i 4   0.25  0.34   -12 9.05
i 4   0.50  0.45   -2  9.00
i 4   1.50  0.50   -12 9.05
i 4   1.50  0.50   -2  9.00
//inst strt dur  amp  ptch wave#
i 2    1    1    .145 4.0  9
i 2    2    1    .145 4.0  9
i 4    4.00 0.30 -7   9.04
i 4    4.25 0.34 -12  9.03
i 4    4.50 0.45 -2   8.10
//inst strt dur  amp  ptch wave#
i 2    5    1    .145 4.0  9
i 2    6    1    .145 4.0  9
i 2    7    1    .145 4.0  9
i 4    5.50 0.50 -12  9.03
i 4    5.50 0.50 -2   8.10
i 4    6.50 0.50 -12  9.03
i 4    6.50 0.50 -2   8.10
i 4    7.50 0.50 -12  9.03
i 4    7.50 0.50 -2   8.10
s
i 3 0 8 -22 8.00 7.00 6.00 7 .9
//ins start length amp ptch balance
i 4   0.00  0.30   -7  8.11 .1
i 4   0.25  0.34   -12 8.10
i 4   0.50  0.45   -2  8.05
//inst strt dur  amp  ptch wave#
i 2    1    1    .145 4.0  9
i 2    2    1    .145 4.0  9
i 2    3    1    .145 4.0  9
i 2    4    1    .145 4.0  9
i 2    5    1    .145 4.0  9
i 2    6    1    .145 4.0  9
i 2    7    1    .145 4.0  9
i 4    1.50 0.50 -12  8.10
i 4    1.50 0.50 -2   8.05
i 4    4.00 0.30 -7   8.11
i 4    4.25 0.34 -12  8.10
i 4    4.50 0.45 -2   8.05
i 4    5.50 0.50 -12  8.10
i 4    5.50 0.50 -2   8.05
i 4    6.50 0.50 -12  8.10
i 4    6.50 0.50 -2   8.05
i 4    7.50 0.50 -12  8.10
i 4    7.50 0.50 -2   8.05
s
//ins start length amp ptch balance
i 5   0.00  1.00   -7  8.00 .5
i 5   1.25  0.28   -12 8.02 .3
i 5   1.50  0.28   -2  8.04 .7
i 5   2.00  0.50   -7  8.00 .5
i 5   2.50  0.34   -12 8.07 .7
i 5   3.00  0.28   -2  8.04 .4
i 5   3.25  0.28   -12 8.00 .5
i 5   3.50  0.50   -2  8.05 .9
i 5   4.00  0.50   -12 9.00 .5
e
</CsScore>
</CsoundSynthesizer>
