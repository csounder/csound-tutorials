<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-nested-modern.csd: Reverb inside Reverb
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// hans mikelson

// orchestra

gout@global:a init 0

// pluck instrument
instr 10

  iamp:i = p4
  fqc:i = cpspch(p5)

  aamp:a = linseg:a(0, 0.005, 1, p3 - 0.015, 1, 0.005, 0, 0.005, 0)

  plk:a = pluck(iamp, fqc, fqc, 0, 1)

  aout:a = plk * aamp

  outs aout, aout

  gout = gout + aout

endin

// reverb
instr 50

  fltl:a init 0
  fltr:a init 0

  dcbk:a = butterhp(gout, 20)

  vrbl1:a = nestedap(dcbk + 0.3 * fltl, 3, 1, 0.153, 0.2, 0.075, 0.2, 0.031, 0.1)
  vrbr1:a = nestedap(dcbk + 0.3 * fltr, 3, 1, 0.151, 0.2, 0.071, 0.2, 0.029, 0.1)

  vrbl:a = nestedap(vrbl1, 2, 1, 0.241, 0.32, 0.125, 0.2)
  vrbr:a = nestedap(vrbr1, 2, 1, 0.245, 0.34, 0.121, 0.2)

  fltl = butterlp(vrbl, 1000)
  fltr = butterlp(vrbr, 1020)
  outs fltl * 0.5, fltr * 0.5
  gout = 0

endin
</CsInstruments>
<CsScore>
// SCORE

//   STA DUR AMP PITCH
i 10 0   .2  .61 7.00
i 10 .1  .3  .61 7.07
i 10 .2  .2  .61 8.00

i 10 .51 .4 .61 7.07
i 10 .62 .3 .61 8.09
i 10 .73 .4 .61 9.02

i 10 1.0  .2 .61 7.00
i 10 1.21 .3 .61 7.07
i 10 1.23 .6 .61 8.04

i 10 1.51 .8 .61 7.07
i 10 1.62 .6 .61 7.09
i 10 1.73 .8 .61 9.02

// SIMPLE REVERB
i 50 0 4
</CsScore>
</CsoundSynthesizer>
