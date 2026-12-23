<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3401-modern.csd: The Hénon Map, Simply
// John ffitch. From The Csound Book, CD-ROM chapter 34. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // SINE
Cosine@global:i = ftgen(4, 0, 8192, 9, 1, 1, 90)  // COSINE, FOR GBUZZ

instr 1                                          // the henon map
  ix:i = 0
  iy:i = 0
  icount:i = 0
  time:i = 0
  while icount < p4 do
  // x is the pitch, in octaves
  ipitch:i = 7.7 + 2.4 * ix
  event_i "i", 10, time, 1.5, ipitch, p7, 0.15
  // |y| is the time until the next note
  time = time + 0.06 + abs(iy)
  xold:i = ix
  ix = iy + 1 - p5 * (xold * xold)
  iy = p6 * xold
  icount = icount + 1
  od
endin

instr 10                                         // simple marimba
  i1:i = cpsoct(p4)
  i2:i = log(i1) / 10.0 - p6
  k1:k = expseg:k(0.0001, 0.03, p5, p3 - 0.03, 0.001) // env
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2)  // power to partials
  a1:a = gbuzz(k1, i1, k10, 0, 35, 4)
  a2:a = reson(a1, 500, 50, 1)                   // filt
  a3:a = reson(a2, 1500, 100, 1)                 // filt
  a4:a = reson(a3, 2500, 150, 1)                 // filt
  a5:a = reson(a4, 3500, 150, 1)                 // filt
  a6:a = balance(a5, a1)
  left:a = a6 * i2
  right:a = a6 * (1 - i2)
  outch 1, left, 2, right
endin
</CsInstruments>
<CsScore>
// A = 1.4: IT NEVER REPEATS EXACTLY
//ins  strt  dur  notes  A     B   amp
i 1    0     1    80     1.4   .3  .35

// A = 1: A CYCLE OF FOUR NOTES
//ins  strt  dur  notes  A     B   amp
i 1    25    1    40     1     .3  .35

// A = 1.25: A CYCLE OF SEVEN
//ins  strt  dur  notes  A     B   amp
i 1    37    1    60     1.25  .3  .35
f0 58
</CsScore>
</CsoundSynthesizer>
