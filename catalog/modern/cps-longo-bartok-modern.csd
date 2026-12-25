<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-longo-bartok-modern.csd: Bartók Variations
// Ignacio Longo. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)
Tab4@global:i = ftgen(4, 0, 8, -2, 314, 330, 366, 391, 440, 391, 366, 330)
Tab5@global:i = ftgen(5, 0, 8, -2, 157, 165, 183, 195.5, 220, 195.5, 183, 165)
Tab6@global:i = ftgen(6, 0, 8, -2, 440, 460, 440, 460, 440, 460, 440, 460)
Tab7@global:i = ftgen(7, 0, 8, -2, 440, 460, 430, 470, 410, 490, 360, 540)
Tab8@global:i = ftgen(8, 0, 512, 7, 1, 1, 87, 0.93, 41, 0.14, 54, 0.6, 65, 0.1, 118, 0.45, 77, 0.64, 70, 0.001)
Tab9@global:i = ftgen(9, 0, 512, 7, 0.001, 242, 1, 270, 0.01)
Tab10@global:i = ftgen(10, 0, 512, 7, 1, 512, 0.01)
Tab11@global:i = ftgen(11, 0, 512, 7, 0.12, 512, 1)
Tab12@global:i = ftgen(12, 0, 512, 5, 1, 87, 0.63, 142, 0.19, 201, 1, 82, 0.91)
Tab13@global:i = ftgen(13, 0, 512, 5, 0.01, 442, 0.84, 70, 0.01)
Tab14@global:i = ftgen(14, 0, 512, 7, 0.01, 169, 0.6, 159, 0.05, 184, 0.75)
Tab15@global:i = ftgen(15, 0, 512, 5, 0.56, 206, 0.88, 242, 0.25, 64, 0.98)
Tab16@global:i = ftgen(16, 0, 512, 7, 0.01, 16, 1, 487, 1, 9, 0.001)
Tab17@global:i = ftgen(17, 0, 4097, 20, 2, 1)

// Composed by Ignacio Longo on 04/18/02
// Variation on Bartok's String Quartet 5, 4 Movement.

grvb@global:a init 0

instr 1                               // Created by Ignacio Longo on 03/27/02.

  cps:i = p5

  if (cps > 440) kgoto a
  if (cps <= 440) kgoto b

a:
  dur:i = p3
  iamp:i = p4
  atk:i = p6
  dec:i = p7
  harm1:i = p8
  harm2:i = p9
  cut1:i = p10
  cut2:i = p11
  reso1:i = p12
  reso2:i = p13
  pan1:i = p14
  ipan2:i = p15
  rvsnd:i = p16

  kamp:k = linen:k(iamp, atk, dur, dec)
  harm:k = line:k(harm1, dur, harm2)
  cutoff:k = line:k(cut1, dur, cut2)
  reso:k = line:k(reso1, dur, reso2)
  panfrq:k = line:k(pan1, dur, ipan2)
  kpan:k = oscil:k(0.5, panfrq, 1)
  panlfo:k = kpan + 0.5
  a1:a = buzz(kamp, cps, harm, 1)
  a2:a = buzz(kamp, cps + 1, harm, 1)
  a3:a = buzz(kamp, cps - 1, harm, 1)
  a4:a = buzz(kamp, cps * 0.5, harm, 1)
  a5:a = a1 + a2 + a3 + a4
  lowp:a = butterlp(a5, cutoff)
  lowp1:a = butterlp(lowp, cutoff)
  abp:a = butterbp(a1 + a4 * 2, cutoff, cutoff * 0.5)
  bp1:a = butterbp(abp, cutoff, cutoff * 0.5)
  mix:a = lowp1 + (bp1 * reso)
  bal:a = balance(mix, a5)
  outs (panlfo * bal) / 48907, ((1 - panlfo) * bal) / 48907
  grvb = grvb + (bal * rvsnd)

  kgoto contin

