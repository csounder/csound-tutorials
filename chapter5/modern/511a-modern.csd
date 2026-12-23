<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 511a-modern.csd: A Canon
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
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
b 1.05
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
s
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
b 1.25
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
b 1.5
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
b 1.75
i 511  0     .5   0.29  8.00
i 511  +     .    0.261 8.02
i 511  +     .    0.232 8.04
i 511  +     .    0.203 8.00
i 512  2     .5   0.174 8.07
i 512  +     .    0.203 8.09
i 512  +     .    0.232 8.07
i 512  +     .    0.261 8.05
</CsScore>
</CsoundSynthesizer>
