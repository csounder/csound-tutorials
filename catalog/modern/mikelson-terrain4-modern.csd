<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-terrain4-modern.csd: Terrain Lead with Echo
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1024, -7, 0, 512, 1, 512, 0)  // FADEIN/OUT/PANRLR
Tab4@global:i = ftgen(4, 0, 1024, -7, 1, 1024, 1)  // CONST 1
Tab83@global:i = ftgen(83, 0, 1024, -7, 0, 256, 1, 256, .5, 256, .8, 256, 0)  // PAN
Tab71@global:i = ftgen(71, 0, 1024, -7, 1, 512, 1, 256, 1, 256, .5)  // FADE

// terrain mapping example
// coded by hans mikelson
// july 15, 1998

zakinit 50, 50                             // initialize the ZAK channels

// sine modulation
instr 3

  dur:i = p3                               // duration
  amp:i = p4                               // amplitude
  fqc:i = p5                               // frequency
  phase:i = p6                             // phase offset
  ioutch:i = p7                            // output channel

  rad1:k = oscili:k(amp, fqc, 1, phase)    // sine wave oscillator
  kout:k = rad1 + 2 * amp                  // make it positive
  zkw kout, ioutch                         // send it out on the k-channel

endin

// 4D
// w=sin^2*(sqrt(x^2+y^2+z^2))
instr 5

  dur:i = p3                               // duration
  amp:i = p4                               // amplitude
  fqc:i = cpspch(p5)                       // convert pitch to frequency
  wamp:i = p6                              // amplitude of the w dimension
  outch1:i = p7                            // output audio channel 1
  outch2:i = p8                            // output audio channel 2
  outch3:i = p9                            // output audio channel 3
  outch4:i = p10                           // output audio channel 4

  dclick:k = linseg:k(0, 0.02, amp, dur - 0.04, amp, 0.02, 0) // de-click envelope
  rminor:k = oscil:k(5, 0.2, 1)            // modulate the minor radius
  rminor = rminor + 6                      // make it positive
  rmajor:k = rminor + 1                    // major radius is 1 bigger than minor

  sin1:a = oscil:a(rminor, fqc, 1)         // minor circle y coordinate
  cos1:a = oscil:a(rminor, fqc, 1, 0.25)   // minor circle x coordinate
  sin2:a = oscil:a(rmajor, fqc / 4, 1)     // major circle y coordinate
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25) // major circle x coordinate

  ax:a = sin1 + cos2                       // this orbit is a spiral on
  ay:a = cos1                              // the surface of a torus whose
  az:a = sin2                              // radius is being modulated.

  aw1:a = sin(sqrt(ax * ax + ay * ay + az * az)) // compute the surface a bumpy 4 dimensional surface
  aw:a = aw1 * aw1 - 0.5                   // remove some DC offset

  zawm ax * dclick, outch1                 // output to the ZAK audio channels
  zawm ay * dclick, outch2
  zawm az * dclick, outch3
  zawm aw * dclick * wamp, outch4

endin

// Z=X-1/12*X^3-1/4*Y^2
// lead 1
instr 12

  dur:i = p3                               // duration
  amp:i = p4                               // amplitude
  ifqc:i = cpspch(p5)                      // convert pitch to frequency
  modch:i = p6                             // control channel input
  petal:i = p7                             // number of petals on the rose curve
  ioutch:i = p8                            // output audio channel

  mod1:k = zkr(modch)                      // read control channel

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope
  pfade:k = linseg:k(0, 0.2, 0, 0.2, 0.01, dur - 0.4, 0.005) // vibrato fade
  plfo:k = oscil:k(pfade, 6, 1)            // vibrato
  kfqc:k = (1 + plfo) * ifqc               // modulate the pitch

  rose:a = oscil:a(mod1, petal * kfqc, 1)  // rose curve
  ax:a = oscil:a(rose, kfqc, 1)            // convert from polar to
  ay:a = oscil:a(rose, kfqc, 1, 0.25)      // rectangular coordinates

  az:a = ax - ax * ax * ax / 12 - ay * ay / 4 + 0.5 // compute the surface
  dcblk:a = butterhp(az, 20)               // remove the DC component

  zaw dcblk * dclick, ioutch               // output to a ZAK audio channel

endin

