<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-terrain-modern.csd: Wave Terrain Piece
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 1024, -7, 0, 512, 1, 512, 0)  // FadeIn/Out/PanRLR
Tab4@global:i = ftgen(4, 0, 1024, -7, 1, 1024, 1)  // Const 1
Tab83@global:i = ftgen(83, 0, 1024, -7, 0, 256, 1, 256, .5, 256, .8, 256, 0)  // Pan
Tab70@global:i = ftgen(70, 0, 1024, -7, .5, 128, 1, 128, 1, 768, 1)  // Pan
Tab71@global:i = ftgen(71, 0, 1024, -7, 1, 512, 1, 256, 1, 256, .5)  // Fade
Tab80@global:i = ftgen(80, 0, 1024, -7, 1, 1024, 1)  // PanL
Tab81@global:i = ftgen(81, 0, 1024, -7, 0, 1024, 0)  // PanR
Tab85@global:i = ftgen(85, 0, 1024, -7, 1, 1024, 0)  // PanLR
Tab86@global:i = ftgen(86, 0, 1024, -7, 0, 1024, 1)  // PanLR
Tab75@global:i = ftgen(75, 0, 1024, -7, 0, 256, 1, 512, 1, 256, 0)  // FadeInOut

// terrain mapping example
// coded by hans mikelson
// july 15, 1998

zakinit 50, 50                               // initialize the ZAK channels

// Sine Modulation
instr 3

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  fqc:i = p5                                 // frequency
  phase:i = p6                               // phase offset
  ioutch:i = p7                              // output channel

  rad1:k = oscili:k(amp, fqc, 1, phase)      // sine wave oscillator
  kout:k = rad1 + 2 * amp                    // make it positive
  zkw kout, ioutch                           // send it out on the k-channel

endin

// 4D
// w=sin^2*(sqrt(x^2+y^2+z^2))
instr 5

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  fqc:i = cpspch(p5)                         // convert pitch to frequency
  wamp:i = p6                                // amplitude of the w dimension
  outch1:i = p7                              // output audio channel 1
  outch2:i = p8                              // output audio channel 2
  outch3:i = p9                              // output audio channel 3
  outch4:i = p10                             // output audio channel 4

  dclick:k = linseg:k(0, 0.02, amp, dur - 0.04, amp, 0.02, 0) // de-click envelope
  rminor:k = oscil:k(5, 0.2, 1)              // modulate the minor radius
  rminor = rminor + 6                        // make it positive
  rmajor:k = rminor + 1                      // major radius is 1 bigger than minor

  sin1:a = oscil:a(rminor, fqc, 1)           // minor circle y coordinate
  cos1:a = oscil:a(rminor, fqc, 1, 0.25)     // minor circle x coordinate
  sin2:a = oscil:a(rmajor, fqc / 4, 1)       // major circle y coordinate
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25) // major circle x coordinate

  ax:a = sin1 + cos2                         // this orbit is a spiral on
  ay:a = cos1                                // the surface of a torus whose
  az:a = sin2                                // radius is being modulated.

  aw1:a = sin(sqrt(ax * ax + ay * ay + az * az)) // compute the surface a bumpy 4 dimensional surface
  aw:a = aw1 * aw1 - 0.5                     // remove some DC offset

  zawm ax * dclick, outch1                   // output to the ZAK audio channels
  zawm ay * dclick, outch2
  zawm az * dclick, outch3
  zawm aw * dclick * wamp, outch4

endin

// Z=X-1/12*X^3-1/4*Y^2
// lead 1
instr 12

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  ifqc:i = cpspch(p5)                        // convert pitch to frequency
  modch:i = p6                               // control channel input
  petal:i = p7                               // number of petals on the rose curve
  ioutch:i = p8                              // output audio channel

  mod1:k = zkr(modch)                        // read control channel

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope
  pfade:k = linseg:k(0, 0.2, 0, 0.2, 0.01, dur - 0.4, 0.005) // vibrato fade
  plfo:k = oscil:k(pfade, 6, 1)              // vibrato
  kfqc:k = (1 + plfo) * ifqc                 // modulate the pitch

  rose:a = oscil:a(mod1, petal * kfqc, 1)    // rose curve
  ax:a = oscil:a(rose, kfqc, 1)              // convert from polar to
  ay:a = oscil:a(rose, kfqc, 1, 0.25)        // rectangular coordinates

  az:a = ax - ax * ax * ax / 12 - ay * ay / 4 + 0.5 // compute the surface
  dcblk:a = butterhp(az, 20)                 // remove the DC component

  zaw dcblk * dclick, ioutch                 // output to a ZAK audio channel

