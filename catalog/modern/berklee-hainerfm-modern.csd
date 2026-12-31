<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-hainerfm-modern.csd: FM Beyond All Limits
// Greg Hainer. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab3@global:i = ftgen(3, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab4@global:i = ftgen(4, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab5@global:i = ftgen(5, 0, 512, 7, 1, 512, 1)
Tab6@global:i = ftgen(6, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .50, 85.33, 0)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 100, 1, 392, .9, 20, 0)
Tab8@global:i = ftgen(8, 0, 513, 7, 0, 100, 1, 412, 1)
Tab9@global:i = ftgen(9, 0, 513, 5, 1, 512, .001)
Tab10@global:i = ftgen(10, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001)
Tab11@global:i = ftgen(11, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0)
Tab12@global:i = ftgen(12, 0, 513, 7, 0, 513, 1)
Tab13@global:i = ftgen(13, 0, 513, 7, 1, 513, 0)
Tab14@global:i = ftgen(14, 0, 513, 7, 0, 256, 1, 256, 0, 1, 0)
Tab15@global:i = ftgen(15, 0, 513, 7, 1, 256, 0, 256, 1, 1, 1)
Tab16@global:i = ftgen(16, 0, 513, 5, .001, 513, 1)
Tab17@global:i = ftgen(17, 0, 2049, 5, .1, 32, 1, 480, .01)
Tab18@global:i = ftgen(18, 0, 1025, 9, .25, 1, 0)
Tab19@global:i = ftgen(19, 0, 1025, 9, .25, 1, 90)
Tab20@global:i = ftgen(20, 0, 513, 5, .001, 52, .85, 51, .43, 51, .36, 51, .88, 52, .12, 51, .53, 51, .38, 52, .97, 51, .04, 51, 1)
Tab21@global:i = ftgen(21, 0, 513, 7, .5, 63, .95, 50, 0, 50, .3, 50, .85, 50, .80, 50, .03, 50, 1, 50, .12, 50, .10, 50, .5)
Tab22@global:i = ftgen(22, 0, 513, 7, .5, 63, .95, 50, .02, 50, .3, 50, .85, 50, .80, 50, .06, 50, .98, 50, .03, 50, .10, 50, .5)

instr 1

  // p-field values
  // p1 = instrument #
  // p2 = start time
  // p3 = duration
  // p4 = base frequency in octave point pitch class
  // p5 = carrier amplitude function #
  // p6 = maximum carrier amplitude
  // p7 = carrier frequency function #
  // p8 = amount of carrier frequency deviation (.??? to 1)
  // p9 = modulator frequency function #
  // p10 = amount of modulator frequency deviation (.??? to 1)
  // p11 = modulation index function #
  // p12 = amount of modulation index deviation (.??? to 1)

  basefreq:i = cpspch(p4)                         // desired pitch in HZ
  caramp:i = ampdb(p6)                            // converts db to linear amp
  dur:i = 1 / p3                                  // one cycle per duration of note

  carampenv:k = oscil:k(caramp, dur, p5)          // amp envelope for the carrier
  carfreqenv:k = oscil:k((p8 * caramp), dur, p7)  // envelope for carrier frequency
  modfreqenv:k = oscil:k((p10 * caramp), dur, p9) // envelope for modulator frequency
  indexenv:k = oscil:k((p12 * caramp), dur, p11)  // envelope for modulation index

  fmleft:a = foscili(caramp, basefreq * 0.995, carfreqenv, modfreqenv, indexenv, 1)
  fmright:a = foscili(caramp, basefreq * 1.005, carfreqenv, modfreqenv, indexenv, 1)

  outs ((fmleft * 0.7) / 14895)*0.168, ((fmright * 0.7) / 14895)*0.168

endin
</CsInstruments>
<CsScore>
// SINE WAVE
// SAWTOOTH
// SQUARE
// PULSE
// EVERYTHING
// ADSR Trumpet Envelope - fig 1.11
// AR Woodwind Envelope for Carrier - fig 1.12
// Gated woodwind envelope for modulator - fig 1.13
// Exponential decaying envelope for bell-like timbres.
// Modification of exponential envelope for drumlike sounds
// MODULATOR ENVELOPE FOR WOOD-DRUM SOUNDS
// LINEAR RISE
// LINEAR FALL
// RISE THEN FALL
// FALL THEN RISE
// EXPONENTIAL RISE
// EXPONENTIAL RISE AND DECAY
// Quarter sine wave in 128 locs + extended guard point
// QUARTER COSINE
// ALL OVER THE PLACE #1
// ALL OVER THE PLACE #2
// ALL OVER THE PLACE #3

// P-FIELD VALUES
// P1 = INSTRUMENT #
// P2 = START TIME
// P3 = DURATION
// P4 = base frequency in octave point pitch class
// P5 = CARRIER AMPLITUDE FUNCTION #
// P6 = MAXIMUM CARRIER AMPLITUDE
// P7 = CARRIER FREQUENCY FUNCTION #
// P8 = amount of carrier frequency deviation (.??? to 1)
// P9 = MODULATOR FREQUENCY FUNCTION #
// P10 = amount of modulator frequency deviation (.??? to 1)
// P11 = MODULATION INDEX FUNCTION #
// P12 = amount of modulation index deviation (.??? to 1)

// P1   p2      p3  p4      p5  p6    p7       p8       p9    p10   p11   p12

// 1/4 SINE RISE RAW
i 1 0 10 6.00 5 85 5 .00005 18 .0001 16 .001  // 1
s
i 1 0 2.5 11.00 9 85 7 .0007 5 .0007 19 .0002  // 2&6
s
i 1 0 5 9.00 9 85 7 .0007 5 .002 19 .00001  // 3
s
i 1 0 16 11.00 9 85 7 .0007 5 .0007 19 .00001  // 4
s
// R2-D2
i 1 0 11 7.00 5 85 20 .7 18 .0007 4 .0006  // 5
s
i 1 0 2.5 11.00 9 85 7 .0007 5 .0007 19 .0002  // 2&6
s

// BLEEPS
i 1 0 .25 7.00 9 85 7 .0007 5 .0007 19 .00001  // 7
f 0 .6 1
s
i 1 0 .25 10.00 9 85 7 .0007 5 .0007 19 .000012  // 7
f 0 .6 1
s
i 1 0 .25 11.00 9 85 7 .0007 5 .0007 19 .000015  // 7
f 0 .6 1
s
i 1 0 .25 9.00 9 85 7 .0007 5 .0007 19 .000017  // 7
f 0 .62 1
s
i 1 0 .25 7.00 9 85 7 .0007 5 .0007 19 .00002  // 7
f 0 .59 1
s
i 1 0 .25 10.00 9 85 7 .0007 5 .0007 19 .000024  // 7
f 0 .60 1
s
i 1 0 .25 11.00 9 85 7 .0007 5 .0007 19 .000027  // 7
f 0 .61 1
s

i 1 0 5 10.00 9 85 7 .0007 5 .005 19 .00001  // 8
s
i 1 0 6 8.00 19 85 5 .00005 9 .0008 9 .001  // 9
// DETUNE AND FALL
i 1 6 28 2.00 12 85 7 .0007 5 .0007 19 .0007  // 10
s

e
</CsScore>
</CsoundSynthesizer>
