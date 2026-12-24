<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-haunt-modern.csd: The Haunted Score
// Author not named. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 5, 290, 2, 3, 28, 3, 2, 126, 4, 3, 89, 5, 2, 207)
Tab2@global:i = ftgen(2, 0, 512, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9)
Tab3@global:i = ftgen(3, 0, 512, 10, 5, 4, 9, 4, 8, 3, 7, 2, 9, 1)
Tab4@global:i = ftgen(4, 0, 512, 10, 3, 1, 5, 2, 6, 3, 5)
Tab5@global:i = ftgen(5, 0, 4096, 10, 5, 1, 9, 3, 2, 9)
Tab6@global:i = ftgen(6, 0, 4096, 10, 5, 2, 7, 1, 3, 6)
Tab7@global:i = ftgen(7, 0, 8192, 7, 1, 2023, 2, 2023, 3, 2023, 4, 2023)
Tab8@global:i = ftgen(8, 0, 16, -2, 10.08, 9.08, 10.07, 9.11, 10.08, 10.03)

instr 1
  i1:i = cpspch(p4)
  i2:i = cpspch(p5)
  i3:i = cpspch(p6)
  vib1:k = oscil:k(2, i1 / 50, 1)
  vib2:k = oscil:k(3, i1 / 30, 4)
  vlow:k = oscil:k(2, cpspch(p4 - 1) / 15, 5)
  hp1:k = cpspch(p4) / 2
  hp2:k = cpspch(p4) * 0.01
  amp:k = envlpx:k(0.11, 0.01, p3, 0.008, 2, 2, 0.01)
  lamp:k = linenr:k(amp, p3, 0.005, 0.05)
  rimp:k = linenr:k(0.11, 0.0005, p3, 0.05)
  lip1:k = line:k(0.11, p3, 0.154)
  lip2:k = line:k(0.154, p3, 0)
  iss:k = line:k(0, p3, 0.11)
  bend:k = expseg:k(i1, p3 / 4, i1 * 2, p3 / 4, i1, p3 / 4, i1 * 2, p3 / 4, i1)
  kp:k = phasor:k(1)
  ktab:k = table:k(kp * 6, 8)
  a1:a = oscil:a(lamp, (p3 < 1.99 ? i1 : bend), 1)
  a2:a = oscil:a(lamp * 0.67, (p3 > 1.99 ? i1 * 1.875 : i1 * 1.67) + vib1, 3)
  a3:a = oscil:a(lamp * 0.33, (i1 * 1.5) + vib2, 4)
  a4:a = oscil:a(rimp, (p3 < 1.99 ? i1 : bend), 1)
  a5:a = oscil:a(rimp * 0.67, (p3 > 1.99 ? i1 * 1.875 : i1 * 1.67) + vib1, 3)
  a6:a = oscil:a(rimp * 0.33, (i1 * 1.5) + vib2, 4)
  a7:a = pluck(lip1, cpspch(p4 - 2), i1, 5, 4, 1, 2)
  aa:a = pluck(lip2, cpspch(p4 - 1) * 0.997 + vlow, i1, 6, 4, 1, 2)
  ab:a = pluck(lip2, i2, i2, 5, 1)
  ac:a = pluck(lip2, i3, i3, 6, 1)
  az1:a = buzz(iss, cpspch(ktab), 6, 7)
  az2:a = buzz(iss, cpspch(ktab + 1), 6, 7)
  at:a = pluck(lip2, 50, 20, 5, 4, 0.5, 2)
  all:a = a1 + a2 + a3 + aa + ab + az1 + at
  arr:a = a4 + a5 + a6 + a7 + ac + az2 + at
  outs all, arr

endin
</CsInstruments>
<CsScore>
// scary sco

t 0 60 1 50 3 40 4 57

i 1 0   1   6.08 5.08 5.08
i 1 0   .5  5.08 4.08 4.08
i 1 1   2   7.07 5.07 4.07
i 1 3   .5  6.11 5.03 4.03
i 1 3.5 .72 6.08 5.03 4.03
i 1 4   3   7.08 5.03 4.03
</CsScore>
</CsoundSynthesizer>
