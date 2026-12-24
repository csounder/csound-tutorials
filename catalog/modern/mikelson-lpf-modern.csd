<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-lpf-modern.csd: A Resonant Filter in One Equation
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 256, 7, 1, 256, -1)

// resonant low-pass filter
// coded: hans mikelson  2/7/97

instr 1  // rezzy synth based on diff eqs
  setksmps 1

  dur:i = p3
  amp:k = linseg:k(0, 0.01 * p3, p4, 0.98 * p3, p4, 0.01 * p3, 0)
  fqc:i = cpspch(p5)
  ires:i = p7 / 1000

  fco:k = linseg:k(0.1 * p6, p3, p6)
  kres:k = ires

  // the difference equation coefficients

  kb:k = 1 / fco / kres
  kk:k = 10000 / fco

  ynm1:a init 0
  ynm2:a init 0
  axn:a = oscil:a(amp, fqc, 3)

  // the difference equation: yn=((b+2k)yn-1 - kyn-2 + xn)/(1+b+k)

  ayn:a = ((kb + 2 * kk) * ynm1 - kk * ynm2 + axn) / (1 + kb + kk)
  ynm2 = ynm1
  ynm1 = ayn
  outall ayn
endin
</CsInstruments>
<CsScore>
// REZZY SAWTOOTH SYNTH
// CODED: HANS MIKELSON 2/7/97
// SAWTOOTH

// SCORE

t 0 300

//  IDUR IAMP IPCH FILTER CUT-OFF RESONANCE
i 1 0    2    .183 7.00   1000    5
i 1 +    1    .183 7.03   1000    10
i 1 .    .    .183 7.05   800     15
i 1 .    .    .183 7.02   1000    20
i 1 .    .    .183 8.00   1200    25
i 1 .    .    .183 7.03   1000    30
i 1 .    .    .183 7.05   500     60
i 1 .    2    .183 7.00   1000    5
i 1 .    1    .183 7.03   1000    10
i 1 .    .    .183 7.05   800     15
i 1 .    .    .183 7.02   1000    20
i 1 .    .    .183 8.00   1200    25
i 1 .    .    .183 7.03   1000    30
i 1 .    .    .183 7.05   500     60
i 1 0    8    .183 5.00   200     30
i 1 +    .    .183 4.10   200     30
i 1 .    .    .183 5.00   1000    100

e
</CsScore>
</CsoundSynthesizer>
