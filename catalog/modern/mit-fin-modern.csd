<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-fin-modern.csd: The Waking of the Balrog
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, 11, 1)

// instruments used for final project -- "the waking of the balrog"

// for all these instruments:
// p3       =         duration
// p4       =         amplitude (0 - 32000)
// p5       =         carrier pitch

gie0@global:i = 0.000001            // "zero" for exponentials

instr 1
  // an FM drum sound (based on d&j pg. 113-4)

  modind:i = 20                     // max modulation index
  cfreq:i = p5                      // carrier frequency
  mfreq:i = cfreq * 0.65            // modulating frequency
  pkdev:i = mfreq * modind          // peak deviation of carrier freq. (in CPS)

  menv:k = linseg:k(1, p3 / 6, 0, p3 - (p3 / 6), 0) // modulation envelope
  oenv:k = expseg:k(0.8, p3 / 6, 1, p3 - (p3 / 6), gie0) // output envelope
  dev:k = pkdev * menv

  // the FM-ing
  mod:a = oscili:a(dev, mfreq, 1)
  afm:a = oscili:a(oenv * p4, cfreq + mod, 1)

  // and add a little resonance, for the drum soul
  drum:a = reson(afm, cfreq, 10, 1)

  sig:a = (drum + afm) / 2
  outs sig, sig
endin

instr 2
  // an FM bell sound (based on d&j pg. 113-4)

  modind:i = 6                      // max modulation index
  cfreq:i = p5                      // carrier frequency
  mfreq:i = cfreq * 7 / 5           // modulating frequency
  pkdev:i = mfreq * modind          // peak deviation of carrier freq. (in CPS)

  oenv:k = expon:k(1.0, p3, gie0)   // output envelope
  menv:k = oenv                     // modulation envelope
  resamp:k = expon:k(1.0, 2 * p3 / 3, gie0) // resonance envelope
  dev:k = menv * pkdev              // deviation control signal

  kphs:k = phasor:k(2, 0.25)        // slow filter sweep oscillator
  waver:k = tablei:k(kphs, 1, 1)    // (a cosine)

  move:k = linseg:k(0.9, p3, 0.4)   // panning sweep

  // the FM-ing
  mod:a = oscili:a(dev, mfreq, 1)
  afm:a = oscili:a(oenv * p4, cfreq + mod, 1)

  // sweep bandwidth of a resonating filter on FM output
  res:a = reson(afm, cfreq, ((waver + 1) * 500) + 200, 1)
  dry:a = ((res * resamp) + afm) / 2

  revb:a = reverb(dry, 1)
  rev:a = revb / 2.3                // adjust amp of reverb so its like dry

  dist:k = expon:k(1, p3, 1000)     // distance sweep
  dryamt:k = 1 / dist               // amount of direct signal
  revamt:k = 1 / sqrt(dist)         // amt of reverb signal
  sig:a = (dry * dryamt) + (rev * revamt)

  rsig:a = sig * move               // move sound from right to left
  lsig:a = sig * (1 - move)
  outs lsig, rsig
endin

instr 3
  // an FM tinkle sound --  FM bell sound with different parms

  modind:i = 3                      // max modulation index
  cfreq:i = p5                      // carrier frequency
  mfreq:i = cfreq * 9 / 5           // modulating frequency
  pkdev:i = mfreq * modind          // peak deviation of carrier freq. (in CPS)

  oenv:k = expon:k(1.0, p3, gie0)   // output envelope
  menv:k = oenv                     // modulation envelope
  dev:k = menv * pkdev              // deviation control signal

  kphs:k = phasor:k(2, 0.25)        // slow filter sweep oscillator
  waver:k = tablei:k(kphs, 1, 1)    // (a cosine)

  move:k = linseg:k(0.9, p3, 0.6)   // panning sweep

  // the FM-ing
  mod:a = oscili:a(dev, mfreq, 1)
  afm:a = oscili:a(oenv * p4, cfreq + mod, 1)

  // sweep bandwidth of a resonating filter on FM output
  dry:a = reson(afm, cfreq, ((waver + 1) * 500) + 300, 1)

  revb:a = reverb(dry, 1)
  rev:a = revb / 2.3                // adjust amp of reverb so its like dry

  dist:k = expon:k(1, p3, 1000)     // distance sweep
  dryamt:k = 1 / dist               // amount of direct signal
  revamt:k = 1 / sqrt(dist)         // amt of reverb signal
  sig:a = (dry * dryamt) + (rev * revamt)

  lsig:a = sig * move               // move sound from left to right
  rsig:a = sig * (1 - move)
  outs lsig, rsig
