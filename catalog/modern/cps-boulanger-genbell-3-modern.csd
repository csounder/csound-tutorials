<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-boulanger-genbell-3-modern.csd: Generative Bell 3
// Richard Boulanger. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// based on the manual example shows "delayk" for fm index and
// a second "delayk" for panning

gaL@global:a init 0
gaR@global:a init 0

gsin@global:i = ftgen(0, 0, 2^10, 10, 1)
instr 1

  env1:k = transeg:k(0, 0.02, 0, 1, 3.98, -6, 0)  // envelope
  env2:k = delayk(env1, 2)                        // delayed by two seconds
  indx:k = expon:k(5, p3, 1)                      // fm index decreasing over p3
  sig:a = foscili(0.1 + rnd(0.3), 5 + rnd(800), 1, 11 / 4, indx, gsin)
  pan1:k = linseg:k(0, 4, 1)                      // panning for first sound
  kpan2:k = linseg:k(1, 4, 0)                     // panning for second sound ...
  kpan2 = delayk(kpan2, 2)                        // delayed by two seconds
  a1:a = sig * env1
  a2:a = sig * env2

  aL1:a, aR1:a pan2 a1, pan1
  aL2:a, aR2:a pan2 a2, kpan2

  outs (aL1 + aL2) * 0.84, (aR1 + aR2) * 0.84

  gaL += a1 * 0.7
  gaR += a1 * 0.7
endin

instr verb
  denorm gaL, gaR
  aL:a, aR:a reverbsc gaL, gaR, 0.95, sr / 2
  outs aL * 0.84, aR * 0.84
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i "verb" 0       59.98
i 1      0.0000  0.4681
i 1      0.4681  5.0885
i 1      5.5566  0.1015
i 1      5.6582  0.4939
i 1      6.1521  1.9970
i 1      8.1490  4.1184
i 1      12.2675 2.7221
i 1      14.9896 0.1885
i 1      15.1781 1.1925
i 1      16.3706 1.4260
i 1      17.7966 1.0602
i 1      18.8568 3.0181
i 1      21.8748 1.8278
i 1      23.7026 4.3168
i 1      28.0194 3.0546
i 1      31.0739 1.1052
i 1      32.1792 4.9989
i 1      37.1781 1.3976
i 1      38.5756 1.5632
i 1      40.1388 1.2797
i 1      41.4185 3.8530
i 1      45.2716 4.3139
i 1      49.5855 2.4791
i 1      52.0646 1.9188
</CsScore>
</CsoundSynthesizer>
