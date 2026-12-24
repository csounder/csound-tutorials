<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-mcadams1-modern.csd: Sung Vowels with Random Life
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 11, 20)

// mcadams.o

instr 1
  amp:k = randh:k(p6, p7)
  frq:k = randh:k(p8, p9)
  af0:a = oscil:a(p4 + amp, p5 + frq, 1)
  af1:a = reson(af0, p10, p11, 1)
  af2:a = reson(af1, p12, p13, 1)
  af3:a = reson(af2, p14, p15, 1)
  af4:a = reson(af3, p16, p17, 1)
  arms:a = gain(af4, p18)
  aout:a = linen:a(arms, 0.2, p3, 0.4)
  outall aout
endin
</CsInstruments>
<CsScore>
// mcadams.s

// a
i 1 0.0 2.0 100 200 15 15 .5 15 800 150 1300 150 2500 200 3500 300 .143
i 1 2.0 2.0 100 200 15 20 .5 20 800 150 1300 150 2500 200 3500 300 .143
i 1 4.0 2.0 100 200 15 25 .5 25 800 150 1300 150 2500 200 3500 300 .143
i 1 6.0 2.0 100 200 15 30 .5 16 800 150 1300 150 2500 200 3500 300 .143
i 1 8.0 2.0 100 200 15 35 .5 22 800 150 1300 150 2500 200 3500 300 .143
s
i 1 0.0 3.0 100 220 0 0  0 0  800 150 1300 150 2500 200 3500 300 .143
i 1 3.0 3.0 100 220 0 20 2 20 800 150 1300 150 2500 200 3500 300 .143
i 1 6.0 3.0 100 220 0 0  0 0  800 150 1300 150 2500 200 3500 300 .143
i 1 9.0 3.0 100 220 0 0  0 0  800 150 1300 150 2500 200 3500 300 .143
// i
i 1 0.0 3.0 100 196 0 0  0 0  200 50 2200 100 3000 150 3700 150 .143
i 1 3.0 3.0 100 196 0 0  0 0  200 50 2200 100 3000 150 3700 150 .143
i 1 6.0 3.0 100 196 0 20 2 20 200 50 2200 100 3000 150 3700 150 .143
i 1 9.0 3.0 100 196 0 0  0 0  200 50 2200 100 3000 150 3700 150 .143
// u
i 1 0.0 3.0 100 233 0 0  0 0  200 50 700 70 2200 150 3500 150 .143
i 1 3.0 3.0 100 233 0 0  0 0  200 50 700 70 2200 150 3500 150 .143
i 1 6.0 3.0 100 233 0 0  0 0  200 50 700 70 2200 150 3500 150 .143
i 1 9.0 3.0 100 233 0 20 2 20 200 50 700 70 2200 150 3500 150 .143
e
</CsScore>
</CsoundSynthesizer>
