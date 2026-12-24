<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-parosc-modern.csd: Curves You Can Hear
// Hans Mikelson. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 1, 1024, 1)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1, 400, 1, 224, 1.5, 400, 1.5)
Tab4@global:i = ftgen(4, 0, 1024, -7, 1, 400, 1, 224, 0.5, 400, 0.5)
Tab5@global:i = ftgen(5, 0, 1024, -8, 1, 256, 3, 256, .2, 256, 2, 256, 1)

// parametric equation oscillators

// cycloid curve
// this set of parametric equations defines the path traced by
// a point on a circle of radius b rotating outside or inside
// a circle of radius a.
instr 2
  setksmps 1

  dur:i = p3                                 // duration
  iamp:i = p4                                // amplitude
  ifqc:i = cpspch(p5)                        // convert pitch to frequency
  ia:i = p6                                  // radius circle a
  ib:i = p7                                  // radius circle b
  hole:i = p8                                // position along circle b radius which is followed
  sgn:i = p9                                 // sign +=outside circle, -=inside circle
  ipbnd:i = p10                              // pitch bend table
  bndrt:i = p11                              // pitch bend rate
  iscale:i = 1 / (ia + 2 * ib)               // scaling factor to normalize volume

  apbnd:a = oscil:a(1, bndrt / dur, ipbnd)   // pitch bend
  aamp:a = linseg:a(0, 0.02, iamp * iscale, dur - 0.04, iamp * iscale, 0.02, 0) // declick envelope
  afqc:a = apbnd * ifqc                      // bend the pitch

  // sine and cosine
  cos1:a = oscil:a(ia + ib * sgn, afqc, 1, 0.25) // cosine equation 1
  cos2:a = oscil:a(ib * hole, (ia - ib) / ib * afqc, 1, 0.25) // cosine equation 2
  ax:a = cos1 + cos2                         // x value is the sum of the cosines

  sin1:a = oscil:a(ia + ib * sgn, afqc, 1)   // sine equation 1
  sin2:a = oscil:a(ib * hole, (ia - ib) / ib * afqc, 1) // sine equation 2
  ay:a = sin1 - sin2                         // y value is the difference of the sines

  outs aamp * ax, aamp * ay                  // declick and output

endin

// butterfly curves
instr 7
  setksmps 1

  dur:i = p3                                 // duration
  iamp:i = p4                                // amplitude
  fqc:i = cpspch(p5)                         // convert pitch to frequency
  ia:i = p6                                  // parameter a
  ib:i = p7                                  // parameter b
  ic:i = p8                                  // parameter c
  id:i = p9                                  // parameter d
  ie:i = p10                                 // parameter e

  kamp:k = linseg:k(0, 0.001, iamp, dur - 0.002, iamp, 0.001, 0) // declick amplitude envelope

  lfo1:k = oscil:k(0.01, 6, 1)               // LFO 1
  rmp1:k = linseg:k(0, 0.1, 0, 0.2, 1, p3 - 0.3, 1) // ramp 1

  lfo2:k = oscil:k(0.02, 4, 1)               // LFO 2
  rmp2:k = linseg:k(0, 0.4, 1, p3 - 0.2, 1)  // Ramp 2

  kc:k = linseg:k(0.5 * ic, dur * 0.5, ic * 2, dur * 0.5, 0.5 * ic) // modulate c with an envelope
  kb:k = ib * (1 + lfo1 * rmp1)              // modulate b with an LFO
  kd:k = id * (1 + lfo2 * rmp2)              // modulate d with an LFO

  // cosines
  cos1:a = oscil:a(1, fqc, 1, 0.25)          // cosine 1
  cos2:a = oscil:a(ia, kb * fqc, 1, 0.25)    // cosine 2
  cos3:a = oscil:a(1, fqc / kd, 1, 0.25)     // cosine 3

  // sines
  sin1:a = oscil:a(1, fqc, 1)                // sine 1
  sin2:a = pow:a(sin1, ic)                   // sine 2
  sin3:a = oscil:a(1, fqc / kd, 1)           // sine 3

  rho:a = exp(ie * cos1) - cos2 + sin2       // generate the radius

  ax:a = rho * cos3                          // generate x value
  ay:a = rho * sin3                          // generate y value

  outs ax * kamp, ay * kamp                  // declick and output

