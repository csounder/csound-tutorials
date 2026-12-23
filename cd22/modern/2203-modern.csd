<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2203-modern.csd: Pulsations with a Filter Bank
// Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(3, 0, 8192, 10, 1)  // sine wave
Env15@global:i = ftgen(4, 0, 2048, 9, 0, 1, 90, 1, 2, 90, 2, 2, 90, 3, 2, 90, 4, 2, 90, 5, 2, 90, 6, 2, 90, 7, 2, 90, 8, 2, 90, 9, 2, 90, 10, 2, 90, 11, 2, 90, 12, 2, 90, 13, 2, 90, 14, 2, 90, 15, 2, 90)  // pulsation envelope, a sum of 15 cosines

instr 3                                    // filters the output of buzz
  // initialization block
  dur:i = p3                               // duration
  ampf:i = p4                              // scaling amplitude factor
  att:i = p5                               // overall attack
  dec:i = p6                               // overall decay
  tpamp:i = 0.6                            // pulse amplitude
  tpfreq:i = p7                            // pulse fundamental
  tpharm:i = p8                            // pulse number of harmonics
  tpfunc:i = p9                            // pulse function table
  peamp:i = 1.00                           // pulsation normalized amplitude
  pefreq:i = p10                           // pulsation frequency
  pefunc:i = p11                           // pulsation envelope function table
  cfreq:i = p12                            // filter center frequency
  ibw:i = p13                              // filter bandwidth
  ampbal:i = 1                             // filter power balancing
  penv:k = oscil:k(peamp, pefreq, pefunc)  // pulsation envelope
  env:k = linen:k(ampf, att, dur, dec)     // overall envelope
  env = env * penv                         // multiply envelopes
  ain:a = buzz(tpamp, tpfreq, tpharm, tpfunc) // train of pulses
  filt:a = reson(ain, cfreq, ibw, ampbal)  // filter
  outall env * filt
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  att  dec  fund  harm  func  pfreq  pfunc  center  band
i 3    0     25   25   0.1  3.5  10    250   3     0.03   4      100     1
i 3    0     25   25   0.1  3.5  10    250   3     0.06   4      200     1
i 3    0     25   25   0.1  3.5  10    250   3     0.09   4      300     1
i 3    0     25   25   0.1  3.5  10    250   3     0.12   4      400     1
i 3    0     25   25   0.1  3.5  10    250   3     0.15   4      500     1
i 3    0     25   25   0.1  3.5  10    250   3     0.18   4      600     1
i 3    0     25   25   0.1  3.5  10    250   3     0.21   4      700     1
i 3    0     25   25   0.1  3.5  10    250   3     0.24   4      800     1
i 3    0     25   25   0.1  3.5  10    250   3     0.27   4      900     1
i 3    0     25   25   0.1  3.5  10    250   3     0.30   4      1000    1
i 3    0     25   25   0.1  3.5  10    250   3     0.33   4      1100    1
i 3    0     25   25   0.1  3.5  10    250   3     0.36   4      1200    1
i 3    0     25   25   0.1  3.5  10    250   3     0.39   4      1300    1
i 3    0     25   25   0.1  3.5  10    250   3     0.42   4      1400    1
i 3    0     25   25   0.1  3.5  10    250   3     0.45   4      1500    1
</CsScore>
</CsoundSynthesizer>
