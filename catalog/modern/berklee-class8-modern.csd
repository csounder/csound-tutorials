<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-class8-modern.csd: Class 8: Noise, Pan and Reverb
// Peter Conrad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvbsig@global:a init 0

instr 10

  attack:i = 0.01
  irelease:i = 0.2
  white:i = 0.0824

  dur:i = p3
  iamp:i = p4
  sweepstart:i = p5
  sweepend:i = p6
  bandwidth:i = p7
  ibalance:i = p8  // 1 = left, .5 = center, 0 = right
  rvbgain:i = p9

  kamp:k = linen:k(iamp, attack, dur, irelease)
  sweep:k = line:k(sweepstart, dur, sweepend)
  sig:a = rand:a(white)
  filt:a = reson(sig, sweep, bandwidth)

  rampsig:a = kamp * filt

  outs rampsig * ibalance, rampsig * (1 - ibalance)

  grvbsig = rampsig * p9

endin

instr 100
  grvbsig init 0
  dur:i = p3
  rvbtime:i = p4

  sig:a = reverb(grvbsig, rvbtime)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// toot10.sco
//ins strt dur rvbtime
i 100 0    12  1.1
//ins strt dur amp stsw ndsw bdw bal(0-1) rvsnd
i 10  0    2   .05 5000 500  20  .5       .1
i 10  3    1   .05 1500 5000 30  .5       .1
i 10  5    2   .05 850  1100 40  .5       .1
i 10  8    2   .05 1100 8000 50  .5       .1
//ins strt dur rvbtime
i 100 8    7   1.1
//ins strt dur amp stsw ndsw bdw bln(0-1) rvsnd
i 10  8    .5  .05 5000 1000 30  .5       .2
i 10  9    .5  .05 1000 8000 40  .5       .1
i 10  11   .5  .05 500  2100 50  .4       .2
i 10  12   .5  .05 2100 1220 75  .6       .1
i 10  13   .5  .05 1700 3500 100 .5       .2
//ins strt dur rvbtime
i 100 15   10  5
//ins strt dur amp stsw ndsw bdw bln(0-1) rvsnd
i 10  15   5   .01 8000 800  60  .5       .15
e
</CsScore>
</CsoundSynthesizer>
