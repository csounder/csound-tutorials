<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1807-modern.csd: Random Numbers with a Bell Curve, by Formula
// Martin Dupras. From The Csound Book, chapter 18. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8193, 10, 1)  // sine
Gate@global:i = ftgen(2, 0, 513, 2, 1)  // open at the start of each cycle

random@global:k = init(0)

instr 1816                                   // random numbers with a normal distribution
  mean:i = 250
  deviation:i = 50
  random1:k = rand(0.5, .05463)
  random2:k = rand(0.5, .34567)
  size:k = sqrt(-2 * log(0.501 + random1))
  random = size * cos(2 * $M_PI * (0.5 + random2)) * deviation + mean
endin

instr 1817                                   // holds a new random frequency, p5 times a second
  gate:k = oscil(1, p5, Gate)
  freq:k = samphold(random, gate)
  outall(oscil:a(p4, freq, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1816  0     20

// TWELVE VOICES, EACH AT ITS OWN SPEED
//ins   strt  dur  amp   rate
i 1817  0     20   0.06  1.14
i 1817  0     20   0.06  0.75
i 1817  0     20   0.06  2.14
i 1817  0     20   0.06  3.47
i 1817  0     20   0.06  3.25
i 1817  0     20   0.06  6.17
i 1817  0     20   0.06  5.84
i 1817  0     20   0.06  4.67
i 1817  0     20   0.06  3.34
i 1817  0     20   0.06  2.85
i 1817  0     20   0.06  1.06
i 1817  0     20   0.06  0.95
</CsScore>
</CsoundSynthesizer>
