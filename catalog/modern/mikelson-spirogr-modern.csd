<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-spirogr-modern.csd: Spirographs and a Klein Bottle
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1  // global initialization

  g2fqc@global:i = cpspch(p4)
  g3fqc@global:i = cpspch(p5)

endin

instr 2  // epicycloid or spirograph curve
  // this set of parametric equations defines the path traced by
  // a point on a circle of radius b rotating outside a circle of
  // radius a.

  ifqc:i = cpspch(p5)
  fqci:i = g2fqc
  g2fqc = ifqc
  ia:i = p6
  ib:i = p7
  hole:i = p8
  iscale:i = 1 / (ia + 2 * ib)

  ampenv:k = linseg:k(0, 0.02, p4 * iscale, p3 - 0.04, p4 * iscale, 0.02, 0)
  ptchenv:k = linseg:k(fqci, 0.2 * p3, ifqc, 0.8 * p3, ifqc)
  vibenv:k = linseg:k(0, 0.5, 0, 0.2, 1, 0.2, 1)
  kvibr:k = oscil:k(20, 8, 1)
  kfqc:k = ptchenv + kvibr * vibenv

  // sine and cosine
  cos1:a = oscil:a(ia + ib, kfqc, 1, 0.25)
  cos2:a = oscil:a(ib * hole, (ia - ib) / ib * kfqc, 1, 0.25)
  ax:a = cos1 + cos2

  sin1:a = oscil:a(ia + ib, kfqc, 1)
  sin2:a = oscil:a(ib, (ia - ib) / ib * kfqc, 1)
  ay:a = sin1 - sin2

  outs ampenv * ax, ampenv * ay

endin

instr 3  // hypocycloid or spirograph curve
  // this set of parametric equations defines the path traced by
  // a point on a circle of radius b rotating inside a circle of
  // radius a.

  ifqc:i = cpspch(p5)
  fqci:i = g3fqc
  g3fqc = ifqc
  ia:i = p6
  ib:i = p7
  hole:i = p8
  iscale:i = (ia < ib ? 1 / ib : 1 / ia)

  ampenv:k = linseg:k(0, 0.1, p4 * iscale, p3 - 0.2, p4 * iscale, 0.1, 0)
  ptchenv:k = linseg:k(fqci, 0.2 * p3, ifqc, 0.8 * p3, ifqc)
  vibenv:k = linseg:k(0, 0.5, 0, 0.2, 1, 0.2, 1)
  kvibr:k = oscil:k(20, 8, 1)
  kfqc:k = ptchenv + kvibr * vibenv

  // sine and cosine
  cos1:a = oscil:a(ia - ib, kfqc, 1, 0.25)
  cos2:a = oscil:a(ib * hole, (ia - ib) / ib * kfqc, 1, 0.25)
  ax:a = cos1 + cos2

  sin1:a = oscil:a(ia - ib, kfqc, 1)
  sin2:a = oscil:a(ib, (ia - ib) / ib * kfqc, 1)
  ay:a = sin1 - sin2

  outs ampenv * ax, ampenv * ay

endin

instr 4  // banchoff klein bottle

  fqc:i = cpspch(p5)
  iu:i = p6
  iv:i = p7
  rt2:i = sqrt(2)

  ampenv:k = linseg:k(0, 0.02, p4, p3 - 0.04, p4, 0.02, 0)

  // cosines
  cosu:a = oscil:a(1, iu * fqc, 1, 0.25)
  cosu2:a = oscil:a(1, iu * fqc / 2, 1, 0.25)
  cosv:a = oscil:a(1, iv * fqc, 1, 0.25)

  // sines
  sinu:a = oscil:a(1, iu * fqc, 1)
  sinu2:a = oscil:a(1, iu * fqc / 2, 1)
  sinv:a = oscil:a(1, iv * fqc, 1)

  // compute x and y
  ax:a = cosu * (cosu2 * (rt2 + cosv) + sinu2 * sinv * cosv)
  ay:a = sinu * (cosu2 * (rt2 + cosv) + sinu2 * sinv * cosv)

  // low frequency rotation in spherical coordinates z, phi, theta.
  lfsinth:k = oscil:k(1, 4, 1)
  lfsinph:k = oscil:k(1, 1, 1)
  lfcosth:k = oscil:k(1, 4, 1, 0.25)
  lfcosph:k = oscil:k(1, 1, 1, 0.25)

  aox:a = -ax * lfsinth + ay * lfcosth
  aoy:a = -ax * lfsinth * lfcosph - ay * lfsinth * lfcosph + lfsinph

  outs ampenv * aox, ampenv * aoy

endin
</CsInstruments>
<CsScore>
t 0 400

// Instrument 1 initializes pitches for use in portamento instruments.
//  Start Dur Pitch2 Pitch3
i 1 0     1   7.09   10.00

// EPICYCLOID
//  Start Dur Amp  Frqc A   B   Hole
i 2 0     6   .11  8.00 10  2   1
i 2 4     4   .    7.11 5.6 .4  .8
i 2 +     4   .    8.05 2   8.5 .7
i 2 .     2   .    8.02 4   5   .6
i 2 .     2   .    8.02 5   .5  1.2
i 2 0     2   .33  7.09 5.6 .4  1.8
i 2 0     2   .33  7.09 4   5   .6
i 4 0     16  .137 7.00 4   5

// HYPOCYCLOID
//  Start Dur Amp Frqc A   B   Hole
i 3 16    6   .11 8.00 10  2   1
i 3 20    4   .   7.11 5.6 .4  .8
i 3 +     4   .   8.05 2   8.5 .7
i 3 .     2   .   8.02 4   5   .6
i 3 .     2   .   8.02 5   .5  1.2
// KLEIN BOTTLE
//  Start Dur Amp   Frqc U   V
i 4 32    6   .0824 6.00 3   2
i 4 36    4   .     5.11 5.6 .4
i 4 +     4   .     6.05 2   8.5
i 4 .     2   .     6.02 4   5
i 4 .     2   .     6.02 5   .5
</CsScore>
</CsoundSynthesizer>
