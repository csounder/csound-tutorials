<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-grain3-modern.csd: Grain3
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

tmp:i = ftgen(1, 0, 16384, 20, 3, 1)

tmp = ftgen(2, 0, 16384, 7, 1, 16384, -1)

tmp = ftgen(4, 0, 1024, 10, 1)

tmp = ftgen(5, 0, 16384, 7, 0, 256, 1, 7936, 1, 256, 0, 7936, 0)

tmp = ftgen(3, 0, 4096, -30, 2, 1, 2048)
cnt:i = 0
loop01:
// 100 tables for 8 octaves from 30 Hz
frq:i = 30 * exp(log(2) * 8 * cnt / 100)
tmp = ftgen(cnt + 100, 0, 4096, -30, 3, 1, sr / (2 * frq))
cnt = cnt + 1
if (cnt < 99.5) igoto loop01

instr 1

  frq:k = 523.25                       // frequency
  fnum:k = int((100) + 0.5 + (100 / 8) * log((frq) / 30) / log(2))
  fnum = limit:k(fnum, 100, 100 + 99)  // table number
  fmd:k = frq * 0.02                   // random variation in frequency
  gdur:k = 0.2                         // grain duration
  dens:k = 200                         // density
  iseed:i = 1                          // random seed

  kphs:k = oscili:k(0.45, 1, 4)        // phase

  a1:a = grain3(frq, 0, fmd, 0.5, gdur, dens, 100, fnum, 1, -0.5, 0, iseed, 2)
  a2:a = grain3(frq, 0.5 + kphs, fmd, 0.5, gdur, dens, 100, fnum, 1, -0.5, 0, iseed, 2)

  // de-click
  env:a = linseg:a(0, 0.01, 1, p3 - 0.05, 1, 0.04, 0, 1, 0)

  outall env * 0.0687 * (a1 - a2)

endin

instr 2

  frq:k = 220                          // frequency
  fnum:k = int((100) + 0.5 + (100 / 8) * log((frq) / 30) / log(2))
  fnum = limit:k(fnum, 100, 100 + 99)  // table number
  gdur:k = 0.2                         // grain duration
  dens:k = 200                         // density
  iseed:i = 2                          // random seed

  prdst:k = expon:k(0.5, p3, 0.02)     // distribution

  a1:a = grain3(frq, 0.5, 0, 0.5, gdur, dens, 100, fnum, 1, 0, -prdst, iseed, 64)

  // de-click
  env:a = linseg:a(0, 0.01, 1, p3 - 0.05, 1, 0.04, 0, 1, 0)

  outall env * 0.0458 * a1

endin

instr 3

  dens:k = 130.8                       // base frequency
  gdur:k = 2 / dens                    // grain duration

  frq:k = expon:k(880, p3, 220)        // oscillator frequency
  fnum:k = int((100) + 0.5 + (100 / 8) * log((frq) / 30) / log(2))
  fnum = limit:k(fnum, 100, 100 + 99)  // table number

  a1:a = grain3(frq, 0, 0, 0, gdur, dens, 3, fnum, 5, 0, 0, 0, 2)
  a2:a = grain3(frq, 0.667, 0, 0, gdur, dens, 3, fnum, 5, 0, 0, 0, 2)

  // de-click
  env:a = linseg:a(0, 0.01, 1, p3 - 0.05, 1, 0.04, 0, 1, 0)

  outall env * 0.305 * (a1 - a2)

endin
</CsInstruments>
<CsScore>
t 0 60
i 1 0 3
i 2 4 3
i 3 8 3
e
</CsScore>
</CsoundSynthesizer>
