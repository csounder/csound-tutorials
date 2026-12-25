<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fof2-modern.csd: FOF with a Moving Grain
// Andrés Cabrera. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 4096, 1)

// By Andres Cabrera 2007

instr 1                                   // table-lookup vocal synthesis

  ris:k init p12
  dur:k init p13
  dec:k init p14

  olaps:i = p15

  fna:i = 1                               // Sine wave
  fnb:i = 2                               // Straight line rise shape

  totdur:i = p3

  kphs:k init 0                           // No phase modulation (constant kphs)

  fund:k = line:k(p4, p3, p5)
  form:k = line:k(p6, p3, p7)
  oct:k = line:k(p8, p3, p9)
  band:k = line:k(p10, p3, p11)
  gliss:k = line:k(p16, p3, p17)

  env:k = linen:k(0.153, 0.03, p3, 0.03)  // to avoid clicking

  aout:a = fof2(env, fund, form, oct, band, ris, dur, dec, olaps, fna, fnb, totdur, kphs, gliss)

  outs aout, aout
endin
</CsInstruments>
<CsScore>
//               kfund1  kfund2  kform1  kform2  koct1  koct2  kband1 kband2 kris  kdur  kdec  iolaps  kgliss1 kgliss2
i 1 0 4 220 220 510 510 0 0 30  30 0.01 0.03 0.01 20  1   1
i 1 + . 220 220 510 910 0 0 30  30 0.01 0.03 0.01 20  1   1
i 1 + . 220 220 510 510 0 0 100 30 0.01 0.03 0.01 20  1   1
i 1 + . 220 220 510 510 0 1 30  30 0.01 0.03 0.01 20  1   1
i 1 + . 220 220 510 510 0 0 30  30 0.01 0.03 0.01 20  1   2
i 1 + . 220 220 510 510 0 0 30  30 0.01 0.03 0.01 20  0.5 1
i 1 + . 220 220 510 510 0 0 30  30 0.01 0.05 0.01 100 1   1
i 1 + . 220 440 510 510 0 0 30  30 0.01 0.05 0.01 100 1   1

e
</CsScore>
</CsoundSynthesizer>
