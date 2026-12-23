<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 301-modern.csd: Two Instruments and a Global Reverb
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
OddHarmonics@global:i = ftgen(1, 0, 8192, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)  // odd harmonics, all equal
Bright@global:i       = ftgen(2, 0, 8192, 10, 1, 1, 0, 0, 1)  // harmonics 1, 2 and 5

Reverb@global:a = init(0)

instr 301
  env:k = expon(0.24, p3, 0.0000003)
  sig:a = oscil(env, cpspch(p4), OddHarmonics)
  outch(1, sig)
  Reverb += sig * 0.45                       // reverb send
endin

instr 302
  freq:i = cpspch(p4)
  wobble:k = gauss(freq * 2 * sqrt(10 / ksmps))   // same roughness at any ksmps
  env:k = linen(1, p3 * 0.8, p3, p3 * 0.1)
  steady:a = oscil(0.24, freq, Bright)
  rough:a = oscil(0.15, freq + wobble, Bright)
  sig:a = (steady + rough) * env
  outch(2, sig)
  Reverb += sig * 0.2
endin

instr 399
  time:i = 11.6 * p4
  wet:a = nreverb(Reverb, time, 0.4)
  outch(1, wet, 2, wet)
  Reverb = 0
endin
</CsInstruments>
<CsScore>
// the reverb plays throughout
//ins  strt  dur  rvb
i 399  0     42   1

// the first part, written out in full
//ins  strt  dur  pch
i 301  0.0   0.5  8.05
i 301  0.5   1.5  8.07
i 301  2.0   1.0  8.07
i 301  3.0   0.5  8.07
i 301  3.5   0.5  8.09
i 301  4.0   0.5  8.11
i 301  4.5   1.5  9.00
i 301  18.0  1.0  8.06
i 301  18.0  1.0  8.09
i 301  19.0  1.0  8.07
i 301  19.0  1.0  8.04
i 301  20.0  1.0  8.05

// then the second part, which starts back at beat 1
//ins  strt  dur  pch
i 302  1.0   0.5  7.00
i 302  1.5   0.5  7.02
i 302  2.0   0.5  7.04
i 302  2.5   0.5  7.05
i 302  3.0   2.0  7.05
i 302  5.0   0.5  7.05
i 302  5.5   0.5  7.07
i 302  18.0  1.0  8.00
i 302  18.0  1.0  8.04
i 302  19.0  1.0  7.11
i 302  20.0  1.0  8.00
i 302  20.0  1.0  7.08
t 0 120 10 100 20 120
</CsScore>
</CsoundSynthesizer>
