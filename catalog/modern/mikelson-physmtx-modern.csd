<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-physmtx-modern.csd: Physical Model Band
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, 1, 80, 1, 156, -1, 20, -1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)

// physical models
// coded:        1/22/97 hans mikelson

// bass physical model
instr 2

  // initializations
  fqc:i = cpspch(p5)
  ipluck:i = 1 / fqc * p6
  kcount:k init 0
  dline:a init 0
  block2:a init 0
  block3:a init 0
  filtr:a init 0
  feedbk:a init 0

  outenv:k = linseg:k(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0) // amplitude envelope
  fltenv:k = linseg:k(0, 1.5, 1, 1.5, 0)             // filter envelope

  // this envelope loads the string with a triangle wave.
  kenvstr:k = linseg:k(0, ipluck / 4, -p4 / 2, ipluck / 2, p4 / 2, ipluck / 4, 0, p3 - ipluck, 0)

  aenvstr:a = kenvstr                                // convert to audio rate for filtering
  input:a = tone(aenvstr, fqc * 2)                   // filter the trianle to round off the peak

  block2 = feedbk - block3 + 0.99 * block2           // this is a DC blocking filter
  block3 = feedbk                                    // used to prevent drift away from
  block:a = block2                                   // zero.

  dline = delay(block + input, 1 / fqc - 15 / sr)    // delay line length 1/frequency.
  feedbk = tone(dline, 400)                          // filtered feedback.

  body1:a = reson(feedbk, 110, 40)                   // two body resonances are added
  body1 = body1 / 5000                               // to the tone.
  body2:a = reson(feedbk, 70, 20)
  body2 = body2 / 50000

  aout:a = feedbk
  outall 50 * outenv * (aout + fltenv * (body1 + body2))

endin

// flute instrument based on perry cook's slide flute

instr 3

  flute1:a init 0
  ifqc:i = cpspch(p5)
  press:i = p6
  breath:i = p7
  feedbk1:i = p8
  feedbk2:i = p9

  env1:k = linseg:k(0, 0.06, 1.1 * press, 0.2, press, p3 - 0.16, press, 0.02, 0) // flow setup
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0) // flow must be about 1 or it will blow up
  envibr:k = linseg:k(0, 0.5, 0, 0.5, 1, p3 - 1, 1)  // vibrato envelope

  flow1:a = rand:a(env1)                             // noise is used to simulate breath sound.
  kvibr:k = oscil:k(0.1 * envibr, 5, 3)              // low frequency vibrato
  sum1:a = breath * flow1 + env1 + kvibr             // add flow, noise and vibrato.
  sum2:a = sum1 + flute1 * feedbk1                   // add above to scaled feedback.
  afqc:a = 1 / ifqc - sum1 / 20000 - 9 / sr + ifqc / 12000000 // find delay length.

  temp1:a delayr 1 / ifqc / 2                        // the embouchoure delay should
  ax:a = deltapi(afqc / 2)                           // be about 1/2 the bore delay.
  delayw sum2

  poly:a = ax - ax * ax * ax                         // a polynomial is used to adjust
  sum3:a = poly + flute1 * feedbk2                   // the feedback.

  value:a = tone(sum3, 2000)

  // bore, the bore length determines pitch.  shorter is higher pitch.
  temp2:a delayr 1 / ifqc
  flute1 = deltapi(afqc)
  delayw value

  outall value * p4 * env2

endin

// clarinet instrument based on perry cook's clarinet

instr 4
  reedbell:a init 0
  fqc:i = cpspch(p5)
  fco:i = p7
  bore:i = 1 / fqc - 15 / sr

  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * p6, p3 - 0.015, 0.55 + 0.3 * p6, 0.01, 0)
  envibr:k = linseg:k(0, 0.1, 0, 0.9, 1, p3 - 1, 1)  // vibrato envelope

  emboff:k = p8                                      // can be used to adjust reed stiffness.

  avibr:a = oscil:a(0.1 * envibr, 5, 3)              // breath pressure.
  pressm:a = env1 + avibr

  refilt:a = tone(reedbell, fco)                     // reflection filter from the bell is lowpass.

  bellreed:a = delay(refilt, bore)                   // the delay from bell to reed.

  // back pressure and reed table look up.
  sum2:a = -pressm - 0.95 * refilt - emboff
  reedtab:a = tablei:a(sum2 / 4 + 0.34, p9, 1, 0.5)
  mult1:a = sum2 * reedtab

  // forward pressure
  sum1:a = pressm + mult1

  reedbell = delay(sum1, bore)

  ofilt:a = atone(reedbell, fco)

  outall ofilt * p4

endin

