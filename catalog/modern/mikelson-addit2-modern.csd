<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-addit2-modern.csd: Four Partials with Their Own Envelopes
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 1025, -7, 0, 212, 1, 600, 1, 213, 0)
Tab3@global:i = ftgen(3, 0, 1025, -7, 0, 112, .5, 200, 1, 400, .8, 100, .5, 113, 0)
Tab4@global:i = ftgen(4, 0, 1025, -7, 0, 112, 1, 200, 2, 500, .8, 213, 0)
Tab5@global:i = ftgen(5, 0, 1025, -7, 0, 212, 2, 100, .5, 400, .2, 200, 1, 113, 0)
Tab6@global:i = ftgen(6, 0, 1025, -7, 1, 212, 1.01, 600, .99, 213, 1)
Tab7@global:i = ftgen(7, 0, 1025, -7, .2, 112, .5, 200, 1, 400, .8, 100, .5, 113, .6)
Tab8@global:i = ftgen(8, 0, 1025, -7, 2.1, 212, 2.2, 100, 2, 200, 1.8, 513, 2)
Tab9@global:i = ftgen(9, 0, 1025, -7, 6, 212, 6, 100, 6, 400, 7, 200, 7, 113, 6)

// Basic Additive Synthesis
instr 1

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5) * 2
  itable:i = p6

  dvib:k = linseg:k(0, 0.1, 0, 0.1, 0.01, dur - 0.2, 0.01)
  kvibr:k = oscil:k(dvib, 6, 1)
  kamp:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp * 0.8, 0.01, 0)
  aamp:a = interp(kamp)

  // amp   fqc
  outl:a = oscil:a(aamp, fqc * (1.001 + kvibr), itable)
  outr:a = oscil:a(aamp, fqc * (0.999 + kvibr), itable)

  outs outl, outr

endin

// Linear Synthesis
instr 2

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5) * 2
  itable:i = p6

  dvib:k = linseg:k(0, 0.2, 0, 0.2, 0.007, dur - 0.4, 0.01)
  kvibr:k = oscil:k(dvib, 6, 1)
  kamp:k = linseg:k(0, 0.05, iamp, 0.1, iamp * 0.7, dur - 0.25, iamp * 0.5, 0.1, 0)

  aamp:a = interp(kamp)
  ttk:a loscil iamp / 4, 440, 10, 261.262
  // asamp1 loscil  iamp, ifqc, iwav, ibase

  // amp   fqc             table
  aout:a = oscil:a(aamp, fqc * (1 + kvibr), itable)

  outs ttk + aout, ttk + aout

endin

// Additive Synthesis 2
instr 3

  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  tabl0:i = p6
  tab1:i = p7
  tab2:i = p8
  tab3:i = p9
  tab4:i = p10
  ipch1:i = p11
  ipch2:i = p12
  ipch3:i = p13
  ipch4:i = p14

  amp1:a = oscil:a(1, 1 / dur, tab1)
  apch1:a = oscil:a(1, 1 / dur, ipch1)
  out1:a = oscil:a(amp1, fqc * apch1, tabl0)

  amp2:a = oscil:a(1, 1 / dur, tab2)
  apch2:a = oscil:a(1, 1 / dur, ipch2)
  out2:a = oscil:a(amp2, fqc * apch2, tabl0)

  amp3:a = oscil:a(1, 1 / dur, tab3)
  apch3:a = oscil:a(1, 1 / dur, ipch3)
  out3:a = oscil:a(amp3, fqc * apch3, tabl0)

  amp4:a = oscil:a(1, 1 / dur, tab4)
  apch4:a = oscil:a(1, 1 / dur, ipch4)
  out4:a = oscil:a(amp4, fqc * apch4, tabl0)

  outl:a = out1 + out2 + out3
  outr:a = out1 - out3 + out4
  outs outl * amp, outr * amp

endin

// Basic Additive Synthesis
instr 4

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5) * 2
  itable:i = p6
  ipbend:i = p7

  kpbend:k = oscili:k(1, 1 / dur, ipbend)

  dvib:k = linseg:k(0, 0.1, 0, 0.1, 0.01, dur - 0.2, 0.01)
  kvibr:k = oscil:k(dvib, 6, 1)
  kamp:k = linseg:k(0, 0.01, iamp, dur - 0.02, iamp * 0.8, 0.01, 0)
  aamp:a = interp(kamp)

  // amp   fqc
  outl:a = oscil:a(aamp, fqc * (1.001 + kvibr) * kpbend, itable)
  outr:a = oscil:a(aamp, fqc * (0.999 + kvibr) * kpbend, itable)

  outs outl, outr

endin

// Tremelo
instr 20

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  wave:i = p6
  lfofqc:i = p7
  lfowav:i = p8

  // amp   fqc   table
  ampo:k = oscil:k(iamp, lfofqc, lfowav)
  kamp:k = (ampo + iamp * 0.5)
  sig:a = oscil:a(kamp, fqc, wave)

  outs sig, sig

endin

// Panning
instr 21

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  wave:i = p6
  lfofqc:i = p7
  lfowav:i = p8

  // amp   fqc   table
  ampo:k = oscil:k(1, lfofqc, lfowav)
  kamp:k = (ampo + 0.5)
  sig:a = oscil:a(iamp, fqc, wave)

  outs sig * sqrt(kamp), sig * sqrt(1 - kamp)

endin
</CsInstruments>
<CsScore>
// Sine Wave

// Amplitude envelopes

// Pitch envelopes

//  Sta  Dur Amp   Freq Sine Amp1 Amp2 Amp3 Amp4 Pch1 Pch2 Pch3 Pch4
i 3 0.0  11  .0458 7.02 1    2    3    4    5    6    7    8    9
i 3 2.0  10  .     8.04 .    .    .    .    .    .    .    .    .
i 3 6.0  9   .     8.00 .    .    .    .    .    .    .    .    .
i 3 7.0  8   .     6.04 .    .    .    .    .    .    .    .    .
i 3 8.0  6   .     9.00 .    .    .    .    .    .    .    .    .
i 3 12.0 6   .061  7.00 1    2    3    4    5    6    7    8    9
i 3 14.0 7   .     8.02 .    .    .    .    .    .    .    .    .
i 3 16.5 9   .     7.10 .    .    .    .    .    .    .    .    .
i 3 17.5 8   .     6.02 .    .    .    .    .    .    .    .    .
i 3 18.5 8   .     9.04 .    .    .    .    .    .    .    .    .
i 3 20.0 3   .0305 7.00 1    2    3    4    5    6    7    8    9
i 3 21.0 4   .     8.02 .    .    .    .    .    .    .    .    .
i 3 22.5 4   .     7.10 .    .    .    .    .    .    .    .    .
i 3 23.5 2   .     6.02 .    .    .    .    .    .    .    .    .
i 3 24.5 2   .     9.04 .    .    .    .    .    .    .    .    .
i 3 25.5 2   .     7.02 .    .    .    .    .    .    .    .    .
i 3 26.5 2   .     9.00 .    .    .    .    .    .    .    .    .
</CsScore>
</CsoundSynthesizer>
