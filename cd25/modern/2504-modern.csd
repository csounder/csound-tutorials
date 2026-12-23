<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2504-modern.csd: Deep Space Growl
// Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // SINE
UpDown@global:i = ftgen(2, 0, 1024, -7, 0, 512, 1, 512, 0)  // FADE IN AND OUT, OR PAN RIGHT, LEFT, RIGHT
One2@global:i   = ftgen(80, 0, 1024, -7, 1, 1024, 1)  // CONSTANT 1
Zero@global:i   = ftgen(81, 0, 1024, -7, 0, 1024, 0)  // CONSTANT 0

zakinit 50, 50                          // channels that connect the instruments

instr 5                                 // deep space growl
  dur:i = p3                            // duration
  amp:i = p4                            // amplitude
  fqc:i = cpspch(p5)                    // convert pitch to frequency
  wamp:i = p6                           // amplitude of the w dimension
  outch1:i = p7                         // output audio channel 1
  outch2:i = p8                         // output audio channel 2
  outch3:i = p9                         // output audio channel 3
  outch4:i = p10                        // output audio channel 4
  dclick:k = linseg:k(0, 0.02, amp, dur - 0.04, amp, 0.02, 0) // de-click envelope
  rminor:k = oscil:k(5, 0.2, 1)         // modulate the minor radius
  rminor = rminor + 6                   // make it positive
  rmajor:k = rminor + 1                 // major radius is 1 bigger than minor
  sin1:a = oscil:a(rminor, fqc, 1)      // minor circle y coordinate
  cos1:a = oscil:a(rminor, fqc, 1, 0.25) // minor circle x coordinate
  sin2:a = oscil:a(rmajor, fqc / 4, 1)  // major circle y coordinate
  cos2:a = oscil:a(rmajor, fqc / 4, 1, 0.25) // major circle x coordinate
  ax:a = sin1 + cos2                    // this orbit is a spiral on
  ay:a = cos1                           // the surface of a torus whose
  az:a = sin2                           // radius is being modulated.
  aw1:a = sin(sqrt(ax * ax + ay * ay + az * az)) // compute the surface a bumpy 4 dimensional surface
  aw:a = aw1 * aw1 - 0.5                // remove some DC offset
  zawm ax * dclick, outch1              // output to the ZAK audio channels
  zawm ay * dclick, outch2
  zawm az * dclick, outch3
  zawm aw * dclick * wamp, outch4
endin

instr 51                                // rotation of a plane in four dimensions
  fqc:i = p4                            // frequency
  phase:i = p5                          // phase offset
  plane:i = p6                          // plane number
  nax:i = p7                            // input for x coordinate
  iny:i = p8                            // input for y coordinate
  naz:i = p9                            // input for z coordinate
  inw:i = p10                           // input for w coordinate
  outx:i = p11                          // output for x coordinate
  outy:i = p12                          // output for y coordinate
  ioutz:i = p13                         // output for z coordinate
  outw:i = p14                          // output for w coordinate
  cost:k = oscil:k(1, fqc, 1, 0.25 + phase) // cosine
  sint:k = oscil:k(1, fqc, 1, phase)    // sine
  ax:a = zar(nax)                       // read in audio channels x, y, z and w
  ay:a = zar(iny)
  az:a = zar(naz)
  aw:a = zar(inw)
  // rotation in x-y plane
  if plane != 1 goto next1
  axr:a = ax * cost + ay * sint
  ayr:a = -ax * sint + ay * cost
  azr:a = az
  awr:a = aw
  goto nextend
  // rotation in x-z plane
next1:
  if plane != 2 goto next2
  axr = ax * cost + az * sint
  ayr = ay
  azr = -ax * sint + az * cost
  awr = aw
  goto nextend
  // rotation in y-z plane
next2:
  if plane != 3 goto next3
  axr = ax
  ayr = ay * cost + az * sint
  azr = -ay * sint + az * cost
  awr = aw
  goto nextend
  // rotation in x-w plane
next3:
  if plane != 4 goto next4
  axr = ax * cost + aw * sint
  ayr = ay
  azr = az
  awr = -ax * sint + aw * cost
  goto nextend
  // rotation in y-w plane
next4:
  if plane != 5 goto next5
  axr = ax
  ayr = ay * cost + aw * sint
  azr = az
  awr = -ay * sint + aw * cost
  goto nextend
  // rotation in z-w plane
next5:
  if plane != 6 goto nextend
  axr = ax
  ayr = ay
  azr = az * cost + aw * sint
  awr = -az * sint + aw * cost
nextend:
  zaw axr, outx                         // output audio x, y, z and w
  zaw ayr, outy
  zaw azr, ioutz
  zaw awr, outw
endin

instr 95                                // mixer
  dur:i = p3                            // duration
  iamp:i = p4                           // amplitude
  fadtab:i = p5                         // fader table
  iinch:i = p6                          // input channel
  pantab:i = p7                         // panner table
  in1:a = zar(iinch)                    // read audio input channel
  kamp:k = oscili:k(iamp, 1 / dur, fadtab) // fader
  kpan:k = oscili:k(1, 1 / dur, pantab) // panner
  panl:k = sqrt(kpan)                   // pan left
  panr:k = sqrt(1 - kpan)               // pan right
  outch 1, in1 * kamp * panl, 2, in1 * kamp * panr // output stereo with fader and panner
endin

instr 99                                // clear the ZAK channels
  zacl 0, 50                            // clear audio channels 0 to 50
  zkcl 0, 50                            // clear control channels 0 to 50
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp      pch   wamp  outx  outy  outz  outw
i 5    0     24   0.03815  8.00  10    1     2     3     4
//ins  strt  dur  freq  phase  plane  inx  iny  inz  inw  outx  outy  outz  outw
i 51   0     24   0.08  0      1      1    2    3    4    5     6     7     8
i 51   0     24   0.15  0      6      5    6    7    8    9     10    11    12
i 51   0     24   0.05  0      5      9    10   11   12   13    14    15    16
//ins  strt  dur  amp  fade  in  pan
i 95   0     24   1    2     14  80
i 95   0     24   1    2     16  81
//ins  strt  dur
i 99   0     24
</CsScore>
</CsoundSynthesizer>
