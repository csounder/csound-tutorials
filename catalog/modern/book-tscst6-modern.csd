<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tscst6-modern.csd: Pulse with Five Formants
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 50, .6, 50, .8, 50, .3, 50, .7, 50, .9, 50, .4, 50, .1, 50, .01, 62, .2)

// TSCST6.orc  filtered pulse with formants
// a pulse is passed through 5 parallel bandpass filters
// with varying centre frequency and bandwidth.
// (c) Rajmil Fischman, 1991, 1997

instr 7
  // ; parameter list
  // p4 : amplitude
  // p5 : frequency of fundamental
  // p6 : attack
  // p7 : decay
  // p8 : minimum frequency of randi
  // p9 : maximum frequency of randi
  // ; general initialization block
  dur:i = p3                     // duration
  amp:i = p4                     // amplitude
  att:i = p6                     // attack
  dec:i = p7                     // decay
  // ; pulse initialization
  freq:i = p5                    // frequency of fundamental
  ffl:i = p5 / 5                 // maximum frequency fluctuation
  nh1:i = int(sr / 2 / (p5 + ffl)) // maximum number of harmonics
  plfunc:i = 1                   // function table for buzz
  // ; INIT. of RANDOM NUMBER GENERATORS
  rfmin:i = p8                   // minimum frequency of randi
  irfl:i = p9 - p8               // frequency fluctuation of randi
  rfunc:i = 2                    // random generation speed fluctuation
  // function. also used for
  // fundamental frequency fluctuation.
  // ; first formant
  f1cf:i = 500                   // center frequency
  f1cff:i = 100                  // center frequency fluctuation
  f1bw:i = 30                    // bandwith
  // ; second formant
  f2cf:i = 1000                  // center frequency
  f2cff:i = 200                  // center frequency fluctuation
  f2bw:i = 40                    // bandwith
  // ; third formant
  f3cf:i = 2000                  // center frequency
  f3cff:i = 300                  // center frequency fluctuation
  f3bw:i = 80                    // bandwith
  // ; fourth formant
  f4cf:i = 3500                  // center frequency
  f4cff:i = 500                  // center frequency fluctuation
  f4bw:i = 200                   // bandwith
  // ; fifth formant
  f5cf:i = 4800                  // center frequency
  f5cff:i = 800                  // center frequency fluctuation
  f5bw:i = 400                   // bandwith
  // ; overall envelope
  env:k = linen:k(amp, att, dur, dec)
  // ; random number generators
  krand:k = oscil1i(0, 0.5, dur, rfunc) // oscil between -.5 and .5
  krand = krand + 0.5            // correct between 0 and 1
  krfl:k = rfmin + irfl * krand  // FREQUENCY of RANDOM GENERATORS
  k1:k = randi:k(1, krfl, 0.12)  // random generator
  k2:k = randi:k(1, krfl, 0.23)  // for each filter,
  k3:k = randi:k(1, krfl, 0.34)  // each with a
  k4:k = randi:k(1, krfl, 0.45)  // different seed
  k5:k = randi:k(1, krfl, 0.56)
  // ; SEQUENCE of PULSES
  frnd:k = freq + ffl * krand    // frequency fluctuation
  pulse:a = buzz(1, frnd, nh1, plfunc) // pulse generator
  // ; formant filters
  filt1:a = reson(pulse, f1cf + k1 * f1cff, f1bw * (1 + k1), 0)
  filt2:a = reson(pulse, f2cf + k2 * f2cff, f2bw * (1 + k2), 0)
  filt3:a = reson(pulse, f3cf + k3 * f3cff, f3bw * (1 + k3), 0)
  filt4:a = reson(pulse, f4cf + k4 * f4cff, f4bw * (1 + k4), 0)
  filt5:a = reson(pulse, f5cf + k5 * f5cff, f5bw * (1 + k5), 0)
  filt:a = filt1 + filt2 + filt3 + filt4 + filt5 // mix filter outputs
  // ; balance
  bal:a = oscil:a(1, freq, plfunc) // sine wave control signal
  aout:a = balance(filt, bal)    // output balance
  // ; output
  outall env * aout
endin
</CsInstruments>
<CsScore>
// TSCST6.SCO   SIMULATION OF VOCAL SOUND
// (c) Rajmil Fischman, 1997
// SINEWAVE FOR PULSE GENERATION
// Pitch/random number frequency fluctuation function
//             p3   p4     p5    p6     p7    p8   p9
// Instr start dur  amp    fund  attack decay minr max
//                         freq               rand rand
// FREQ FREQ
// SINGLE SHORT SOUND
i 7 0 .5 .153 70 .1 .1 10 15
// mix
i 7 1   5 .0763 490 4  .5  40 45
i 7 1   5 .0763 615 4  .5  40 45
i 7 3.5 7 .0763 60  .5 1.5 3  50
e
</CsScore>
</CsoundSynthesizer>
