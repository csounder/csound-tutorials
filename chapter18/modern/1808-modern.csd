<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1808-modern.csd: Random Numbers with a Bell Curve, from a Table
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine
Gate@global:i = ftgen(2, 0, 513, 2, 1)  // open at the start of each cycle
Bell@global:i = ftgen(3, 0, 1024, 21, 6)  // 1024 values with a normal distribution

random@global:k = init(0)

instr 1818                                   // random numbers from a table
  mean:i = 250
  deviation:i = 50
  place:k = 0.5 + rand:k(0.5, 0.213)
  random = table(place, Bell, 1) * deviation + mean
endin

instr 1819                                   // holds a new random frequency, p5 times a second
  gate:k = oscil(1, p5, Gate)
  freq:k = samphold(random, gate)
  outall(oscil:a(p4, freq, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1818  0     20

// TWELVE VOICES, EACH AT ITS OWN SPEED
//ins   strt  dur  amp   rate
i 1819  0     20   0.06  1.14
i 1819  0     20   0.06  0.75
i 1819  0     20   0.06  2.14
i 1819  0     20   0.06  3.47
i 1819  0     20   0.06  3.25
i 1819  0     20   0.06  6.17
i 1819  0     20   0.06  5.84
i 1819  0     20   0.06  4.67
i 1819  0     20   0.06  3.34
i 1819  0     20   0.06  2.85
i 1819  0     20   0.06  1.06
i 1819  0     20   0.06  0.95
</CsScore>
</CsoundSynthesizer>
