<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-mb5-modern.csd: A Recording That Pulsates, Balanced
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 4096, 7, 1, 4096, 0)
Tab6@global:i = ftgen(6, 0, 4096, 19, 1, 1, 270, 1)
Tab7@global:i = ftgen(7, 0, 4096, 7, 0, 1024, 1, 1024, 0.3, 1024, 0.8, 1024, 0.4)
Tab8@global:i = ftgen(8, 0, 4096, 7, 1, 1024, 0, 1024, 0.3, 1024, 0.4, 1024, 0)

// MB5.ORC   Filters the output of any soundfile (file code SOUNDIN.NNN)
// with time-varying pulsation frequency,
// filter centre frequency and bandwidth.
// Balances the output
// (c) Rajmil Fischman, 1997

instr 5
  // ; parameter list
  // p4: scaling amplitude factor, scales the filter output
  // p5  overall attack
  // p6: overall decay
  // p7: soundfile code
  // p8: soundfile skip
  // p9: minimum pulsation frequency
  // p10: maximum pulsation frequency
  // p11: pulsation frequency fluctuation function
  // p12: pulsation envelope function
  // p13: minimum centre frequency of band-pass filter
  // p14: maximum centre frequency of band-pass filter
  // p15: centre frequency function
  // p16: minimum bandwidth of band-pass filter (% of centre frequency)
  // p17: maximum bandwidth of band-pass filter (% of centre frequency)
  // p18: bandwidth function
  // ; initialization block
  dur:i = p3                             // duration
  ampf:i = p4                            // scaling amplitude factor
  att:i = p5                             // overall attack
  dec:i = p6                             // overall decay
  sfcode:i = p7                          // soundfile code
  sfskip:i = p8                          // soundfile skip
  peamp:i = 1.0                          // pulsation frequency amplitude
  pfmin:i = p9                           // minimum pulsation frequency
  pffluc:i = p10 - p9                    // pulsation frequency fluctuation
  pffunc:i = p11                         // pulsation frequency fluctuation function
  pefunc:i = p12                         // pulsation envelope function
  cfmin:i = p13                          // filter minimum center frequency
  cffluc:i = p14 - p13                   // filter center frequency fluctuation
  cffunc:i = p15                         // filter centre fequency function
  bwmin:i = p16                          // filter minimum bandwith
  bwfluc:i = p17 - p16                   // filter bandwidth fluctuation
  bwfunc:i = p18                         // filter bandwidth function
  ampbal:i = 1                           // filter power balancing
  // ; pulsation
  pfreq:k = oscil1(0, pffluc, dur, pffunc) // frequency variation
  pfreq = pfmin + pfreq
  penv:k = oscil:k(peamp, pfreq, pefunc) // envelope
  // ; overall envelope
  env:k = linen:k(ampf, att, dur, dec)
  env = env * penv                       // multiply by pulsation envelope
  // ; filter parameters
  kcf:k = oscil1(0, cffluc, dur, cffunc) // center frequency
  kcf = cfmin + kcf
  kbw:k = oscil1(0, bwfluc, dur, bwfunc) // bandwidth
  kbw = (bwmin + kbw) * kcf / 100.0
  // ; process
  ain:a = soundin("soundin.5", sfskip)   // input soundfile
  filt:a = reson(ain, kcf, kbw, ampbal)  // filter
  aout:a = balance(filt, ain)            // balance
  outall (env * aout) * 0.47             // output
endin
</CsInstruments>
<CsScore>
// MB5.SC  Produces pulsations of soundfile SOUNDIN.5
// Balanced output
// (c) Rajmil Fischman, 1997
// Functions
// Pulsation frequency fluctuation
// Pulsation envelope
// Filter center frequency
// Filter bandwidth
//            |p4 |p5   p6  |p7   p8 |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18
// stt dur |scl|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH
//            |fct|att  dec |cde     skp|freq          pls|min  max  fn |min max fn
//            |   |         |           |min  max  fn  fn |             |%   %
i 5 0 8.547 1 .001 .005 5 0 5   5.3 5 6 200 202 7 .1 .3 8
i 5 . .     . .    .    . . 5.2 5.5 . . 250 251 . .  .  .
i 5 . .     . .    .    . . 5.4 5.7 . . 190 192 . .  .  .
i 5 . .     . .    .    . . 5.6 5.9 . . 750 754 . .  .  .
i 5 . .     . .    .    . . 5.8 6.1 . . 350 353 . .  .  .
i 5 . .     . .    .    . . 6   6.4 . . 900 906 . .  .  .
i 5 . .     . .    .    . . 6.2 6.7 . . 450 455 . .  .  .
i 5 . .     . .    .    . . 6.4 7   . . 144 146 . .  .  .
i 5 . .     . .    .    . . 6.8 7.2 . . 305 307 . .  .  .
i 5 . .     . .    .    . . 7   7.4 . . 310 312 . .  .  .
i 5 . .     . .    .    . . 7.2 7.6 . . 190 192 . .  .  .
e
</CsScore>
</CsoundSynthesizer>
