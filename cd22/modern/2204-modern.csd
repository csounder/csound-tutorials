<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2204-modern.csd: Filtering a Soundfile
// Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
PulseFrq@global:i = ftgen(5, 0, 4096, 7, 1, 4096, 0)  // fluctuation of the pulsation frequency
PulseEnv@global:i = ftgen(6, 0, 4096, 19, 1, 1, 270, 1)  // pulsation envelope
Center@global:i   = ftgen(7, 0, 4096, 7, 0, 1024, 1, 1024, 0.3, 1024, 0.8, 1024, 0.4)  // fluctuation of the center frequency
Band@global:i     = ftgen(8, 0, 4096, 7, 1, 1024, 0, 1024, 0.3, 1024, 0.4, 1024, 0)  // fluctuation of the bandwidth

instr 4                                   // filters a soundfile
  // initialization block
  dur:i = p3                              // duration
  ampf:i = p4                             // scaling amplitude factor
  att:i = p5                              // overall attack
  dec:i = p6                              // overall decay
  Sfile:S = p7                            // soundfile code
  sfskip:i = p8                           // soundfile skip
  peamp:i = 1.0                           // pulsation frequency amplitude
  pfmin:i = p9                            // minimum pulsation frequency
  pffluc:i = p10 - p9                     // pulsation frequency fluctuation
  pffunc:i = p11                          // pulsation frequency fluctuation function
  pefunc:i = p12                          // pulsation envelope function
  cfmin:i = p13                           // filter minimum center frequency
  cffluc:i = p14 - p13                    // filter center frequency fluctuation
  cffunc:i = p15                          // filter center frequency function
  bwmin:i = p16                           // filter minimum bandwidth
  bwfluc:i = p17 - p16                    // filter bandwidth fluctuation
  bwfunc:i = p18                          // filter bandwidth function
  ampbal:i = 1                            // filter power balancing
  // pulsation
  pfreq:k = oscil1(0, pffluc, dur, pffunc) // frequency variation
  pfreq = pfmin + pfreq
  penv:k = oscil:k(peamp, pfreq, pefunc)  // envelope
  // overall envelope
  env:k = linen:k(ampf, att, dur, dec)
  env = env * penv                        // multiply by pulsation envelope
  // filter parameters
  kcf:k = oscil1(0, cffluc, dur, cffunc)  // center frequency
  kcf = cfmin + kcf
  kbw:k = oscil1(0, bwfluc, dur, bwfunc)  // bandwidth
  kbw = (bwmin + kbw) * kcf / 100.0
  // process
  ain:a = diskin2:a(Sfile, 1, sfskip)     // input soundfile
  filt:a = reson(ain, kcf, kbw, ampbal)   // filter
  outall env * filt
endin
</CsInstruments>
<CsScore>
//ins  strt  dur    amp  att   dec   file        skip  pmin  pmax  pffn  pefn  cmin  cmax  cfn  bmin  bmax  bfn
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.11  0.12  5     6     2000  2020  7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.22  0.24  5     6     2500  2510  7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.33  0.36  5     6     1900  1920  7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.44  0.48  5     6     750   754   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.55  0.60  5     6     350   353   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.66  0.72  5     6     900   906   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.77  0.84  5     6     450   455   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.88  0.96  5     6     144   146   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     0.99  1.08  5     6     305   307   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     1.10  1.2   5     6     310   312   7    .1    .3    8
i 4    0     8.547  22   .001  .005  "mono.aif"  0     1.21  1.32  5     6     190   192   7    .1    .3    8
</CsScore>
</CsoundSynthesizer>
