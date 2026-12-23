<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 602-modern.csd: Two Formants, with a Higher Q
// Stephen David Beck. From The Csound Book, chapter 6. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i        = ftgen(1, 0, 8192, 10, 1)  // sine
TenPartials@global:i = ftgen(2, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // ten equal harmonics

instr 602                                    // parallel bandpass filter
  amp:i = p4
  freq:i = cpspch(p5)
  table:i = p6
  center1:i = 200
  q1:i = 15
  center2:i = 550
  q2:i = 10

  env:k = linen(amp, p3 * 0.1, p3, p3 * 0.1)
  source:a = oscil(env, freq, table)
  formant1:a = reson(source, center1, center1 / q1)   // bandwidth = center / Q
  formant2:a = reson(source, center2, center2 / q2)
  outall(balance(formant1 + formant2, source))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  pch    fun
i 602  0     .3   .6   6.00   2
i 602  +     .    .    6.02   .
i 602  +     .    .    6.04   .
i 602  +     .    .    6.05   .
i 602  +     .    .    6.07   .
i 602  +     .    .    6.09   .
i 602  +     .    .    6.11   .
i 602  +     .    .    7.00   .
i 602  +     .    .    7.02   .
i 602  +     .    .    7.04   .
i 602  +     .    .    7.05   .
i 602  +     .    .    7.07   .
i 602  +     .    .    7.09   .
i 602  +     .    .    7.11   .
i 602  +     .    .    8.00   .
i 602  +     .    .    8.02   .
i 602  +     .    .    8.04   .
i 602  +     .    .    8.05   .
i 602  +     .    .    8.07   .
i 602  +     .    .    8.09   .
i 602  +     .    .    8.11   .
i 602  +     .    .    9.00   .
i 602  +     .    .    9.02   .
i 602  +     .    .    9.04   .
i 602  +     .    .    9.05   .
i 602  +     .    .    9.07   .
i 602  +     .    .    9.09   .
i 602  +     .    .    9.11   .
i 602  +     .    .    10.00  .
</CsScore>
</CsoundSynthesizer>
