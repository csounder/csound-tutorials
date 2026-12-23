<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-303emu-modern.csd: TB-303 Bass Line with Sequencer
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave
Tab3@global:i = ftgen(3, 0, 8193, 8, 0, 512, 1, 1024, 1, 512, .5, 2048, .2, 4096, 0)  // accent curve
Tab4@global:i = ftgen(4, 0, 16, -2, 12, 24, 12, 14, 15, 12, 0, 12, 12, 24, 12, 14, 15, 6, 13, 16)  // sequencer (pitches are 6.00 + p/100)
Tab5@global:i = ftgen(5, 0, 32, -2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1)  // accent sequence
Tab6@global:i = ftgen(6, 0, 16, -2, 2, 1, 1, 2, 1, 1, 1, 2, 1, 1, 3, 1, 4, 0, 0, 0)  // fill with zeroes till next power of 2
Tab7@global:i = ftgen(7, 0, 8, -2, 10, 0, 12, 0, 7, 10, 12, 7)  // sequencer (pitches are 6.00 + p/100)
Tab8@global:i = ftgen(8, 0, 16, -2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)  // accent sequence
Tab9@global:i = ftgen(9, 0, 2, -2, 16, 0)  // fill with zeroes till next power of 2
Tab10@global:i = ftgen(10, 0, 8, -2, 0, 12, 0, 0, 12, 0, 0, 12)  // sequencer (pitches are 6.00 + p/100)
Tab11@global:i = ftgen(11, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)  // accent sequence
Tab12@global:i = ftgen(12, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)  // fill with zeroes till next power of 2
Tab20@global:i = ftgen(20, 0, 8193, -25, 0, 4, 8192, 1)
Tab21@global:i = ftgen(21, 0, 8193, -27, 0, -1, 2048, -.22, 4096, .4, 6144, .83, 7168, .92, 8192, 1)

instr 1
  setksmps 1
  // roland tb-303 bassline emulator
  // coded by josep m comajuncosas , sept 1997 to oct 1998
  // please send your comments, scores (and money ;-)) to
  // to gelida@intercom.es

  // initial settings; control the overall character of the sound
  maxfreq:i = 5000                            // max.filter cutoff freq. when ienvmod = 0
  maxsweep:i = sr / 2                         // ... max.filter freq. at kenvmod & kaccent= 1
  ratio:i = 20                                // "compression" ratio for the distorter. Must be > 0

  // init variables; dont touch this!
  transpose:i = p15                           // 1 raise the whole seq. 1 octave, etc.
  seqfn:i = p16
  accfn:i = p17
  durfn:i = p18
  maxamp:i = p19                              // maximum amplitude. Max 1 for 16 bit output monophonic
  bpm:i = p14                                 // 4/4 bars per minute (or beats?)
  notedur:i = 15 / bpm
  icount:i = 0                                // sequence counter (for notes)
  count2:i = 0                                // id. for durations
  pcount2:i = 0
  decaydur:i = notedur
  mindecay:i = (decaydur < 0.2 ? 0.2 : decaydur) // set minimum decay to .2 or inotedur
  ipitch:i = table:i(0, seqfn)                // first note in the sequence
  ipitch = cpspch(transpose + 6 + ipitch / 100)
  accurve:k init 0

  // twisting the knobs from the score (simple lines to test)
  fco:k = line:k(p4, p3, p5)
  res:k = line:k(p6, p3, p7)
  envmod:k = line:k(p8, p3, p9)
  decay:k = line:k(p10, p3, p11)
  accent:k = line:k(p12, p3, p13)

start:
  // pitch & portamento from the sequence
  ppitch:i = ipitch
  ipitch = table:i(ftlen(seqfn) * frac(icount / ftlen(seqfn)), seqfn)
  ipitch = cpspch(transpose + 6 + ipitch / 100)

  if pcount2 != count2 goto noslide
  kpitch:k = linseg:k(ppitch, 0.06, ipitch, notedur - 0.06, ipitch)
  goto next

noslide:
  kpitch = ipitch

next:
  pcount2 = count2
  timout 0, notedur, contin
  icount = icount + 1
  reinit start
  rireturn

contin:
  // accent detector
  acc:i = table:i(ftlen(accfn) * frac((icount - 1) / ftlen(accfn)), accfn)
  if acc == 0 goto noaccent

  envdecay:i = 0                              // accented notes are the shortest ones
  remacc:i = i(accurve)
  accurve = oscil1i(0, 1, 0.4, 3)
  accurve = accurve + remacc                  // successive accents cause hysterical raising cutoff

  goto sequencer

noaccent:
  accurve = 0                                 // no accent & "discharges" accent curve
  envdecay = i(decay)

sequencer:
  removedc:a init 0                           // set feedback to 0 at every event
  mult:i = table:i(ftlen(durfn) * frac(count2 / ftlen(durfn)), durfn)
  if mult != 0 goto noproblemo                // compensate for zero padding in the sequencer

  count2 = count2 + 1
  goto sequencer

