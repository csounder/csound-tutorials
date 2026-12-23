<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 511c-modern.csd: Phase Music
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 4096, 10, 1)  // sine
Hollow@global:i = ftgen(2, 0, 4096, 10, 10, 0, 5, 0, 1)  // harmonics 1, 3 and 5

instr 511
  amp:i = p4
  freq:i = cpspch(p5)

  env:k = linen(amp, p3 * 0.01, p3, p3 * 0.1)
  outall(oscil(env, freq, Hollow))
endin

instr 512
  amp:i = p4
  freq:i = cpspch(p5)

  env:k = linen(amp, p3 * 0.01, p3, p3 * 0.1)
  index:k = expon(13, p3, 1)
  outall(foscil(env, freq, 1, 1, index, Sine))
endin
</CsInstruments>
<CsScore>
// ins  strt  dur  amp   pch
i 512  0     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  2     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  4     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  6     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  8     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  10    .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  12    .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  14    .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
b 0
v 1.5
i 512  0     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  2     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  4     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  6     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  8     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  10    .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  12    .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
b 0
v 2.5
i 512  0     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  2     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
i 512  4     .5   0.12  8.07
i 512  +     .    0.15  8.09
i 512  +     .    0.18  8.07
i 512  +     .    0.21  8.05
i 511  6     .5   0.27  8.04
i 511  +     .    0.27  8.02
i 511  +     .    0.24  8.00
i 511  +     .    0.24  8.04
</CsScore>
</CsoundSynthesizer>
