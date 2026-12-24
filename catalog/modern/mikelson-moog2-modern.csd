<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-moog2-modern.csd: Temple
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // SINE
Tab10@global:i = ftgen(10, 0, 1024, -7, 5, 256, 50, 256, 20, 512, 10)  // FCO DEEP DRONE
Tab11@global:i = ftgen(11, 0, 1024, -7, 10, 1024, 10)  // REZ DEEP DRONE
Tab12@global:i = ftgen(12, 0, 1024, 7, .1, 512, .05, 512, .1)  // ENVFCO
Tab13@global:i = ftgen(13, 0, 1024, 7, 1, 1024, 1)  // ENVREZ
Tab14@global:i = ftgen(14, 0, 1024, 7, 0, 64, 1, 256, .9, 640, .8, 64, 0)  // AMP
Tab20@global:i = ftgen(20, 0, 1024, -7, 20, 256, 80, 256, 40, 256, 200, 256, 30)  // FCO BLEEP BEAT
Tab21@global:i = ftgen(21, 0, 1024, -7, 10, 1024, 10)  // REZ BLEEP BEAT
Tab22@global:i = ftgen(22, 0, 1024, 7, .1, 512, 1, 512, .1)  // ENVFCO
Tab23@global:i = ftgen(23, 0, 1024, 7, 1, 1024, 1)  // ENVREZ
Tab24@global:i = ftgen(24, 0, 1024, 7, 0, 128, 1, 256, .7, 512, .4, 128, 0)  // AMP
Tab30@global:i = ftgen(30, 0, 1024, -7, 20, 256, 80, 256, 40, 256, 200, 256, 30)  // FCO BLEEP BEAT
Tab31@global:i = ftgen(31, 0, 1024, -7, 10, 1024, 10)  // REZ BLEEP BEAT
Tab32@global:i = ftgen(32, 0, 1024, 7, .5, 512, 1, 512, .5)  // ENVFCO
Tab33@global:i = ftgen(33, 0, 1024, 7, 1, 1024, 1)  // ENVREZ
Tab34@global:i = ftgen(34, 0, 1024, 7, 0, 64, 1, 256, .9, 640, .8, 64, 0)  // AMP
Tab40@global:i = ftgen(40, 0, 1024, 7, 1, 1024, 1)  // KNOBFCO
Tab41@global:i = ftgen(41, 0, 1024, 7, 1, 1024, 1)  // KNOBREZ
Tab42@global:i = ftgen(42, 0, 1024, -7, 300, 64, 350, 256, 250, 704, 300)  // ENVFCO
Tab43@global:i = ftgen(43, 0, 1024, -7, 4, 1024, 2.5)  // ENVREZ
Tab44@global:i = ftgen(44, 0, 1024, 7, 0, 32, 1, 256, .8, 672, .7, 64, 0)  // AMP

// a set of band limited instruments with resonant filter
// by hans mikelson 11/20/97
// partially derived from code by josep m comajuncosas-csound & tim stilson-ccrma

zakinit 30, 30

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

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1) // avoid aliasing
  pulse3:a = buzz(1, kfqc, sr / 2 / kfqc, 1)
  pulse2:a = delay(pulse3, 1 / ifqc / 2)     // a better idea?
  vpw:a = pulse1 - pulse2                    // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  axn:a = pwmdc - 0.5                        // remove DC offset caused by integ

  // resonant lowpass filter (4 pole)
  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ayn:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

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

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)   // avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = delay(pulse3, 1 / fqc * ipw)    // a better idea?
  vpw:a = pulse1 - pulse2                    // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  axn:a = pwmdc - 0.5                        // remove DC offset caused by integ

  // resonant lowpass filter (4 pole)

  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ayn:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

  outs kamp * yn2, kamp * yn2
endin

// sawtooth (band limited impulse train)
instr 12

  dur:i = p3
  iamp:i = p4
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

  pulse:a = buzz(1, fqc, sr / 2 / fqc, 1)    // avoid aliasing
  sawdc:a = integ:a(pulse)
  axn:a = sawdc - 0.5

  // resonant lowpass filter (4 pole)

  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ayn:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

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
  fcotab:i = p9
  reztab:i = p10
  fcoch:i = p11
  rezch:i = p12
  panl:i = sqrt(p13)
  panr:i = sqrt(1 - p13)
  outchl:i = p14
  outchr:i = p15

  dclik:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)
  kamp:k = oscil:k(dclik, 1 / dur, ampenv)
  fcoe:k = oscil:k(1, 1 / dur, fcotab)
  reze:k = oscil:k(1, 1 / dur, reztab)
  fcoc:k = zkr(fcoch)
  rezc:k = zkr(rezch)
  fco:k = fcoe * fcoc
  rez:k = reze * rezc

  puls1:a = buzz(1, fqcm, sr / 2 / fqcm, 1)  // avoid aliasing
  puls2:a = buzz(amps, fqcs, sr / 2 / fqcs, 1)
  sawos:a = integ:a(puls1 + puls2)
  axn:a = sawos - 1

  // resonant lowpass filter (4 pole)

  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ayn:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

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

  pulse1:a = buzz(1, ifqc, sr / 2 / ifqc, 1) // avoid aliasing
  pulse3:a = buzz(1, kfqc, sr / 2 / kfqc, 1)
  pulse2:a = delay(pulse3, 1 / ifqc / 2)     // a better idea?
  vpw:a = pulse1 - pulse2                    // two inverted pulses at variable distance
  pwmdc:a = integ:a(vpw)
  pwm:a = butterhp(pwmdc, 5)                 // remove DC offset caused by integ
  sawrmp:a = integ:a(pwm)
  srnorm:a = 2 * ifqc / sr / klfo / 1.5 / (1 - klfo / 1.5) / 100
  axn:a = butterhp(srnorm, 10)

  // resonant lowpass filter (4 pole)

  ka1:k = 1000 / rez / fco - 1
  ka2:k = 100000 / fco / fco
  kb:k = 1 + ka1 + ka2
  ayn:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1)

  outs kamp * axn, kamp * sawrmp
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