instr 8                                              // drum stick 1

  gdrum@global:a init 0

  // frequency
  fqc:i = cpspch(p5)

  // amp envelope
  // kampenv  linseg    0, .01, 1, p3 - .01, 1

  // initialize the delay line with noise
  shape:a = linseg:a(0, 1 / fqc / 8, -p4 / 2, 1 / fqc / 4, p4 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  gdrum = tone(shape, p6)

endin

instr 9                                              // a square drum

  itube:i = p7
  fdbck1:i = p8
  fdbck2:i = p9
  width:i = p10
  length:i = p11
  diagnl:i = sqrt(width * width + length * length)
  fco:i = 2000

  nodea:a init 0
  nodeb:a init 0
  nodec:a init 0
  noded:a init 0
  filtr:a init 0

  // Ê
  fqc:i = cpspch(p5)
  pfilt:i = p6

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // delay lines
  lineab:a = delay(nodea + gdrum + filtr, length / fqc)
  lineba:a = delay(nodeb + gdrum + filtr, length / fqc)
  linebc:a = delay(nodeb + gdrum + filtr, width / fqc)
  linecb:a = delay(nodec + gdrum + filtr, width / fqc)
  linecd:a = delay(nodec + gdrum + filtr, length / fqc)
  linedc:a = delay(noded + gdrum + filtr, length / fqc)
  linead:a = delay(nodea + gdrum + filtr, width / fqc)
  lineda:a = delay(noded + gdrum + filtr, width / fqc)
  lineac:a = delay(nodea + gdrum + filtr, diagnl / fqc)
  lineca:a = delay(nodec + gdrum + filtr, diagnl / fqc)
  linebd:a = delay(nodeb + gdrum + filtr, diagnl / fqc)
  linedb:a = delay(noded + gdrum + filtr, diagnl / fqc)

  // filter the delayed signal and feedback into the delay.
  // implements DC blocking.
  nodea = butterlp(-(lineba + lineca + lineda) / fdbck1, fco)
  nodeb = butterlp(-(lineba + lineca + lineda) / fdbck1, fco)
  nodec = butterlp(-(lineba + lineca + lineda) / fdbck1, fco)
  noded = butterlp(-(lineba + lineca + lineda) / fdbck1, fco)

  // body resonance
  atube:a = delay(nodea, itube / fqc)
  filtr = tone(atube / fdbck2, 1000)

  // scale and output
  aout:a = butterhp(nodea, 20)
  outall aout * ampenv * 0.0305

endin
</CsInstruments>
<CsScore>
// TABLE FOR REED PHYSICAL MODEL

// SINE

t 0 600

// PLUCKED BASS
//  START DUR AMP   PITCH PLUCKDUR
i 2 0     4   .0427 6.00  .25
i 2 +     2   .0366 6.01  .25
i 2 .     4   .0305 6.05  .5
i 2 .     2   .0153 6.04  1
i 2 .     4   .0305 6.03  .5
i 2 .     16  .0305 6.00  .5

// SLIDE FLUTE
//  START DUR AMPLITUDE PITCH PRESSURE BREATH FEEDBK1 FEEDBK2
i 3 32    16  .183      8.00  .9       .036   .4      .4
i 3 +     4   .         8.01  .95      .      .       .
i 3 .     4   .         8.03  .97      .      .       .
i 3 .     4   .         8.04  .98      .      .       .
i 3 .     4   .         8.05  .99      .      .       .
i 3 .     16  .         9.00  1.0      .      .       .

// CLARINET
//    start  dur    amp      pitch   press  filter     embouchure  reed table
// (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 80 16 .183 8.00 1.5 1000 .2 1
i 4 +  4  .    8.01 1.8 1000 .2 1
i 4 .  2  .    8.03 1.6 1000 .2 1
i 4 .  2  .    8.04 1.7 1000 .2 1
i 4 .  2  .    8.05 1.7 1000 .2 1
i 4 .  2  .    8.07 1.7 1000 .2 1
i 4 .  4  .    8.10 1.7 1000 .2 1
i 4 .  16 .    9.00 1.8 1000 .2 1

// DRUM 1
//   start  dur  amp    pitch prefilter  tubelength  feedback1  feedback2  length  width
// WOOD BLOCK
i 9 128 1 500 9.00 1000 4 3.0 4.8 1 .5
i 9 +   1 500 9.00 1000 4 3.0 4.8 1 .5
// BELL
i 9 . 4 500 8.05 1500 4 3.1 4.1 1 .2
i 9 . 4 400 8.00 1500 4 3.1 4.1 1 .2
// HEAVY GLASS
i 9 . 2 450 8.05 700 4 3.2 4.5 1 .5
// RESONANT TONE
i 9 . . 500 8.05 1500 4 3.1 4.0 1 .8
i 9 . . .   8.05 1500 4 3.1 4.0 1 .8
// LATIN DRUM
i 9 . . . 8.00 1000 4 3.2 4.3 1 .7

// DRUMSTICK
//   START  DUR  AMP  PITCH  PREFILTER
// WOOD BLOCK
i 8 128 1 2   9.00 400
i 8 +   1 1.5 9.00 400
// BELL
i 8 . 4 .7 9.06 700
i 8 . 4 .7 9.00 700
// HEAVY GLASS
i 8 . 2 1.7 10.00 600
// RESONANT TONE
i 8 . 2 1.2 9.06 600
i 8 . 2 1.1 8.06 700
// LATIN DRUM
i 8 . 2 .5 7.06 850
</CsScore>
</CsoundSynthesizer>