endin

// the whisps

instr 4
  // a descending whew...

  amp:k = expseg:k(gie0, p3 / 10, p4, p3 - p3 / 10, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 + 100, p3 - p3 / 10, p5 / 4)
  nse:a = rand:a(amp)
  whis:a = reson(nse, pch, 2, 2)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis + rev) / 2
  lpan:k = linseg:k(1, p3, 0.5)
  outs sig * lpan, sig * (1 - lpan)
endin

instr 5
  // an ascending whit

  amp:k = expseg:k(gie0, p3 / 10, p4, p3 - p3 / 10, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 - 100, p3 - p3 / 10, p5 * 4)
  nse:a = rand:a(amp)
  whis:a = reson(nse, pch, 2, 2)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis + rev) / 2
  lpan:k = linseg:k(0, p3, 0.5)
  outs sig * lpan, sig * (1 - lpan)
endin

instr 6
  // a quailler warbler

  amp:k = expseg:k(gie0, p3 / 5, p4, p3 - p3 / 5, gie0)
  pch:k = expseg:k(p5, p3 / 10, p5 + 100, p3 - p3 / 10, p5 - 200)
  wamt:k = linseg:k(1, p3 / 2, 0, p3 / 3, 0)

  wfreq:k = 10 - (wamt * 3)
  warb:k = oscil:k(wamt * 100, wfreq, 1)

  nse:a = rand:a(amp)

  cenf:k = pch + warb
  af1:a = reson(nse, cenf, warb, 1)
  af2:a = reson(af1, cenf, warb, 1)
  fund:a = reson(af2, cenf, warb, 1)

  octf:k = cenf * 2
  ao1:a = reson(nse, octf, warb, 1)
  ao2:a = reson(ao1, octf, warb, 1)
  oct:a = reson(ao2, octf, warb, 1)

  plus:a = fund + oct
  whis:a = balance(plus, nse)

  revb:a = reverb(whis, 1)
  rev:a = revb / 2.3

  sig:a = (whis / 2 + rev) / 2
  lpan:k = linseg:k(0, p3, 0.5)
  outs sig, sig
endin

instr 7
  // the flying balrog

  modcyc:i = 8                      // number of cycles the modulation makes in total duration
  spaccyc:i = 4                     // number of cycles the spatial location makes
  maxhite:i = 10000000000           // maximum height reached by balrog (1 x 10^10)

  kf:k = oscil:k(0.15, modcyc / p3, 1) // modulation frequency sweep
  mfreq:k = ((kf - 0.85) * p5) + p5

  kmod:k = linseg:k(0, p3, 200)     // index of modulation
  indx:k = kmod * mfreq

  hite:k = expseg:k(1, p3, maxhite) // height envelope

  kpan:k = oscil:k(0.5, spaccyc / p3, 2) // pan sweeper (cosine)
  lamt:k = kpan + 0.5

  amod:a = oscil:a(indx, mfreq, 1)  // the fm
  afm:a = oscil:a(p4, p5 + amod, 1)

  revb:a = reverb(afm, 1)
  rev:a = revb / 11

  dryamt:k = 1 / hite
  revamt:k = 1 / sqrt(hite)

  sig:a = (afm * dryamt) + (rev * revamt)

  // panning
  lsig:a = sig * lamt
  rsig:a = sig * (1 - lamt)
  outs lsig, rsig
endin
</CsInstruments>
<CsScore>
// Score for final project -- "waking the balrog"

