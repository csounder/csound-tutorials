<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-anbass2-modern.csd: Modular Analog Bass, Moving Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine
Tab12@global:i = ftgen(12, 0, 1024, 7, 1, 512, .5, 512, 1)  // EnvFco
Tab13@global:i = ftgen(13, 0, 1024, 7, 1, 1024, 1)  // EnvRez
Tab14@global:i = ftgen(14, 0, 1024, 7, 0, 114, 1, 206, .5, 640, .5, 64, 0)  // Amp
Tab32@global:i = ftgen(32, 0, 1024, -7, 250, 256, 300, 256, 350, 256, 350, 256, 300)  // Fco
Tab33@global:i = ftgen(33, 0, 1024, -7, 9, 256, 8, 256, 9, 256, 8, 256, 10)  // Rez

// a set of band limited instruments with resonant filter
// by hans mikelson 11/20/97
// partially derived from code by josep m comajuncosas-csound & tim stilson-ccrma
zakinit 30, 30
gfqcadj@global:i = 6600

// low frequency oscillator
instr 1

  amp:i = p4
  ilfo:i = p5
  wave:i = p6
  ioutch:i = p7

  klfo:k = oscil:k(amp, ilfo, wave)
  zkw klfo, ioutch

endin

// envelope
instr 2

  dur:i = p3
  amp:i = p4
  shape:i = p5
  ioutch:i = p6

  env:k = oscil:k(amp, 1 / dur, shape)
  zkw env, ioutch

endin

// envelope 2
instr 3

  dur:i = p3
  amp:i = p4
  rate:i = p5
  shape:i = p6
  ioutch:i = p7

  env:k = oscil:k(amp, rate / dur, shape)
  zkw env, ioutch

endin

// pulse width modulation (band limited impulse train)
instr 10

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  lfoch:i = p11
  panl:i = sqrt(p12)
  panr:i = sqrt(1 - p12)

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  klfo:k = zkr(lfoch)
  kfqc:k = ifqc + klfo
  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1)  // avoid aliasing
  pulse3:a = buzz(1, kfqc, sr / 2 / kfqc, 1)
  pulse2:a = delay(pulse3, 1 / ifqc / 2)      // a better idea?
  vpw:a = pulse1 - pulse2                     // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  axn:a = pwmdc - 0.5                         // remove DC offset caused by integ

  // resonant lowpass  filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outs kamp * yn2 * panl, kamp * yn2 * panr
endin

// rectangle wave (band limited impulse train)
instr 11

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  ipw:i = p11

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)    // avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = delay(pulse3, 1 / fqc * ipw)     // a better idea?
  vpw:a = pulse1 - pulse2                     // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  axn:a = pwmdc - 0.5                         // remove DC offset caused by integ

  // resonant lowpass  filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outs kamp * yn2, kamp * yn2
endin

// sawtooth (band limited impulse train)
instr 12

  dur:i = p3
  iamp:i = p4 * 8
  fqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  panl:i = sqrt(p11)
  panr:i = sqrt(1 - p11)
  outch1:i = p12
  outch2:i = p13

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)     // avoid aliasing
  sawdc:a = integ:a(pulse)
  axn:a = sawdc - 0.5

  // resonant lowpass  filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outl:a = kamp * yn2 * panl
  outr:a = kamp * yn2 * panr
  outs outl, outr
  zawm outl, outch1
  zawm outr, outch2

endin

// two oscillator sawtooth  (band limited impulse train)
instr 13

  dur:i = p3
  iamp:i = p4
  fqcm:i = cpspch(p5)
  fqcs:i = p6 * fqcm
  amps:i = p7
  ampenv:i = p8
  fcomax:i = p9
  reztab:i = p10
  fcoch:i = p11
  rezch:i = p12
  panl:i = sqrt(p13)
  panr:i = sqrt(1 - p13)
  outchl:i = p14
  outchr:i = p15

  kamp:k = linseg:k(0, 0.02, iamp, dur - 0.07, 0.6 * iamp, 0.05, 0)
  fco:k = expseg:k(fcomax * 0.2, 0.2, fcomax, 0.3, fcomax * 0.5, dur - 0.5, fcomax * 0.2)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  // kfco    =         kfcoe*kfcoc
  rez:k = reze * rezc

  puls1:a = buzz(1, fqcm, sr / 2 / fqcm, 1)   // Avoid aliasing
  puls2:a = buzz(amps, fqcs, sr / 2 / fqcs, 1)
  sawos:a = integ:a(puls1 + puls2)
  axn:a = sawos - 1

  // resonant lowpass filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outl:a = kamp * yn2 * panl
  outr:a = kamp * yn2 * panr
  outs outl, outr
  zawm outl, outchl
  zawm outr, outchr
endin

