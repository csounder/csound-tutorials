<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-grain-study-2-modern.csd: Granular Study with Formants
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 2, 0, 0, 2, .3, .4, .1, .3, .2, .1, .1)
Tab2@global:i = ftgen(2, 0, 4096, 19, 20, 400, 0, 30000, 4, 900000, 0, 50000)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 32, 19, .5, .5, 270, .5)
Tab5@global:i = ftgen(5, 0, 65536, 1, "hamlet.aif", 0, 4, 1, 3, 4)
Tab6@global:i = ftgen(6, 0, 16384, 9, .5, 1, 0)
Tab7@global:i = ftgen(7, 0, 4096, 10, 1)
Tab8@global:i = ftgen(8, 0, 4096, 10, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, .06, .08, .07, .6, .7)
Tab10@global:i = ftgen(10, 0, 16384, 10, 2, 0, 0, 2, .3, .4, .1, .3, .2, .1, .1, .2, .1, .1)

grvb@global:a init 0
grvb2@global:a init 0
grvb3@global:a init 0

instr 1

  amp:i = p4
  fund:i = p5
  form:i = p6
  oct:i = p7
  band:i = p8
  ris:i = p9
  dur:i = p10
  dec:i = p11
  olap:i = p12
  fn1:i = p13
  fn2:i = p14
  tdur:i = p3
  risee:i = p15
  dure:i = p16
  dece:i = p17
  iphs:i = p18
  imode:i = p19

  k1:k = linseg:k(0, p3 * 0.1, 0, p3 * 0.8, 6, p3 * 0.1, 6)
  a1:a = fof(amp, fund, form, k1, band, ris, dur, dec, olap, fn1, fn2, tdur, iphs, imode)
  a2:a = fof(amp, fund, form, k1, band, ris, dur, dec, olap, fn1, fn2, tdur, iphs, imode)
  a3:a = linen:a(a1, 0.5, p3 - 1, 0.5)
  a4:a = linen:a(a2, 0.5, p3 - 1, 0.5)

  left:a = a3
  right:a = a4

  outs left, right
endin

instr 2

  amp:i = p4
  fund:i = p5
  form:i = p6
  oct:i = p7
  band:i = p8
  ris:i = p9
  dur:i = p10
  dec:i = p11
  olap:i = p12
  fn1:i = p13
  fn2:i = p14
  tdur:i = p3
  rvbsnd:i = p15

  // ioct controls speed of repeats

  a6:a = oscil:a(20, 5, 1)
  a4:a = line:a(100, p3 * 0.1, 500)
  k1:k = linseg:k(0, p3 * 0.2, -0.3, p3 * 0.5, 6, p3 * 0.1, 6)
  // a5     linseg     0,  p3*.3,  20000,  p3*.4,  15000,  p3*.3,  0
  a3:a = oscil:a(20, 5, 1)

  a1:a = fof(amp, form, a4, k1, band, ris, dur, dec, olap, fn1, fn2, p3)
  a2:a = fof(amp, form, a4, k1, band, ris, dur, dec, olap, fn1, fn2, p3)

  left:a = a1
  right:a = a2

  outs left, right
  grvb = grvb + (left * rvbsnd)
endin

instr 3
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvb:a = nreverb(grvb, rvbtim, hiatn)
  outs rvb * 0.5, rvb * 0.49
  grvb = 0
endin

instr 4
  amp:i = p4
  time:i = p5
  resmp:i = p6
  fn1:i = p7
  beg:i = p8
  wsize:i = p9
  randw:i = p10
  overlap:i = p11
  fn2:i = p12
  tmode:i = p13
  rise:i = p14
  dur:i = p3
  dec:i = p16
  fn3:i = p17
  cps:i = p18
  randw2:i = p19
  cps2:i = p20
  rise2:i = p21
  dec2:i = p22

  k5:k = linen:k(cps, 3, 4, 0.1)
  k6:k = linen:k(cps2, 3, 4, 0.1)
  k1:k = linen:k(amp, rise, dur, dec)
  k2:k = oscil:k(k1, k5, fn3)
  k3:k = oscil:k(1, k6, fn3)
  k4:k = linen:k(resmp, rise2, p3, dec2)

  a1:a sndwarp k2, time, k4, fn1, beg, wsize, randw, overlap, fn2, tmode
  a2:a sndwarp k2, time, k4, fn1, beg, wsize, randw2, overlap, fn2, tmode

  left:a = a1 * (k3)
  right:a = a2 * (1 - k3)

  outs left, right
