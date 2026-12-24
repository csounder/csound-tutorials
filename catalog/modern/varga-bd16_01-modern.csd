<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd16_01-modern.csd: Bass Drum with Four Equalizers
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 10, 1)

seed 0

instr 1

  mkey:i = p4                 // get note parameters from score file
  mvel:i = p5

  icps:i = 440.0 * exp(log(2.0) * (mkey - 69.0) / 12.0)
  iamp:i = 0.0039 + mvel * mvel / 16192

  vol:i = table:i(0, 64)      // output volume
  bpm:i = table:i(1, 64)      // tempo

  frqs:i = table:i(2, 64)     // oscillator start frq. / note freq.
  frqe:i = table:i(3, 64)     // oscillator end frequency / note frq.
  frqd:i = table:i(4, 64)     // osc. freq. envelope speed

  ffr1s:i = table:i(5, 64)    // lowpass filter start freq. 1 (Hz)
  ffr1d:i = table:i(6, 64)    // lowpass filter freq. 1 decay speed
  ffr2s:i = table:i(7, 64)    // lowpass filter start freq. 2 (Hz)
  ffr2d:i = table:i(8, 64)    // lowpass filter freq. 2 decay speed
  ffr3s:i = table:i(9, 64)    // LP filter start freq. 3 / note frq.
  ffr3d:i = table:i(10, 64)   // lowpass filter freq. 3 decay speed
  ffr4s:i = table:i(11, 64)   // LP filter start freq. 4 / note frq.
  ffr4d:i = table:i(12, 64)   // lowpass filter freq. 4 decay speed

  EQ1fo:i = table:i(13, 64)   // EQ 1 frequency / osc. frequency
  EQ1fn:i = table:i(14, 64)   // EQ 1 frequency / note frequency
  EQ1fa:i = table:i(15, 64)   // EQ 1 frequency (Hz)
  EQ1l:i = table:i(16, 64)    // EQ 1 level
  EQ1q:i = table:i(17, 64)    // EQ 1 Q
  EQ1m:i = table:i(18, 64)    // EQ 1 mode (0:peak,1:low,2:high)

  EQ2fo:i = table:i(19, 64)   // EQ 2 frequency / osc. frequency
  EQ2fn:i = table:i(20, 64)   // EQ 2 frequency / note frequency
  EQ2fa:i = table:i(21, 64)   // EQ 2 frequency (Hz)
  EQ2l:i = table:i(22, 64)    // EQ 2 level
  EQ2q:i = table:i(23, 64)    // EQ 2 Q
  EQ2m:i = table:i(24, 64)    // EQ 2 mode (0:peak,1:low,2:high)

  EQ3fo:i = table:i(25, 64)   // EQ 3 frequency / osc. frequency
  EQ3fn:i = table:i(26, 64)   // EQ 3 frequency / note frequency
  EQ3fa:i = table:i(27, 64)   // EQ 3 frequency (Hz)
  EQ3l:i = table:i(28, 64)    // EQ 3 level
  EQ3q:i = table:i(29, 64)    // EQ 3 Q
  EQ3m:i = table:i(30, 64)    // EQ 3 mode (0:peak,1:low,2:high)

  EQ4fo:i = table:i(31, 64)   // EQ 4 frequency / osc. frequency
  EQ4fn:i = table:i(32, 64)   // EQ 4 frequency / note frequency
  EQ4fa:i = table:i(33, 64)   // EQ 4 frequency (Hz)
  EQ4l:i = table:i(34, 64)    // EQ 4 level
  EQ4q:i = table:i(35, 64)    // EQ 4 Q
  EQ4m:i = table:i(36, 64)    // EQ 4 mode (0:peak,1:low,2:high)

  nsmix:i = table:i(37, 64)   // noise mix

  EQn1fo:i = table:i(38, 64)  // noise EQ 1 frequency / osc. freq.
  EQn1fn:i = table:i(39, 64)  // noise EQ 1 frequency / note freq.
  EQn1fa:i = table:i(40, 64)  // noise EQ 1 frequency (Hz)
  EQn1l:i = table:i(41, 64)   // noise EQ 1 level
  EQn1q:i = table:i(42, 64)   // noise EQ 1 Q
  EQn1m:i = table:i(43, 64)   // noise EQ 1 mode (0:peak,1:lo,2:hi)

  EQn2fo:i = table:i(44, 64)  // noise EQ 2 frequency / osc. freq.
  EQn2fn:i = table:i(45, 64)  // noise EQ 2 frequency / note freq.
  EQn2fa:i = table:i(46, 64)  // noise EQ 2 frequency (Hz)
  EQn2l:i = table:i(47, 64)   // noise EQ 2 level
  EQn2q:i = table:i(48, 64)   // noise EQ 2 Q
  EQn2m:i = table:i(49, 64)   // noise EQ 2 mode (0:peak,1:lo,2:hi)

  p3 = p3 + 0.15              // increase note length

  btime:i = 60 / bpm

  kamp:k = linseg:k(1, p3 - 0.15, 1, 0.05, 0, 0.1, 0) // amp. envelope
  kamp = kamp * iamp * vol

  kcps:k = port(frqe * icps, btime / frqd, frqs * icps) // kcps = osc. frequency
  numh:k = sr / (2 * kcps)    // knumh = num. of harmonics

  a_:a = buzz(sr / (3.14159265 * 10), kcps, numh, 1, 0) // square oscillator
  a__:a = buzz(sr / (3.14159265 * 10), kcps, numh, 1, 0.5)

  a0:a = tone(a_ - a__, 10)

  a_ = unirand:a(2)           // noise generator
  a_ = a_ - 1

  a_ = pareq(a_, EQn1fa + icps * EQn1fn + kcps * EQn1fo, EQn1l, EQn1q, EQn1m)
  a_ = pareq(a_, EQn2fa + icps * EQn2fn + kcps * EQn2fo, EQn2l, EQn2q, EQn2m)

  a0 = a0 + nsmix * a_

  // EQ

  a0 = pareq(a0, EQ1fa + icps * EQ1fn + kcps * EQ1fo, EQ1l, EQ1q, EQ1m)
  a0 = pareq(a0, EQ2fa + icps * EQ2fn + kcps * EQ2fo, EQ2l, EQ2q, EQ2m)
  a0 = pareq(a0, EQ3fa + icps * EQ3fn + kcps * EQ3fo, EQ3l, EQ3q, EQ3m)
  a0 = pareq(a0, EQ4fa + icps * EQ4fn + kcps * EQ4fo, EQ4l, EQ4q, EQ4m)

  ffr1:k = port(0, btime / ffr1d, ffr1s) // LP filter freq. envelopes
  ffr2:k = port(0, btime / ffr2d, ffr2s)
  ffr3:k = port(0, btime / ffr3d, ffr3s * icps)
  ffr4:k = port(0, btime / ffr4d, ffr4s * icps)

  ffrq:k = ffr1 + ffr2 + ffr3 + ffr4 // kffrq = LP filter frequency

  a0 = butterlp(a0, ffrq)     // LP filter

  a_ = a0 * kamp              // apply envelope

  outall a_ / 39480

