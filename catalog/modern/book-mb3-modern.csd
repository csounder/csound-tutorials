<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-mb3-modern.csd: Pulses through Moving Filters
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 8192, 10, 1)

// MB3.ORC    Filters the output of BUZZ and
// gives the output an  amplitude envelope
// (c) Rajmil Fischman, 1997

instr 3
  // ;parameter list
  // p4:     scaling amplitude factor: scales the filter output
  // p5:     overall attack
  // p6:     overall decay
  // p7:     train of pulses fundamental
  // p8:     train of pulses number of harmonics
  // p9:     train of pulses generating function table (sinewave)
  // p10:    pulsation frequency
  // p11:    pulsation envelope function
  // p12:    centre frequency of band-pass filter
  // p13:    filter bandwidth
  // ;initialization block
  dur:i = p3                               // duration
  ampf:i = p4                              // scaling amplitude factor
  att:i = p5                               // overall attack
  dec:i = p6                               // overall decay
  tpamp:i = 1.59                           // pulse amplitude
  tpfreq:i = p7                            // pulse fundamental
  tpharm:i = p8                            // pulse number of harmonics
  tpfunc:i = p9                            // pulse function table
  peamp:i = 1.00                           // pulsation normalised amplitude
  pefreq:i = p10                           // pulsation frequency
  pefunc:i = p11                           // pulsation envelope function table
  cfreq:i = p12                            // filter centre fequency
  ibw:i = p13                              // filter bandwidth
  ampbal:i = 1                             // filter power balancing
  penv:k = oscil:k(peamp, pefreq, pefunc)  // pulsation envelope
  env:k = linen:k(ampf, att, dur, dec)     // overall envelope
  env = env * penv                         // multiply envelopes
  ain:a = buzz(tpamp, tpfreq, tpharm, tpfunc) // train of pulses
  filt:a = reson(ain, cfreq, ibw, ampbal)  // filter
  outall env * filt                        // output
endin
</CsInstruments>
<CsScore>
// MB3.SC   Produces pulsations of 15 harmonics, fundamental= 75 Hz
// (c) Rajmil Fischman, 1997
// Functions
// Sinusoidal for train of pulses
// Pulsation envelope
f 4 0 2048 9 0 1 90 1 2 90 2 2 90 3 2 90 4 2 90 5 2 90 6 2 90 7 2 90 8 2 90 9 2 90 10 2 90 11 2 90
    12 2 90 13 2 90 14 2 90 15 2 90
//           p3   p4  |p5   p6 |p7   p8   p9   |p10   p11  p12  p13
// inst strt dur  ampl|ENVEL   |TRAIN OF PULSES|PULSATION FILTER
//                fact|att dec |fund num  func |freq  func ctr   bw
//                                   harm                  freq
i 3 0 25 25 0.1 3.5 10 250 3 0.03 4 100  1
i 3 . .  .  .   .   .  .   . 0.06 . 200  1
i 3 . .  .  .   .   .  .   . 0.09 . 300  1
i 3 . .  .  .   .   .  .   . 0.12 . 400  1
i 3 . .  .  .   .   .  .   . 0.15 . 500  1
i 3 . .  .  .   .   .  .   . 0.18 . 600  1
i 3 . .  .  .   .   .  .   . 0.21 . 700  1
i 3 . .  .  .   .   .  .   . 0.24 . 800  1
i 3 . .  .  .   .   .  .   . 0.27 . 900  1
i 3 . .  .  .   .   .  .   . 0.30 . 1000 1
i 3 . .  .  .   .   .  .   . 0.33 . 1100 1
i 3 . .  .  .   .   .  .   . 0.36 . 1200 1
i 3 . .  .  .   .   .  .   . 0.39 . 1300 1
i 3 . .  .  .   .   .  .   . 0.42 . 1400 1
i 3 . .  .  .   .   .  .   . 0.45 . 1500 1
e
</CsScore>
</CsoundSynthesizer>
