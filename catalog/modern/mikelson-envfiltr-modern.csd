<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-envfiltr-modern.csd: Sequencer with a Bouncing Resonance
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 1024, 8, 1, 256, .2, 128, 0, 256, -.2, 256, -1)
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 200, -.74, 200, -.7, 140, .7, 200, .74, 200, .78, 42, .8)
Tab21@global:i = ftgen(21, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab22@global:i = ftgen(22, 0, 8, -2, 1, 0, 1, 1, 1, 0, 1, 1)
Tab23@global:i = ftgen(23, 0, 8, -2, 0, 1, 1, 0, 1, 1, 1, 0)

// resonant low-pass filter

instr 1

  dur:i = p3
  amp:i = p4
  step:k init 0

loop1:
  timout 0, p5, cont1
  step = frac((step + 1) / 8) * 8
  reinit loop1

cont1:

  pch1:k = table:k(step, 20)
  fqc:k = cpspch(pch1)
  axn:a = oscil:a(amp, fqc, 10)
  outs axn / 46811, axn / 46811

endin

instr 15  // table based rezzy synth with enveloped resonance

  idur:i = p3
  amp:i = p4
  ifqc:i = cpspch(p5)
  rez:i = p7
  tabl1:i = p8
  valley:k init 0
  kpeak:k init 0
  newval:k init 1
  newpk:k init 1
  saveval:k init 0
  savepk:k init 0

  // initialize yn-1 & yn-2 to zero
  ynm1:k init 0
  ynm2:k init 0
  tynm1:k init 0
  tynm2:k init 0
  frangenm1:k init 0
  frangenm2:k init 0
  newrez:k init 0
  fsweep:k init 30
  step:k init 0
  nxtstp:k init 1

  // frequency sweep
  fsweep = expseg:k(30, 0.5 * p3, p6, 0.5 * p3, 30)

  // sequencer section

loop1:

  kdur:k = table:k(step, 21)
  dur1:k = kdur / 8

  // frequency envelope
  // kfco   expseg   20, .1, i(kfsweep), p5-.1, 20
  fco:k = expseg:k(20, 0.1, i(fsweep), i(dur1) - 0.1, 20)

  // amplitude envelope
  // kaenv    linseg   0, .01, 1, p5-.02, 1, .01, 0
  aenv:k = linseg:k(0, 0.01, 1, i(dur1) - 0.02, 1, 0.01, 0)

  // panning
  panleft:k = table:k(step, 22)
  panright:k = table:k(step, 23)
  pch1:k = table:k(step, 20)
  fqc1:k = cpspch(pch1)
  pch2:k = table:k(nxtstp, 20)
  fqc2:k = cpspch(pch2)
  if (p9 == 0) goto skipslide
  kfqc:k = linseg:k(i(fqc1), i(dur1) - 0.04, i(fqc1), 0.04, i(fqc2))
  goto nxtslide

skipslide:
  kfqc = fqc1

nxtslide:

  // timout   0, p5, cont1
  timout 0, i(dur1), cont1
  step = frac((step + 1) / 8) * 8
  nxtstp = frac((step + 1) / 8) * 8

  reinit loop1
cont1:

  // this relationship attempts to separate freq from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ta1:k = 100 / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // oscillator
  kxn:k = oscil:k(amp, kfqc, tabl1)
  // kxn2   oscil   1, kfqc/2, 2

  // kxn    =       kxn1*kxn2;+iamp*kxn2/2

  // replace the differential EQ. with a difference EQ.
  kyn:k = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + kxn) / (1 + ka1 + ka2)
  tyn:k = ((ta1 + 2 * ka2) * tynm1 - ka2 * tynm2 + kxn) / (1 + ta1 + ka2)

  // this section determines current peak and valley values and the range.
  // as long as the signal rises it updates peak.  when if falls it updates valley.

  oldrez:k = newrez
  newrez = kyn - tyn

  if (oldrez >= newrez) goto next1
  if (newval != 1) goto next2
  newval = 0
  newpk = 1
  valley = saveval
next2:
  savepk = newrez

next1:
  if (oldrez <= newrez) goto next3
  if (newpk != 1) goto next4
  newpk = 0
  newval = 1
  kpeak = savepk
next4:
  saveval = newrez

next3:
  // the current range is calculated and low pass filtered.

  rangen:k = abs(kpeak - valley)

  frangen:k = ((ta1 + 2 * ka2) * frangenm1 - ka2 * frangenm2 + rangen) / (1 + ta1 + ka2)

  // the filtered range is used to envelope the resonance then distortion is added.
  clip1:k = newrez * frangen / rez / 120000000
  kclip:k = tablei:k(clip1, 7, 1, 0.5)
  kout:k = tyn + kclip * 40000

  // kout   =    ktyn+knewrez*kfrangen/irez/100

  // update everything for the next pass.
  ynm2 = ynm1
  ynm1 = kyn
  tynm2 = tynm1
  tynm1 = tyn
  frangenm2 = frangenm1
  frangenm1 = frangen

  aout:a = kout
  // axn  = kxn
  // axn2  = kxn2

  // amp envelope and output

  outs (aenv * panleft * aout) / 46811, (aenv * panright * aout) / 46811

  // outs kaenv*axn, kaenv*axn2*10000

endin
</CsInstruments>
<CsScore>
// Instrument in the style of the TB303 with built in sequencer.

// f1  0  1024  10   1
// F2  0  1024   7  -1 512 -1   0  1 512  1
// f3  0   256   7   1 256 -1
// f4  0   256   7  -1 128  1 128 -1
// F5  0   256   7   1  64  1   0 -1  192 -1
// f6  0   256   7  -1 256  1
// f8  0   256   5  1  256  .01
// F9  0   256   7  1  128  -.2  0  -1  128  .2

// Distortion Table

// 8 Step Sequencer
//  Step         1     2     3     4     5     6     7     8
// Pitch Table
f 20 0 8 -2 7.00 7.00 7.00 7.00 7.05 7.00 7.00 7.00
f 20 3 8 -2 7.00 8.00 7.00 8.00 7.05 8.00 7.05 8.00

// Dur Table

//  Panning Amplitude Table  22=Left 23=Right

// Score
// Enveloped Distortion Filter
//         Dur  Amp     Dur   Fco   Res  Wave  Slide
i 15 0 6 4000 .125 2000 50 10 1
</CsScore>
</CsoundSynthesizer>
