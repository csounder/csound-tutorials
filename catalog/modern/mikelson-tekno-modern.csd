<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tekno-modern.csd: Tekno
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 1, 1024, 1)
Tab10@global:i = ftgen(10, 0, 1024, 8, 1, 256, .2, 128, 0, 256, -.2, 256, -1)
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 200, -.74, 200, -.7, 140, .7, 200, .74, 200, .78, 42, .8)
Tab122@global:i = ftgen(122, 0, 16, -2, 1, 0, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 1, 0, 1, 1)
Tab123@global:i = ftgen(123, 0, 16, -2, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 1, 1, 1, 0)
Tab124@global:i = ftgen(124, 0, 8, -2, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0)
Tab131@global:i = ftgen(131, 0, 256, -7, 40, 128, 80, 128, 40)
Tab21@global:i = ftgen(21, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)
Tab25@global:i = ftgen(25, 0, 8, -2, 4, 1, 1, 2, 4, 1, 1, 2)
Tab29@global:i = ftgen(29, 0, 8, -2, 4, 1, 1, 1, 1, 4, 2, 2)
Tab22@global:i = ftgen(22, 0, 8, -2, 0, 1, 0, 1, 2, 1, 0, 1)
Tab26@global:i = ftgen(26, 0, 8, -2, 4, 3, 3, 2, 4, 2, 3, 4)
Tab30@global:i = ftgen(30, 0, 8, -2, 4, 2, 1, 5, 4, 5, 5, 4)
Tab23@global:i = ftgen(23, 0, 8, -2, 1, 0, 1, 0, 1, 0, 1, 1)
Tab24@global:i = ftgen(24, 0, 8, -2, 0, 1, 0, 1, 1, 1, 1, 0)
Tab27@global:i = ftgen(27, 0, 8, -2, 1, 0, 1, 1, 0, 1, 1, 0)
Tab28@global:i = ftgen(28, 0, 8, -2, 0, 1, 0, 0, 1, 1, 0, 1)
Tab31@global:i = ftgen(31, 0, 8, -2, 0, 0, 0, 0, 0, 1, 1, 0)
Tab32@global:i = ftgen(32, 0, 8, -2, 1, 1, 1, 1, 1, 0, 1, 1)

// drum machine
instr 1

  step:k init 0

  // sequencer section
loop1:
  // read all of the table values.
  dur:k = table:k(step, p5)
  drnum:k = table:k(step, p6)
  left:k = table:k(step, p7)
  right:k = table:k(step, p8)

  dur1:k = dur / 8   // make the step smaller.

  // all of the envelopes want to be outside of the if for some reason.
  ampenv1:k = linseg:k(0, 0.01, p4 / 2, 0.04, 0, 0.01, 0)
  ampenv2:k = expseg:k(0.0001, 0.01, p4, 0.04, 0.01)
  freqenv:k = expseg:k(50, 0.01, 200, 0.08, 50)
  ampenv3:k = expseg:k(0.0001, 0.01, p4 * 2, 0.08, 0.01)
  ampenv4:k = linseg:k(0, 0.001, 1, i(dur1) - 0.021, 1, 0.02, 0)
  freqenv51:k = expseg:k(50, 0.01, 200, 0.08, 50)
  freqenv52:k = linseg:k(150, 0.01, 1000, 0.08, 250, 0.01, 250)
  ampenv5:k = linseg:k(0, 0.01, p4, 0.08, 0, 0.01, 0)
  ptchenv:k = linseg:k(100, 0.01, 300, 0.2, 200, 0.01, 200)

  ampenv61:k = expseg:k(0.01, 0.01, p4, 0.2, p4 / 100, 0.1, 0.001)
  ampenv62:k = linseg:k(1, 0.1, 10, 0.1, 0.5, 0.01, 1)

  // some of the signal generators must be outside of the ifs
  sig4:a = pluck(p4 / 2, ptchenv, 50, 2, 4, 0.8, 3)
  sig5:a = foscil(ampenv61, 30, 1, 6.726, ampenv62, 1)

  // switch between the different drums
  if (drnum != 0) goto next1
  // hihat
  aout:a = rand:a(ampenv1)
  goto endswitch

next1:
  if (drnum != 1) goto next2
  // dumb drum
  sig:a = rand:a(ampenv2)
  filt:a = reson(sig, 1000, 100)
  aout = balance(filt, sig)
  goto endswitch