endin

instr 5

  dur:i = p3
  amp:i = p4
  freq:i = p5
  beans:i = p6
  damp:i = p7
  num:i = p8
  itimes:i = p9
  rise:i = p10
  durl:i = p11
  dec:i = p12
  filtf:i = p13
  exat:i = p14
  xdec:i = p15
  rvbsnd:i = p16
  k1:k = linen:k(amp, rise, durl, dec)
  k2:k = expon:k(exat, p3, xdec)
  a1:a = shaker(k1, freq * (k2 * 10), beans, damp, num, itimes)
  a2:a = butterlp(a1, filtf)
  a3:a = delay(a2, 7, 0.3)

  outs a2 + a3 * 0.5, a2 + a3 * 0.2
  grvb = grvb + (a2 + a3 * rvbsnd)
endin

instr 6

  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  rvbsnd:i = p6
  rise:i = p7
  dur = p8
  dec:i = p9
  fun:i = p10
  k1:k = linen:k(amp, rise, dur, dec)
  sig1:a = oscil:a(k1, freq * 0.099, fun)
  sig2:a = oscil:a(k1, freq * 1.01, fun)
  sig3:a = oscil:a(k1, freq * 1.02, fun)
  sig4:a = oscil:a(k1, freq * 0.098, fun)

  mix:a = (sig1 + sig2 + sig3 + sig4)

  outs mix, mix

  grvb2 = grvb2 + (mix * rvbsnd)

endin

instr 7
  dur:i = p3
  rvbtim:i = p4
  khdif:i = p5

  rvb:a = reverb2(grvb2, rvbtim, khdif)
  outs rvb, rvb * 1.1
  grvb2 = 0
endin

instr 8
  amp:i = p4
  time:i = p5
  resmp:i = p6
  fn1:i = p7
  beg:i = p8
  wsize:i = p9
  randw:i = p10
  overlap:i = p11
  fn2:i = p12
  tmode:i = p13
  rise:i = p14
  dur:i = p3
  dec:i = p16
  fn3:i = p17
  cps:i = p18
  randw2:i = p19
  cps2:i = p20
  rise2:i = p21
  dec2:i = p22

  k5:k = linen:k(cps, 3, 4, 0.1)
  k6:k = linen:k(cps2, 3, 4, 0.1)
  k1:k = linen:k(amp, rise, dur, dec)
  k2:k = oscil:k(k1, k5, fn3)
  k3:k = oscil:k(1, k6, fn3)
  k4:k = linen:k(resmp, rise2, p3, dec2)

  a1:a sndwarp k2, time, k4, fn1, beg, wsize, randw, overlap, fn2, tmode
  a2:a sndwarp k2, time, k4, fn1, beg, wsize, randw2, overlap, fn2, tmode

  left:a = a1 * (k3)
  right:a = a2 * (1 - k3)

  outs left, right
endin

instr 9

  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  rvbsnd:i = p6
  rise:i = p7
  dur2:i = p3
  dec:i = p8
  fun:i = p9
  k1:k = linen:k(amp, rise, dur2, dec)
  sig1:a = oscil:a(k1, freq * 0.099, fun)
  sig2:a = oscil:a(k1, freq * 1.01, fun)
  sig3:a = oscil:a(k1, freq * 1.02, fun)
  sig4:a = oscil:a(k1, freq * 0.098, fun)
  sig5:a = oscil:a(k1, freq * 1.05, fun)
  sig6:a = oscil:a(k1, freq * 0.089, fun)

  mixl:a = (sig1 + sig2 + sig5)
  mixr:a = (sig3 + sig4 + sig6)

  outs mixl, mixr

  grvb2 = grvb2 + (mixr * rvbsnd)

endin

instr 10
  dur:i = p3
  rvbtim:i = p4
  khdif:i = p5

  rvb:a = reverb2(grvb2, rvbtim, khdif)
  outs rvb, rvb * 1.1
  grvb2 = 0
endin