// ramp/saw modulation (band limited impulse train) levels need adjusting
instr 14

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  ampenv:i = p6
  fcotab:i = p7
  reztab:i = p8
  fcoch:i = p9
  rezch:i = p10
  lfoch:i = p11

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  klfo:k = zkr(lfoch)
  kfqc:k = ifqc + klfo
  fco = oscil:k(1, 1 / dur, fcotab)
  rez = oscil:k(1, 1 / dur, reztab)

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1)  // avoid aliasing
  pulse3:a = buzz(1, kfqc, sr / 2 / kfqc, 1)
  pulse2:a = delay(pulse3, 1 / ifqc / 2)      // a better idea?
  vpw:a = pulse1 - pulse2                     // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  pwm:a = butterhp(pwmdc, 5)                  // remove DC offset caused by integ
  sawrmp:a = integ:a(pwm)
  srnorm:a = 2 * ifqc / sr / klfo / 1.5 / (1 - klfo / 1.5) / 100
  axn:a = butterhp(srnorm, 10)

  // resonant lowpass  filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  outs kamp * axn, kamp * sawrmp
endin

// two oscillator sawtooth  (band limited impulse train)
instr 15

  dur:i = p3
  iamp:i = p4
  fqcm:i = cpspch(p5)
  fqcs:i = p6 * fqcm
  amps:i = p7
  ampenv:i = p8
  fcomax:i = p9
  reztab:i = p10
  fcoch:i = p11
  rezch:i = p12
  panl:i = sqrt(p13)
  panr:i = sqrt(1 - p13)
  outchl:i = p14
  outchr:i = p15

  kamp:k = linseg:k(0, 0.02, iamp, dur - 0.07, 0.6 * iamp, 0.05, 0)
  fco:k = expseg:k(fcomax * 0.2, 0.05, fcomax, 0.05, fcomax * 0.5, dur - 0.5, fcomax * 0.2)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  // kfco     =         kfcoe*kfcoc
  rez:k = reze * rezc

  puls1:a = buzz(1, fqcm, sr / 2 / fqcm, 1)   // avoid aliasing
  puls2:a = buzz(amps, fqcs, sr / 2 / fqcs, 1)
  sawos:a = integ:a(puls1 + puls2)
  axn:a = sawos - 1

  // Resonant Lowpass  Filter (4 Pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outl:a = kamp * yn2 * panl
  outr:a = kamp * yn2 * panr
  outs outl, outr
  zawm outl, outchl
  zawm outr, outchr
endin

// sawtooth bass
instr 16

  dur:i = p3 + p6
  p3 = p3 + p6
  iamp:i = p4 * 4
  fqc:i = cpspch(p5) / 2
  rel:i = p6
  fcodp:i = 1 - p7
  atk:i = p8
  fcoch:i = p9
  rezch:i = p10
  panl:i = sqrt(p11)
  panr:i = sqrt(1 - p11)
  outch1:i = p12
  outch2:i = p13

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = linseg:k(0, atk, iamp, 0.05, 0.8 * iamp, p3 - 0.07 - atk, 0.6 * iamp, 0.02, 0)
  fcoe:k = linseg:k(fcodp, atk, 1, 0.1, fcodp, p3 - 0.1 - atk, fcodp)
  reze:k = linseg:k(0.8, 0.04, 1, 0.04, 0.8, p3 - 0.08, 0.7)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc * fqc / 70
  rez:k = reze * rezc

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)    // avoid aliasing
  sawdc1:a = integ:a(pulse1)
  xn1:a = sawdc1 - 0.5

  pulse2:a = buzz(1, fqc, sr / 8 / fqc, 1, 0.1) // avoid aliasing
  sawdc2:a = integ:a(pulse2)
  xn2:a = sawdc2 - 0.5

  pulse3:a = buzz(1, fqc * 0.99, sr / 2 / fqc, 1, 0.2) // avoid aliasing
  sawdc3:a = integ:a(pulse3)
  xn3:a = sawdc3 - 0.5

  axn:a = xn1 / 2 + xn2 / 12 + xn3 / 2

  // resonant lowpass filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outl:a = butterhp(kamp * ayn * panl, 20)
  outr:a = butterhp(kamp * ayn * panr, 20)
  outs outl, outr
  zawm outl, outch1
  zawm outr, outch2

endin

// sawtooth bass
instr 17

  dur:i = p3 + p6
  p3 = p3 + p6
  iamp:i = p4 * 4
  fqc:i = cpspch(p5) / 2
  rel:i = p6
  fcodp:i = 1 - p7
  atk:i = p8
  fcoch:i = p9
  rezch:i = p10
  panl:i = sqrt(p11)
  panr:i = sqrt(1 - p11)
  outch1:i = p12
  outch2:i = p13

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = linseg:k(0, atk, iamp, 0.05, 0.8 * iamp, p3 - 0.07 - atk, 0.6 * iamp, 0.02, 0)
  fcoe:k = expseg:k(fcodp, atk, 1, 0.04, fcodp, p3 - 0.04 - atk, fcodp)
  reze:k = linseg:k(0.8, 0.04, 1, 0.04, 0.8, p3 - 0.08, 0.7)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc * fqc / 70
  rez:k = reze * rezc

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)    // avoid aliasing
  sawdc1:a = integ:a(pulse1)
  axn:a = sawdc1 - 0.5

  // resonant lowpass filter (4 pole)
  ka1:k = gfqcadj / rez / fco - 1
  ka2:k = gfqcadj / fco
  asq:k = ka2 * ka2
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  outl:a = butterhp(kamp * ayn * panl, 20)
  outr:a = butterhp(kamp * ayn * panr, 20)
  outs outl, outr
  zawm outl, outch1
  zawm outr, outch2

