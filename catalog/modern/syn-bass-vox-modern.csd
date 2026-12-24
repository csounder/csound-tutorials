<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bass-vox-modern.csd: A Bass Voice That Changes Vowels
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode bassvox(fund:k, kmorf:k, oct:k):a

  imorf:i = ftgentmp(0, 0, 16, 10, 1)                     // must be 16 elements long because vowels are in tables of length 16

  fenv:i = ftgentmp(0, 0, 4096, 19, 0.5, 0.5, 270, 0.5)

  vib:i = ftgentmp(0, 0, 4096, 10, 1)

  bassa:i = ftgentmp(0, 0, 16, -2, 600, 1040, 2250, 2450, 2750, 0, -7, -9, -9, -20, 60, 70, 110, 120, 130) // bass a

  basse:i = ftgentmp(0, 0, 16, -2, 400, 1620, 2400, 2800, 3100, 0, -12, -9, -12, -18, 40, 80, 100, 120, 120) // bass e

  bassi:i = ftgentmp(0, 0, 16, -2, 250, 1750, 2600, 3050, 3340, 0, -30, -16, -22, -28, 60, 90, 100, 120, 120) // bass i

  basso:i = ftgentmp(0, 0, 16, -2, 400, 750, 2400, 2600, 2900, 0, -11, -21, -20, -40, 40, 80, 100, 120, 120) // bass o

  bassu:i = ftgentmp(0, 0, 16, -2, 350, 600, 2400, 2675, 2950, 0, -20, -32, -28, -36, 40, 80, 100, 120, 120) // bass u

  ndex:i = ftgentmp(0, 0, 16, -2, bassa, basse, bassi, bassa, basso, bassu, basse, basso, bassi, bassu, bassa, basso, bassa, bassa, bassa, bassa, bassa)

  ftmorf kmorf, ndex, imorf

  kfx:k = 0

  form1:k = table:k(kfx, imorf)

  form2:k = table:k(kfx + 1, imorf)

  form3:k = table:k(kfx + 2, imorf)

  form4:k = table:k(kfx + 3, imorf)

  form5:k = table:k(kfx + 4, imorf)

  amp1:k = table:k(kfx + 5, imorf)

  amp2:k = table:k(kfx + 6, imorf)

  amp3:k = table:k(kfx + 7, imorf)

  amp4:k = table:k(kfx + 8, imorf)

  amp5:k = table:k(kfx + 9, imorf)

  bw1:k = table:k(kfx + 10, imorf)

  bw2:k = table:k(kfx + 11, imorf)

  bw3:k = table:k(kfx + 12, imorf)

  bw4:k = table:k(kfx + 13, imorf)

  bw5:k = table:k(kfx + 14, imorf)

  olaps:i = 200

  a1:a = fof(ampdbfs(amp1), fund, form1, oct, bw1, 0.003, 0.02, 0.007, olaps, vib, fenv, p3)

  a2:a = fof(ampdbfs(amp2), fund, form2, oct, bw2, 0.003, 0.02, 0.007, olaps, vib, fenv, p3)

  a3:a = fof(ampdbfs(amp3), fund, form3, oct, bw3, 0.003, 0.02, 0.007, olaps, vib, fenv, p3)

  a4:a = fof(ampdbfs(amp4), fund, form4, oct, bw4, 0.003, 0.02, 0.007, olaps, vib, fenv, p3)

  a5:a = fof(ampdbfs(amp5), fund, form5, oct, bw5, 0.003, 0.02, 0.007, olaps, vib, fenv, p3)

  sig:a = a1 + a2 + a3 + a4 + a5

  xout sig

endop

instr 1                                                   // untitled
  fund:k = linseg:k(p4, 2 * p3 / 3, p5, p3 / 3, p5)
  morf:k = linseg:k(p6, p3 / 3, p7, 2 * p3 / 3, p7)
  oct:k = line:k(p8, p3, p9)
  sig:a = bassvox(fund, morf, oct)
  outs sig * 0.38, sig * 0.38
endin
</CsInstruments>
<CsScore>
i 1 0.0 2.0 100 150 9 10 0 0
i 1 2.5 2.0 200 188 9 8  1 0
i 1 5.0 2.0 400 400 3 4  0 3
e
</CsScore>
</CsoundSynthesizer>
