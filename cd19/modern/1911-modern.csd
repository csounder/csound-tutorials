<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1911-modern.csd: Roland TB-303 Emulator
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // sine wave
Accent@global:i = ftgen(3, 0, 8193, 8, 0, 512, 1, 1024, 1, 512, .5, 2048, .2, 4096, 0)  // accent curve
Pitch1@global:i = ftgen(4, 0, 16, -2, 12, 24, 12, 14, 15, 12, 0, 12, 12, 24, 12, 14, 15, 6, 13, 16)  // sequence of pitches, 6.00 + p/100
Acc1@global:i   = ftgen(5, 0, 32, -2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 0, 0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0, 0, 1)  // accents
Dur1@global:i   = ftgen(6, 0, 16, -2, 2, 1, 1, 2, 1, 1, 1, 2, 1, 1, 3, 1, 4, 0, 0, 0)  // durations, 1 = one note, 2 = two tied notes. fill with zeros
Pitch2@global:i = ftgen(7, 0, 8, -2, 10, 0, 12, 0, 7, 10, 12, 7)  // pitches
Acc2@global:i   = ftgen(8, 0, 16, -2, 1, 0)  // accents
Dur2@global:i   = ftgen(9, 0, 2, -2, 16, 0)  // durations
Pitch3@global:i = ftgen(10, 0, 8, -2, 0, 12, 0, 0, 12, 0, 0, 12)  // pitches
Acc3@global:i   = ftgen(11, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)  // accents
Dur3@global:i   = ftgen(12, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1)  // durations

instr 1                                // bassline
  // roland tb-303 bassline emulator
  // initial settings; control the overall character of the sound
  maxfreq:i = 1000                     // max.filter cutoff freq. when ienvmod = 0
  maxsweep:i = 10000                   // SR/2... max.filter freq. at kenvmod & kaccent= 1
  ireson:i = 1                         // scale the resonance as you like (you can make the filter to oscillate...)
  // init variables; don't touch this!
  transpose:i = p15                    // 1 raise the whole seq. 1 octave, etc.
  seqfn:i = p16
  accfn:i = p17
  durfn:i = p18
  maxamp:i = p19                       // maximum amplitude. 1 is full scale
  bpm:i = p14                          // 4/4 bars per minute (or beats?)
  notedur:i = 15 / bpm
  icount:i = 0                         // sequence counter (for notes)
  count2:i = 0                         // id. for durations
  pcount2:i = 0
  decaydur:i = notedur
  mindecay:i = (decaydur < 0.2 ? 0.2 : decaydur) // set minimum decay to .2 or inotedur
  ipitch:i = table:i(0, seqfn)         // first note in the sequence
  ipitch = cpspch(transpose + 6 + ipitch / 100)
  accurve:k init 0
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
  envdecay:i = 0                       // accented notes are the shortest ones
  remacc:i = i(accurve)
  accurve = oscil1i(0, 1, 0.4, 3)
  accurve = accurve + remacc           // successive accents cause hysterical raising cutoff
  goto sequencer
noaccent:
  accurve = 0                          // no accent & "discharges" accent curve
  envdecay = i(decay)
sequencer:
  removedc:a init 0                    // set feedback to 0 at every event
  mult:i = table:i(ftlen(durfn) * frac(count2 / ftlen(durfn)), durfn)
  if mult != 0 goto noproblemo         // compensate for zero padding in the sequencer
  count2 = count2 + 1
  goto sequencer
noproblemo:
  eventdur:i = notedur * mult
  // two envelopes
  meg:k = expseg:k(1, mindecay + ((eventdur - mindecay) * envdecay), envdecay + 0.000001)
  veg:k = linen:k(1, 0.01, eventdur, 0.016) // attack should be 4 ms. but there would be clicks...
  // amplitude envelope
  amp:k = veg * ((1 - i(envmod)) + meg * i(envmod) * (0.5 + 0.5 * acc * accent))
  // filter envelope
  sweep:k = veg * (maxfreq + (0.75 * meg + 0.25 * accurve * accent) * envmod * (maxsweep - maxfreq))
  fco = 20 + fco * sweep               // cutoff always greater than 20 HZ ...
  fco = (fco > sr / 2 ? sr / 2 : fco)  // could be necessary
  timout 0, eventdur, out
  count2 = count2 + 1
  reinit contin
out:
  // generate bandlimited sawtooth wave
  abuzz:a = buzz(amp, kpitch, sr / (4 * kpitch), 1, 0) // bandlimited pulse (up to SR/4)
  saw:a = integ:a(abuzz, 0)
  sawdc:a = atone(saw, 1)
  // resonant 4-pole LPF
  fcn:k = fco / sr                     // frequency normalized (0, 1/4)
  corr:k = 1 - 4 * fcn                 // some empirical tuning...
  res = res / corr                     // more feedback for higher frequencies
  inpt:a = sawdc - removedc * res * ireson
  lpf:a = tone(inpt, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)
  aout:a = balance(lpf, sawdc)         // <- balance causes clicks,
  // but it is the fastest solution to amplitude problems ;-)
  // final output ... at last!
  removedc = atone(aout, 10)
  outall maxamp * removedc
endin
</CsInstruments>
<CsScore>
// KNOB POSITIONS: INITIAL AND FINAL VALUES FROM 0 TO 1
//ins  strt  dur  cut1  cut2  res1  res2  env1  env2  dec1  dec2  acc1  acc2  bpm  oct  pch  acc  dur  amp
i 1    0     16   .1    .3    .2    .2    .1    .4    .05   .8    0     0     120  2    7    8    9    .3
i 1    0     16   0     1     .5    1     .1    .4    1     1     1     1     120  0    4    5    6    .15
i 1    16    16   .2    1     .5    1     .1    .1    .5    1     .5    1     120  2    7    8    9    .25
i 1    24    16   .5    1     .5    .5    .5    .5    .5    .5    0     0     120  0    10   11   12   .2
i 1    32    16   .5    1     .95   1     1     .9    1     .1    .5    1     120  0    4    5    6    .2
</CsScore>
</CsoundSynthesizer>
