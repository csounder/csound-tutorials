<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-fm-two-modulators-modern.csd: Virtual Sound: Two Modulators
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// fm2.orc

instr 1

  // 1st MODULATOR
  mfrq:i = p4                                 // modulating freq
  ndmax:i = p5                                // max index value
  ndxatk:i = p6                               // rise time for the index envelope
  ndxperc:i = p7                              // percentage of indmax for decay (in decimals:
  // 0.80=80%). When indmax = 100, the modulation
  // index will go from 0 to 100 over indxatk seconds, then if indxperc = 0.80,
  // it decays to 80. When indxperc=1 there's no decay, and the index value
  // remains unchanged. Were indxperc=1.2, there would be a further increase in
  // the index, up to 120. This second portion of the envelope (be it decay,
  // sustain or further increase) takes place in p3-indxatk-indxrel seconds, i.e.
  // in a time equal to the note duration minus attack time and release time. In
  // the last envelope portion, the index goes down to 0 in indxrel seconds (we
  // write 0.001 instead of 0 because the envelope is generated with expseg, see
  // chap.1).

  ndxrel:i = p8                               // release time

  // 1st modulator index envelope
  indxenv:k = expseg:k(0.001, ndxatk, ndmax, p3 - ndxatk - ndxrel, ndmax * ndxperc, ndxrel, 0.001)

  // 2nd MODULATOR
  mfrq2:i = p9                                // modulating freq
  ndmax2:i = p10                              // max index value
  ndxatk2:i = p11                             // rise time for index envelope
  ndxperc2:i = p12                            // percentage of indmax2 for decay (see above)
  ndxrel2:i = p13                             // release time

  // 2nd modulator index envelope
  indxenv2:k = expseg:k(0.001, ndxatk2, ndmax2, p3 - ndxatk2 - ndxrel2, ndmax2 * ndxperc2, ndxrel2, 0.001)

  // carrier
  camp:i = p14                                // carrier amp (0-32768)
  cfrq:i = p15                                // carrier freq(Hz)
  atk:i = p16                                 // rise time
  perc:i = p17                                // percentage of icamp for decay
  rel:i = p18                                 // release time

  // carrier amplitude envelope
  envc:k = expseg:k(0.001, atk, camp, p3 - atk - rel, camp * perc, rel, 0.001)

  mod1:a = oscili:a(indxenv * mfrq, mfrq, 1)  // 1st modulator
  mod2:a = oscili:a(indxenv2 * mfrq2, mfrq2, 1) // 2nd modulator
  car:a = oscili:a(envc, cfrq + mod1 + mod2, 1) // carrier

  outall car / 11703
endin
</CsInstruments>
<CsScore>
// fm2.sco
//p1 p2 p3 p4  p5 p6 p7  p8 p9  p10 p11 p12 p13 p14   p15 p16 p17 p18
i 1  0  10 100 8  2  .80 1  125 10  2   6   2   10000 200 .1  .90 3
</CsScore>
</CsoundSynthesizer>
