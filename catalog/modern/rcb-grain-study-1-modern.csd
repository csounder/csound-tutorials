<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-grain-study-1-modern.csd: Granular Study with Three Reverbs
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
Tab5@global:i = ftgen(5, 0, 65536, 1, "perotin.aif", 0, 4, 1, 3, 4)
Tab6@global:i = ftgen(6, 0, 16384, 9, .5, 1, 0)
Tab7@global:i = ftgen(7, 0, 4096, 10, 1)
Tab8@global:i = ftgen(8, 0, 4096, 10, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, .06, .08, .07, .6, .7)
Tab10@global:i = ftgen(10, 0, 16384, 10, 2, 0, 0, 2, .3, .4, .1, .3, .2, .1, .1, .2, .1, .1)

grvb@global:a init 0
grvb2@global:a init 0
grvb3@global:a init 0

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
f 11 0 65536 1 "perotin.aif" 0 4 1 3 4

//  inst         start    dur      revtim   ihiatn

i 3 0 45 2 0

//  inst  start  dur   amp  5time 6resamp  7fn1  8beg  9wsize  10randw  11overl  12fn2  13tmod  14rise  15dur     16dec  17ifn3   18cps     19randw2      20cps2 21irise2 22idec2

i 4 12   6 .179 20 .3   5 0 240789 9000 10 6 2 .2 3 .9 7 8 8000 4 .1 0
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
</CsScore>
</CsoundSynthesizer>