// The piece begins with a few isolated bell sounds, which
// Grow in volume, and are each allowed to fully decay.
// When the last and loudest bell has completely finished,
// We hear a commotion beginning amongst the whisps.
// The whit begins, and is answered by a few soft drum beats.
// The activity grows slowly from this point, the whew adding his voice,
// The drums become denser, and the quail adds his warble as he
// BECOMES STIRRED.
// Gradually, the scene looses into a pandemonium of raucous bell clanging,
// TINKLING, AND FURIOUS DRUMMING.
// But this disturbs the nearby balrog from his deep sleep, and he
// Awakens, and drowns out the small whisps as he roars and flys
// AWAY ANGRILY.
// After the balrog has disappeared, we are left in silence for a little while,
// The whisps having run for cover under the bushes.
// But soon the whisps begin their intermittent mutterings again, and
// We leave the scene with a long and beautiful note from the quail.

// SINE AND COSINE TABLES

// i1 = drum, i2 = bell, i3 = tinkle, i4 = whew, i5 = whit, i6 = quail
// i7 = balrog, i8 = reverb

// Inst     Time Dur  Amp  Pitch(cps)
// BELLS TO START -- GRADUALLY LOUDER
i 2 0  5  .0519 200
i 2 5  5  .104  200
i 2 10 6  .259  200
i 5 14 .2 .13   2000  // WHIT PEEPS
i 2 16 8  .389  200

// WHIT STARTS IN
i 5 17.5 .2 .259 2000
i 5 17.8 .3 .259 2000

// WHEW PERKS
i 4 19 .5 .13 1000

//WHIT AGAIN -- 2    PATTERN
i 5    20.5  .2 .259 2000
i 5    20.8  .2 .259 2000

// DRUM BEGINS TO ANSWER -- 2 PATTERN
i 1 23.2 .2 .13 100
i 1 23.5 .2 .13 100

//  WHIT -- 1    PATTERN
i 5 25.0 .5 .259 2000

//  DRUM -- 1    RESPONSE
i 1 26.0 .2 .259 110

// WHIT AGAIN -- 3 PATTERN
// i5  27   .2   10000     2000
// ;i5 27.4 .2   10000     2000
// i5  27.6 .3   15000     2200

// DRUM ANSWERS -- 3 PATTERN
// i1  28.6 .2   5000 100
// i1  28.8 .2   5000 100
// i1  29.1 .2   7000 110

// Whew comes in, whit enjoys company, drums respond
i 4 31   .5 .13  1000
i 5 31.1 .2 .259 2000
i 5 32.3 .1 .259 2200
i 4 33   .5 .182 1000
i 1 33.3 .2 .182 100
i 1 33.5 .2 .182 100
i 1 33.7 .2 .259 100
i 4 34   .5 .259 1000
i 5 33.8 .2 .13  2000

//DRUMS DO   A  LITTLE SOLO
i 1     36   .1 .259   100
i 1     36.1 .1 .259   100
i 1     36.2 .1 .259   100
i 1     36.3 .1 .259   100
i 1     36.4 .2 .389   100
i 1     36.9 .2 .389   100
i 1     37.2 .2 .519   110

// Quail is awakened by this... whit squeaks again
i 6 38   3  .259 700
i 5 40   .2 .182 2000
i 5 40.3 .2 .182 2000

// Whit starts everybody getting real active
i 5 41   .1 .259 2000
i 5 41.1 .1 .259 2000
i 5 41.2 .1 .259 2000
i 5 41.3 .1 .259 2000
i 5 41.4 .2 .259 2000
i 4 41.5 .3 .259 1000
i 4 41.5 .5 .259 1500
i 5 41.6 .2 .259 2000

i 1 41.8  .2 .259 100
i 1 42.05 .1 .259 110
i 1 42.15 .1 .259 110

i 5 42   .1 .259 2000
i 5 42.1 .1 .259 2000
i 5 42.2 .1 .259 2000
i 5 42.3 .1 .259 2000
i 5 42.4 .2 .259 2000
i 4 42.5 .3 .259 1000
i 4 42.5 .5 .259 1500
i 5 42.6 .2 .259 2000

// DRUMS NOW START IN ON A SOLID RHYTHM
// REPEAT #1
i 1 50   .1 .13  100
i 1 50.1 .2 .259 150
i 1 50.4 .1 .13  100
i 1 50.5 .2 .259 150
i 1 50.8 .1 .13  100
i 1 50.9 .3 .389 150
i 1 51.3 .1 .13  100

// REPEAT #2
i 1 51.5 .1 .13  100
i 1 51.6 .2 .259 150
i 1 51.9 .1 .13  100
i 1 52.0 .2 .259 150
i 1 52.3 .1 .13  100
i 1 52.4 .3 .389 150
i 1 52.8 .1 .13  100