instr 11

  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  rvbsnd:i = p6
  rise:i = p7
  dur2:i = p3
  dec:i = p8
  fun:i = p9
  k1:k = linen:k(amp, rise, dur2, dec)
  sig1:a = oscil:a(k1, freq * 0.099, fun)
  sig2:a = oscil:a(k1, freq * 1.01, fun)
  sig3:a = oscil:a(k1, freq * 1.02, fun)
  sig4:a = oscil:a(k1, freq * 0.098, fun)
  sig5:a = oscil:a(k1, freq * 1.05, fun)
  sig6:a = oscil:a(k1, freq * 0.089, fun)

  k3:k = linen:k(amp, 2, 3, dec)
  a1:a = butterhp(sig1, 3000 + k3 * 100)
  a2:a = butterhp(sig2, 3000 + k3 * 100)
  a3:a = butterhp(sig3, 3000 + k3 * 100)
  a4:a = butterhp(sig4, 3000 + k3 * 100)
  a5:a = butterhp(sig5, 3000 + k3 * 100)
  a6:a = butterhp(sig6, 3000 + k3 * 100)
  mixl:a = (a1 + a2 + a3) * 25  // (a1+asig2+asig5+a1)
  mixr:a = (a4 + a5 + a6) * 25  // (asig3+asig4+asig6+a3)

  outs mixl, mixr               // *(-k3)

  grvb3 = grvb3 + (mixl * rvbsnd)

endin

instr 12
  dur:i = p3
  rvbtim:i = p4
  khdif:i = p5

  rvb:a = reverb2(grvb3, rvbtim, khdif)
  outs rvb * 1.1, rvb
  grvb3 = 0
endin
</CsInstruments>
<CsScore>
// first fn is sine for sineburst
//  f  #  time  size  gen  filcod  skiptime  format  channel

//    f   #    time     size   gen      pna         stra    phsa    dcoa     pnb   strb  phsb  dcob

// function 1 defines playback via GEN01
// function 2 defines windoe shaping ramp
// function3 difens the oscil shit
// ACHTUNG! dur of linen2(iresmp) must be dur of out(p3)

// for noisefilt

// Function 1 uses the GEN10 subroutine to compute a sine wave
// Function 2 uses GEN01 for sampel playback
// F 1  0 4097 10     1  .06   .08 .07 .6 .7
f 11 0 4096 5 1 2 .3 .2 .3 .4 .2 .1

// Ftable 10 for alt on EPiano pad

// FOR HP SNDWRP
f 11 0 65536 1 "hamlet.aif" 0 4 1 3 4

//  inst         start    dur      revtim   ihiatn

i 3 0 45 2 0

//  inst  start  dur   amp  5time 6resamp  7fn1  8beg  9wsize  10randw  11overl  12fn2  13tmod  14rise  15dur     16dec  17ifn3   18cps     19randw2      20cps2 21irise2 22idec2

i 4 12   6 .439 20 .3   5 0 240789 9000 10 6 2 .2 3 .9 7 8 8000 4 .1 0
i 4 20   4 .    .  .    . . .      .    .  . . .  . .  . . .    . .  .
i 4 25.5 3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 27   5 .    .  .    . . .      .    .  . . .  . .  . . .    . .  .
i 4 30   3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 33   6 .    .  .5   . . .      .    .  . . .  . .  . . .    . .  .
i 4 36   3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 39   7 .    .  .475 . . .      .    .  . . .  . .  . . .    . .  .

// I4     53.3  7      .   20    .350     .   .   240789   10000  10      .   2   .2   3      .9       .   .         8000   1  .1   0
// I4     53.3  7      .   20    .450     .   .   240789   10000  10      .   2   .2   3      .9       .   .         8000   5  .1   0

// end section

// I4     50   6      .   20    .3      .   .   240789   9000  10      .   2   .2   3      .9       .   .         8000   3  .1   0

// instr7= rev2 for Epiano   rvt  dif

i 7 0 36 4 .5

// inst  start  dur   amp  5time 6resamp  7fn1  8beg  9wsize  10randw  11overl  12fn2  13tmod  14rise  15dur     16dec  17ifn3   18cps     19randw2      20cps2 21irise2 22idec2

// instr10= rev2 for Epiano   rvt  dif

// instr12= rev2 for Epiano   rvt  dif
</CsScore>
</CsoundSynthesizer>