endin

// Z=-5*X/(X^2+Y^2+1)
// squarish lead 2
instr 13

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  fqc:i = cpspch(p5)                         // convert pitch to frequency
  modch:i = p6                               // control channel
  petal:i = p7                               // number of petals on the rose curve
  detun:i = p8                               // detune amount

  fqc1:i = fqc * (1 + detun)                 // add some chorusing
  fqc2:i = fqc * (1 - detun * 0.9)           // and stereo detuning

  mod1:k = zkr(modch)                        // read from the modulation control channel
  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope

  rose:a = oscil:a(mod1 + 1, petal * fqc, 1) // rose curve
  ax:a = oscil:a(rose, fqc, 1)               // convert from polar to
  ay:a = oscil:a(rose, fqc, 1, 0.25)         // rectangular coordinates
  az:a = -5 * ax / (ax * ax + ay * ay + 1)   // compute the surface for oscillator 1

  rose1:a = oscil:a(mod1 + 1, petal * fqc1, 1) // rose curve
  ax1:a = oscil:a(rose1, fqc1, 1)            // convert from polar to
  ay1:a = oscil:a(rose1, fqc1, 1, 0.25)      // rectangular coordinates
  az1:a = -5 * ax1 / (ax1 * ax1 + ay1 * ay1 + 1) // compute the surface for oscillator 2

  rose2:a = oscil:a(mod1 + 1, petal * fqc2, 1) // rose curve
  ax2:a = oscil:a(rose2, fqc2, 1)            // convert from polar to
  ay2:a = oscil:a(rose2, fqc2, 1, 0.25)      // rectangular coordinates
  az2:a = -5 * ax2 / (ax2 * ax2 + ay2 * ay2 + 1) // compute the surface for oscillator 3

  dcblkl:a = butterhp((az + az1) / 2, 20)    // block DC
  dcblkr:a = butterhp((az + az2) / 2, 20)    // block DC

  outs (dcblkl * dclick) / 32768, (dcblkr * dclick) / 32768 // output stereo

endin

// Z=-5*X/(X^2+Y^2+1)
// squarish lead 2
instr 14

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  fqc:i = cpspch(p5)                         // convert pitch to frequency
  modch:i = p6                               // control channel
  petal:i = p7                               // number of petals on the rose curve
  detun:i = p8                               // detune amount
  fade:i = p9                                // fade in and out

  fqc1:i = fqc * (1 + detun)                 // add some chorusing
  fqc2:i = fqc * (1 - detun * 0.9)           // and stereo detuning

  mod1:k = zkr(modch)                        // read from the modulation control channel
  dclick:k = linseg:k(0, fade, amp, dur - 2 * fade, amp, fade, 0) // De-Click envelope

  rose:a = oscil:a(mod1 + 1, petal * fqc, 1) // rose curve
  ax:a = oscil:a(rose, fqc, 1)               // convert from polar to
  ay:a = oscil:a(rose, fqc, 1, 0.25)         // rectangular coordinates
  az:a = -5 * ax / (ax * ax + ay * ay + 1)   // compute the surface for oscillator 1

  rose1:a = oscil:a(mod1 + 1, petal * fqc1, 1) // rose curve
  ax1:a = oscil:a(rose1, fqc1, 1)            // convert from polar to
  ay1:a = oscil:a(rose1, fqc1, 1, 0.25)      // rectangular coordinates
  az1:a = -5 * ax1 / (ax1 * ax1 + ay1 * ay1 + 1) // compute the surface for oscillator 2

  rose2:a = oscil:a(mod1 + 1, petal * fqc2, 1) // rose curve
  ax2:a = oscil:a(rose2, fqc2, 1)            // convert from polar to
  ay2:a = oscil:a(rose2, fqc2, 1, 0.25)      // rectangular coordinates
  az2:a = -5 * ax2 / (ax2 * ax2 + ay2 * ay2 + 1) // compute the surface for oscillator 3

  dcblkl:a = butterhp((az + az1) / 2, 20)    // block DC
  dcblkr:a = butterhp((az + az2) / 2, 20)    // block DC

  outs (dcblkl * dclick) / 32768, (dcblkr * dclick) / 32768 // output stereo

endin