endin

// delay
instr 30

  dur:i = p3
  amp:i = p4
  dtime:i = p5
  fco:i = p6
  feedbk:i = p7
  xfdbk:i = p8
  nchl:i = p9
  nchr:i = p10
  fsigl:a init 0
  fsigr:a init 0
  dsigl:a init 0
  dsigr:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  sigl:a = zar(nchl)
  sigr:a = zar(nchr)

  fdbkl:a = sigl + feedbk * (fsigl + dsigl) / 2 + xfdbk * (fsigr + dsigr) / 2
  fdbkr:a = sigr + feedbk * (fsigr + dsigr) / 2 + xfdbk * (fsigl + dsigl) / 2

  dsigl = delay(fdbkl, dtime)
  dsigr = delay(fdbkr, dtime)

  fsigl = butterlp(dsigl, fco)
  fsigr = butterlp(dsigr, fco)

  outs fdbkl * dclick, fdbkr * dclick
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// TEMPLES OF TYRIA

// PART 1 DEEP DRONE

// ENVELOPE
//  STA DUR  AMP RATE SHAPE OUTKCH
i 3 0   12.8 1   1    32    5  // Fco
i 3 0   12.8 1   1    33    6  // Rez
// SAWTOOTH
//   STA DUR AMP  PITCH RELEASE FCODEPTH ATK  FCOCH REZCH PAN OUTCH1 OUTCH2
i 17 0.0 .2  .458 7.00  .05     .2       .04  5     6     .5  1      2
i 17 +   .2  <    7.00  -.05    <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  -.05    .3       .05  .     .     .   .      .
i 17 .   .1  <    6.07  -.01    <        .005 .     .     .   .      .
i 17 .   .1  <    6.05  -.01    <        .005 .     .     .   .      .
i 17 .   .4  <    7.05  -.05    .3       .04  .     .     .   .      .
i 17 .   .4  <    6.10  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    6.07  .       <        <    .     .     .   .      .
i 17 .   .2  .458 7.03  0       .5       .06  .     .     .   .      .
//   STA DUR AMP  PITCH RELEASE FCODEPTH ATK  FCOCH REZCH PAN OUTCH1 OUTCH2
i 17 3.2 .2  .458 7.00  .05     .2       .04  5     6     .5  1      2
i 17 +   .2  <    7.00  -.05    <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  -.05    .3       .05  .     .     .   .      .
i 17 .   .1  <    6.07  -.01    <        .005 .     .     .   .      .
i 17 .   .1  <    6.05  -.01    <        .005 .     .     .   .      .
i 17 .   .4  <    7.05  -.05    .3       .04  .     .     .   .      .
i 17 .   .4  <    6.10  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    6.07  .       <        <    .     .     .   .      .
i 17 .   .2  .458 7.03  0       .5       .06  .     .     .   .      .
//   STA DUR AMP  PITCH RELEASE FCODEPTH ATK  FCOCH REZCH PAN OUTCH1 OUTCH2
i 17 6.4 .2  .458 7.00  .05     .2       .04  5     6     .5  1      2
i 17 +   .2  <    7.00  -.05    <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  -.05    .3       .05  .     .     .   .      .
i 17 .   .1  <    6.07  -.01    <        .005 .     .     .   .      .
i 17 .   .1  <    6.05  -.01    <        .005 .     .     .   .      .
i 17 .   .4  <    7.05  -.05    .3       .04  .     .     .   .      .
i 17 .   .4  <    6.10  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    6.07  .       <        <    .     .     .   .      .
i 17 .   .2  .458 7.03  0       .5       .06  .     .     .   .      .
//   STA DUR AMP  PITCH RELEASE FCODEPTH ATK  FCOCH REZCH PAN OUTCH1 OUTCH2
i 17 9.6 .2  .458 7.00  .05     .2       .04  5     6     .5  1      2
i 17 +   .2  <    7.00  -.05    <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  -.05    .3       .05  .     .     .   .      .
i 17 .   .1  <    6.07  -.01    <        .005 .     .     .   .      .
i 17 .   .1  <    6.05  -.01    <        .005 .     .     .   .      .
i 17 .   .4  <    7.05  -.05    .3       .04  .     .     .   .      .
i 17 .   .4  <    6.10  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .00     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    7.00  .05     <        <    .     .     .   .      .
i 17 .   .2  <    6.07  .       <        <    .     .     .   .      .
i 17 .   .2  .458 7.03  0       .5       .06  .     .     .   .      .
</CsScore>
</CsoundSynthesizer>