next2:
  if (drnum != 2) goto next3
  // dumb bass drum
  sig = rand:a(ampenv3)
  filt = reson(sig, freqenv, freqenv / 8)
  aout = balance(filt, sig)
  goto endswitch

next3:
  if (drnum != 3) goto next4
  // ks snare
  aout = ampenv4 * sig4
  goto endswitch

next4:
  if (drnum != 4) goto next5
  // sorta cool knock sweep drum
  sig = rand:a(ampenv5)
  filt1:a = reson(sig, freqenv51, freqenv51 / 8)
  filt2:a = reson(sig, freqenv52, freqenv52 / 4)
  out1:a = balance(filt1, sig)
  out2:a = balance(filt2, sig)
  aout = (out1 + out2) / 2
  goto endswitch

next5:
  if (drnum != 5) goto endswitch
  // FM metal boink drum
  aout = sig5

endswitch:
  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / 8) * 8
  reinit loop1

cont1:

  outs (aout * left) / 44281, (aout * right) / 44281

endin

instr 15             // table based rezzy synth with enveloped resonance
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
  fsweep = oscil:k(1, 1 / idur, 130)
  rez:k = oscil:k(1, 1 / idur, 131)

  // sequencer section
loop1:
  // read the duration for the current step of the sequence.
  kdur:k = table:k(step, 121)
  dur1:k = kdur / 6  // make the step smaller.

  // frequency envelope
  fco:k = expseg:k((1 - envdepth) * i(fsweep) + 10, 0.01, i(fsweep), fdecay, (1 - envdepth) * i(fsweep) + 10)

  // amplitude envelope
  aenv:k = expseg:k(0.00001, 0.01, 1, i(dur1) - 0.02, adecay, 0.01, 0.00001)

  // panning
  panleft:k = table:k(step, 122)
  panright:k = table:k(step, 123)

  // pitch for the step of the sequence.
  pch1:k = table:k(step, 120)
  fqc1:k = cpspch(pch1)

  // pitch for the next step need for sliding to the next step.
  pch2:k = table:k(nxtstp, 120)
  fqc2:k = cpspch(pch2)

  // if the slide is turned on then slide up to the next step otherwise
  // dont.
  slide:k = table:k(nxtstp, 124)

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
  outs (aenv * panleft * aout) / 44281, (aenv * panright * aout) / 44281

endin
</CsInstruments>
<CsScore>
// DONT FORGET TO FIX THE TABLES.

// Instrument in the style of the tb303 with built in sequencer.

// DISTORTION TABLE

// 16 STEP SEQUENCER
//  step          1     2     3     4     5     6     7     8     9     10    11    12    13    14    15    16
// PITCH TABLE
f 120 0 16 -2 7.00 7.00 7.00 7.00 7.05 7.00 7.00 7.00 7.05 6.00 7.07 7.00 7.05 7.00 7.00 7.00
f 120 4 8 -2 7.00 6.00 7.00 6.00 6.05 6.00 6.05 6.00 6.10 6.07 6.05 6.03 6.02 6.00 7.00 7.00

// DUR TABLE
f 121 0 16 -2 .5 .5 .5 1 .5 1 1 .5 1 1 .5 .5 .5 .5 1 .5
f 121 4 16 -2 .5 .5 .5 .5 .5 .5 1 .5 .5 .5 .5 .5 .5 1.5 1 2

//  panning amplitude table  22=left 23=right

// SLIDE TABLE

// Frequency sweep table used to simulate "real time" twisting of the knob.
f 130 0 256 -7 50 128 2000 128 50
f 130 1 256 -7 100 64 500 64 50 64 200 64 1000

// Resonance sweep table used to simulate "real time" twisting of the knob.

// DURATION

// Drums : 0=hihat, 1=tap, 2=bass, 3=ks snare, 4=sweep, 5=fmboink

// PANNING

// DRUMS
//   STA  DUR AMP        TABLES
// DUR DRUM PANL PANR
i 1 0 6 6000 21 22 23 24
i 1 0 6 6000 25 26 27 28
i 1 0 6 6000 29 30 31 32

// BASS
// ENVELOPED DISTORTION FILTER
//         dur  amp   wave  accent  envdepth  freqdecay  ampdecay
i 15 0 4 4000 10 0 1   .1 .5
i 15 + 4 4000 10 0 .99 .2 .2
</CsScore>
</CsoundSynthesizer>
