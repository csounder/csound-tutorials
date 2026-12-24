<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-toot13-modern.csd: Toot 13
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 2048, 19, .5, 1, 270, 1)  // SINE QUADRANT RISE

instr 13
  amp:i = ampdbfs(p4) / 2  // amp scaled for two sources
  pluckamp:i = p6          // p6: % of total amplitude, 1=db amp as in p4
  pluckdur:i = p7 * p3     // p7: % of total duration, 1=entire note duration
  pluckoff:i = p3 - pluckdur

  fmamp:i = p8             // p8: % of total amplitude, 1=db amp as in p4
  fmrise:i = p9 * p3       // p9: % of total duration, 1=entire note duration
  fmdec:i = p10 * p3       // p10: % of total duration
  fmoff:i = p3 - (fmrise + fmdec)
  ndex:i = p11
  vibdepth:i = p12
  vibrate:i = p13
  formantamp:i = p14       // p14: % of total amplitude, 1=db amp as in p4
  formantrise:i = p15 * p3 // p15: % of total duration, 1=entire note duration
  formantdec:i = p3 - formantrise

  kpluck:k = linseg:k(pluckamp, pluckdur, 0, pluckoff, 0)
  pluck1:a = pluck(amp, p5, p5, 0, 1)
  pluck2:a = pluck(amp, p5 * 1.003, p5 * 1.003, 0, 1)
  apluck:a = kpluck * (pluck1 + pluck2)

  kfm:k = linseg:k(0, fmrise, fmamp, fmdec, 0, fmoff, 0)
  ndx:k = kfm * ndex
  fm1:a = foscil(amp, p5, 1, 2, ndx, 1)
  fm2:a = foscil(amp, p5 * 1.003, 1.003, 2.003, ndx, 1)
  afm:a = kfm * (fm1 + fm2)

  kformant:k = linseg:k(0, formantrise, formantamp, formantdec, 0)
  vib:k = oscil:k(vibdepth, vibrate, 1)
  frmt1:a = fof(amp, p5 + vib, 650, 0, 40, 0.003, 0.017, 0.007, 4, 1, 2, p3)
  frmt2:a = fof(amp, (p5 * 1.001) + vib * 0.009, 650, 0, 40, 0.003, 0.017, 0.007, 10, 1, 2, p3)
  aformant:a = kformant * (frmt1 + frmt2)

  outs apluck + afm + aformant, apluck + afm + aformant
endin
</CsInstruments>
<CsScore>
// TOOT13.SCO

// pluckamp = p6 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
// pluckdur = p7*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE

// fmamp = p8 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
// fmrise = p9*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE
// fmdec = p10*p3 - % OF TOTAL DURATION
// index = p11 - NUMBER OF SIGNIFICANT SIDEBANDS: P11 + 2
// vibdepth = p12
// vibrate = p13
// formantamp = p14 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
// formantrise = p15*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE
f 0 1
f 0 2
f 0 3
f 0 4
f 0 6
f 0 7
f 0 8
f 0 9
f 0 10
f 0 11
f 0 12
f 0 14
f 0 15
f 0 16
f 0 17
f 0 18
f 0 19
f 0 20
f 0 21
f 0 22
f 0 23
f 0 24
f 0 25
//ins st dur amp frq plkmp plkdr fmmp fmrs fmdc indx vbdp vbrt frmp fris
i 13  0  5   -10 200 .8    .3    .7   .2   .35  8    1    5    3    .5
i 13  5  8   -10 100 .     .4    .7   .35  .35  7    1    6    3    .7
i 13  13 13  -10 50  .     .3    .7   .2   .4   6    1    4    3    .6
e
</CsScore>
</CsoundSynthesizer>
