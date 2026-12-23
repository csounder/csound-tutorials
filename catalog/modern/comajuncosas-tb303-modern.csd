<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-tb303-modern.csd: TB-303 Bass Line, First Version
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
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 200, -.74, 200, -.7, 140, .7, 200, .74, 200, .78, 42, .8)  // distortion table

// sr             =         44100
// kr             =         44100
// ksmps          =         1

instr 1
  setksmps 1
  // bassline roland tb-303 emulator
  // coded by josep mâª comajuncosas
  // Sept - Nov 1997

  // initial settings; control the overal character of the sound

  transpose:i = 0                            // 1 raise the whole seq. 1 octave, etc.
  maxfreq:i = 1000                           // max.filter cutoff freq. when ienvmod = 0
  maxsweep:i = 10000                         // sr/2... max.filter freq. at kenvmod & kaccent= 1
  maxamp:i = 0.61                            // maximum amplitude. Max 1 for 16 bit output
  ireson:i = 1                               // scale the resonance as you like (you can make the filter to oscillate...)

  // init variables; donâ´t touch this!
  bpm:i = p14                                // 4/4 bars per minute (or beats?)
  notedur:i = 15 / bpm
  icount:i = 0                               // sequence counter (for notes)
  count2:i = 0                               // id. for durations
  pcount2:i = 0
  decaydur:i = notedur
  mindecay:i = (decaydur < 0.2 ? 0.2 : decaydur) // set minimum decay to .2 or inotedur
  ipitch:i = table:i(0, 4)                   // first note in the sequence
  ipitch = cpspch(transpose + 6 + ipitch / 100)
  accurve:k init 0

  // twisting the knobs from the score
  fco:k = line:k(p4, p3, p5)
  res:k = line:k(p6, p3, p7)
  envmod:k = line:k(p8, p3, p9)
  decay:k = line:k(p10, p3, p11)
  accent:k = line:k(p12, p3, p13)

start:
  // pitch from the sequence + portamento
  ppitch:i = ipitch
  ipitch = table:i(ftlen(4) * frac(icount / ftlen(4)), 4)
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
  acc:i = table:i(ftlen(5) * frac((icount - 1) / ftlen(5)), 5)
  if acc == 0 goto noaccent
  envdecay:i = 0                             // accented notes are the shortest ones
  remacc:i = i(accurve)
  accurve = oscil1i(0, 1, 0.4, 3)
  accurve = accurve + remacc                 // successive accents cause hysterical raising cutoff

  goto sequencer

noaccent:
  accurve = 0                                // no accent & "discharges" accent curve
  envdecay = i(decay)

sequencer:
  removedc:a init 0                          // set feedback to 0 at every event
  mult:i = table:i(ftlen(6) * frac(count2 / ftlen(6)), 6)
  if mult != 0 goto noproblemo               // compensate for zero padding in the sequencer
  count2 = count2 + 1
  goto sequencer

noproblemo:
  eventdur:i = notedur * mult

  // two envelopes
  meg:k = expseg:k(1, mindecay + ((eventdur - mindecay) * envdecay), envdecay + 0.000001)
  veg:k = linen:k(1, 0.01, eventdur, 0.016)  // attack should be 4 ms. but there would be clicks...

  // amplitude envelope
  amp:k = veg * ((1 - i(envmod)) + meg * i(envmod) * (0.5 + 0.5 * acc * accent))

  // filter envelope
  sweep:k = veg * (maxfreq + (0.75 * meg + 0.25 * accurve * accent) * envmod * (maxsweep - maxfreq))
  fco = 20 + fco * sweep                     // cutoff always greater than 20 Hz ...
  fco = (fco > sr / 2 ? sr / 2 : fco)        // could be necessary

  timout 0, eventdur, out
  count2 = count2 + 1
  reinit contin

out:
  // generate bandlimited sawtooth wave
  abuzz:a = buzz(amp, kpitch, sr / (2 * kpitch), 1, 0) // bandlimited pulse
  saw:a = integ:a(abuzz, 0)
  sawdc:a = atone(saw, 1)

  // resonant 4-pole LPF
  inpt:a = sawdc - removedc * res * ireson
  lpf:a = tone(inpt, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)

  aout:a = balance(lpf, sawdc)

  // final output ... at last!
  removedc = atone(aout, 10)
  outall maxamp * removedc
endin
</CsInstruments>
<CsScore>
// f6 = durations of events, 1 = note per note, 2 = two tied notes... .
// note: f4-f5-f6 donÂ´t need to be syncronized... like here (16-32-21)

// f7 borrowed from H.MikelsonÂ´s TB-303 emulator. Tnx!

// Knob position : initial and final values from 0 to 1
//    cutoff freq resonance envelope mod. decay       accent     bpm
//      0   -   1  0 ~ 1  ~ .1 - 1  0 - 1       0 - 1   40-300
//        start    end  st  end   st  end  st  end     st  end

i 1 0  10 .1  .3 .2  .2 .1 .4 .05 .8  0  0 120
i 1 11 10 .95 1  .1  1  .8 1  .1  .01 0  1 120
i 1 22 10 0   1  .5  1  .1 .4 1   1   1  1 120
i 1 33 10 .5  1  .95 1  1  .9 .1  0   1  1 120
i 1 44 10 .05 1  .5  1  .1 .1 .5  1   .5 1 120

// END OF SCORE
e
</CsScore>
</CsoundSynthesizer>