// Z=-5*X/(X^2+Y^2+1)
// squarish lead 2
instr 13

  dur:i = p3                               // duration
  amp:i = p4                               // amplitude
  fqc:i = cpspch(p5)                       // convert pitch to frequency
  modch:i = p6                             // control channel
  petal:i = p7                             // number of petals on the rose curve
  detun:i = p8                             // detune amount

  fqc1:i = fqc * (1 + detun)               // add some chorusing
  fqc2:i = fqc * (1 - detun * 0.9)         // and stereo detuning

  mod1:k = zkr(modch)                      // read from the modulation control channel
  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope

  rose:a = oscil:a(mod1 + 1, petal * fqc, 1) // rose curve
  ax:a = oscil:a(rose, fqc, 1)             // convert from polar to
  ay:a = oscil:a(rose, fqc, 1, 0.25)       // rectangular coordinates
  az:a = -5 * ax / (ax * ax + ay * ay + 1) // compute the surface for oscillator 1

  rose1:a = oscil:a(mod1 + 1, petal * fqc1, 1) // rose curve
  ax1:a = oscil:a(rose1, fqc1, 1)          // convert from polar to
  ay1:a = oscil:a(rose1, fqc1, 1, 0.25)    // rectangular coordinates
  az1:a = -5 * ax1 / (ax1 * ax1 + ay1 * ay1 + 1) // compute the surface for oscillator 2

  rose2:a = oscil:a(mod1 + 1, petal * fqc2, 1) // rose curve
  ax2:a = oscil:a(rose2, fqc2, 1)          // convert from polar to
  ay2:a = oscil:a(rose2, fqc2, 1, 0.25)    // rectangular coordinates
  az2:a = -5 * ax2 / (ax2 * ax2 + ay2 * ay2 + 1) // compute the surface for oscillator 3

  dcblkl:a = butterhp((az + az1) / 2, 20)  // block DC
  dcblkr:a = butterhp((az + az2) / 2, 20)  // block DC

  outs dcblkl * dclick, dcblkr * dclick    // output stereo

endin

// terrain mapped bass
// z=sqrt(x^4+y^4-x^2-y^2-x^2Y^2+1)
instr 19

  dur:i = p3                               // duration
  iamp:i = p4                              // amplitude
  amp1:a init iamp                         // used to balance the signal
  ifqc:i = cpspch(p5)                      // convert pitch to frequency
  kch1:i = p6                              // input control 1
  kch2:i = p7                              // input control 2
  bndtab:i = p8                            // pitch bend table

  kamp:k = linseg:k(0, 0.01, 2, 0.1, 1.5, dur - 0.21, 1, 0.1, 0) // amp envelope

  rad1:k = zkr(kch1)                       // read in radius 1
  rad2:k = zkr(kch2)                       // read in radius 2

  bend:k = oscil:k(1, 1 / dur, bndtab)     // pitch bend
  kfqc:k = bend * ifqc                     // adjust frequency by pitch bend

  sin1:a = oscil:a(rad1, kfqc, 1)          // y component of circle radius 1
  cos1:a = oscil:a(rad1, kfqc, 1, 0.25)    // x component of circle radius 1
  sin2:a = oscil:a(rad2, kfqc, 1, 0.5)     // y component of circle radius 2
  cos2:a = oscil:a(rad2, kfqc, 1, 0.75)    // x component of circle radius 2

  ax1:a = sin1 + 0.35                      // offset the circle centers a bit
  ay1:a = cos1 - 0.80                      // so the waves are assymmetrical.
  ax2:a = sin2 + 0.5
  ay2:a = cos2 - 0.20

  xsq1:a = ax1 * ax1                       // compute x^2 and y^2 in advance
  ysq1:a = ay1 * ay1                       // to save time.
  xsq2:a = ax2 * ax2
  ysq2:a = ay2 * ay2

  // compute the surface
  az1:a = sqrt(xsq1 * xsq1 + ysq1 * ysq1 - xsq1 - ysq1 - xsq1 * ysq1 + 1)
  az2:a = sqrt(xsq2 * xsq2 + ysq2 * ysq2 - xsq2 - ysq2 - xsq2 * ysq2 + 1)

  bal1:a = balance(az1, amp1)              // balance the signal
  bal2:a = balance(az2, amp1)              // balance the signal

  out1:a = butterhp(bal1, 10)              // DC blocking filter
  out2:a = butterhp(bal2, 10)              // DC blocking filter

  outs out1 * kamp, out2 * kamp            // stereo output

endin

// pulsar
// z=sqrt((1-x^2)*((1-y)+y*cos(1/x)))
instr 8

  dur:i = p3                               // duration
  iamp:i = p4                              // amplitude
  fqc:i = p5                               // frequency
  modch:i = p6                             // modulation channel
  pantab:i = p7                            // panner table
  amptab:i = p8                            // fader table

  mod:k = zkr(modch)                       // read the modulation
  kpan:k = oscili:k(1, 1 / dur, pantab)    // panner
  panl:k = sqrt(kpan)                      // pan left
  panr:k = sqrt(1 - kpan)                  // pan right
  kamp:k = oscili:k(iamp, 1 / dur, amptab) // amplitude fader
  ka:k = 0.01 + mod                        // cardioid a
  kb:k = 0.1 + mod * 0.2                   // cardioid b

  cardi:a = oscil:a(kb, fqc, 1)            // cardioid curve
  ax1:a = oscil:a(ka + cardi, fqc, 1)      // convert from polar to
  ax:a = ax1
  ay:a = oscil:a(ka + cardi, fqc, 1, 0.25) // rectangular coordinates
  az:a = sqrt((1 - ax * ax) * ((1 - ay) + ay * cos(1 / (ax * ax + 0.01)))) - 1 // compute the surface

  aout:a = butterhp(az, 20)                // Remove DC
  outs aout * kamp * panl, aout * kamp * panr // output stereo with panning and fading

