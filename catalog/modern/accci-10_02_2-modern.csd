<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-10_02_2-modern.csd: Noise Bands by Ring Modulation
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // sinus

// accci:        10_02_2.orc
// timbre:       noise spectra, control bandwidth(ifqr), center freq(ifq1)
// synthesis:    Random Number Generation(10)
// randi(02)
// LINEN envelope on RANDI ring modulates an oscillator (2)
// source:       Dodge(1985), p.92
// coded:        jpg 8/92

instr 1                                 // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = p6
  fqr:i = p7
  rise:i = 0.2
  dec:i = 0.3

  env:k = linen:k(amp, rise, dur, dec)  // envelope
  ran:k = randi:k(env, fqr)             // random numbers
  a1:a = oscili:a(ran, fq1, if1)        // applied to amplitude slot
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 10_02_2.SCO
// coded: jpg 10/93

// GEN functions

// score

//     idur  iamp   ifq1  if1 ifqr ;control of pitched-ness in % can be added

i 1 0 1 .244 400 1 80
i 1 2 1 .    .   . 40
i 1 4 1 .    .   . 20

e
</CsScore>
</CsoundSynthesizer>
