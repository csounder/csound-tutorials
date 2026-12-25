<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-acid-303-modern.csd: Acid Bass Line
// Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, 19, .5, .5, 270, .5)
Tab4@global:i = ftgen(4, 0, 16, -2, 0, 12, 0, 0, 3, 0, 0, 0, 0, 15, 12, 0, 6, 15, 1, 4)  // sequencer (pitches are 6.00 + p/100)
Tab5@global:i = ftgen(5, 0, 16, -2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 1, 0, 0)  // accent sequence
Tab3@global:i = ftgen(3, 0, 8193, 8, 0, 512, 1, 1024, 1, 512, .5, 2048, .2, 4096, 0)  // accent curve
Tab7@global:i = ftgen(7, 0, 1024, 8, -.8, 42, -.78, 200, -.74, 200, -.7, 140, .7, 200, .74, 200, .78, 42, .8)

// sr      =         22050
// kr      =         22050

instr 1                                     // tb-303 emulator
  // CODED BY Josep Mï¿½ Comajuncosas

  // init variables
  bpm:i = p14                               // 4/4 bars per minute
  eventdur:i = 15 / bpm
  notedur:i = eventdur                      // or smaller...
  icount:i = 0                              // sequence counter
  decaydur:i = notedur
  mindecay:i = (decaydur < 0.2 ? 0.2 : decaydur) // SET MINIMUM DECAY TO .2 OR inotedur
  maxfreq:i = 1000                          // MAX.FILTER CUTOFF FREQ. WHEN ienvmod = 0
  maxsweep:i = 6500                         // sr/2... MAX.FILTER FREQ. AT kenvmod & kaccent= 1
  ipitch:i = table:i(0, 4)                  // first note in the sequence
  ipitch = cpspch(6 + ipitch / 100)
  ireson:i = 3                              // scale the resonance as you like (you can make the filter to oscillate...)
  maxamp:i = 0.61                           // maximum amplitude
  dist:i = 0.015                            // 1 for ultra hardcore distortion ;-)
  // raising idist also raises the resonance
  accurve:k init 0

  // twisting the knobs ...
  fco:k = line:k(p4, p3, p5)
  res:k = line:k(p6, p3, p7)
  envmod:k = line:k(p8, p3, p9)
  decay:k = line:k(p10, p3, p11)
  accent:k = line:k(p12, p3, p13)

  // kfco    randh     .5, .9 , .65
  // kfco    =         .5+kfco
  // kfco    port      kfco, .5
  // kres    randh     .5, .8, .32
  // kres    =         .5+kres
  // kres    port      kres, .5
  // kenvmod randh     .45, 1, .79
  // kenvmod =         .55 + kenvmod
  // kenvmod port      kenvmod, .5
  // kdecay  randh     .5, .5, .74
  // kdecay  =         .5+kdecay
  // kdecay  port      kdecay, .5
  // kaccent randh     .5, .75, .31
  // kaccent =         .5+kaccent
  // kaccent port      kaccent, .5

start:
  fdbk:a init 0

  // pitch from the sequence
  ppitch:i = ipitch
  ipitch = table:i(ftlen(4) * frac(icount / ftlen(4)), 4)
  ipitch = cpspch(6 + ipitch / 100)
  remaining:i = icount * eventdur / p3

  // slide detector; cannot slide from last note to the first one
  // islide   table     ftlen(6)*frac(icount/ftlen(6)),6
  // if        islide == 1:
  // islidedur
  // accent detector
  acc:i = table:i(ftlen(5) * frac(icount / ftlen(5)), 5)
  if acc == 0 goto noaccent
  envdecay:i = 0                            // accented notes are the shortest ones
  remacc:i = i(accurve)
  accurve = oscil1i(0, 1, 0.4, 3)
  accurve = accurve + remacc                // successive accents cause hysterical raising cutoff

  goto next

noaccent:
  accurve = 0                               // no accent & "discharges" accent curve
  envdecay = i(decay)

next:
  // two envelopes & pitch with portamento
  meg:k = expseg:k(1, mindecay + ((notedur - mindecay) * envdecay), 0.1 + 0.9 * envdecay)
  veg:k = linen:k(1, 0.03, notedur, 0.016)  // attack should be 4 ms. but ...
  kpitch:k = linseg:k(ppitch, 0.06, ipitch)
  // reinit    code
  timout 0, eventdur, contin
  icount = icount + 1
  reinit start

contin:

  // amplitude envelope
  amp:k = 0.5 * veg * ((1 - i(envmod)) + meg * i(envmod) * (0.5 + 0.5 * acc * accent))

  // filter envelope
  sweep:k = veg * (maxfreq + (0.7 * meg + 0.3 * accurve * accent) * envmod * (maxsweep - maxfreq))
  fco = 20 + fco * sweep                    // cutoff always greater than 20 Hz ...
  // kfco    =         (kfco > sr/2 ? sr/2 : kfco) ; COULD BE NECESSARY

  // generate bandlimited sawtooth wave
  abuzz:a = buzz(amp, kpitch, sr / (2 * kpitch), 1, 0) // bandlimited pulse
  saw:a = integ:a(abuzz, 0)
  sawdc:a = atone(saw, 1)

  // resonant 8-pole LPF
  inpt:a = sawdc - fdbk
  lpf:a = tone(inpt, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)
  lpf1:a = tone(lpf, fco)
  lpf = tone(lpf1, fco)
  lpf = tone(lpf, fco)
  lpf = tone(lpf, fco)
  lpf2:a = tone(lpf, fco)

  bal1:a = balance(lpf1, sawdc)
  bal2:a = balance(lpf2, sawdc)

  fdbk = bal1 - bal2
  fdbk = balance(fdbk, sawdc * dist)
  fdbk = limit:a(fdbk * (0.05 + res * ireson), -0.499, 0.499)
  fdbk = tablei:a(fdbk, 7, 1, 0.5)          // + resonance -> + distortion
  removedc:a = atone(fdbk, 1)
  outall maxamp * removedc
endin
</CsInstruments>
<CsScore>
// f7 borrowed from H.Mikelsonï¿½s TB-303 emulator. Tnx!

// Knob position : initial and final values from 0 to 1
//    cutoff freq resonance envelope mod. decay       accent     bpm
//      0   -   1  0 ~ 1  ~ .1 - 1  0 - 1       0 - 1   40-300
//        start    end  st  end   st  end  st  end     st  end

i 1 0  6 .01 .3 .2  .2 .1 .4 .05 .8  0  0 80
i 1 7  6 .95 1  .1  1  .8 1  .1  .01 0  1 70
i 1 14 6 0   1  .5  1  .1 1  1   .05 1  1 60
i 1 21 6 .5  1  .95 1  1  .9 .01 0   1  1 80
i 1 28 6 0   1  .5  1  .1 1  .05 0   .5 1 120
</CsScore>
</CsoundSynthesizer>
