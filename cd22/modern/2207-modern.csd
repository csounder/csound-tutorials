<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2207-modern.csd: Cross-Fade of Balanced and Scaled Output
// Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
PulseFrq@global:i = ftgen(5, 0, 4096, 5, 0.01, 2624, 0.4, 128, 1, 96, 0.3, 1248, 0.001)  // fluctuation of the pulsation frequency
PulseEnv@global:i = ftgen(6, 0, 4096, 19, 1, 1, 270, 1)  // pulsation envelope
Center@global:i   = ftgen(7, 0, 4096, 5, 0.001, 2752, 1, 1344, 0.6)  // fluctuation of the center frequency
Band@global:i     = ftgen(8, 0, 4096, 7, 1, 2048, 0, 248, 1)  // fluctuation of the bandwidth
Xfade@global:i    = ftgen(9, 0, 4096, 9, 3.1, 0.9, 0, 5.43, 0.7, 24, 7.57, 0.2, 106, 9.9, 0.1, 90)  // cross-fade

instr 7                                  // processes a stereo soundfile
  // initialization block
  dur:i = p3                             // duration
  ampf:i = p4                            // scaling amplitude factor
  att:i = p5                             // overall attack
  dec:i = p6                             // overall decay
  Sfile:S = p7                           // soundfile code
  sfskip:i = p8                          // soundfile skip
  peamp:i = 1.0                          // pulsation frequency amplitude
  pfmin:i = p9                           // minimum pulsation frequency
  pffluc:i = p10 - p9                    // pulsation frequency fluctuation
  pffunc:i = p11                         // pulsation frequency fluctuation function
  pefunc:i = p12                         // pulsation envelope function
  cfmin:i = p13                          // filter minimum center frequency
  cffluc:i = p14 - p13                   // filter center frequency fluctuation
  cffunc:i = p15                         // filter center frequency function
  bwmin:i = p16                          // filter minimum bandwidth
  bwfluc:i = p17 - p16                   // filter bandwidth fluctuation
  bwfunc:i = p18                         // filter bandwidth function
  ampbal:i = 1                           // filter power balancing
  xfunc:i = p19                          // crossfade function, balanced and scaled output
  nenv:i = 1                             // normalizes envelope
  // pulsation
  pfreq:k = oscil1(0, pffluc, dur, pffunc) // frequency variation
  pfreq = pfmin + pfreq
  penv:k = oscil:k(peamp, pfreq, pefunc) // envelope
  // overall envelope
  env:k = linen:k(nenv, att, dur, dec)
  env = env * penv                       // multiply by pulsation envelope
  // filter parameters
  kcf:k = oscil1(0, cffluc, dur, cffunc) // center frequency
  kcf = cfmin + kcf
  kbw:k = oscil1(0, bwfluc, dur, bwfunc) // bandwidth
  kbw = (bwmin + kbw) * kcf / 100.0
  // process
  al:a, ar:a diskin2 Sfile, 1, sfskip    // input soundfile
  filtl:a = reson(al, kcf, kbw, ampbal)  // filter left channel
  filtr:a = reson(ar, kcf, kbw, ampbal)  // filter right channel
  ball:a = balance2(filtl, al)           // balance left channel
  balr:a = balance2(filtr, ar)           // balance right channel
  kxf:k = oscil1(0, nenv, dur, xfunc)    // crossfade function
  outl:a = kxf * ball + (1 - kxf) * filtl * ampf
  outr:a = kxf * balr + (1 - kxf) * filtr * ampf
  outch 1, env * outl, 2, env * outr     // overall envelope and output
endin
</CsInstruments>
<CsScore>
//ins  strt  dur     amp  att  dec  file          skip  pmin   pmax  pffn  pefn  cmin  cmax  cfn  bmin    bmax    bfn  xfade
i 7    0     23.232  2    .1   .1   "stereo.aif"  0     0.1    1     5     6     100   105   7    .05     .15     8    9
i 7    0.1   23.232  2    .1   .1   "stereo.aif"  0     0.01   1.9   5     6     141   149   7    .0705   .047    8    9
i 7    0.2   23.232  2    .1   .1   "stereo.aif"  0     0.02   2.8   5     6     210   220   7    .0105   .66     8    9
i 7    0.3   23.232  2    .1   .1   "stereo.aif"  0     0.04   3.7   5     6     443   465   7    .02215  .1395   8    9
i 7    0.4   23.232  2    .1   .1   "stereo.aif"  0     0.08   4.6   5     6     564   580   7    .0282   .1740   8    9
i 7    0.5   23.232  2    .1   .1   "stereo.aif"  0     0.16   5.5   5     6     749   784   7    .03745  .2352   8    9
i 7    0.6   23.232  2    .1   .1   "stereo.aif"  0     0.32   6.4   5     6     1045  1099  7    .05225  .3297   8    9
i 7    0.7   23.232  2    .1   .1   "stereo.aif"  0     0.64   7.3   5     6     1558  1630  7    .0779   .489    8    9
i 7    0.8   23.232  2    .1   .1   "stereo.aif"  0     1.28   8.2   5     6     1849  1944  7    .09245  .5832   8    9
i 7    0.9   23.232  2    .1   .1   "stereo.aif"  0     2.56   9.1   5     6     2111  2216  7    .01055  .06648  8    9
i 7    1     23.232  2    .1   .1   "stereo.aif"  0     5.12   10    5     6     2483  2617  7    .01241  .07851  8    9
i 7    1.2   23.232  2    .1   .1   "stereo.aif"  0     10.24  9.6   5     6     2912  3050  7    .01456  .09150  8    9
i 7    1.4   23.232  2    .1   .1   "stereo.aif"  0     14     8.7   5     6     3444  3616  7    .01722  .10848  8    9
i 7    1.6   23.232  2    .1   .1   "stereo.aif"  0     18     7.8   5     6     3970  4168  7    .01985  .1191   8    9
i 7    1.8   23.232  2    .1   .1   "stereo.aif"  0     15     6.9   5     6     4525  4731  7    .02675  .13605  8    9
</CsScore>
</CsoundSynthesizer>
