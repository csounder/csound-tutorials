<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-seidel-law-of-octaves-modern.csd: Law of Octaves
// Dave Seidel. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// global send channels

gaL@global:a init 0
gaR@global:a init 0

// function tables for waveforms

gTblSz@global:i = 1048576

// sine wave
gFn1@global:i = ftgen(1, 0, gTblSz, 10, 1)

// "Fibonacci" wave (Mt. Meru A)
gFn2@global:i = ftgen(2, 0, gTblSz, 9, 1, 1, 0, 2, 0.5, 0, 3, 0.3333, 0, 5, 0.2, 0, 8, 0.125, 0, 13, 0.0769, 0, 21, 0.0476, 0) // , 34,.0294,0, 55,.0182,0, 89,.0112,0 144,.0069,0

// panning (from Steven Yi), modified to use k-rate input

opcode yipank(kpan:k, sig:a):(a, a)
  kpan = kpan * 3.14159265359 * 0.5
  panl:k = sqrt(2) / 2 * (cos(kpan) + sin(kpan))
  panr:k = sqrt(2) / 2 * (cos(kpan) - sin(kpan))
  xout sig * panl, sig * panr
endop

// antialiasing (and other filtering)

opcode antialias(in1:a, in2:a):(a, a)
  out1:a = butterlp(in1, sr / 2) // left channel low-pass (antialias)
  out1 = butterhp(out1, 20)      // left channel high-pass
  out2:a = butterlp(in2, sr / 2) // left channel low-pass (antialias)
  out2 = butterhp(out2, 20)      // left channel high-pass
  xout out1, out2
endop

// compute frequencies of combination tones

opcode kGetCombinations(pch1:k, pch2:k):(k, k, k, k, k)
  kdiff:k = abs(pch2 - pch1)     // first order difference
  diff2:k = abs((2 * pch2) - pch1) // second order difference
  diff3:k = abs((3 * pch2) - (2 * pch1)) // third order difference
  ksum:k = pch1 + pch2           // first order summation
  sum2:k = (2 * pch1) + pch2     // second order summation
  xout kdiff, diff2, diff3, ksum, sum2
endop

// global output instrument with reverb and other stuff

instr 1
  fblvl:i = p4                   // feedback level
  fco:i = p5                     // cut-off frequency [0..israte/2]
  ipv:i = p6                     // pitch variation [0..10]
  lvl:i = p7                     // amount of reverb in output (1 == equal with dry)
  aL:a, aR:a reverbsc gaL, gaR, fblvl, fco, sr / 1.5, ipv, 0
  a1:a, a2:a antialias aL, aR
  outs ((a1 * lvl) + gaL) / 32768, ((a2 * lvl) + gaR) / 32768
  gaL = 0
  gaR = 0
endin

// combination tone chord organ (gliding)

instr 3

  dur:i = p3                     // duration
  amp:i = p4 / 7                 // amplitude
  ifn:i = p5                     // function table number (waveform) for primary tone
  fn2:i = p6                     // function table number (waveform) for derived tones
  ipch1:i = p7                   // primary pitch (as a frequency)
  mmm:i = p8                     // numerator of intial dyad
  nnn:i = p9                     // denominator of initial dyad
  mm2:i = p10                    // numerator of eventual dyad
  nn2:i = p11                    // denominator of eventual dyad
  pan1:i = p12                   // pan starting point
  ipan2:i = p13                  // pan ending point
  grise:i = p14                  // glide/pan envelope rise
  gfall:i = p15                  // glide/pan ebvelope fall

  kpch1:k = ipch1                // primary pitch
  pch2a:i = ipch1 * (mmm / nnn)  // secondary starting pitch (primary * ratio)
  pch2b:i = ipch1 * (mm2 / nn2)  // secondary ending pitch (primary * ratio)

  // prints  "\\n%d:%d (%f) -> %d:%d (%f)\\n", immm, innn, ipch2a, imm2, inn2, ipch2b

  // glide envelope
  pch2:k = linseg:k(pch2a, grise, pch2a, dur - (grise + gfall), pch2b, gfall, pch2b)

  // continuous derivation of combination tones (one fixed pitch, one gliding pitch)
  kdiff:k, kdiff2:k, kdiff3:k, ksum:k, ksum2:k kGetCombinations kpch1, pch2

  // amplitude envelope
  ke:k = linen:k(amp, 5, dur, 0.3)

  // generate the tones...
  sig1:a = poscil3:a(ke, kpch1, ifn)
  sig2:a = poscil3:a(ke, pch2, fn2)
  adiff:a = poscil3:a(ke, kdiff, fn2)
  adiff2:a = poscil3:a(ke, kdiff2, fn2)
  adiff3:a = poscil3:a(ke, kdiff3, fn2)
  asum:a = poscil3:a(ke, ksum, fn2)
  asum2:a = poscil3:a(ke, ksum2, fn2)

  // ...and combine them
  aout:a = sum:a(sig1, sig2, adiff, adiff2, adiff3, asum, asum2)

  // pan envelope
  kpan:k = linseg:k(pan1, grise, pan1, dur - (grise + gfall), ipan2, gfall, ipan2)
  // printks  "[%1.5f - %1.5f - %1.5f]\\n", 1, k(ipan1), kpan, k(ipan2)

  // output
  Left:a, Right:a yipank kpan, aout
  gaL = gaL + Left
  gaR = gaR + Right