// LFO
//  STA DUR AMP FQC WAVE LFOCH
i 1 0.0 28  0.5 .5  1    2  // LOW FQC

// ENVELOPE
//  STA DUR AMP SHAPE OUTKCH
i 2 0.0 28  1   12    3
i 2 0.0 28  1   13    4

// PWM
//   STA  DUR AMP  PITCH AMPENV FCOENV REZENV FCOCH REZCH LFOCH PAN
i 10 0.0  4.8 .153 6.00  14     10     11     3     4     2     .7
i 10 0.8  4.8 .183 5.00  .      .      .      3     4     2     .5
i 10 3.2  4.8 .244 6.00  .      .      .      3     4     2     .3
i 10 4.8  3.2 .275 5.00  .      .      .      3     4     2     .5
i 10 6.4  4.8 .305 6.00  .      .      .      3     4     2     .7
i 10 8.8  4.8 .366 5.00  .      .      .      3     4     2     .5
i 10 11.2 4.8 .397 6.00  .      .      .      3     4     2     .3
i 10 12.8 3.2 .427 5.00  .      .      .      3     4     2     .5
i 10 14.4 4.8 .305 6.00  .      .      .      3     4     2     .7
i 10 16.8 4.8 .366 5.00  .      .      .      3     4     2     .5
i 10 19.2 4.8 .397 6.00  .      .      .      3     4     2     .3
i 10 20.8 4.8 .427 5.00  .      .      .      3     4     2     .5

// PART 2 BLEEP BEATS

// ENVELOPE
//  STA DUR AMP SHAPE OUTKCH
i 2 3.2 6.4 1   22    5
i 2 +   6.4 .   .     .
// i2 . 6.4 . . .
//i2 .   6.4 . .  .
i 2  3.2 6.4 1 23 6
i 2  +   6.4 . .  .
// i2 . 6.4 . . .
// i2 . 6.4 . . .

// SAWTOOTH
//   STA DUR AMP  PITCH AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 12 3.2 0.2 .061 8.00  24     20     21     5     6     .0  1      2
i 12 +   0.2 <    8.03  .      .      .      .     .     .1  .      .
i 12 .   0.2 <    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 <    8.07  .      .      .      .     .     .3  .      .
i 12 .   0.2 <    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 <    8.03  .      .      .      .     .     .5  .      .
i 12 .   0.2 <    8.05  .      .      .      .     .     .6  .      .
i 12 .   0.2 .153 8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .5  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .4  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .6  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .3  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .7  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .2  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     .8  .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .9  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .
i 12 .   0.2 .    8.00  .      .      .      .     .     .0  .      .
i 12 .   0.2 .    8.03  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.05  .      .      .      .     .     1.0 .      .
i 12 .   0.2 .    8.07  .      .      .      .     .     .1  .      .

// PART 3 GLIMMER GLAMMER

// ENVELOPE
//  STA DUR AMP SHAPE OUTKCH
i 2 9.6 4.8 1   32    7
i 2 9.6 4.8 1   33    8

// SAWTOOTH TWO OSCILLATOR
//   STA  DUR AMP  PITCH FRATIO ARATIO AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 13 9.6  0.1 .153 10.00 1.5    1      34     30     31     7     8     1   1      2
i 13 +    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 11.6 0.1 .214 10.00 1.5    .      .      .      .      .     .     1   .      .
i 13 +    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 13.6 0.1 .305 10.00 1.5    .      .      .      .      .     .     1   .      .
i 13 +    0.1 .    9.03  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.07  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.10  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    10.03 .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.06  .      .      .      .      .      .     .     0   .      .
i 13 .    0.1 .    9.05  .      .      .      .      .      .     .     1   .      .
i 13 .    0.1 .    9.07  .      .      .      .      .      .     .     0   .      .

// PART 4 FANFARE

// ENVELOPE
//  STA  DUR  AMP SHAPE OUTKCH
i 2 16.0 26.4 1.0 40    9
i 2 16.0 26.4 1.0 41    10

// SAWTOOTH
//   STA  DUR AMP  PITCH FRATIO ARATIO AMPENV FCOENV REZENV FCOCH REZCH PAN OUTCH1 OUTCH2
i 13 16.0 0.4 .61  8.00  1.001  1      44     42     43     9     10    0.2 1      2
i 13 +    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 19.2 0.4 .763 8.00  .      .      44     42     43     9     10    0.8 1      2
i 13 +    0.4 .916 8.08  .      .      44     42     43     9     10    0.8 1      2
i 13 .    2.4 .763 8.07  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.4 .61  8.00  .      .      44     42     43     9     10    0.2 1      2
i 13 .    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 29.2 0.4 .61  8.00  0.999  1      44     42     43     9     10    0.2 1      2
i 13 +    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
i 13 .    0.2 .763 9.00  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.2 .916 8.10  .      .      44     42     43     9     10    0.8 1      2
i 13 .    2.4 .763 8.08  .      .      44     42     43     9     10    0.8 1      2
i 13 .    0.4 .61  8.00  .      .      44     42     43     9     10    0.2 1      2
i 13 .    3.2 .763 8.07  .      .      44     42     43     9     10    0.2 1      2
// DELAY
//   STA DUR  AMP DTIME FCO  FEEDBK XFEEDBK INCHL INCHR
i 30 0.0 26.4 .7  .8    5000 0.2    0.6     1     2
</CsScore>
</CsoundSynthesizer>
