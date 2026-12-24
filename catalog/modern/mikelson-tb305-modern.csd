<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tb305-modern.csd: TB Wannabe, Two Machines
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 1024, 8, 1, 256, .2, 128, 0, 256, -.2, 256, -1)
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 200, -.74, 200, -.7, 140, .7, 200, .74, 200, .78, 42, .8)
Tab22@global:i = ftgen(22, 0, 16, -2, 1, 0, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1)
Tab23@global:i = ftgen(23, 0, 16, -2, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 1, 1, 1, 0)
Tab24@global:i = ftgen(24, 0, 8, -2, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0)
Tab31@global:i = ftgen(31, 0, 256, -7, 40, 128, 80, 128, 40)

// tb wannabe

instr 15             // table based rezzy synth with enveloped resonance
  setksmps 1
  // a whole bunch of initializations.

  numsteps:i = 16
  idur:i = p3
  amp:i = p4
  tabl1:i = p5
  accent:i = p6
  envdepth:i = p7
  fdecay:i = p8
  adecay:i = p9
  valley:k init 0
  kpeak:k init 0
  newval:k init 1
  newpk:k init 1
  saveval:k init 0
  savepk:k init 0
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

  // LFO frequency sweep
  fsweep = oscil:k(1, 1 / idur, 30)
  rez:k = oscil:k(1, 1 / idur, 31)

  // sequencer section
loop1:
  // read the duration for the current step of the sequence.
  kdur:k = table:k(step, 21)
  dur1:k = kdur / 6  // make the step smaller.

  // frequency envelope
  fco:k = expseg:k((1 - envdepth) * i(fsweep) + 10, 0.01, i(fsweep), fdecay, (1 - envdepth) * i(fsweep) + 10)

  // amplitude envelope
  aenv:k = expseg:k(0.00001, 0.01, 1, i(dur1) - 0.02, adecay, 0.01, 0.00001)

  // panning
  panleft:k = table:k(step, 22)
  panright:k = table:k(step, 23)

  // pitch for the step of the sequence.
  pch1:k = table:k(step, 20)
  fqc1:k = cpspch(pch1)

  // pitch for the next step need for sliding to the next step.
  pch2:k = table:k(nxtstp, 20)
  fqc2:k = cpspch(pch2)

  // if the slide is turned on then slide up to the next step otherwise
  // dont.
  slide:k = table:k(nxtstp, 24)

  if (i(slide) == 0) goto skipslide
  fqc:k = linseg:k(i(fqc1), i(dur1) - 0.06, i(fqc1), 0.06, i(fqc2))
  goto nxtslide
skipslide:
  fqc = fqc1
nxtslide:

  // when the time runs out go to the next step of the sequence and
  // reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / numsteps) * numsteps
  nxtstp = frac((step + 1) / numsteps) * numsteps

  reinit loop1
cont1:

  // start with my low pass resonant filter.

  // this relationship attempts to separate freq. from res.
  ka1:k = 100 / rez / sqrt(fco) - 1
  ta1:k = 100 / sqrt(fco) - 1
  ka2:k = 1000 / fco

  // oscillator
  kxn:k = oscil:k(amp, fqc, tabl1)

  // replace the differential EQ. with a difference EQ.
  kyn:k = ((ka1 + 2 * ka2) * ynm1 - ka2 * ynm2 + kxn) / (1 + ka1 + ka2)
  tyn:k = ((ta1 + 2 * ka2) * tynm1 - ka2 * tynm2 + kxn) / (1 + ta1 + ka2)

  // extract the resonance from the filtered signal.
  oldrez:k = newrez
  newrez = kyn - tyn

  // this section determines current peak and valley values and the range.
  // as long as the signal rises it tracks peak.  when it falls it updates
  // peak and tracks valley.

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

  // the filtered range is used to envelope the resonance then distortion is
  // added.
  clip1:k = newrez * frangen / rez / 120000000
  kclip:k = tablei:k(clip1, 7, 1, 0.5)
  kout:k = tyn + kclip * 40000

  // update everything for the next pass.
  ynm2 = ynm1
  ynm1 = kyn
  tynm2 = tynm1
  tynm1 = tyn
  frangenm2 = frangenm1
  frangenm1 = frangen

  // convert to audio rates
  aout:a = kout

  // amp envelope, pan and output
  outs (aenv * panleft * aout) / 32768, (aenv * panright * aout) / 32768

endin
</CsInstruments>
<CsScore>
// Instrument in the style of the tb303 with built in sequencer.

// DISTORTION TABLE

// 16 STEP SEQUENCER
//  step          1     2     3     4     5     6     7     8     9     10    11    12    13    14    15    16
// PITCH TABLE
f 20 0 16 -2 7.00 7.00 7.00 7.00 7.05 7.00 7.00 7.00 7.05 6.00 7.07 7.00 7.05 7.00 7.00 7.00
f 20 4 8 -2 7.00 6.00 7.00 6.00 6.05 6.00 6.05 6.00 6.10 6.07 6.05 6.03 6.02 6.00 7.00 7.00

// DUR TABLE
f 21 0 16 -2 .5 .5 .5 1 .5 1 1 .5 1 1 .5 .5 .5 .5 1 .5
f 21 4 16 -2 .5 .5 .5 .5 .5 .5 1 .5 .5 .5 .5 .5 .5 1.5 1 2

//  panning amplitude table  22=left 23=right

// SLIDE TABLE

// Frequency sweep table used to simulate "real time" twisting of the knob.
f 30 0 256 -7 50 128 2000 128 50
f 30 1 256 -7 100 64 500 64 50 64 200 64 1000

// Resonance sweep table used to simulate "real time" twisting of the knob.

// SCORE
// ENVELOPED DISTORTION FILTER
//         Dur  Amp   Wave  Accent  EnvDepth  FreqDecay  AmpDecay
i 15 0 4 6000 10 0 1   .1 .5
i 15 + 4 6000 10 0 .99 .2 .2
</CsScore>
</CsoundSynthesizer>