endin

// combination tone chord organ (gliding on both pitches)

instr 31

  dur:i = p3                     // duration
  amp:i = p4 / 7                 // amplitude
  ifn:i = p5                     // function table number (waveform) for primary tone
  fn2:i = p6                     // function table number (waveform) for derived tones
  ipch1:i = p7                   // primary pitch (as a frequency)
  mmm:i = p8                     // numerator of initial dyad
  nnn:i = p9                     // denominator of initial dyad
  mm2:i = p10                    // numerator of first eventual dyad
  nn2:i = p11                    // denominator of first eventual dyad
  mm3:i = p12                    // numerator of second eventual dyad
  nn3:i = p13                    // denominator of second eventual dyad
  pan1:i = p14                   // pan starting point
  ipan2:i = p15                  // pan ending point
  grise:i = p16                  // glide/pan envelope rise
  gfall:i = p17                  // glide/pan ebvelope fall

  pch2a:i = ipch1 * (mmm / nnn)  // first starting pitch (primary * ratio)
  pch2b:i = ipch1 * (mm2 / nn2)  // first ending pitch (primary * ratio)

  pch3a:i = pch2a                // second starting pitch (primary * ratio) - same as first starting pitch
  pch3b:i = ipch1 * (mm3 / nn3)  // second ending pitch (primary * ratio)

  // prints  "\\n%d:%d <- %d:%d -> %d:%d\\n", imm3, inn3, immm, innn, imm2, inn2

  // glide envelopes
  kpch1:k = linseg:k(pch2a, grise, pch2a, dur - (grise + gfall), pch2b, gfall, pch2b)
  pch2:k = linseg:k(pch3a, grise, pch3a, dur - (grise + gfall), pch3b, gfall, pch3b)

  // continuous derivation of combination tones (two gliding pitches
  kdiff:k, kdiff2:k, kdiff3:k, ksum:k, ksum2:k kGetCombinations kpch1, pch2

  // amplitude envelope
  ke:k = linen:k(amp, 5, dur, 0.3)

  // generate the tones...
  sig1:a = poscil3:a(ke, kpch1, ifn)
  sig2:a = poscil3:a(ke, pch2, fn2)
  adiff:a = poscil3:a(ke, kdiff, fn2)
  adiff2:a = poscil3:a(ke, kdiff2, fn2)
  adiff3:a = poscil3:a(ke, kdiff3, fn2)
  asum:a = poscil3:a(ke, ksum, fn2)
  asum2:a = poscil3:a(ke, ksum2, fn2)

  // ...and combine them
  aout:a = sum:a(sig1, sig2, adiff, adiff2, adiff3, asum, asum2)

  // pan envelope
  kpan:k = linseg:k(pan1, grise, pan1, dur - (grise + gfall), ipan2, gfall, ipan2)
  // printks  "[%1.5f - %1.5f - %1.5f]\\n", 1, k(ipan1), kpan, k(ipan2)

  // output
  Left:a, Right:a yipank kpan, aout
  gaL = gaL + Left
  gaR = gaR + Right

endin
</CsInstruments>
<CsScore>
// macros

// 60Hz base pitch

// second base pitch, perfect fourth above base pitch

// base pitch in specified octave

// same for second base pitch

// duration of piece (seconds)

// events

// output & post-processing (reverb, filtering)
i 1 0 543 0.84 15360 0.2 0.65

// gliders based on 1/1 in higher octave, panning from center to right
i 3  0 540 7400 2 1 120 3 2 2 1 0 1.0 7 4
i 3  . .   .    . . 120 3 2 1 1 0 1.0 7 4
i 31 0 540 7400 2 2 120 3 2 1 1 2 1   0 1.0 7 4

// gliders based on 4/3, panning from center to left
i 3  0 540 7400 2 1 80 3 2 2 1 0 -1.0 7 4
i 3  . .   .    . . 80 3 2 1 1 0 -1.0 7 4
i 31 0 540 7400 2 2 80 3 2 1 1 2 1    0 -1.0 7 4

e
</CsScore>
</CsoundSynthesizer>
