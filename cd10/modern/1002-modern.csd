<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1002-modern.csd: Hyper-Vectorial Synthesis: Ten Parameters, Nine Breakpoints
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // sine wave
Now@global:i       = ftgen(10, 0, 16, -2, 0)  // the present sonic configuration
Grid@global:i      = ftgen(11, 0, 16, -2, 0, 1, 2, 3, 4, 5, 6, 7, 8)  // which snapshot stands at each point of the grid
Snapshots@global:i = ftgen(12, 0, 128, -2, 1, 1, 0.5, 8, 0.1, 4, 0.002, 0.001, 0, 0.2, 1, 2, 3, 10, 0.2, 5, 0.004, 0.004, 0, 0.5, 1, 1.41, 6, 11, 0.1, 0.5, 0.01, 0.01, 0.02, 0.9, 1, 3, 1.5, 9, 0.6, 6, 0.006, 0.003, 0, 0.4, 1, 0.5, 2, 9.5, 0.3, 5, 0.003, 0.006, 0.01, 0.7, 2, 3.5, 4, 12, 0.1, 8, 0.02, 0.002, 0.05, 1, 1, 7, 0.3, 10, 0.7, 3, 0.001, 0.008, 0, 0.6, 0.5, 1, 8, 8.5, 0.75, 1, 0.03, 0.015, 0.03, 0.8, 3, 1.01, 10, 12.5, 0.2, 12, 0.05, 0.03, 0.2, 1)  // nine snapshots of ten parameters

instr 1002                                                // one point moves through a space of ten dimensions
  kx:k = linseg:k(0, 3, 0, 3, 1, 3, 1, 3, 0.5, 3, 0, 3, 1, p3 - 18, 0.5) // the mouse, left to right
  ky:k = linseg:k(0, 3, 1, 3, 1, 3, 0, 3, 0.5, 3, 0.5, 3, 1, p3 - 18, 0) // the mouse, bottom to top
  hvs2 kx, ky, 10, 3, 3, 10, 11, 12                       // ten parameters, 3 by 3 breakpoints
  car:k = table:k(0, 10)                                  // the present value of each parameter
  mod:k = table:k(1, 10)
  ndx:k = table:k(2, 10)
  bright:k = table:k(3, 10)
  res:k = table:k(4, 10)
  vrate:k = table:k(5, 10)
  vdepth:k = table:k(6, 10)
  detune:k = table:k(7, 10)
  knoise:k = table:k(8, 10)
  width:k = table:k(9, 10)
  vib:k = oscili:k(vdepth, vrate, 1)
  freq:k = cpspch(p4) * (1 + vib)
  a1:a = foscili(0.3, freq * (1 + detune), car, mod, ndx, 1)
  a2:a = foscili(0.3, freq * (1 - detune), car, mod, ndx, 1)
  anoise:a = rand:a(knoise)
  a1 = moogladder(a1 + anoise, cpsoct(bright), res)
  a2 = moogladder(a2 - anoise, cpsoct(bright), res)
  env:k = linseg:k(0, 0.2, p5, p3 - 1.2, p5, 1, 0)
  mid:a = (a1 + a2) * 0.5
  outch 1, (mid + (a1 - mid) * width) * env, 2, (mid + (a2 - mid) * width) * env
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  pch   amp
i 1002  0     22   6.00  1
i 1002  0     22   7.07  .7
i 1002  0     22   8.04  .5
</CsScore>
</CsoundSynthesizer>