endin

// spherical lissajous figures
instr 8
  setksmps 1

  dur:i = p3                                 // duration
  iamp:i = p4                                // amplitude
  fqc:i = cpspch(p5)                         // convert pitch to frequency
  iu:i = p6                                  // u parameter
  iv:i = p7                                  // v parameter
  rt2:i = sqrt(2)                            // square root of 2
  radius:i = 1                               // radius is 1

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // declick envelope

  cos1:a = oscil:a(1, 0.5, 1, 0.25)
  sin1:a = oscil:a(1, 0.5, 1)

  // cosines
  cosu:a = oscil:a(1, iu * fqc, 1, 0.25)     // cosine of frequency u
  cosv:a = oscil:a(1, iv * fqc, 1, 0.25)     // cosine of frequency v

  // sines
  sinu:a = oscil:a(1, iu * fqc, 1)           // sine of frequency u
  sinv:a = oscil:a(1, iv * fqc, 1)           // sine of frequency v

  // compute x and y
  ax:a = radius * sinu * cosv                // compute x value
  ay:a = radius * sinu * sinv                // compute y value
  az:a = radius * cosu                       // compute z value
  az1:a = az * cos1                          // modulate z value for x
  az2:a = az * sin1                          // modulate z value for y
  outs (ax + az1) * kamp / 2, (ay + az2) * kamp / 2 // scale x and y values and add z

endin
</CsInstruments>
<CsScore>
// CYCLOID
//  Sta Dur Amp Pitch A   B   Hole Sign PBend BRate
i 2 0   .4  .61 8.00  8   2   1    1    3     1
i 2 +   .   .   7.11  5.6 .4  .8   -1   2     .
i 2 .   .   .   8.05  2   8.5 .7   -1   4     .
i 2 .   .   .   8.07  5   3   2    1    2     .

i 2 . .4 .61 8.00 8   2   1  1  3 .
i 2 . .  .   7.07 5.6 .4  .8 -1 2 .
i 2 . .  .   8.03 2   8.5 .7 -1 4 .
i 2 . .  .   8.00 5   3   2  1  2 .

i 2 . 1.6 .61 8.00 5 3 2 1 5 8

// BUTTERFLY CURVES
//  Sta Dur Amp  Frqc A   B C  D  E
i 7 5   .4  .122 7.00 2   4 5  22 1
i 7 +   .   .    7.07 2.1 6 7  30 .9
i 7 .   .   .    8.00 3.1 8 15 48 1
i 7 .   .   .    7.00 3.1 8 7  50 1
i 7 .   .   .    7.07 2.5 3 3  90 .8
i 7 .   .   .    8.00 3.1 8 9  80 1

// SPHERICAL LISSAJOUS
//  Sta Dur Amp  Frqc U   V
i 8 7.5 .2  .763 6.00 3   4
i 8 +   .   .793 5.09 2   7
i 8 .   .   .763 6.04 5.3 4.7
i 8 .   .   .793 6.08 1   2
i 8 .   .   .763 6.04 5.3 4.7
i 8 .   .   .793 6.08 .7  3
i 8 .   .   .763 6.04 2.1 3.6
i 8 .   .   .793 6.08 .99 2.01
i 8 .   .   .763 6.00 3   4
i 8 .   .   .793 5.09 2   7
i 8 .   .   .763 6.04 5.3 4.7
i 8 .   .   .793 6.08 1   2
i 8 .   .   .763 6.04 5.3 4.7
i 8 .   .   .793 6.08 .7  3
i 8 .   .   .763 6.04 2.1 3.6
i 8 .   .8  .793 6.08 .99 2.01
</CsScore>
</CsoundSynthesizer>