// terrain mapped bass
// z=sqrt(x^4+y^4-x^2-y^2-x^2Y^2+1)
instr 19

  dur:i = p3                                 // duration
  iamp:i = p4                                // amplitude
  amp1:a init iamp                           // used to balance the signal
  ifqc:i = cpspch(p5)                        // convert pitch to frequency
  kch1:i = p6                                // input control 1
  kch2:i = p7                                // input control 2
  bndtab:i = p8                              // pitch bend table

  kamp:k = linseg:k(0, 0.01, 2, 0.1, 1.5, dur - 0.21, 1, 0.1, 0) // amp envelope

  rad1:k = zkr(kch1)                         // read in radius 1
  rad2:k = zkr(kch2)                         // read in radius 2

  bend:k = oscil:k(1, 1 / dur, bndtab)       // pitch bend
  kfqc:k = bend * ifqc                       // adjust frequency by pitch bend

  sin1:a = oscil:a(rad1, kfqc, 1)            // y component of circle radius 1
  cos1:a = oscil:a(rad1, kfqc, 1, 0.25)      // x component of circle radius 1
  sin2:a = oscil:a(rad2, kfqc, 1, 0.5)       // y component of circle radius 2
  cos2:a = oscil:a(rad2, kfqc, 1, 0.75)      // x component of circle radius 2

  ax1:a = sin1 + 0.35                        // offset the circle centers a bit
  ay1:a = cos1 - 0.80                        // so the waves are assymmetrical.
  ax2:a = sin2 + 0.5
  ay2:a = cos2 - 0.20

  xsq1:a = ax1 * ax1                         // compute x^2 and y^2 in advance
  ysq1:a = ay1 * ay1                         // to save time.
  xsq2:a = ax2 * ax2
  ysq2:a = ay2 * ay2

  // compute the surface
  az1:a = sqrt(xsq1 * xsq1 + ysq1 * ysq1 - xsq1 - ysq1 - xsq1 * ysq1 + 1)
  az2:a = sqrt(xsq2 * xsq2 + ysq2 * ysq2 - xsq2 - ysq2 - xsq2 * ysq2 + 1)

  bal1:a = balance(az1, amp1)                // balance the signal
  bal2:a = balance(az2, amp1)                // balance the signal

  out1:a = butterhp(bal1, 10)                // DC blocking filter
  out2:a = butterhp(bal2, 10)                // DC blocking filter

  outs (out1 * kamp) / 32768, (out2 * kamp) / 32768 // stereo output

endin

// pulsar
// z=sqrt((1-x^2)*((1-y)+y*cos(1/x)))
instr 8

  dur:i = p3                                 // duration
  iamp:i = p4                                // amplitude
  fqc:i = p5                                 // frequency
  modch:i = p6                               // modulation channel
  pantab:i = p7                              // panner table
  amptab:i = p8                              // fader table

  mod:k = zkr(modch)                         // read the modulation
  kpan:k = oscili:k(1, 1 / dur, pantab)      // panner
  panl:k = sqrt(kpan)                        // pan left
  panr:k = sqrt(1 - kpan)                    // pan right
  kamp:k = oscili:k(iamp, 1 / dur, amptab)   // amplitude fader
  ka:k = 0.01 + mod                          // cardioid a
  kb:k = 0.1 + mod * 0.2                     // cardioid b

  cardi:a = oscil:a(kb, fqc, 1)              // cardioid curve
  ax1:a = oscil:a(ka + cardi, fqc, 1)        // convert from polar to
  ax:a = ax1
  ay:a = oscil:a(ka + cardi, fqc, 1, 0.25)   // rectangular coordinates
  az:a = sqrt((1 - ax * ax) * ((1 - ay) + ay * cos(1 / (ax * ax + 0.01)))) - 1 // compute the surface

  aout:a = butterhp(az, 20)                  // remove DC
  outs (aout * kamp * panl) / 32768, (aout * kamp * panr) / 32768 // output stereo with panning and fading

endin

// 4 space planar rotations
instr 51

  fqc:i = p4                                 // frequency
  phase:i = p5                               // phase offset
  plane:i = p6                               // plane number
  nxx:i = p7                                 // input for x coordinate
  iny:i = p8                                 // input for y coordinate
  nzz:i = p9                                 // input for z coordinate
  inw:i = p10                                // input for w coordinate
  outx:i = p11                               // output for x coordinate
  outy:i = p12                               // output for y coordinate
  ioutz:i = p13                              // output for z coordinate
  outw:i = p14                               // output for w coordinate

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)  // cosine
  sint:k = oscil:k(1, fqc, 1, phase)         // sine

  ax:a = zar(nxx)                            // read in audio channels x, y, z and w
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
  zaw axr, outx                              // Output audio X, Y, Z and W
  zaw ayr, outy
  zaw azr, ioutz
  zaw awr, outw