// REPEAT #3
i 1 53.0 .1 .13  100
i 1 53.1 .2 .259 150
i 1 53.4 .1 .13  100
i 1 53.5 .2 .259 150
i 1 53.8 .1 .13  100
i 1 53.9 .3 .389 150
i 1 54.3 .1 .13  100

// REPEAT #4
i 1 54.5 .1 .13  100
i 1 54.6 .2 .259 150
i 1 54.9 .1 .13  100
i 1 55.0 .2 .259 150
i 1 55.3 .1 .13  100
i 1 55.4 .3 .389 150
i 1 55.8 .1 .13  100

// REPEAT #5
i 1 56.0 .1 .13  100
i 1 56.1 .2 .259 150
i 1 56.4 .1 .13  100
i 1 56.5 .2 .259 150
i 1 56.8 .1 .13  100
i 1 56.9 .3 .389 150
i 1 57.3 .1 .13  100

// REPEAT #6
i 1 57.5 .1 .13  100
i 1 57.6 .2 .259 150
i 1 57.9 .1 .13  100
i 1 58.0 .2 .259 150
i 1 58.3 .1 .13  100
i 1 58.4 .3 .389 150
i 1 58.8 .1 .13  100

// OVER THIS DRUM RHYTHM, EVERYBODY JAMS
// HERE'S WHITS CROSS-RHYTHM
i 5 50.0 .1 .259 2000
i 5 50.4 .1 .259 2000
i 5 50.8 .1 .259 2000
i 5 50.9 .1 .259 2000
i 5 51.2 .1 .259 2000

i 5 53.0 .1 .259 2000
i 5 53.4 .1 .259 2000
i 5 53.8 .1 .259 2000
i 5 53.9 .1 .259 2000
i 5 54.2 .1 .259 2000

i 5 54.5 .1 .259 2000
i 5 54.9 .1 .259 2000
i 5 54.3 .1 .259 2000
i 5 54.4 .1 .259 2000
i 5 55.7 .1 .259 2000

i 5 56.0 .1 .259 2000
i 5 56.1 .1 .259 2500
i 5 56.2 .1 .259 2000
i 5 56.3 .1 .259 2500
i 5 56.4 .1 .259 2000
i 5 56.5 .1 .259 2500
i 5 56.6 .1 .259 2000
i 5 56.7 .1 .259 2500
i 5 57.0 .1 .259 2500
i 5 57.3 .1 .259 2500
i 5 57.6 .1 .259 2500
i 5 57.9 .1 .259 2500

// AND HERE'S WHEWS CROSS-RHYTHM
i 4 52.0 1 .259 1000
i 4 53.5 1 .259 1000
i 4 55.0 1 .259 1000

i 4 52.5 1 .13 1500
i 4 54.0 1 .13 1500
i 4 55.5 1 .13 1500

// QUAIL COMES IN EVERY NOW AND THEN...
i 6 51.0 2 .13  700
i 6 54.0 2 .13  700
i 6 57.0 2 .259 700

// NOW ADD BELLS AND TINKLES TO RAUCOUS
i 2 55.5 3 .259 200
i 2 56.0 3 .259 400
i 2 57.0 3 .259 200
i 2 58.0 3 .259 400
i 2 63.0 3 .13  200
i 2 68.0 3 .13  200

i 3 55.7 .3 .259 1000
i 3 56.1 .3 .259 1000
i 3 56.5 .1 .259 5000
i 3 56.6 .1 .259 5000
i 3 56.7 1  .259 5000
i 3 57.2 .1 .259 5000
i 3 57.3 .1 .259 5000
i 3 57.4 1  .259 5000

//  BALROG AWAKES... RHYTHM SCATTERS
i 7 55.7   40        .648   100
i 7 60.7   35        .648   200
i 7 65.7   30        .648   300

// A few murmurs from the bushes, in the aftermath...
i 5 90 .2 .0259 2000
i 5 91 .2 .0259 2000
i 4 96 .5 .0259 1000

// Final quail notes, after everything has settled down
i 6 100 5 .13  700
i 6 110 7 .182 700
e
</CsScore>
</CsoundSynthesizer>
