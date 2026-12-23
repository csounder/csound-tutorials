<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2503-modern.csd: Terrain Hollow Lead
// Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE

zakinit 50, 50                                  // channels that connect the instruments

instr 3                                         // a slow sine wave for modulation
  dur:i = p3                                    // duration
  amp:i = p4                                    // amplitude
  fqc:i = p5                                    // frequency
  phase:i = p6                                  // phase offset
  ioutch:i = p7                                 // output channel
  rad1:k = oscili:k(amp, fqc, 1, phase)         // sine wave oscillator
  kout:k = rad1 + 2 * amp                       // make it positive
  zkw kout, ioutch                              // send it out on the k-channel
endin

instr 13                                        // terrain hollow lead
  dur:i = p3                                    // duration
  amp:i = p4                                    // amplitude
  fqc:i = cpspch(p5)                            // convert pitch to frequency
  modch:i = p6                                  // control channel
  petal:i = p7                                  // number of petals on the rose curve
  detun:i = p8                                  // detune amount
  fqc1:i = fqc * (1 + detun)                    // add some chorusing
  fqc2:i = fqc * (1 - detun * 0.9)              // and stereo detuning
  mod1:k = zkr(modch)                           // read from the modulation control channel
  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0) // de-click envelope
  rose:a = oscil:a(mod1 + 1, petal * fqc, 1)    // rose curve
  ax:a = oscil:a(rose, fqc, 1)                  // convert from polar to
  ay:a = oscil:a(rose, fqc, 1, 0.25)            // rectangular coordinates
  az:a = -5 * ax / (ax * ax + ay * ay + 1)      // compute the surface for oscillator 1
  rose1:a = oscil:a(mod1 + 1, petal * fqc1, 1)  // rose curve
  ax1:a = oscil:a(rose1, fqc1, 1)               // convert from polar to
  ay1:a = oscil:a(rose1, fqc1, 1, 0.25)         // rectangular coordinates
  az1:a = -5 * ax1 / (ax1 * ax1 + ay1 * ay1 + 1) // compute the surface for oscillator 2
  rose2:a = oscil:a(mod1 + 1, petal * fqc2, 1)  // rose curve
  ax2:a = oscil:a(rose2, fqc2, 1)               // convert from polar to
  ay2:a = oscil:a(rose2, fqc2, 1, 0.25)         // rectangular coordinates
  az2:a = -5 * ax2 / (ax2 * ax2 + ay2 * ay2 + 1) // compute the surface for oscillator 3
  dcblkl:a = butterhp((az + az1) / 2, 20)       // block DC
  dcblkr:a = butterhp((az + az2) / 2, 20)       // block DC
  outch 1, dcblkl * dclick, 2, dcblkr * dclick  // output stereo
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  freq  phase  out
i 3    0     16   1    0.5   0      4
//ins  strt  dur   amp     pch   mod  petals  detune
i 13   0     0.5   0.1831  7.00  4    2.01    0.005
i 13   0.5   0.75  0.1831  8.00  4    2.01    0.005
i 13   1.25  0.25  0.1831  7.07  4    2.01    0.005
i 13   1.5   0.5   0.1831  8.00  4    2.01    0.005
i 13   2     0.25  0.1831  7.05  4    2.01    0.005
i 13   2.25  0.25  0.1831  7.07  4    2.01    0.005
i 13   2.5   0.5   0.1831  8.00  4    2.01    0.005
i 13   3     0.25  0.1831  8.05  4    2.01    0.005
i 13   3.25  0.25  0.1831  7.05  4    2.01    0.005
i 13   3.5   0.25  0.1831  8.07  4    2.01    0.005
i 13   3.75  0.25  0.1831  7.07  4    2.01    0.005
i 13   4     0.5   0.1923  7.00  4    2.01    0.005
i 13   4.5   0.75  0.1923  8.00  4    2.01    0.005
i 13   5.25  0.25  0.1923  7.07  4    2.01    0.005
i 13   5.5   0.5   0.1923  8.00  4    2.01    0.005
i 13   6     0.25  0.1923  7.05  4    2.01    0.005
i 13   6.25  0.25  0.1923  7.07  4    2.01    0.005
i 13   6.5   0.5   0.1923  8.00  4    2.01    0.005
i 13   7     0.25  0.1923  8.09  4    2.01    0.005
i 13   7.25  0.75  0.1923  7.10  4    2.01    0.005
</CsScore>
</CsoundSynthesizer>