endin

// Mixer Section
instr 95

  dur:i = p3                                 // Duration
  iamp:i = p4                                // Amplitude
  fadtab:i = p5                              // Fader Table
  iinch:i = p6                               // Input Channel
  pantab:i = p7                              // Panner Table

  in1:a = zar(iinch)                         // Read audio input channel

  kamp:k = oscili:k(iamp, 1 / dur, fadtab)   // Fader
  kpan:k = oscili:k(1, 1 / dur, pantab)      // Panner
  panl:k = sqrt(kpan)                        // Pan Left
  panr:k = sqrt(1 - kpan)                    // Pan Right
  outs (in1 * kamp * panl) / 32768, (in1 * kamp * panr) / 32768 // Output stereo with fader and panner

endin

// clear audio & control channels
instr 99

  zacl 0, 50                                 // clear audio channels 0 to 30
  zkcl 0, 50                                 // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// TERRAIN MAPPING
// Composition by hans mikelson february 1998
// All instruments in this composition were based on terrain mapping.

// a0 0 50
// a0 62 128

// Terrain Bass
// Radius Modulation
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 0.0 80.0 2.5 .5  0     1
i 3 0.0 80.0 2.5 .6  .25   2

//   Sta  Dur Amp  Pch  KCh1 KCh2 PBendTable
i 19 0.0  .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 8.0  .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 16.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 24.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 32.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 40.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 48.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 56.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 64.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 72.0 .5  9000 5.00 1    2    4
i 19 +    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .5  .    5.07 .    .    .
i 19 .    .25 .    5.00 .    .    .
i 19 .    .5  9000 5.00 1    2    4
i 19 .    .25 .    6.00 .    .    .
i 19 .    .5  .    5.00 .    .    .
i 19 .    .25 .    5.07 .    .    .
i 19 .    .25 .    5.05 .    .    .
i 19 .    .25 .    5.00 .    .    .

// Terrain Lead 1
// Sine oscillator
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 8.0 32.0 1   .5  0     3
// Terrain
//   Sta Dur  Amp  Pitch ModCh Petals OutCh
i 12 8   2.0  3000 7.00  3     2.99   20
i 12 +   .    .    7.02  .     .      .
i 12 .   .    .    7.03  .     .      .
i 12 .   1.75 .    7.02  .     .      .
i 12 .   .25  .    6.10  .     .      .
i 12 16  2.0  3000 7.00  .     .      .
i 12 +   2.0  .    7.02  .     .      .
i 12 .   .    .    7.03  .     .      .
i 12 .   1.75 .    7.07  .     .      .
i 12 .   .25  .    7.10  .     .      .
i 12 24  2.0  3000 8.00  .     .      .
i 12 +   .    .    7.10  .     .      .
i 12 .   .    .    7.08  .     .      .
i 12 .   .    .    7.07  .     .      .
// Mixer
//   Sta Dur Amp Fader InCh Panner
i 95 8   32  1   70    20   83

// 2nd verse same as the first...
// Sine oscillator
//  Sta  Dur  Amp Fqc Phase OutKCh
i 3 48.0 32.0 1   .5  0     3
// Terrain
//   Sta Dur  Amp  Pitch ModKCh Petals
i 12 48  2.0  3000 7.00  3      2.99
i 12 +   .    .    7.02  .      .
i 12 .   .    .    7.03  .      .
i 12 .   1.75 .    7.02  .      .
i 12 .   .25  .    6.10  .      .
i 12 56  2.0  3000 7.00  .      .
i 12 +   2.0  .    7.02  .      .
i 12 .   .    .    7.03  .      .
i 12 .   1.75 .    7.07  .      .
i 12 .   .25  .    7.10  .      .
i 12 64  2.0  3000 8.00  .      .
i 12 +   .    .    7.10  .      .
i 12 .   .    .    7.08  .      .
i 12 .   1.75 .    7.07  .      .
i 12 .   .25  .    6.10  .      .
i 12 72  2.00 3000 7.00  3      2.99
i 12 +   .    .    7.02  .      .
i 12 .   .25  .    7.07  .      .
i 12 .   3.75 .    7.00  .      .
// Mixer
//   Sta Dur Amp Fader InCh Panner
i 95 48  32  1   71    20   83

