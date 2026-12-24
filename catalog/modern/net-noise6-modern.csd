<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-noise6-modern.csd: White, Brown and Pink Melodies
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 10, 6, 2, 5, 2, 4, 2, 3, 2, 3, 2, 3, 1, 2, 1)
Tab2@global:i = ftgen(2, 0, 1024, 9, 1, 5, 45, 2, 4, 302, 3, 1, 73, 4, 4, 223, 5, 1, 34, 6, 3, 157)
Tab3@global:i = ftgen(3, 0, 32, -2, 90, 88, 86, 84, 82, 80, 78)
Tab4@global:i = ftgen(4, 0, 32, -2, 7.00, 7.09, 7.05, 7.02, 7.00, 7.07)
Tab5@global:i = ftgen(5, 0, 32, -2, 6.04, 6.05, 6.02, 6.07, 6.05, 6.04)
Tab6@global:i = ftgen(6, 0, 32, -2, 2000, 500, 20, 0.05)
Tab7@global:i = ftgen(7, 0, 32, -2, 4000, 3000, 2000, 1000)
Tab8@global:i = ftgen(8, 0, 32, -2, 140, 130, 120, 100)

// Casti, John L. "Complexification: Explaining a Paradoxical
// World Through The Science Of Surprise",
// New York, HarperCollins, 1994.
// from "White, Brown and Pink Music" pp. 245-249 "A fractal process, on the other ;hand, has no characteristic frequency or scale, and its frequencies form what's ;called an inverse power spectrum."

// Here is an instrument utilizing tables that offer a variety of percussive 1/f ;accompaniment to Casti's "White Music." Casti's notated score is on page 247 of ;'Complexification.'

// orkie

instr 1

  i1:i = p4 / 2

  k1:k = phasor:k(0.9)
  k2:k = phasor:k(1.33)
  i2:i = table:i(p5, 3)
  kp1:k = table:k(k1 * 6, 4)
  kp2:k = table:k(k2 * 6, 5)
  ip3:i = table:i(p6, 6)
  ip4:i = table:i(p7, 7)
  ip5:i = table:i(p8, 8)
  sweep:k = line:k(ip4, p3, ip5)
  vib:k = oscil:k(2.75, cpspch(p4), 1)
  amp:k = linen:k(ampdb(i2), p3 * 0.1, p3, p3 * 0.9)
  sing1:a = oscil:a(amp / 4, cpspch(p4), 2)
  sing2:a = oscil:a(amp / 4, cpspch(p4) + vib, 1)
  bari:a = oscil:a(amp / 4, cpspch(kp1) + vib, 1)
  bass:a = oscil:a(amp / 4, cpspch(kp2), 2)
  a1:a = sing1 + bari + sing2 + bass
  sig:a = rand:a(10000)
  filt:a = reson(sig, sweep, ip3)
  rampsig:a = 0.05 * filt
  fin:a = balance(rampsig, a1)
  outs (a1 + fin) / 32768, (a1 + fin) / 32768
endin
</CsInstruments>
<CsScore>
// sco

t 0 185
// "White Music" (c) 1994 by John L. Casti, The Santa Fe Institute. ;in on off pch v b s n
i 1 0    2  8.04 6 3 2 1
i 1 2    1  9.05 6 3 2 1
i 1 3    .5 8.05 6 0 3 0
i 1 3.5  4  8.05 6 3 2 1
i 1 7.5  1  9.02 6 3 2 1
i 1 8.5  1  9.04 6 3 2 1
i 1 9.5  .5 8.11 5 0 1 2
i 1 10   2  9.00 4 3 2 1
i 1 12   2  9.02 6 3 2 1
i 1 14   1  9.07 5 3 2 1
i 1 15   .5 8.05 6 0 2 2
i 1 16   .5 9.00 5 0 2 3
i 1 16.5 1  9.00 4 3 2 1
i 1 17.5 1  9.00 3 3 2 1
i 1 18.5 .5 8.07 6 0 3 2
i 1 19   4  8.05 3 3 2 1
i 1 23   .5 8.04 6 1 0 0
i 1 23.5 2  9.05 3 3 2 1
i 1 25.5 .5 8.05 3 1 0 2
i 1 24   4  8.07 3 3 2 1
i 1 28   2  8.09 2 3 2 1
i 1 30   .5 8.05 2 1 1 1
i 1 30.5 2  9.02 2 3 2 1
i 1 32.5 1  8.07 4 3 2 1
i 1 33.5 .5 9.00 5 1 2 3
i 1 34   1  9.05 3 3 2 1
i 1 35   1  8.07 3 2 3 2
i 1 36   1  9.07 3 0 1 3
i 1 37   1  8.02 3 3 2 1
i 1 38   .5 8.02 5 3 3 1
i 1 38.5 1  8.09 3 3 0 0
i 1 39.5 2  8.09 3 2 3 3
i 1 41.5 4  9.00 2 3 2 1
i 1 45.5 4  8.09 2 3 3 2
i 1 49.5 1  9.07 3 3 1 1
i 1 50.5 1  9.00 3 3 3 2
i 1 51.5 2  9.00 2 3 2 3
i 1 53.5 .5 9.02 6 2 3 3
i 1 54   .5 9.04 6 0 3 3
e
</CsScore>
</CsoundSynthesizer>