b:
  dur = p3
  iamp = p4
  atk = p6
  dec = p7
  cut1 = p8
  cut2 = p9
  reso1 = p10
  reso2 = p11
  pan1 = p12
  ipan2 = p13
  depth1:i = p14
  depth2:i = p15
  rate1:i = p16
  rate2:i = p17
  rvsnd = p18

  kamp = linen:k(iamp, atk, dur, dec)
  cutoff = line:k(cut1, dur, cut2)
  reso = line:k(reso1, dur, reso2)
  panfrq = line:k(pan1, dur, ipan2)
  depth:k = line:k(depth1, dur, depth2)
  rate:k = line:k(rate1, dur, rate2)
  k1:k = randh:k(depth, rate)
  klfo:k = oscil:k(depth * 0.5, rate * 0.5, 1)
  kpan = oscil:k(0.5, panfrq * 0.6, 1)
  panlfo = kpan + 0.5
  a1 = vco(kamp, cps * 2, 2, 0.7, 1, 1 / 480)
  a2 = foscil(kamp, cps * 2 + 10, 1, 2, depth + rate, 1)
  a3 = a2 + a1
  a4 = butterlp(a3, cutoff + k1)
  a5 = rezzy(a4, cutoff + k1, reso)
  a6:a = rezzy(a5, cutoff + k1, reso)
  bal = balance(a6, a3)
  outs (bal * panlfo) / 48907, (bal * (1 - panlfo)) / 48907
  grvb = grvb + (bal * rvsnd)

  kgoto contin

contin:
endin

instr 2                               // Modified instrument from Etude 1.
  dur:i = p3
  amp:i = p4
  cps:i = p5
  dens1:i = p6
  dens2:i = p7
  dens3:i = p8
  ampoff1:i = p9
  ampoff2:i = p10
  lfoamp:i = p11
  lfofreq1:i = p12
  lfofreq2:i = p13
  lfofn:i = p14
  panfreq:i = p15
  rvbsnd:i = p16
  rvt:i = p17
  loopt:i = p18
  atk:i = p19
  rel:i = p20
  gdens:k = linseg:k(dens1, dur / 3, dens2, dur / 3, dens3)
  ampoff:k = line:k(ampoff1, dur, ampoff2)
  lfofrq:k = line:k(lfofreq1, dur, lfofreq2)
  klfo:k = oscil:k(lfoamp, lfofrq, lfofn)
  kpan:k = oscil:k(0.5, panfreq, 1)
  panlfo:k = kpan + 0.5
  a1:a = grain(amp, cps, gdens, ampoff, klfo, 0.05, 1, 17, 0.7)
  cbenv:k = linen:k(amp, atk, dur, rel)
  acomb:a = comb(a1, rvt, loopt, 0)
  comb1:a = comb(acomb, rvt * 0.3, loopt * 0.5134, 0)
  outs (comb1 * panlfo * cbenv) / 48907, (comb1 * cbenv * (1 - panlfo)) / 48907
  grvb = grvb + (comb1 * rvbsnd * cbenv)
endin

instr 3                               // Created by Ignacio Longo on 04/16/02.
  dur:i = p3
  iamp:i = p4
  cps1:i = p5
  cps2:i = p6
  atk:i = p7
  dec:i = p8
  rvsnd:i = p9
  pancps:i = p10
  kamp:k = linen:k(iamp, atk, dur, dec)
  cps:k = line:k(cps1, dur, cps2)
  kpan:k = oscil:k(0.5, pancps, 1)
  panlfo:k = kpan + 0.5
  a1:a = oscil:a(kamp, cps * 0.5, 1)
  a2:a = pluck(kamp, cps, cps2 + 1, 3, 1)
  a3:a = pluck(kamp, cps, cps2 - 1, 3, 1)
  a4:a = pluck(kamp, cps, cps2, 3, 1)
  mix:a = a2 + a3 + a4
  klfo:k = oscil:k(kamp, cps / dur, 1)
  del1:a = comb(mix, 0.1, 0.01)
  del2:a = comb(del1, 0.1, 0.01)
  del3:a = comb(del2, 0.1, 0.01)
  del4:a = comb(del3, 0.1, 0.01)
  mix1:a = del1 + del2 + del3 + del4
  bal:a = balance(mix1, mix)
  mix2:a = bal + a1 * 0.2 + mix
  outs (mix2 * panlfo) / 48907, (mix2 * (1 - panlfo)) / 48907
  grvb = grvb + (mix2 + rvsnd)
endin

instr 4                               // Created by Ignacio Longo on 03/27/02.

  dur:i = p3
  iamp:i = p4
  kdirect:k = p5
  method:i = p6
  ifn:i = p7
  lforate1:i = p8
  lforate2:i = p9
  ampatfn:i = p10
  harmatfn:i = p11
  bpatfn:i = p12
  rvsnd:i = p13

  lforate:k = line:k(lforate1, dur, lforate2)

  if (method == 0) kgoto direct
  if (method == 1) kgoto lfo
  if (method == 2) kgoto random

  lforate = line:k(lforate1, dur, lforate2)

