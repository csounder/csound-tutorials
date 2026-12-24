<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-harmdist-modern.csd: Loudness Chooses the Harmonics
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, -8, 1, 2048, 1, 2048, .3, 2048, 0, 2049, 0)
Tab3@global:i = ftgen(3, 0, 8193, -8, 0, 4096, .7, 2048, .2, 2049, 0)
Tab4@global:i = ftgen(4, 0, 8193, -8, 0, 4096, .1, 3072, .6, 1025, 0)
Tab5@global:i = ftgen(5, 0, 8193, -8, 0, 4096, .01, 3072, .05, 512, .5, 256, .05, 257, 0)
Tab6@global:i = ftgen(6, 0, 8193, -8, 0, 4096, .05, 3072, .01, 512, .02, 256, .4, 257, 0)

// harmonic distortion
instr 2
  setksmps 1

  iamp:i = p4
  fqc:i = cpspch(p5)
  tabf:i = p6
  tab1:i = p7
  tab2:i = p8
  tab3:i = p9
  tab4:i = p10
  frms:i = 40

  kamp:k = linseg:k(0, 0.1 * p3, iamp, 0.7 * p3, iamp / 2, 0.2 * p3, 0)

  oscf:a = oscil:a(kamp, fqc, 1)
  osc1:a = oscil:a(kamp, fqc * 2, 1)
  osc2:a = oscil:a(kamp, fqc * 3, 1)
  osc3:a = oscil:a(kamp, fqc * 4, 1)
  osc4:a = oscil:a(kamp, fqc * 5, 1)

  krms:k = rms(osc1, frms)
  ndx:k = krms / 16000

  sclf:k = tablei:k(ndx, tabf, 1)
  scl1:k = tablei:k(ndx, tab1, 1)
  scl2:k = tablei:k(ndx, tab2, 1)
  scl3:k = tablei:k(ndx, tab3, 1)
  scl4:k = tablei:k(ndx, tab4, 1)
  outl:a = oscf * sclf + osc1 * scl1 + osc2 * scl2 + osc3 * scl3 + osc4 * scl4
  outr:a = oscf * sclf + osc1 * scl1 + osc2 * scl2 + osc3 * scl3 + osc4 * scl4

  outs outl / 32768, outr / 32768

endin
</CsInstruments>
<CsScore>
// FUNDAMENTAL
// FIRST HARMONIC
// SECOND HARMONIC
// THIRD HARMONIC
// FOURTH HARMONIC

//  Sta Dur Amp   Pitch Fund First Second Third Fourth
i 2 0.0 1   20000 9.00  2    3     4      5     6
i 2 0.5 1   20000 8.05  .    .     .      .     .
i 2 1.0 1   20000 7.07  .    .     .      .     .
i 2 1.5 1   20000 6.00  .    .     .      .     .
</CsScore>
</CsoundSynthesizer>
