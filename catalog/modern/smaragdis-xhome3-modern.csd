<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-xhome3-modern.csd: Homework: Algorithm 5 by Hand
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 40, 1, 750, .7, 330, 0)
Tab3@global:i = ftgen(3, 0, 4096, 7, 0, 50, 1, 550, .7, 220, 0)
Tab4@global:i = ftgen(4, 0, 4096, 7, 0, 50, 1, 800, .9, 500, 0)
Tab5@global:i = ftgen(5, 0, 4096, 7, 0, 50, 1, 700, .9, 500, 0)
Tab6@global:i = ftgen(6, 0, 4096, 7, 0, 50, 1, 800, .9, 500, 0)
Tab7@global:i = ftgen(7, 0, 4096, 7, 0, 50, 1, 700, .9, 500, 0)

instr 1

  freq:i = cpspch(p4)                   // p4 = note
  freq1:i = freq * p5                   // p5,p6,p7 = carrier ratio
  freq2:i = freq * p6
  freq3:i = freq * p7

  c1eg:k = oscil:k(p11, 1 / p3, 2)      // p11-p16 = op amplitude
  c2eg:k = oscil:k(p12, 1 / p3, 4)
  c3eg:k = oscil:k(p13, 1 / p3, 6)

  m1eg:k = oscil:k(p14, 1 / p3, 3)
  m2eg:k = oscil:k(p15, 1 / p3, 5)
  m3eg:k = oscil:k(p16, 1 / p3, 7)

  am1:a = oscil:a(m1eg, p8 * freq1, 1)  // p8,p9,p10 = c:m ratio
  am2:a = oscil:a(m2eg, p9 * freq2, 1)
  am3:a = oscil:a(m3eg, p10 * freq3, 1)

  ac1:a = oscil:a(c1eg, freq1 + am1, 1)
  ac2:a = oscil:a(c2eg, freq2 + am2, 1)
  ac3:a = oscil:a(c3eg, freq3 + am3, 1)

  outall ac1 + ac2 + ac3
endin
</CsInstruments>
<CsScore>
t 0 120

// FUNCTIONS

// NOTE LIST

i 1 0   1.7 9.00 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 1.5 .7  8.07 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 2   .7  8.06 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 2.5 .7  8.07 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 3   1.7 8.08 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 4.5 1.7 8.07 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 7.5 1.7 8.07 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 9   1.7 9.00 1 1 1 12 1 1 .29 .244 .29 890 950 850
i 1 12  10  8.01 1 1 1 12 1 1 .29 .244 .29 890 950 850
</CsScore>
</CsoundSynthesizer>