direct:
  kpitch:k = table:k(kdirect, ifn)
  kgoto contin

lfo:
  index:k = phasor:k(lforate / dur)
  kpitch = table:k(index * 8, ifn)
  kgoto contin

random:
  index = randh:k(int(7), lforate)
  kpitch = table:k(abs(index), ifn)
  kgoto contin

contin:
  kamp:k = envlpx:k(iamp, dur, dur, 1, ampatfn, 1, 1)
  mindex:k = envlpx:k(iamp, dur, dur, 1, harmatfn, 1, 1)
  bpfreq:k = envlpx:k(iamp, dur, dur, 1, bpatfn, 1, 1)
  lforate = line:k(lforate1, dur, lforate2)
  a1:a = foscil(kamp, kpitch, 1, 2, mindex * 0.002, 1)
  a2:a = butterbp(a1, bpfreq, bpfreq * 0.4)
  a3:a = linen:a(a2, 0.1, dur, 0.25)  // to avoid pop effect at the end of every note
  outs a3 / 48907, a3 / 48907
  grvb = grvb + (a3 * rvsnd)
endin

instr 109
  dur:i = p3
  rvtime:i = p4
  hiat:i = p5
  rvb:a = nreverb(grvb, rvtime, hiat)
  outs rvb / 48907, rvb / 48907
  grvb = 0
endin
</CsInstruments>
<CsScore>
// Composed by Ignacio Longo on 04/18/02
// Variation on Bartok's String Quartet 5, 4 Movement.

// REVERB
//Inst Start Duration RevTime Hiatn
i 109  0     60       2       .7

// INSTR 1A
//inst Start Dur Amp Freq   Atk Decay Harm1 Harm2 Cut1 Cut2 Reso1 Reso2 PanFreq1 PanFreq2 RevSnd
i 1    21.7  .2  200 782    .01 0.01  10    50    1000 1000 10    100   9        6        2
i 1    21.9  2   200 968    .01 0.3   10    50    1000 100  10    100   10       6        4
i 1    23.9  1   200 782    .01 0.1   10    50    1000 500  10    100   12       6        2
i 1    30    .2  200 782    .01 0.01  10    50    1000 1000 10    100   9        6        2
i 1    28.2  2   200 968    .01 0.3   10    50    1000 100  10    100   10       6        4
i 1    30.2  2   200 1064.8 .9  0.8   10    5     1000 100  10    100   2        10       6

// INSTR 1B
//inst Start Dur Amp  Freq  Atk Decay Cut1 Cut2 Reso1 Reso2 PanFreq1 PanFreq2 Depth1 Depth2 Rate1 Rate2 RevSnd
i 1    1.1   9   5000 420   2   6     500  950  30    20    .6       .6       10     40     .1
    1.5   .2
i 1    21.7  .2  1000 195.5 .1  .1    500  500  30    50    .6       .9       10     30     .1
    1.5   .05
i 1    21.9  2   4000 242   .1  .3    550  900  30    80    .6       .9       10     80     .1    9
    .08
i 1    23.9  1   2000 195.5 .3  .1    500  500  30    50    .6       .9       10     30     .1
    1.5   .05
i 1    28    .2  1000 195.5 .1  .1    500  500  30    60    .6       .9       10     30     .1
    1.5   .05
i 1    28.2  2   3000 242   .1  .3    550  1900 30    80    .6       1.2      10     80     .1    5
    .12
i 1    30.2  2   4000 400   .3  .8    500  200  30    50    .6       6        10     90     .1    3
    .2
i 1    31.9  2   4000 400   .3  .8    800  1100 30    50    .6       6        10     80     .1    3
    .2
i 1    33    7   300  400   2   2     800  1000 30    90    2        6        10     100    1     7
    .3
i 1    41.2  8   300  420   1   1     800  700  30    50    3        8        10     90     .1    6
    .2
i 1    46.2  7   800  400   1   2     500  1000 30    80    1        9        10     90     .1    9
    .2

// INSTR 2
//inst Start Dur Amp Freq Dens1 Dens2 Dens3 Ampoff1 Ampoff2 LfoAmp LfoFeq1 LfoFreq2 Lfofn PanFreq Revsnd Gain Looptime Attack Release
i 2    0     .2  100 300  70    30    70    200     200     300    4       4        1     2
    0.03   5    0.1      .01    .01
