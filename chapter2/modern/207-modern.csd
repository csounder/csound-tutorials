<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 207-modern.csd: Phase-Quadrature Waveshaping
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8193, 10, 1)
Cosine@global:i = ftgen(2, 0, 8193, 9, 1, 1, 90)
// each GEN15 fills two tables, n and n+1; GEN04 then makes a normalizer for each
// the pair in figure 2.34
Pair1@global:i  = ftgen(33, 0, 8193, 15, 1, 1, 1, 0, 1, 180, .8, 45, .6, 270, .5, 90, .4, 225, .2, 135, .1, 315)
Norm1a@global:i = ftgen(35, 0, 4097, 4, 33, 1)
Norm1b@global:i = ftgen(36, 0, 4097, 4, 34, 1)
// even harmonics with no phase shift, odd harmonics with phase shift
Pair2@global:i  = ftgen(43, 0, 8193, 15, 1, 1, 1, 0, 1, 0, 1, 180, 1, 180, 1, 0, 1, 0, 1, 180, 1, 180, 1, 0, 1, 0, 1, 180, 1, 180)
Norm2a@global:i = ftgen(45, 0, 4097, 4, 43, 1)
Norm2b@global:i = ftgen(46, 0, 4097, 4, 44, 1)
// different harmonic strengths and phases
Pair3@global:i  = ftgen(53, 0, 8193, 15, 1, 1, 1, 0, 1, 0, .9, 180, .5, 270, .75, 90, .4, 45, .2, 225, .1, 0)
Norm3a@global:i = ftgen(55, 0, 4097, 4, 53, 1)
Norm3b@global:i = ftgen(56, 0, 4097, 4, 54, 1)
// lower harmonics with no phase shift, upper harmonics with phase shift
Pair4@global:i  = ftgen(63, 0, 8193, 15, 1, 1, 1, 0, 1, 0, .5, 0, .9, 0, .3, 0, .75, 0, .2, 180, .6, 180, .15, 180, .5, 180, .1, 180)
Norm4a@global:i = ftgen(65, 0, 4097, 4, 63, 1)
Norm4b@global:i = ftgen(66, 0, 4097, 4, 64, 1)
// lower harmonics with phase shift, upper harmonics with none
Pair5@global:i  = ftgen(73, 0, 8193, 15, 1, 1, 1, 180, 1, 180, .5, 180, .9, 180, .3, 180, .75, 180, .2, 0, .6, 0, .15, 0, .5, 0, .1, 0)
Norm5a@global:i = ftgen(75, 0, 4097, 4, 73, 1)
Norm5b@global:i = ftgen(76, 0, 4097, 4, 74, 1)

instr 207
  amp:i = p4
  freq:i = cpspch(p5)
  sweep1:i = p6
  sweep2:i = p7
  pair:i = p8                          // first of the four tables in the set

  sweep:k = line(sweep1, p3, sweep2)
  cosine:a = poscil(sweep * 0.5, freq, Cosine)
  sine:a = poscil(sweep, freq, Sine)
  first:a = tablei:a(cosine, pair, 1, 0.5) * tablei:k(sweep, pair + 2, 1)
  second:a = tablei:a(cosine, pair + 1, 1, 0.5) * tablei:k(sweep, pair + 3, 1) * sine
  env:k = expseg(0.00000003, p3 * 0.1, amp, p3 * 0.1, amp * 0.8, p3 * 0.8, 0.00000003)
  outall((first + second) * env)
endin
</CsInstruments>
<CsScore>
// ins  strt  dur  amp   pch   swp1  swp2  set
// the pair in figure 2.34
i 207  0     5    0.6   8.00  0     1     33
i 207  5     5    0.57  8.00  1     0     33
// even harmonics with no phase shift, odd harmonics with phase shift
i 207  10    5    0.6   8.00  0     1     43
i 207  15    5    0.6   8.00  1     0     43
// different harmonic strengths and phases
i 207  20    5    0.6   8.00  0     1     53
i 207  25    5    0.51  8.00  1     0     53
// lower harmonics with no phase shift, upper harmonics with phase shift
i 207  30    5    0.6   8.00  0     1     63
i 207  35    5    0.6   8.00  1     0     63
// lower harmonics with phase shift, upper harmonics with none
i 207  40    5    0.6   8.00  0     1     73
i 207  45    5    0.57  8.00  1     0     73
</CsScore>
</CsoundSynthesizer>
