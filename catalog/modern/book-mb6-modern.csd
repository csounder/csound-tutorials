<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-mb6-modern.csd: A Recording That Flies
// Rajmil Fischman. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 4096, 7, 1, 4096, 0)
Tab6@global:i = ftgen(6, 0, 4096, 19, 1, 1, 270, 1)
Tab7@global:i = ftgen(7, 0, 4096, 7, 0, 1024, 1, 1024, 0.3, 1024, 0.8, 1024, 0.4)
Tab8@global:i = ftgen(8, 0, 4096, 7, 1, 1024, 0, 1024, 0.3, 1024, 0.4, 1024, 0)
Tab9@global:i = ftgen(9, 0, 4096, 9, 3.1, 0.9, 0, 5.43, 0.7, 24, 7.57, 0.2, 106, 9.9, 0.1, 90)

// MB6.ORC   Filters the output of any soundfile (file code SOUNDIN.NNN)
// with time-varying pulsation frequency,
// filter centre frequency and bandwidth.
// Spatializes the output and applies Doppler shift
// (c) Rajmil Fischman, 1997

instr 6
  // ;parameter list
  // p4: scaling amplitude factor, scales the filter output
  // p5: overall attack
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
  // p16:  minimum bandwidth of band-pass filter (% of centre frequency)
  // p17: maximum bandwidth of band-pass filter (% of centre frequency)
  // p18: bandwidth function
  // p19: maximum pan beyond left speaker < -1
  // left speaker = -1
  // between speakers <1 and > -1
  // right speaker = 1
  // beyond right speaker = -1
  // p20: pan function
  // ;initialization block
  dur:i = p3                            // duration
  ampf:i = p4                           // scaling amplitude factor
  att:i = p5                            // overall attack
  dec:i = p6                            // overall decay
  sfcode:i = p7                         // soundfile code
  sfskip:i = p8                         // soundfile skip
  peamp:i = 1.0                         // pulsation frequency amplitude
  pfmin:i = p9                          // minimum pulsation frequency
  pffluc:i = p10 - p9                   // pulsation frequency fluctuation
  pffunc:i = p11                        // pulsation frequency fluctuation function
  pefunc:i = p12                        // pulsation envelope function
  cfmin:i = p13                         // filter minimum center frequency
  cffluc:i = p14 - p13                  // filter center frequency fluctuation
  cffunc:i = p15                        // filter centre fequency function
  bwmin:i = p16                         // filter minimum bandwith
  bwfluc:i = p17 - p16                  // filter bandwidth fluctuation
  bwfunc:i = p18                        // filter bandwidth function
  ampbal:i = 1                          // filter power balancing
  // ; pulsation
  kpfreq:k = oscil1(0, pffluc, dur, pffunc) // frequency variation
  kpfreq = pfmin + kpfreq
  penv:k = oscil:k(peamp, kpfreq, pefunc) // envelope
  // ; overall envelope
  env:k = linen:k(ampf, att, dur, dec)
  env = env * penv                      // multiply by pulsation envelope
  // ; filter parameters
  kcf:k = oscil1(0, cffluc, dur, cffunc) // center frequency
  kcf = cfmin + kcf
  kbw:k = oscil1(0, bwfluc, dur, bwfunc) // bandwidth
  kbw = (bwmin + kbw) * kcf / 100.0
  // ; process
  ain:a = soundin("soundin.5", sfskip)  // input soundfile
  filt:a = reson(ain, kcf, kbw, ampbal) // filter
  // ; panning
  maxpan:i = p19                        // maximum pan
  ipfreq:i = p20                        // pan frequency
  panfunc:i = p21                       // pan function table
  sr2:i = sqrt(2.0)                     // square root of 2 (for panning)
  sr2b2:i = sr2 / 2.0                   // half of square root of 2 (for panning)
  kpan:k = oscili:k(maxpan, ipfreq, panfunc) // panning trajectory
  if kpan < -1 kgoto beyondl            // check for pan beyond left speaker
  if kpan > 1 kgoto beyondr             // check for pan beyond right speaker
  // ; pan between speakers
  temp:k = sqrt(1 + kpan * kpan)
  pleft:k = sr2b2 * (1 - kpan) / temp
  pright:k = sr2b2 * (1 + kpan) / temp
  kgoto donepan
beyondl:                                // pan beyond left speaker
  pleft = 2.0 / (1 + kpan * kpan)
  pright = 0
  kgoto donepan
beyondr:                                // pan beyond right speaker
  pleft = 0
  pright = 2.0 / (1 + kpan * kpan)
donepan:
  // ; doppler shift (from csound manual)
  hspeakd:i = 5.0                       // half of the distance between speakers (m)
  sndsp:i = 331.45                      // sound speed in air (m/sec)
  mpandel:i = maxpan * hspeakd / sndsp  // maximum pan delay

  pdel:k = kpan * hspeakd / sndsp       // find pan delay
  dump:a delayr mpandel                 // set maximum
  aout:a = deltapi(abs(pdel))           // tap delay according to pan
  delayw filt                           // delay signal
  // ; output
  outs (env * pleft * aout) * 0.5, (env * pright * aout) * 0.5
endin
</CsInstruments>
<CsScore>
// MB6.SC  Produces stereo pulsations with mono soundfile SOUNDIN.5
// (c) Rajmil Fischman, 1997
// Functions
// Pulsation frequency fluctuation
// Pulsation envelope
// Filter center frequency
// Filter bandwidth
// Pan function
//          |p4|p5   p6  |p7   p8 |p9   p10  p11 p12|p13  p14  p15|p16 p17 p18|p19  p20 p21
// |sc|ENVELOPE |SFILE |PULSATION |CENTER FREQ |BANDWIDTH |PAN
//          |fc|att  dec |cd  sk |freq          pls|min  max  fn |min max fn |max  frq fn
//          |  |         |          |min  max  fn  fn |             |%   %      |
i 6 0 8.547 70 .001 .005 5 0 0.11 0.12 5 6 2000 2020 7 .1 .3 8 1.3  .12 9
i 6 . .     .  .    .    . . 0.22 0.24 . . 2500 2510 . .  .  . 1.4  .24 .
i 6 . .     .  .    .    . . 0.33 0.36 . . 1900 1920 . .  .  . 1.5  .36 .
i 6 . .     .  .    .    . . 0.44 0.48 . . 750  754  . .  .  . 1.6  .48 .
i 6 . .     .  .    .    . . 0.55 0.60 . . 350  353  . .  .  . 1.55 .60 .
i 6 . .     .  .    .    . . 0.66 0.72 . . 900  906  . .  .  . 1.45 .70 .
i 6 . .     .  .    .    . . 0.77 0.84 . . 450  455  . .  .  . 1.35 .84 .
i 6 . .     .  .    .    . . 0.88 0.96 . . 144  146  . .  .  . 1.25 .96 .
i 6 . .     .  .    .    . . 0.99 1.08 . . 305  307  . .  .  . 1.15 .05 .
i 6 . .     .  .    .    . . 1.10 1.2  . . 310  312  . .  .  . 1.05 .11 .
i 6 . .     .  .    .    . . 1.21 1.32 . . 190  192  . .  .  . 1    .86 .
e
</CsScore>
</CsoundSynthesizer>