endin
</CsInstruments>
<CsScore>
t 0 135.00  // tempo

i 1 0.0000 0.4000 33 120
i 1 1.0100 0.4000 33 112
i 1 2.0100 0.4000 33 124
i 1 3.0050 0.4000 33 112
i 1 4.0000 0.4000 33 116
i 1 5.0100 0.4000 33 112
i 1 6.0100 0.4000 33 120
i 1 6.9900 0.3000 33 120
i 1 7.5000 0.3000 33 116

i 1 8.0000 0.4000 33 120
i 1 9.0100 0.4000 33 112
i 1 10.010 0.4000 33 124
i 1 11.005 0.4000 33 112
i 1 12.000 0.4000 33 116
i 1 13.010 0.4000 33 112
i 1 14.010 0.4000 33 120
i 1 15.005 0.4000 33 112

f 64 0 64 -2
    5500.0   // output volume
    135.0    // tempo
    5.3333   // oscillator start frq. / note freq.
    1.0      // oscillator end frequency / note frq.
    16.0     // osc. freq. envelope speed
    880      // lowpass filter start freq. 1 (Hz)
    128      // lowpass filter freq. 1 decay speed
    0        // lowpass filter start freq. 2 (Hz)
    1        // lowpass filter freq. 2 decay speed
    8        // LP filter start freq. 3 / note frq.
    8        // lowpass filter freq. 3 decay speed
    0        // LP filter start freq. 4 / note frq.
    1        // lowpass filter freq. 4 decay speed
    0.5      // EQ 1 frequency / osc. frequency
    0        // EQ 1 frequency / note frequency
    0        // EQ 1 frequency (Hz)
    0.25     // EQ 1 level
    0.7071   // EQ 1 Q
    1        // EQ 1 mode (0:peak,1:low,2:high)
    0.5      // EQ 2 frequency / osc. frequency
    0        // EQ 2 frequency / note frequency
    0        // EQ 2 frequency (Hz)
    0.25     // EQ 2 level
    0.7071   // EQ 2 Q
    1        // EQ 2 mode (0:peak,1:low,2:high)
    0.5      // EQ 3 frequency / osc. frequency
    0        // EQ 3 frequency / note frequency
    0        // EQ 3 frequency (Hz)
    4        // EQ 3 level
    2.0      // EQ 3 Q
    0        // EQ 3 mode (0:peak,1:low,2:high)
    0        // EQ 4 frequency / osc. frequency
    1.5      // EQ 4 frequency / note frequency
    0        // EQ 4 frequency (Hz)
    2.0      // EQ 4 level
    1.0      // EQ 4 Q
    0        // EQ 4 mode (0:peak,1:low,2:high)
    16.0     // noise mix
    0        // noise EQ 1 frequency / osc. freq.
    16       // noise EQ 1 frequency / note freq.
    0        // noise EQ 1 frequency (Hz)
    0.0625   // noise EQ 1 level
    0.7071   // noise EQ 1 Q
    1        // noise EQ 1 mode (0:peak,1:lo,2:hi)
    0        // noise EQ 2 frequency / osc. freq.
    16       // noise EQ 2 frequency / note freq.
    0        // noise EQ 2 frequency (Hz)
    0.0625   // noise EQ 2 level
    0.7071   // noise EQ 2 Q
    1        // noise EQ 2 mode (0:peak,1:lo,2:hi)

e  // end of score
</CsScore>
</CsoundSynthesizer>
