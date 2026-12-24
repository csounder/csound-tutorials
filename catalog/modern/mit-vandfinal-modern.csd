<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-vandfinal-modern.csd: Bells and Voices
// Van Duyne. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab12@global:i = ftgen(12, 0, 1025, 5, 1, 1025, .004)
Tab13@global:i = ftgen(13, 0, 4097, 8, 0, 800, .4, 400, .26, 1200, .75, 400, .5, 1200, .95, 97, 1)
Tab14@global:i = ftgen(14, 0, 1025, 5, .004, 1025, 1)
Tab51@global:i = ftgen(51, 0, 513, -8, 200, 257, 800, 256, 200)
Tab52@global:i = ftgen(52, 0, 513, -8, 50, 257, 150, 256, 50)
Tab53@global:i = ftgen(53, 0, 513, -8, 700, 257, 1300, 256, 2200)
Tab54@global:i = ftgen(54, 0, 513, -8, 70, 257, 150, 256, 100)
Tab55@global:i = ftgen(55, 0, 513, -8, 2200, 257, 2500, 256, 3000)
Tab56@global:i = ftgen(56, 0, 513, -8, 150, 257, 200, 256, 150)
Tab57@global:i = ftgen(57, 0, 513, -8, 3500, 257, 3500, 256, 3700)
Tab58@global:i = ftgen(58, 0, 513, -8, 150, 257, 300, 256, 150)

gi72@global:i = exp((1 / 72) * log(2))

instr 1

  dur:i = p3
  pch1:i = cpspch(p5 - 1 + 0.12 + p6 * 0.00166667)
  pch2:i = cpspch(p5 - 1 + 0.12 + p7 * 0.00166667)
  tmb1:i = p8
  tmb2:i = p9
  amp1:i = p10
  amp2:i = p11
  vrate:i = 4.6

  amp:k = linseg:k(0, 0.1, amp1, dur - 0.2, amp2, 0.1, 0)
  cps:k = linseg:k(pch1, dur / 3, pch1, dur / 3, pch2, dur / 3, pch2)
  krnd:k = randi:k(1, 10)
  vib:k = oscil:k(cps / (75 + 10 * krnd), vrate + krnd, 1)
  k1:k = linseg:k(tmb1, dur / 3, tmb1, dur / 3, tmb2, dur / 3, tmb2)
  tmb:k = k1 + krnd / 30
  cf1:k = table:k(tmb, 51, 1)
  bw1:k = table:k(tmb, 52, 1)
  cf2:k = table:k(tmb, 53, 1)
  bw2:k = table:k(tmb, 54, 1)
  cf3:k = table:k(tmb, 55, 1)
  bw3:k = table:k(tmb, 56, 1)
  cf4:k = table:k(tmb, 57, 1)
  bw4:k = table:k(tmb, 58, 1)
  a1:a = buzz(amp, cps + vib, int(sr / (2 * (cps + vib))), 1)
  a2:a = reson(a1, cf1, bw1)
  a2 = reson(a2, cf2, bw2)
  a2 = reson(a2, cf3, bw3)
  a2 = reson(a2, cf4, bw4)
  a2 = reson(a2, 4600, 50)
  sig:a = balance(a2, a1)
  outall sig
endin

// BELL SOUND- USES fn 1,12,14
// p6 amp, p7 imax, p8 fm/fc
instr 2

  dur:i = p3
  iamp:i = p6
  imax:i = p7
  ifc:i = cpspch(p5)
  ifm:i = ifc * p8
  rise:i = 0.02
  dec:i = 0.1
  atss:i = -0.2
  xmod:i = -0.2

  kamp:k = envlpx:k(iamp, rise, dur, dec, 14, atss, 0.01, xmod)
  ival:k = oscil1i(0, imax, 30, 12)  // 30 sec. timb. env.
  fmvib:k = randi:k(ifm / 200, 3)
  a1:a = oscili:a((ifm + fmvib) * ival, ifm + fmvib, 1, 0)
  a2:a = oscili:a(kamp, ifc + a1, 1, 0)
  outall a2
endin
</CsInstruments>
<CsScore>
// CF AND BW FOR 4-POLE RESON COMBO

//   pch  timb amp
i 1 0  3   0 7.00 -1 -1 .2  .2  .879 .879
i 1 .2 2   . 7.00 -2 -3 .25 .25 .879 .879
i 1 .3 4   . 6.00 3  -1 .1  .15 .703 .725
i 1 3  2   . 8.01 3  -3 .3  .2  .725 .549
i 1 1  6.3 . 7.11 3  -5 .5  .4  .769 .483

// fc amp Imax
i 2 0    4   0 8.02    .33 8   1.414
i 2 2.1  2   . 8.015   .   5   .
i 2 4.22 1.7 . 7.10333 .   10  .
i 2 1.5  6   . 7.09    .   2.1 .
i 2 1.9  1.5 . 7.095   .   1   .
e
</CsScore>
</CsoundSynthesizer>
