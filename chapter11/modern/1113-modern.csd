<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1113-modern.csd: A Brass Fanfare by Waveshaping
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine wave
Brass@global:i    = ftgen(2, 0, 8192, 13, 0.5, 1, 0, 1, .7, .8, .3, .1, .8, .9, 1, 1)  // waveshaper, from Chebyshev polynomials
ShortEnv@global:i = ftgen(3, 0, 512, 7, 0, 96, 1, 96, .8, 96, .84, 96, 0.77, 32, 0.6, 96, 0)  // index for short sounds
LongEnv@global:i  = ftgen(4, 0, 512, 7, 0, 32, 1, 32, .8, 64, .9, 128, 0.6, 128, 0.4, 100, 0.25, 28, 0)  // index for long sounds

instr 1113
  amp:i = p4
  freq:i = cpspch(p5)
  oscTable:i = p6
  shapeTable:i = p7
  envTable:i = p8

  index:k = oscil1i(0, 1, p3, envTable)      // envelope and distortion index
  glide:k = line(1.01 * freq, p3, 0.99 * freq)

  steady:a = poscil(0.5, freq, oscTable)
  beating:a = poscil(0.5, glide, oscTable)
  shaped1:a = tablei(index * steady, shapeTable, 1, 0.5)
  shaped2:a = tablei(index * beating, shapeTable, 1, 0.5)

  outall(index * amp * (0.8 * shaped1 + 0.2 * shaped2))
endin
</CsInstruments>
<CsScore>
// first phrase: upper part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.825  0.15   8.00  1     2     3
i 1113  +      0.125  >      8.05  .     .     .
i 1113  1      .      0.195  8.10  .     .     .
i 1113  1.125  3.5    0.165  8.05  .     .     4

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.825  0.15   7.10  1     2     3
i 1113  +      0.125  >      7.11  .     .     .
i 1113  1      .      0.195  7.11  .     .     .
i 1113  1.125  3.5    0.165  7.11  .     .     4
s
// second phrase
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.825  0.15   8.00  1     2     3
i 1113  +      0.125  >      8.05  .     .     .
i 1113  1.5    .      >      8.10  .     .     .
i 1113  1.625  4      0.285  9.01  .     .     4

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.825  0.15   7.10  1     2     3
i 1113  +      0.125  >      8.02  .     .     .
i 1113  1.5    .      >      8.01  .     .     .
i 1113  1.625  2      0.285  8.03  .     .     3
i 1113  +      .      0.21   8.02  .     .     4
s
// third phrase
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.125  0.297  8.05  1     2     3
i 1113  0.677  .      >      8.10  .     .     .
i 1113  0.84   1.3    0.315  9.01  .     .     .

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.5    0.125  0.297  8.03  1     2     3
i 1113  0.677  .      >      8.07  .     .     .
i 1113  0.84   1.3    0.315  8.05  .     .     .
s
// fourth phrase
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.1    0.1    0.33   8.05  1     2     3
i 1113  0.225  .      >      8.07  .     .     .
i 1113  0.35   2.43   0.39   9.01  .     .     4

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.1    0.1    0.39   8.04  1     2     3
i 1113  0.225  .      >      8.02  .     .     .
i 1113  0.35   2.43   0.39   8.04  .     .     4
s
// fifth phrase
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.12   0.12   0.39   9.07  1     2     3
i 1113  0.286  .      0.39   9.02  .     .     .
i 1113  0.452  .      0.39   8.11  .     .     .
i 1113  0.619  3.35   0.39   8.03  .     .     4

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0.12   0.12   0.42   7.05  1     2     3
i 1113  0.286  .      0.39   7.10  .     .     .
i 1113  0.452  .      0.39   8.01  .     .     .
i 1113  0.619  1.5    0.39   8.02  .     .     3
i 1113  +      1.85   0.345  8.01  .     .     4
s
// sixth phrase
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.85   0.15   8.03  1     2     3
i 1113  0.92   0.1    >      .     .     .     .
i 1113  1.045  5.5    0.18   8.08  .     .     4

// lower part
//ins   strt   dur    amp    pch   ofun  wfun  efun
i 1113  0      0.85   0.15   8.00  1     2     3
i 1113  0.92   0.1    >      7.11  .     .     .
i 1113  1.045  5.5    0.18   7.09  .     .     4
</CsScore>
</CsoundSynthesizer>
