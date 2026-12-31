<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tomfinal-modern.csd: Final Project with Percussion
// Tom Owen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)  // SQUARE
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)  // SINE

// credit
instr 1

  a1:a = oscil:a(p6, p4, 1)
  a2:a = oscil:a(p6, p4 * 0.995, 1)
  a3:a = oscil:a(p6, p4 * 1.005, 1)
  aa1:a = a1 + a2 + a3
  outs ((aa1 * p5) / 47490)*0.513, ((aa1 * (1 - p5)) / 47490)*0.513
endin

// H.H.
instr 2
  // noise
  k1:k = expseg:k(p4 * 0.8, 0.3, 50)
  a1:a = soundin("dl_break1.aif")
  a1 = a1 * 32768
  a2:a = oscil:a(k1, a1, 1)
  // Attack
  k2:k = expseg:k(p4 * 1.8, 0.2, 1)
  a3:a = oscil:a(20, 438, 1)
  a4:a = oscil:a(k2, 1024 * a3, 1)
  aa1:a = a2 + a4
  outs (aa1 / 47490)*0.513, (aa1 / 47490)*0.513
endin

// seq 1
instr 3
  k1:k = expseg:k(p6, 0.3, 1)
  a1:a = oscil:a(2, p4 / 4, 1)
  a2:a = oscil:a(k1, p4 / 4 * a1, 1)
  a3:a = oscil:a(k1, p4, 1)
  aa1:a = a2 + a3
  outs ((aa1 * p5) / 47490)*0.513, ((aa1 * (1 - p5)) / 47490)*0.513
endin

// kick
instr 4
  k3:k = expseg:k(124, 1, 100)
  k2:k = expseg:k(62, 0.7, 62 * 0.7)
  k1:k = expseg:k(p4, 0.7, 1500, 0.3, 1)
  a2:a = oscil:a(k3, 15, 2)
  a1:a = oscil:a(k1, k2, 1)
  aa1:a = a1 + a2
  outs (aa1 / 47490)*0.513, (aa1 / 47490)*0.513
endin

// bass
instr 5
  k1:k = expseg:k(p4 * 2, 0.5, 100)
  a2:a = oscil:a(2, p5 / 2, 2)
  a1:a = oscil:a(k1, p5 * a2, 1)
  aa1:a = a1
  outs (aa1 / 47490)*0.513, (aa1 / 47490)*0.513
endin

// S.D.
instr 6
  // noise
  k1:k = expseg:k(p4, 0.4, 1)
  a1:a = soundin("dl_break1.aif", 0, 4)
  a1 = a1 * 32768
  a2:a = oscil:a(k1, a1, 2)
  // attack
  k2:k = expseg:k(p4 * 2, 0.2, 1)
  k3:k = expseg:k(p4 * 2, 0.1, 1)
  a3:a = oscil:a(k3, 392, 2)
  a4:a = oscil:a(k2, 175, 2)
  aa1:a = a3 + a2 + a4
  outs (aa1 / 47490)*0.513, (aa1 / 47490)*0.513
endin

// S E 1
instr 7
  k2:k = expseg:k(2, p3, 440)
  k1:k = expseg:k(232, p3, 10000)
  a6:a = oscil:a(k1, k2, 2)
  a5:a = oscil:a(2, 2, 2)
  a4:a = oscil:a(7000, 2, 2)
  a3:a = oscil:a(2, p4 * 1.5, 1)
  a2:a = oscil:a(2, p4 / 2, 1)
  a1:a = oscil:a(a4 * (a2 + a3), a5 * a6, 1)

  aa1:a = a1
  outs ((aa1 * p5) / 47490)*0.513, ((aa1 * (1 - p5)) / 47490)*0.513
endin
</CsInstruments>
<CsScore>
t 0 120  // TEMPO

// Credit
//  inst    str  dur       pch       Pan
// Mid
i 1 0 .25 587  0   6000
i . + .   740  .25 .
i . + .   880  .35 .
i . + .   740  .5  .
i . + .   880  .75 .
i . + 1   1175 1   .
i 1 0 .25 440  1   .
i . + .   587  .75 .
i . + .   740  .5  .
i . + .   587  .35 .
i . + .   740  .25 .
i . + 1   880  0   .
:Left
i 1 1.5 .25 587  .2 3000
i . +   .   740  .  .
i . +   .   880  .  .
i . +   .   740  .  .
i . +   .   880  .  .
i . +   1   1175 .  .
i 1 1.5 .25 440  .  .
i . +   .   587  .  .
i . +   .   740  .  .
i . +   .   587  .  .
i . +   .   740  .  .
i . +   1   880  .  .
// Right
i 1 3 .25 587  .8 1000
i . + .   740  .  .
i . + .   880  .  .
i . + .   740  .  .
i . + .   880  .  .
i . + 1   1175 .  .
i 1 3 .25 440  .  .
i . + .   587  .  .
i . + .   740  .  .
i . + .   587  .  .
i . + .   740  .  .
i . + 1   880  .  .

// S E Q

i 3 7 .25 784  0 17000
i . + .   1568 1 .
i . + .   .    1 .
i . + .50 784  0 .
i . + .25 .    0 .
i . + .   .    0 .
i . + .   1568 1 .
i . + .   784  0 .
i . + .   1568 1 .
i . + .   .    1 .
i . + .50 784  0 .
i . + .25 .    0 .
i . + .   .    0 .
i . + .   1568 1 .

// Kick

i 4 11 1 20000
i . +  . .
i . +  . .
i . +  . .

// S E Q

i 3 15 .25 784  0 17000
i . +  .   1568 1 .
i . +  .   .    1 .
i . +  .50 784  0 .
i . +  .25 .    0 .
i . +  .   .    0 .
i . +  .   1568 1 .
i . +  .   784  0 .
i . +  .   1568 1 .
i . +  .   .    1 .
i . +  .50 784  0 .
i . +  .25 .    0 .
i . +  .   .    0 .
i . +  .   1568 1 .

//  H  A    T
i 2 19 0.5  10000
i . +  0.25 .
i . +  0.25 .
i . +  0.5  .
i . +  0.25 .
i . +  0.25 .
i . +  0.5  .
i . +  0.25 .
i . +  0.25 .
i . +  0.5  .
i . +  0.25 .
i . +  0.25 .

// S E Q

i 3 23 .25 784  0 17000
i . +  .   1568 1 .
i . +  .   .    1 .
i . +  .50 784  0 .
i . +  .25 .    0 .
i . +  .   .    0 .
i . +  .   1568 1 .
i . +  .   784  0 .
i . +  .   1568 1 .
i . +  .   .    1 .
i . +  .50 784  0 .
i . +  .25 .    0 .
i . +  .   .    0 .
i . +  .   1568 1 .

// BASS
i 5 27 0.5 10000 98
i . +  .   .     110
i . +  .75 .     123
i . +  .5  .     73
i . +  .25 .     73
i . +  .5  .     82
i . +  .   .     73
i . +  .   .     82
i 5 +  0.5 .     98
i . +  .   .     110
i . +  .75 .     123
i . +  .5  .     73
i . +  .25 .     73
i . +  .5  .     82
i . +  .   .     73
i . +  .   .     82

//  inst    str  dur       amp

i 6 35 .75  6000
i . +  1.25 .
i . +  1    6000

i . 39 .75  6000
i . +  1.25 .

// S E 1

i 7 41 2 523 0
i . +  2 523 1
i . +  4 523 .5
i 7 45 . 523 0
i . .  . 523 1
e
</CsScore>
</CsoundSynthesizer>