endin

// 4 space planar rotations
instr 51

  fqc:i = p4                               // frequency
  phase:i = p5                             // phase offset
  plane:i = p6                             // plane number
  nxx:i = p7                               // input for x coordinate
  iny:i = p8                               // input for y coordinate
  nzz:i = p9                               // input for z coordinate
  inw:i = p10                              // input for w coordinate
  outx:i = p11                             // output for x coordinate
  outy:i = p12                             // output for y coordinate
  ioutz:i = p13                            // output for z coordinate
  outw:i = p14                             // output for w coordinate

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase) // cosine
  sint:k = oscil:k(1, fqc, 1, phase)       // sine

  ax:a = zar(nxx)                          // read in audio channels x, y, z and w
  ay:a = zar(iny)
  az:a = zar(nzz)
  aw:a = zar(inw)

  // rotation in x-y plane
  if (plane != 1) goto next1
  axr:a = ax * cost + ay * sint
  ayr:a = -ax * sint + ay * cost
  azr:a = az
  awr:a = aw
  goto nextend

  // rotation in x-z plane
next1:
  if (plane != 2) goto next2
  axr = ax * cost + az * sint
  ayr = ay
  azr = -ax * sint + az * cost
  awr = aw
  goto nextend

  // rotation in y-z plane
next2:
  if (plane != 3) goto next3
  axr = ax
  ayr = ay * cost + az * sint
  azr = -ay * sint + az * cost
  awr = aw
  goto nextend

  // rotation in x-w plane
next3:
  if (plane != 4) goto next4
  axr = ax * cost + aw * sint
  ayr = ay
  azr = az
  awr = -ax * sint + aw * cost
  goto nextend

  // rotation in y-w plane
next4:
  if (plane != 5) goto next5
  axr = ax
  ayr = ay * cost + aw * sint
  azr = az
  awr = -ay * sint + aw * cost
  goto nextend

  // rotation in z-w plane
next5:
  if (plane != 6) goto nextend
  axr = ax
  ayr = ay
  azr = az * cost + aw * sint
  awr = -az * sint + aw * cost

nextend:
  zaw axr, outx                            // output audio x, y, z and w
  zaw ayr, outy
  zaw azr, ioutz
  zaw awr, outw

endin

// mixer section
instr 95

  dur:i = p3                               // duration
  iamp:i = p4                              // amplitude
  fadtab:i = p5                            // fader table
  iinch:i = p6                             // input channel
  pantab:i = p7                            // panner table

  in1:a = zar(iinch)                       // read audio input channel

  kamp:k = oscili:k(iamp, 1 / dur, fadtab) // fader
  kpan:k = oscili:k(1, 1 / dur, pantab)    // panner
  panl:k = sqrt(kpan)                      // pan left
  panr:k = sqrt(1 - kpan)                  // pan right
  outs in1 * kamp * panl, in1 * kamp * panr // output stereo with fader and panner

endin

// clear audio & control channels
instr 99

  zacl 0, 50                               // clear audio channels 0 to 30
  zkcl 0, 50                               // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// TERRAIN MAPPING
// Composition by hans mikelson february 1998
// All instruments in this composition were based on terrain mapping.

// TERRAIN LEAD 1

// 2ND VERSE SAME AS THE FIRST...
// SINE OSCILLATOR
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 0.0 32.0 1   .5  0     3
// TERRAIN
//   Sta Dur  Amp  Pitch ModKCh Petals OutCh
i 12 0   2.0  .305 7.00  3      2.99   20
i 12 +   .    .    7.02  .      .      .
i 12 .   .    .    7.03  .      .      .
i 12 .   1.75 .    7.02  .      .      .
i 12 .   .25  .    6.10  .      .      .
i 12 8   2.0  .305 7.00  .      .      .
i 12 +   2.0  .    7.02  .      .      .
i 12 .   .    .    7.03  .      .      .
i 12 .   1.75 .    7.07  .      .      .
i 12 .   .25  .    7.10  .      .      .
i 12 16  2.0  .305 8.00  .      .      .
i 12 +   .    .    7.10  .      .      .
i 12 .   .    .    7.08  .      .      .
i 12 .   1.75 .    7.07  .      .      .
i 12 .   .25  .    6.10  .      .      .
i 12 24  2.00 .305 7.00  3      2.99   .
i 12 +   .    .    7.02  .      .      .
i 12 .   .25  .    7.07  .      .      .
i 12 .   3.75 .    7.00  .      .      .
// MIXER
//   Sta Dur Amp Fader InCh Panner
i 95 0   32  1   71    20   83

// CLEAR ZAK
//      Sta  Dur
i 99 0 32
</CsScore>
</CsoundSynthesizer>
