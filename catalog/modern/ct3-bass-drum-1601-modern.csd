<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-bass-drum-1601-modern.csd: Bass Drum 16-01
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 10, 1)

// bd16_01.orc

seed 0

instr 1

  mkey:i = p4      // get note parameters from score file
  mvel:i = p5

  icps:i = 440.0 * exp(log(2.0) * (mkey - 69.0) / 12.0)
  iamp:i = 0.0039 + mvel * mvel / 16192

  vol:i = 5500     // output volume
  bpm:i = 135      // tempo

  frqs:i = 5.3333  // osc. start frq. / note freq.
  frqe:i = 1.0     // osc. end freq. / note frq.
  frqd:i = 16      // osc. freq. envelope speed

  ffr1s:i = 880    // LP filter start freq. 1 (HZ)
  ffr1d:i = 128    // LP filter frq. 1 decay speed
  ffr2s:i = 0      // LP filter start freq. 2 (HZ)
  ffr2d:i = 1      // LP filter frq. 2 decay speed
  ffr3s:i = 8      // LP filter start freq. 3 / note frq.
  ffr3d:i = 8      // lowpass filter freq. 3 decay speed
  ffr4s:i = 0      // LP filter start freq. 4 / note frq.
  ffr4d:i = 1      // lowpass filter freq. 4 decay speed

  EQ1fo:i = 0.5    // EQ 1 frequency / osc. freq.
  EQ1fn:i = 0      // EQ 1 frequency / note freq.
  EQ1fa:i = 0      // EQ 1 frequency (HZ)
  EQ1l:i = 0.25    // EQ 1 level
  EQ1q:i = 0.7071  // EQ 1 Q
  EQ1m:i = 1       // EQ 1 mode (0:peak,1:lo,2:hi)

  EQ2fo:i = 0.5    // EQ 2 frequency / osc. freq.
  EQ2fn:i = 0      // EQ 2 frequency / note freq.
  EQ2fa:i = 0      // EQ 2 frequency (HZ)
  EQ2l:i = 0.25    // EQ 2 level
  EQ2q:i = 0.7071  // EQ 2 Q
  EQ2m:i = 1       // EQ 2 mode (0:peak,1:lo,2:hi)

  EQ3fo:i = 0.5    // EQ 3 frequency / osc. freq.
  EQ3fn:i = 0      // EQ 3 frequency / note freq.
  EQ3fa:i = 0      // EQ 3 frequency (HZ)
  EQ3l:i = 4       // EQ 3 level
  EQ3q:i = 2.0     // EQ 3 Q
  EQ3m:i = 0       // EQ 3 mode (0:peak,1:lo,2:hi)

  EQ4fo:i = 0      // EQ 4 frequency / osc. freq.
  EQ4fn:i = 1.5    // EQ 4 frequency / note freq.
  EQ4fa:i = 0      // EQ 4 frequency (Hz)
  EQ4l:i = 2.0     // EQ 4 level
  EQ4q:i = 1.0     // EQ 4 Q
  EQ4m:i = 0       // EQ 4 mode (0:peak,1:lo,2:hi)

  nsmix:i = 16     // noise mix

  EQn1fo:i = 0     // noise EQ 1 frequency / osc. freq.
  EQn1fn:i = 1     // noise EQ 1 frequency / note freq.
  EQn1fa:i = 0     // noise EQ 1 frequency (HZ)
  EQn1l:i = 0.0625 // noise EQ 1 level
  EQn1q:i = 0.7071 // noise EQ 1 q
  EQn1m:i = 1      // noise EQ 1 mode (0:peak,1:lo,2:hi)

  EQn2fo:i = 0     // noise EQ 2 frequency / osc. freq.
  EQn2fn:i = 16    // noise EQ 2 frequency / note freq.
  EQn2fa:i = 0     // noise EQ 2 frequency (HZ)
  EQn2l:i = 0.0625 // noise EQ 2 level
  EQn2q:i = 0.7071 // noise EQ 2 q
  EQn2m:i = 1      // noise EQ 2 mode (0:peak,1:lo,2:hi)

  p3 = p3 + 0.15   // increase note length

  btime:i = 60 / bpm

  // amp. envelope

  kamp:k = linseg:k(1, p3 - 0.15, 1, 0.05, 0, 0.1, 0)
  kamp = kamp * iamp * vol

  // kcps        =         osc. frequency, knumh = num. of harmonics

  kcps:k = port(frqe * icps, btime / frqd, frqs * icps)
  numh:k = sr / (2 * kcps)

  // oscillator

  a_:a = buzz(sr / (3.14159265 * 10), kcps, numh, 1, 0)
  a__:a = buzz(sr / (3.14159265 * 10), kcps, numh, 1, 0.5)

  a0:a = tone(a_ - a__, 10)

  a_ = unirand:a(2) // noise generator
  a_ = a_ - 1

  a_ = pareq(a_, EQn1fa + icps * EQn1fn + kcps * EQn1fo, EQn1l, EQn1q, EQn1m)
  a_ = pareq(a_, EQn2fa + icps * EQn2fn + kcps * EQn2fo, EQn2l, EQn2q, EQn2m)

  a0 = a0 + nsmix * a_

  // EQ

  a0 = pareq(a0, EQ1fa + icps * EQ1fn + kcps * EQ1fo, EQ1l, EQ1q, EQ1m)
  a0 = pareq(a0, EQ2fa + icps * EQ2fn + kcps * EQ2fo, EQ2l, EQ2q, EQ2m)
  a0 = pareq(a0, EQ3fa + icps * EQ3fn + kcps * EQ3fo, EQ3l, EQ3q, EQ3m)
  a0 = pareq(a0, EQ4fa + icps * EQ4fn + kcps * EQ4fo, EQ4l, EQ4q, EQ4m)

  // filter freq. envelopes

  ffr1:k = port(0, btime / ffr1d, ffr1s)
  ffr2:k = port(0, btime / ffr2d, ffr2s)
  ffr3:k = port(0, btime / ffr3d, ffr3s * icps)
  ffr4:k = port(0, btime / ffr4d, ffr4s * icps)

  // kffrq = LP filter frequency

  ffrq:k = ffr1 + ffr2 + ffr3 + ffr4

  a0 = butterlp(a0, ffrq) // LP filter

  a_ = a0 * kamp

  outall a_ / 36818

endin
</CsInstruments>
<CsScore>
// bd16_01.sco

t 0 135.00  // TEMPO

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

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
