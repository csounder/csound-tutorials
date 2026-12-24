<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-nestedap-modern.csd: Moog Filter into Distortion
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 5

  nsnd:i = p4

  gsig@global:a = diskin:a(nsnd, 1)

endin

instr 10

  imax:i = 1
  del1:i = p4
  gain1:i = p5
  del2:i = p6
  gain2:i = p7
  del3:i = p8
  gain3:i = p9
  del4:i = p10
  gain4:i = p11
  del5:i = p12
  gain5:i = p13
  del6:i = p14
  gain6:i = p15

  fdbk:a init 0

  out1:a = nestedap(gsig + fdbk * 0.4, 3, imax, del1, gain1, del2, gain2, del3, gain3)
  out2:a = nestedap(out1, 2, imax, del4, gain4, del5, gain5)
  aout:a = nestedap(out2, 1, imax, del6, gain6)
  fdbk = butterlp(aout, 1000)

  outs gsig + (aout + out1) / 2, gsig - (aout + out1) / 2
  gsig = 0

endin

instr 20

  ksv:k = p4
  krv:k = p5
  kbv:k = p6

  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1

  outs ax * 0.0168, ay * 0.0168

endin

instr 30

  amp:i = p4
  fqc:i = cpspch(p5)

  fco:k = linseg:k(300, 0.1, 2000, 0.2, 700, p3 - 0.3, 600)

  ax:a = vco(1, fqc, 2, 1, 1, 2 / fqc)
  ay:a = moogvcf(ax, fco, 2, 2)

  outs ay * amp, ay * amp

endin
</CsInstruments>
<CsScore>
// DISKIN
//    Sta  Dur  Soundin
// i5  0    3    1

// REVERB
//    Sta  Dur  Del1 Gain1 Del2 Gain2  Del3 Gain3 Del4 Gain4 Del5 Gain5 Del6 Gain6
// I10 0    4    97   .11   23   .07    43   .09   72   .2    53   .2    119  .3

// LORENZ SYSTEM
//    Sta  Dur  S   R  V
// i20 0    1    10  28  2.667

// MOOGVCF WITH DISTORTION
i 30 0 1 .336 7.00
</CsScore>
</CsoundSynthesizer>
