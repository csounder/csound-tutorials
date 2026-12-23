<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3901-modern.csd: Random Notes, or Grains
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(3, 0, 8192, 10, 1)  // SINE
Bell@global:i = ftgen(10, 0, 1024, -19, 1, .5, 270, .5)  // ENVELOPE OF EVERY GRAIN

instr 1                             // random pitch, quasi-synchronous granular synthesis
  i1:i = cpspch(p4)                 // starting center pitch
  i2:i = cpspch(p5)                 // ending center pitch
  k2:k = line:k(p6, p3, p7)         // deviation around the center pitch, in HZ
  k3:k = line:k(p8, p3, p9)         // notes (grains) per second, at least 2
  k5:k = randh:k(2, k3)             // random element of the grain rate
  k4:k = randh:k(k2, k3 + k5)       // pitch deviation for each note
  a5:a = oscili:a(1, k3 + k5, p12)  // envelope, once for each note
  k6:k = line:k(p10, p3, p11)       // amplitude change
  k1:k = line:k(i1, p3, i2)         // center frequency line
  a1:a = oscili:a(a5 * k6, k1 + k4, p13) // actual sound
  outch 1, a1 * p14, 2, a1 * (1 - p14)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  pch1   pch2   rand1  rand2  rate1  rate2  amp1  amp2  env  wave  pan
i 1    0     20   8.00   10.00  100    7      30     400    .09   .09   10   3     0.5
i 1    0     20   9.00   9.01   10     7      3      400    .09   .09   10   3     0.1
i 1    0     20   7.00   8.02   500    7      30     400    .09   .09   10   3     0.9
i 1    0     20   6.00   7.03   50     7      3      400    .09   .09   10   3     0.3
i 1    0     20   10.00  6.04   100    7      30     400    .09   .09   10   3     0.7
i 1    0     20   8.06   11.05  10     7      3      400    .09   .09   10   3     0.2
i 1    0     20   8.03   10.11  500    7      30     400    .09   .09   10   3     0.8
i 1    0     20   8.09   5.06   50     7      3      400    .09   .09   10   3     0.4
i 1    0     20   7.09   10.10  100    7      30     400    .09   .09   10   3     0.6
i 1    0     20   7.06   10.09  10     7      3      400    .09   .09   10   3     0.5
</CsScore>
</CsoundSynthesizer>