// Squarish lead with stereo detune
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 32  16.0 1   .5  0     4
//   Sta Dur Amp  Pitch ModCh Petals Detune
i 13 32  .50 2000 7.00  4     2.01   .005
i 13 +   .75 .    8.00  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    8.05  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    8.07  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 36  .50 2100 7.00  4     2.01   .005
i 13 +   .75 .    8.00  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    8.09  4     2.01   .005
i 13 .   .75 .    7.10  4     2.01   .005
i 13 40  .50 2300 7.00  4     2.01   .005
i 13 +   .75 .    8.00  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    8.05  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    8.07  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 44  .50 2500 7.00  4     2.01   .005
i 13 +   .75 .    8.00  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    7.05  4     2.01   .005
i 13 .   .25 .    7.07  4     2.01   .005
i 13 .   .50 .    8.00  4     2.01   .005
i 13 .   .25 .    8.09  4     2.01   .005
i 13 .   .75 .    7.10  4     2.01   .005

// Finale
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 80  24.0 1   .5  0     4
//   Sta Dur  Amp  Pitch ModCh Petals Detune
i 13 80  .125 200  7.00  4     2.00   .001
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1000 6.03  .     2.15   .005
i 13 82  .125 1100 7.00  4     2.15   .005
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    2000 6.03  .     2.2    .02
i 13 84  .125 2000 7.00  4     2.25   .01
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    2100 6.03  .     2.5    .03
i 13 86  .125 2000 7.00  4     3.00   .005
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1800 6.03  .     4.5    .05
i 13 88  .125 1900 7.00  4     2.15   .005
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     1.01   <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     2.1    <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    2200 6.03  .     4.2    .2
i 13 90  .125 2100 7.00  4     2.15   .005
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1600 6.03  .     4.2    .1
i 13 92  .125 1500 7.00  4     3.71   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     3.98   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .01
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     2.00   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1000 6.03  .     4.15   .05
i 13 94  .125 1000 7.00  4     3.71   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     4.98   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .05
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     3.70   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1800 6.03  .     3.15   .1
i 13 96  .125 1700 7.00  4     3.01   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     2.28   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .01
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     2.50   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1500 6.03  .     3.15   .05
i 13 98  .125 1400 7.00  4     3.71   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     2.98   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .05
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     2.70   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    1300 6.03  .     3.15   .1
i 13 100 .125 1000 7.00  4     3.71   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     3.98   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .01
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     2.00   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    600  6.03  .     4.15   .05
i 13 102 .125 500  7.00  4     3.71   .02
i 13 +   .    <    8.00  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.03  .     <      <
i 13 .   .    <    8.03  .     <      <
i 13 .   .    <    7.07  .     4.98   <
i 13 .   .    <    8.06  .     <      <
i 13 .   .    <    7.05  .     <      <
i 13 .   .    <    6.07  .     <      .05
i 13 .   .    <    5.10  .     <      <
i 13 .   .    <    8.05  .     <      <
i 13 .   .    <    7.05  .     5.70   <
i 13 .   .    <    8.10  .     <      <
i 13 .   .    <    7.07  .     <      <
i 13 .   .    <    5.10  .     <      <
i 13 .   .    100  6.03  .     7.15   .2

// Deep Space Growl

//  Sta Dur Amp Pch  WAmp OutX OutY OutZ OutW
i 5 12  24  500 8.00 10   1    2    3    4
i 5 40  24  400 8.07 10   1    2    3    4
// 4 Space Planar Rotation
// Plane: 1=X-Y, 2=X-Z, 3=Y-Z, 4=X-W, 5=Y-W, 6=Z-W
//   Sta Dur Fqc  Phase Plane InX InY InZ InW OutX OutY OutZ OutW
i 51 12  52  0.08 0     1     1   2   3   4   5    6    7    8
i 51 12  52  0.15 0     6     5   6   7   8   9    10   11   12
i 51 12  52  0.05 0     5     9   10  11  12  13   14   15   16
// Mixer
//   Sta Dur Amp Fader InCh Panner
i 95 12  52  1   2     14   80
i 95 12  52  1   2     16   81

// Pulsar
//  Sta Dur  Amp Fqc Phase OutKCh
i 3 50  12.0 .15 .25 0     5
i 3 60  18.0 .15 .50 0     6
i 3 64  24.0 .15 .25 0     7
//  Sta Dur  Amp   Freq ModKCh Pan Fader
i 8 50  12.0 18000 4.0  5      85  75
i 8 60  18.0 13000 8.0  6      86  75
i 8 64  24.0 12000 32.0 7      85  75

// Clear Zak
//      Sta  Dur
i 99 12 52
</CsScore>
</CsoundSynthesizer>
