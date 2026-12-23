<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-addit5-modern.csd: Away in a Manger with Wavetables
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .33, .25, .2, .167)
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .5, 0, .333, 0, .25, 0, .2, 0, .167)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, .3, .1, 0, .2, .02, 0, .1, .04)
Tab5@global:i = ftgen(5, 0, 16384, 10, 1, .5, .33, .25, .2, 0, .142, .125, .111)
Tab6@global:i = ftgen(6, 0, 16384, 10, 1, .5, .33, .25, .2, 0, .142, .125, .111, 0, .100, 0, .09, 0, .08, .01, .06, .015)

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

// Saw Wave 1/n series

// Square Wave 1/n odd series

// Irregular Wave

// Wave 1/n series 1 point missing

// Series with higher harmonics

t0 20

// Away In A Manger
// Treble
//  Sta Dur Amp Freq Table
i 1 0.0 .2  .61 7.07 2
i 1 +   .3  .61 7.07 2
i 1 .   .1  .61 7.05 2
i 1 .   .2  .61 7.04 2
i 1 .   .2  .61 7.04 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 7.00 2
i 1 .   .2  .61 7.00 2
i 1 .   .2  .61 6.11 2
i 1 .   .2  .61 6.09 2
i 1 .   .4  .61 6.07 2
i 1 .   .2  .61 6.07 2
i 1 .   .3  .61 6.07 2
i 1 .   .1  .61 6.09 2
i 1 .   .2  .61 6.07 2
i 1 .   .2  .61 6.07 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 6.11 2
i 1 .   .2  .61 6.09 2
i 1 .   .2  .61 6.07 2
i 1 .   .2  .61 7.00 2
i 1 .   .4  .61 7.04 2
i 1 .   .2  .61 7.07 2
i 1 .   .3  .61 7.07 2
i 1 .   .1  .61 7.05 2
i 1 .   .2  .61 7.04 2
i 1 .   .2  .61 7.04 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 7.00 2
i 1 .   .2  .61 7.00 2
i 1 .   .2  .61 6.11 2
i 1 .   .2  .61 6.09 2
i 1 .   .4  .61 6.07 2
i 1 .   .2  .61 6.07 2
i 1 .   .3  .61 7.05 2
i 1 .   .1  .61 7.04 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 7.04 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 7.00 2
i 1 .   .2  .61 7.02 2
i 1 .   .2  .61 6.09 2
i 1 .   .2  .61 6.11 2
i 1 .   .4  .61 7.00 2
</CsScore>
</CsoundSynthesizer>
