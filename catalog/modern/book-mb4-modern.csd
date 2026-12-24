<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-mb4-modern.csd: A Recording That Pulsates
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

// MB4.ORC       Filters the output of any soundfile (file code SOUNDIN.NNN)
// with time-varying pulsation frequency,
// filter centre frequency and bandwidth
// (c) Rajmil Fischman, 1997

instr 4
  // ; parameter list
  // p4:     scaling amplitude factor, scales the filter output
  // p5:     overall attack
  // p6:     overall decay
  // p7:     soundfile code
  // p8:     soundfile skip
  // p9:     minimum pulsation frequency
  // p10:    maximum pulsation frequency
  // p11:    pulsation frequency fluctuation function
  // p12:    pulsation envelope function
  // p13:    minimum centre frequency of band-pass filter
  // p14:    maximum centre frequency of band-pass filter
  // p15:    centre frequency function
  // p16:    minimum bandwidth of band-pass filter (% of centre frequency)
  // p17:    maximum bandwidth of band-pass filter (% of centre frequency)
  // p18:    bandwidth function
  // ; initialization block
  dur:i = p3                              // duration
  ampf:i = p4                             // scaling amplitude factor
  att:i = p5                              // overall attack
  dec:i = p6                              // overall decay
  sfcode:i = p7                           // soundfile code
  sfskip:i = p8                           // soundfile skip
  peamp:i = 1.0                           // pulsation frequency amplitude
  pfmin:i = p9                            // minimum pulsation frequency
  pffluc:i = p10 - p9                     // pulsation frequency fluctuation
  pffunc:i = p11                          // pulsation frequency fluctuation function
  pefunc:i = p12                          // pulsation envelope function
  cfmin:i = p13                           // filter minimum center frequency
  cffluc:i = p14 - p13                    // filter center frequency fluctuation
  cffunc:i = p15                          // filter center fequency function
  bwmin:i = p16                           // filter minimum bandwith
  bwfluc:i = p17 - p16                    // filter bandwidth fluctuation
  bwfunc:i = p18                          // filter bandwidth function
  ampbal:i = 1                            // filter power balancing
  // ; pulsation
  pfreq:k = oscil1(0, pffluc, dur, pffunc) // frequency variation
  pfreq = pfmin + pfreq
  penv:k = oscil:k(peamp, pfreq, pefunc)  // envelope
  // ; overall envelope
  env:k = linen:k(ampf, att, dur, dec)
  env = env * penv                        // multiply by pulsation envelope
  // ; filter parameters
  kcf:k = oscil1(0, cffluc, dur, cffunc)  // center frequency
  kcf = cfmin + kcf
  kbw:k = oscil1(0, bwfluc, dur, bwfunc)  // bandwidth
  kbw = (bwmin + kbw) * kcf / 100.0
  // ; process
  ain:a = soundin("soundin.5", sfskip)    // input soundfile
  filt:a = reson(ain, kcf, kbw, ampbal)   // filter
  outall (env * filt) * 0.36              // output
endin
</CsInstruments>
<CsScore>
// MB4.SC  Produces pulsations of soundfile SOUNDIN.5
// (c) Rajmil Fischman, 1997
// Functions
// Pulsation frequency fluctuation
// Pulsation envelope
// Filter center frequency
// Filter bandwidth
//            |p4 |p5   p6  |p7   p8  |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18
// stt dur |scl|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH
//            |fct|att  dec |cde  skp |freq          pls|min  max  fn |min max fn
//            |   |         |            |min  max  fn  fn |             |%   %
i 4 0 8.547 70 .001 .005 5 0 0.11 0.12 5 6 2000 2020 7 .1 .3 8
i 4 . .     .  .    .    . . 0.22 0.24 . . 2500 2510 . .  .  .
i 4 . .     .  .    .    . . 0.33 0.36 . . 1900 1920 . .  .  .
i 4 . .     .  .    .    . . 0.44 0.48 . . 750  754  . .  .  .
i 4 . .     .  .    .    . . 0.55 0.60 . . 350  353  . .  .  .
i 4 . .     .  .    .    . . 0.66 0.72 . . 900  906  . .  .  .
i 4 . .     .  .    .    . . 0.77 0.84 . . 450  455  . .  .  .
i 4 . .     .  .    .    . . 0.88 0.96 . . 144  146  . .  .  .
i 4 . .     .  .    .    . . 0.99 1.08 . . 305  307  . .  .  .
i 4 . .     .  .    .    . . 1.10 1.2  . . 310  312  . .  .  .
i 4 . .     .  .    .    . . 1.21 1.32 . . 190  192  . .  .  .
e
</CsScore>
</CsoundSynthesizer>
