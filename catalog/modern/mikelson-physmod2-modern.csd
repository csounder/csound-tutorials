<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-physmod2-modern.csd: Physical Model Band, First Take
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, 1, 80, 1, 156, -1, 20, -1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)

// physical models 1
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

  outenv:k = linseg:k(0, 0.01, 1, p3 - 0.11, 1, 0.1, 0)  // output envelope
  fltenv:k = linseg:k(0, 1.5, 1, 1.5, 0)

  // this envelope loads the string with a triangle wave.
  kenvstr:k = linseg:k(0, ipluck / 4, -p4 / 2, ipluck / 2, p4 / 2, ipluck / 4, 0, p3 - ipluck, 0)

  aenvstr:a = kenvstr
  input:a = tone(aenvstr, 200)

  // DC blocker
  block2 = feedbk - block3 + 0.99 * block2
  block3 = feedbk
  block:a = block2

  // delay line with filtered feedback
  dline = delay(block + input, 1 / fqc - 15 / sr)
  filtr = tone(dline, 400)

  // resonance of the body
  body1:a = reson(filtr, 110, 40)
  body1 = body1 / 5000
  body2:a = reson(filtr, 70, 20)
  body2 = body2 / 50000

  feedbk = filtr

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

  // flow setup
  env1:k = linseg:k(0, 0.06, 1.1 * press, 0.2, press, p3 - 0.16, press, 0.02, 0)
  env2:k = linseg:k(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0)
  envibr:k = linseg:k(0, 0.5, 0, 0.5, 1, p3 - 1, 1)      // Vibrato envelope

  // the values must be approximately -1 to 1 or the cubic will blow up.
  flow1:a = rand:a(env1)
  kvibr:k = oscil:k(0.1 * envibr, 5, 3)

  // ibreath can be used to adjust the noise level.
  sum1:a = breath * flow1 + env1 + kvibr
  sum2:a = sum1 + flute1 * feedbk1

  afqc:a = 1 / ifqc - sum1 / 20000 - 9 / sr + ifqc / 12000000

  // embouchure delay should be 1/2 the bore delay
  // ax delay asum2, (1/ifqc-10/sr)/2
  temp1:a delayr 1 / ifqc / 2
  ax:a = deltapi(afqc / 2)                               // - asum1/ifqc/10 + 1/1000
  delayw sum2

  poly:a = ax - ax * ax * ax
  sum3:a = poly + flute1 * feedbk2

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

  // i got the envelope from perry cooke's clarinet.
  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * p6, p3 - 0.015, 0.55 + 0.3 * p6, 0.01, 0)
  envibr:k = linseg:k(0, 0.1, 0, 0.9, 1, p3 - 1, 1)      // vibrato envelope

  // supposedly has something to do with reed stiffness?
  emboff:k = p8

  // breath pressure
  avibr:a = oscil:a(0.1 * envibr, 5, 3)
  pressm:a = env1 + avibr

  // reflection filter from the bell is lowpass.
  refilt:a = tone(reedbell, fco)

  // the delay from bell to reed.
  bellreed:a = delay(refilt, bore)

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

