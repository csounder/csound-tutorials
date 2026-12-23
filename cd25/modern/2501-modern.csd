<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2501-modern.csd: Terrain Bass
// Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
One@global:i  = ftgen(4, 0, 1024, -7, 1, 1024, 1)  // CONSTANT 1

zakinit 50, 50                          // channels that connect the instruments

instr 3                                 // a slow sine wave for modulation
  dur:i = p3                            // duration
  amp:i = p4                            // amplitude
  fqc:i = p5                            // frequency
  phase:i = p6                          // phase offset
  ioutch:i = p7                         // output channel
  rad1:k = oscili:k(amp, fqc, 1, phase) // sine wave oscillator
  kout:k = rad1 + 2 * amp               // make it positive
  zkw kout, ioutch                      // send it out on the k-channel
endin

instr 19                                // terrain bass
  dur:i = p3                            // duration
  iamp:i = p4                           // amplitude
  amp1:a init iamp                      // used to balance the signal
  ifqc:i = cpspch(p5)                   // convert pitch to frequency
  kch1:i = p6                           // input control 1
  kch2:i = p7                           // input control 2
  bndtab:i = p8                         // pitch bend table
  kamp:k = linseg:k(0, 0.01, 2, 0.1, 1.5, dur - 0.21, 1, 0.1, 0) // amp envelope
  rad1:k = zkr(kch1)                    // read in radius 1
  rad2:k = zkr(kch2)                    // read in radius 2
  bend:k = oscil:k(1, 1 / dur, bndtab)  // pitch bend
  kfqc:k = bend * ifqc                  // adjust frequency by pitch bend
  sin1:a = oscil:a(rad1, kfqc, 1)       // y component of circle radius 1
  cos1:a = oscil:a(rad1, kfqc, 1, 0.25) // x component of circle radius 1
  sin2:a = oscil:a(rad2, kfqc, 1, 0.5)  // y component of circle radius 2
  cos2:a = oscil:a(rad2, kfqc, 1, 0.75) // x component of circle radius 2
  ax1:a = sin1 + 0.35                   // offset the circle centers a bit
  ay1:a = cos1 - 0.80                   // so the waves are asymmetrical.
  ax2:a = sin2 + 0.5
  ay2:a = cos2 - 0.20
  xsq1:a = ax1 * ax1                    // compute x^2 and y^2 in advance
  ysq1:a = ay1 * ay1                    // to save time.
  xsq2:a = ax2 * ax2
  ysq2:a = ay2 * ay2
  // compute the surface
  az1:a = sqrt(xsq1 * xsq1 + ysq1 * ysq1 - xsq1 - ysq1 - xsq1 * ysq1 + 1)
  az2:a = sqrt(xsq2 * xsq2 + ysq2 * ysq2 - xsq2 - ysq2 - xsq2 * ysq2 + 1)
  bal1:a = balance(az1, amp1)           // balance the signal
  bal2:a = balance(az2, amp1)           // balance the signal
  out1:a = butterhp(bal1, 10)           // DC blocking filter
  out2:a = butterhp(bal2, 10)           // DC blocking filter
  outch 1, out1 * kamp, 2, out2 * kamp  // stereo output
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  freq  phase  out
i 3    0     16   2.5  0.5   0      1
i 3    0     16   2.5  0.6   0.25   2
//ins  strt   dur   amp     pch   rad1  rad2  bend
i 19   0      0.5   0.2747  5.00  1     2     4
i 19   0.5    0.25  0.2747  6.00  1     2     4
i 19   0.75   0.5   0.2747  5.00  1     2     4
i 19   1.25   0.5   0.2747  5.07  1     2     4
i 19   1.75   0.25  0.2747  5.00  1     2     4
i 19   2      0.5   0.2747  5.00  1     2     4
i 19   2.5    0.25  0.2747  6.00  1     2     4
i 19   2.75   0.5   0.2747  5.00  1     2     4
i 19   3.25   0.5   0.2747  5.07  1     2     4
i 19   3.75   0.25  0.2747  5.00  1     2     4
i 19   4      0.5   0.2747  5.00  1     2     4
i 19   4.5    0.25  0.2747  6.00  1     2     4
i 19   4.75   0.5   0.2747  5.00  1     2     4
i 19   5.25   0.5   0.2747  5.07  1     2     4
i 19   5.75   0.25  0.2747  5.00  1     2     4
i 19   6      0.5   0.2747  5.00  1     2     4
i 19   6.5    0.25  0.2747  6.00  1     2     4
i 19   6.75   0.5   0.2747  5.00  1     2     4
i 19   7.25   0.25  0.2747  5.07  1     2     4
i 19   7.5    0.25  0.2747  5.05  1     2     4
i 19   7.75   0.25  0.2747  5.00  1     2     4
i 19   8      0.5   0.2747  5.00  1     2     4
i 19   8.5    0.25  0.2747  6.00  1     2     4
i 19   8.75   0.5   0.2747  5.00  1     2     4
i 19   9.25   0.5   0.2747  5.07  1     2     4
i 19   9.75   0.25  0.2747  5.00  1     2     4
i 19   10     0.5   0.2747  5.00  1     2     4
i 19   10.5   0.25  0.2747  6.00  1     2     4
i 19   10.75  0.5   0.2747  5.00  1     2     4
i 19   11.25  0.5   0.2747  5.07  1     2     4
i 19   11.75  0.25  0.2747  5.00  1     2     4
i 19   12     0.5   0.2747  5.00  1     2     4
i 19   12.5   0.25  0.2747  6.00  1     2     4
i 19   12.75  0.5   0.2747  5.00  1     2     4
i 19   13.25  0.5   0.2747  5.07  1     2     4
i 19   13.75  0.25  0.2747  5.00  1     2     4
i 19   14     0.5   0.2747  5.00  1     2     4
i 19   14.5   0.25  0.2747  6.00  1     2     4
i 19   14.75  0.5   0.2747  5.00  1     2     4
i 19   15.25  0.25  0.2747  5.07  1     2     4
i 19   15.5   0.25  0.2747  5.05  1     2     4
i 19   15.75  0.25  0.2747  5.00  1     2     4
</CsScore>
</CsoundSynthesizer>