noproblemo:
  eventdur:i = notedur * mult

  // note than the envelope is sensitive to note duration
  // in fact, to the duration of a stream of slided notes
  // this is richer than setting a static envelope time
  // but it works different from a real tb-303

  // two envelopes
  meg:k = expseg:k(1, mindecay + (3.4 * envdecay), envdecay + 0.000001) // <- fixed time
  meg = expseg:k(1, mindecay + ((eventdur - mindecay) * envdecay), envdecay + 0.000001)
  veg:k = linen:k(1, 0.004, eventdur, 0.016)

  // amplitude envelope
  amp:k = veg * ((1 - i(envmod)) + meg * i(envmod) * (0.5 + 0.5 * acc * accent))

  // filter envelope: 2 options
  // 1:soft sustained (requires higher kenvmod)
  // ksweep       =         imaxfreq + (.7*kmeg+.3*kaccurve*kaccent)*kenvmod*(imaxsweep-imaxfreq)
  // kfco         =         50 + kfco * ksweep                                ; cutoff always greater than 50 Hz ...
  // 2:extreme sweep (more "acid")
  fco = 50 + maxfreq * fco * (1 - envmod) + maxsweep * envmod * (0.7 * meg + 0.3 * accurve * accent)

  fco = (fco > sr / 2 ? sr / 2 : fco)         // could be necessary

  timout 0, eventdur, out
  count2 = count2 + 1
  reinit contin

out:
  // generate bandlimited sawtooth wave
  abuzz:a = buzz(amp, kpitch, sr / (4 * kpitch), 1, 0) // bandlimited pulse
  sawdc:a = filter2:a(abuzz, 1, 1, 1, -0.99)  // leaky integrator
  saw:a = sawdc                               // a leaky integrator "forgets" DC transients

  // resonant 4-pole LPF
  ax:a = saw
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  ay4:a init 0

  fcon:k = fco / (sr / 2)                     // use freq normalized DC to Nyquist
  kp:k = tablei:k(fcon, 21, 1)                // (approximated) tuning table
  kscale:k = tablei:k((kp + 1) / 2, 20, 1)    // adjust feedback (approximation)
  kk:k = res * kscale

  // inverted feedback for corner peaking
  ax = ax - kk * ay4

  // 4 cascaded onepole filters (bilinear transform)
  ax1:a = delay1(ax)
  ay1 = ax * (kp + 1) / 2 + ax1 * (kp + 1) / 2 - kp * ay1
  y11:a = delay1(ay1)
  ay2 = ay1 * (kp + 1) / 2 + y11 * (kp + 1) / 2 - kp * ay2
  y21:a = delay1(ay2)
  ay3 = ay2 * (kp + 1) / 2 + y21 * (kp + 1) / 2 - kp * ay3
  y31:a = delay1(ay3)
  ay4 = ay3 * (kp + 1) / 2 + y31 * (kp + 1) / 2 - kp * ay4

  // clipper/distorter via waveshaping
  // to allow autooscillation without overdriving
  // certainly more efficient with table look-up,
  // wait for next release ;-)

  // ay4           =         ay4-ay4*ay4*ay4/6                                 ; bandlimited sigmoid (Taylor expansion)
  ay4 = tanh(ay4)                             // ~ ay4 at small values, but limited to +-1
  // ay4           =         ay4 - ay4*ay4*ay4

  // resonance controlled arctan() or tanh() distortion
  // note this distortion is after the filter, not inside the loop

  // ay5           =         (taninv(kres*ay4*iratio))/(taninv(kres*iratio))   ; distorter
  ay5:a = (tanh(res * ay4 * ratio)) / (tanh(res * ratio))

  // final output

  outall maxamp * amp * ay5
endin
</CsInstruments>
<CsScore>
// F6 = durations of events, 1 = note per note, 2 = two tied notes, etc. .
// Note: f4-f5-f6 dont need to be syncronized... like here (16-32-21)

// feedback adjusting curve

// tuning curve

// Knob position : initial and final values from 0 to 1
//           cutoff freq   resonance envelope mod.  decay       accent     bpm  transpose ft seq   ft acc     ft dur   maxamp
//           0   -   1     0 ~ <1         ~ .1 - 1  0 - 1       0 - 1   40-300  (octaves)(pitches)(accents)(durations)
//          start    end   st  end          st   end          st  end     st  end

i 1 0  20 .1 .3 .2 .2  .01 .1 .02 .1 0  0 120 2 7  8  9  .214
i 1 0  20 0  .6 .5 .7  .01 .1 1   1  1  1 120 0 4  5  6  .183
i 1 20 40 .2 1  .5 .9  .1  .1 .5  1  .5 1 120 2 7  8  9  .122
i 1 40 20 .5 1  .8 .95 1   .9 1   .1 .5 1 120 0 4  5  6  .0916
i 1 30 30 .8 1  .5 .5  .7  .7 .6  .9 0  0 120 0 10 11 12 .61

// END OF SCORE
e

// those settings work better for the "soft" filter envelope option

// Knob position : initial and final values from 0 to 1
//           cutoff freq   resonance envelope mod.  decay       accent     bpm  transpose ft seq   ft acc     ft dur   maxamp
//           0   -   1     0 ~ <1         ~ .1 - 1  0 - 1       0 - 1   40-300  (octaves)(pitches)(accents)(durations)
//          start    end   st  end          st   end          st  end     st  end

i 1 0  20 .1 .3 .2 .2  .1 .4 .05 .8 0  0 120 2 7  8  9  .153
i 1 0  20 0  .6 .5 .98 .1 .4 1   1  1  1 120 0 4  5  6  .305
i 1 20 40 .2 1  .5 .98 .1 .1 .5  1  .5 1 120 2 7  8  9  .122
i 1 40 20 .5 1  .8 .99 1  .9 1   .1 .5 1 120 0 4  5  6  .0916
i 1 30 30 .8 1  .5 .5  .7 .7 .6  .9 0  0 120 0 10 11 12 .61

// END OF SCORE
e
</CsScore>
</CsoundSynthesizer>