i 2    .1    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    .2    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    .3    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    .4    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    .5    .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    .6    .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    16    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    16.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    16.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    16.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    16.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    23    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    23.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    23.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    23.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    23.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    31    .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    31.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    31.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    31.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    31.6  .2  60  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    31.8  18  3   1200 2     40    30    .       400     .      .       11       12    6
    0.1    3    0.07     2      8
i 2    39    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    39.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    39.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    39.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    39.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    39.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    39.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    43    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    43.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    43.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    43.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    43.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    43.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    43.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    46    .2  35  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    46.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    46.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    46.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    46.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    46.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    46.6  .2  35  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    48    .2  37  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    48.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    48.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    48.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    48.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    48.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    48.6  .2  37  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    49    .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    49.1  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    49.2  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    49.3  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    49.4  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    49.5  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    49.6  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    56.2  .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    56.3  .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    56.4  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    56.5  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    56.6  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    56.7  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    56.8  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .
i 2    56.9  .2  40  300  70    30    70    .       200     .      .       4        1     2
    0.03   5    0.1      .01    .01
i 2    57    .2  <   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    57.1  .2  .   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    57.2  .2  10  .    .     .     .     .       .       .      .       .        .     4
    0.13   5    0.1      .      .
i 2    57.3  .2  <   .    .     .     .     .       .       .      .       .        .     2
    0.03   5    0.1      .      .
i 2    57.4  .2  .   .    .     .     .     .       .       .      .       .        .     4
    0.03   5    0.1      .      .
i 2    57.5  .2  40  .    .     .     .     .       .       .      .       .        .     2
    0.15   2    0.1      .      .

// INSTR 3
//inst Start Dur Amp Freq1 Freq2 Atk Dec RevSnd PanFreq
i 3    7.2   4   60  80    270   .1  2   .4     .5
i 3    13    4   50  200   270   .1  2   .4     2
i 3    18    4   10  300   70    .1  2   .4     .2
i 3    37    13  40  70    120   .1  .1  5      4
i 3    54.2  3   15  70    120   .1  .5  7      4

// INSTR 4
//inst Start Dur Amp  Direct Method Fn LfoR1 LfoR2 AmpAtfn MIndexAtfn BpAtfn RevSnd
i 4    10    3   1000 0      1      6  1     5     9       9          15     0.15
i 4    14    3   1500 0      1      6  .     7     14      14         15     0.2
i 4    20    4   1000 0      1      7  .     4     15      15         12     0.2
i 4    25.5  1   1700 0      1      4  .     1     15      9          12     0.2
i 4    26.5  .5  1200 0      0      4  .     1     16      9          16     0.2
i 4    27    1   1700 0      1      5  .     1     9       12         15     0.2
i 4    32    3   2000 0      1      6  .     5     9       9          15     0.2
i 4    34    1   1700 0      1      4  .     1     9       12         16     0.2
i 4    34.5  2   1000 0      1      6  .     5     9       9          15     0.15
i 4    35    1   1700 0      1      5  .     1     9       12         15     0.1
i 4    36    1   1700 0      1      4  <     <     9       12         15     <
i 4    37    1   1700 0      1      5  .     .     12      12         9      .
i 4    +     .   2100 0      1      4  .     .     9       9          15     .
i 4    +     .   2000 0      1      5  .     .     15      9          15     .
i 4    +     .   1900 0      1      4  .     .     9       12         9      .
i 4    +     .   2000 0      1      5  .     .     9       12         15     .
i 4    +     .   2000 0      1      4  .     .     12      9          16     .
i 4    +     .   2300 0      1      5  .     .     9       16         15     .
i 4    +     .   2200 0      1      4  .     .     9       9          9      .
i 4    +     .   2000 0      1      5  .     .     9       9          15     0.4
i 4    +     .   2300 0      1      4  .     .     12      16         14     <
i 4    +     .   2100 0      1      5  .     .     9       9          15     .
i 4    +     .   2000 0      1      4  .     .     16      16         9      .
i 4    +     .   2000 0      1      5  .     .     9       9          15     .
i 4    50    1   2000 0      1      5  3     3.2   16      9          15     0.3
i 4    51    3   3700 0      1      4  1     1     9       12         16     0.3
i 4    38.5  2   2600 0      1      6  1     5     16      9          15     0.3
i 4    36.5  2   2000 0      1      7  1     3     12      9          16     0.3
i 4    40.5  2   2500 0      2      6  1     5     9       9          15     0.3
i 4    54.2  3   3900 0      1      6  2     5     9       9          15     0.15
</CsScore>
</CsoundSynthesizer>