// drum stick 1
instr 8

  gdrum@global:a init 0

  // frequency
  fqc:i = cpspch(p5)

  // initialize the delay line with noise
  shape:a = linseg:a(0, 1 / fqc / 8, -1 / 2, 1 / fqc / 4, 1 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  gdrum = tone(shape, p6)

endin

// a square drum
instr 9

  rt2:i = sqrt(2)
  itube:i = p7
  fdbck1:i = p8
  fdbck2:i = p9
  nodea:a init 0
  nodeb:a init 0
  nodec:a init 0
  noded:a init 0
  filtr:a init 0
  blocka2:a init 0
  blocka3:a init 0
  blockb2:a init 0
  blockb3:a init 0
  blockc2:a init 0
  blockc3:a init 0
  blockd2:a init 0
  blockd3:a init 0

  // frequency
  fqc:i = cpspch(p5)
  pfilt:i = p6

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // delay lines
  lineab:a = delay(nodea + gdrum + filtr, 1 / fqc)
  lineba:a = delay(nodeb + gdrum + filtr, 1 / fqc)
  linebc:a = delay(nodeb + gdrum + filtr, 1 / fqc)
  linecb:a = delay(nodec + gdrum + filtr, 1 / fqc)
  linecd:a = delay(nodec + gdrum + filtr, 1 / fqc)
  linedc:a = delay(noded + gdrum + filtr, 1 / fqc)
  linead:a = delay(nodea + gdrum + filtr, 1 / fqc)
  lineda:a = delay(noded + gdrum + filtr, 1 / fqc)
  lineac:a = delay(nodea + gdrum + filtr, 1 / fqc * rt2)
  lineca:a = delay(nodec + gdrum + filtr, 1 / fqc * rt2)
  linebd:a = delay(nodeb + gdrum + filtr, 1 / fqc * rt2)
  linedb:a = delay(noded + gdrum + filtr, 1 / fqc * rt2)

  // filter the delayed signal and feedback into the delay.
  // implements DC blocking.
  blocka1:a = -(lineba + lineca + lineda) / fdbck1
  blocka2 = blocka1 - blocka3 + 0.99 * blocka2
  blocka3 = blocka1
  nodea = blocka2

  // node b
  blockb1:a = -(lineba + lineca + lineda) / fdbck1
  blockb2 = blockb1 - blockb3 + 0.99 * blockb2
  blockb3 = blockb1
  nodeb = blockb2

  // node c
  blockc1:a = -(lineba + lineca + lineda) / fdbck1
  blockc2 = blockc1 - blockc3 + 0.99 * blockc2
  blockc3 = blockc1
  nodec = blockc2

  // node d
  blockd1:a = -(lineba + lineca + lineda) / fdbck1
  blockd2 = blockd1 - blockd3 + 0.99 * blockd2
  blockd3 = blockd1
  noded = blockd2

  // body resonance
  atube:a = delay(nodea, itube / fqc)
  filtr = tone(atube, 1000)
  filtr = filtr / fdbck2

  // scale and output
  outall nodea * ampenv * 0.0305

endin

// drum stick 2
instr 10

  gdrum2@global:a init 0

  // frequency
  fqc:i = cpspch(p5)

  // initialize the delay line with noise
  shape:a = linseg:a(0, 1 / fqc / 8, -1 / 2, 1 / fqc / 4, 1 / 2, 1 / fqc / 8, 0, p3 - 1 / fqc, 0)
  gdrum2 = tone(shape, p6)

endin

// a square drum
instr 11

  rt2:i = sqrt(2)
  itube:i = p7
  fdbck1:i = p8
  fdbck2:i = p9
  nodea:a init 0
  nodeb:a init 0
  nodec:a init 0
  noded:a init 0
  filtr:a init 0
  blocka2:a init 0
  blocka3:a init 0
  blockb2:a init 0
  blockb3:a init 0
  blockc2:a init 0
  blockc3:a init 0
  blockd2:a init 0
  blockd3:a init 0

  // frequency
  fqc:i = cpspch(p5)
  pfilt:i = p6

  // amplitude envelope
  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // delay lines
  lineab:a = delay(nodea + gdrum2 + filtr, 1 / fqc)
  lineba:a = delay(nodeb + gdrum2 + filtr, 1 / fqc)
  linebc:a = delay(nodeb + gdrum2 + filtr, 1 / fqc)
  linecb:a = delay(nodec + gdrum2 + filtr, 1 / fqc)
  linecd:a = delay(nodec + gdrum2 + filtr, 1 / fqc)
  linedc:a = delay(noded + gdrum2 + filtr, 1 / fqc)
  linead:a = delay(nodea + gdrum2 + filtr, 1 / fqc)
  lineda:a = delay(noded + gdrum2 + filtr, 1 / fqc)
  lineac:a = delay(nodea + gdrum2 + filtr, 1 / fqc * rt2)
  lineca:a = delay(nodec + gdrum2 + filtr, 1 / fqc * rt2)
  linebd:a = delay(nodeb + gdrum2 + filtr, 1 / fqc * rt2)
  linedb:a = delay(noded + gdrum2 + filtr, 1 / fqc * rt2)

  // filter the delayed signal and feedback into the delay.
  // implements DC blocking.
  blocka1:a = -(lineba + lineca + lineda) / fdbck1
  blocka2 = blocka1 - blocka3 + 0.99 * blocka2
  blocka3 = blocka1
  nodea = blocka2

  // node b
  blockb1:a = -(lineba + lineca + lineda) / fdbck1
  blockb2 = blockb1 - blockb3 + 0.99 * blockb2
  blockb3 = blockb1
  nodeb = blockb2

  // node c
  blockc1:a = -(lineba + lineca + lineda) / fdbck1
  blockc2 = blockc1 - blockc3 + 0.99 * blockc2
  blockc3 = blockc1
  nodec = blockc2

  // node d
  blockd1:a = -(lineba + lineca + lineda) / fdbck1
  blockd2 = blockd1 - blockd3 + 0.99 * blockd2
  blockd3 = blockd1
  noded = blockd2

  // body resonance
  atube:a = delay(nodea, itube / fqc)
  filtr = tone(atube, 1500)
  filtr = filtr / fdbck2

  // scale and output
  outall nodea * ampenv * 0.0305

endin
</CsInstruments>
<CsScore>
// TABLE FOR REED PHYSICAL MODEL

// SINE

t 0 600

// DRUM 1
//   start  dur  amp    pitch prefilter  tube  feedbk1  feedbk2  length  width  description
i 9 0 2 3 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 + 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 4 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM
i 9 . 2 . 9.00 1000 4 3.0 4.8 1 .5  // WOOD BLOCK 1
i 9 . 2 . 8.00 1000 4 3.2 4.3 1 .7  // LATIN DRUM

// DRUMSTICK
//   start  dur  amp   pitch  prefilter  description
i 8 0 2 .5  7.06 850  // LATIN DRUM
i 8 + 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .5  7.06 850  // LATIN DRUM
i 8 . 2 .3  7.03 650  // LATIN DRUM
i 8 . 2 2.0 8.10 400  // WOOD BLOCK 1
i 8 . 4 .35 7.06 850  // LATIN DRUM
i 8 . 2 .43 7.03 850  // LATIN DRUM
i 8 . 2 2.2 9.00 400  // WOOD BLOCK 1
i 8 . 2 .5  7.06 850  // LATIN DRUM

// PLUCKED BASS
//  START DUR AMP   PITCH PLUCKDUR
i 2 16    4   .0244 6.00  0.25
i 2 +     2   .0305 6.01  0.32
i 2 .     4   .0427 6.05  0.42
i 2 .     2   .0549 6.07  0.14
i 2 .     2   .0427 6.05  0.24
i 2 .     2   .0305 6.01  0.34
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24
i 2 .     4   .0244 6.00  0.35
i 2 .     2   .0214 5.10  0.25
i 2 .     4   .0305 6.00  0.32
i 2 .     2   .0214 5.10  0.42
i 2 .     4   .0305 6.00  0.24

// SLIDE FLUTE
//  START DUR AMPLITUDE PITCH PRESSURE BREATH FEEDBK1 FEEDBK2
i 3 48    4   .183      8.00  0.92     .036   .4      .4
i 3 +     4   .         8.01  0.96     .      .       .
i 3 .     4   .         8.03  0.97     .      .       .
i 3 .     4   .         8.04  0.98     .      .       .
i 3 .     16  .         9.00  1.00     .      .       .
i 3 .     8   .         9.01  0.98     .      .       .
i 3 .     8   .         8.10  0.99     .      .       .
i 3 .     16  .         9.00  1.00     .      .       .
i 3 .     8   .         8.05  0.98     .      .       .
i 3 .     8   .         8.07  0.99     .      .       .
i 3 .     16  .         8.10  1.00     .      .       .
i 3 .     8   .         8.05  0.98     .      .       .
i 3 .     8   .         8.01  0.99     .      .       .
i 3 .     32  .         8.00  1.00     .      .       .

// CLARINET
//    start  dur    amp      pitch   press  filter     embouchure  reed table
// (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 176 16 .183 8.00 1.5 1000 .2 1
i 4 +   4  .    8.01 1.8 1000 .2 1
i 4 .   2  .    8.03 1.6 1000 .2 1
i 4 .   2  .    8.04 1.7 1000 .2 1
i 4 .   2  .    8.05 1.7 1000 .2 1
i 4 .   2  .    8.07 1.7 1000 .2 1
i 4 .   4  .    8.10 1.7 1000 .2 1
i 4 .   16 .    9.00 1.8 1000 .2 1

// SLIDE FLUTE
//   start  dur  amplitude pitch  pressure  breath  feedbk1  feedbk2
// I3  48     2   6000      8.00    .9      .036     .4       .4
// i3 + 2 . 8.01 .95 . . .
// i3 . 2 . 8.03 .97 . . .
// i3 . 2 . 8.04 .98 . . .
// i3 . 2 . 8.05 .99 . . .
// I3  .     16    .        9.00    1.0         .       .        .

// CLARINET
//    start  dur    amp      pitch   press  filter     embouchure  reed table
// (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
// I4   80    16     6000      8.00     1.5  1000         .2            1
// I4    +     4     .         8.01     1.8  1000         .2            1
// I4    .     2     .         8.03     1.6  1000         .2            1
// I4    .     2     .         8.04     1.7  1000         .2            1
// I4    .     2     .         8.05     1.7  1000         .2            1
// I4    .     2     .         8.07     1.7  1000         .2            1
// I4    .     4     .         8.10     1.7  1000         .2            1
// I4    .    16     .         9.00     1.8  1000         .2            1
</CsScore>
</CsoundSynthesizer>
