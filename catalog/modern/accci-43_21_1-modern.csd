<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-43_21_1-modern.csd: Gbuzz with a Moving Spectrum
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 8193, 11, 1, 1)  // single cosine(!) wave

// accci:        43_21_1.orc
// timbre:       various controlled noise spectra
// synthesis:    (g)buzz(43)
// kratio envelope(21)
// LINEN envelope(1)
// coded:        jpg 10/93

instr 1                                                   // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = p5
  nmh:i = int(sr / 2 / fqc)
  ilh:i = 1
  ifn:i = 5                                               // stored cosine function

  env:a = linen:a(amp, 0.2, dur, 0.2)                     // amp envelope
  ratio:k = linseg:k(1, dur / 2, 0, dur / 4, 0.8, dur / 4, 0.6) // kratio envelope

  src:a = gbuzz(env, fqc, nmh, ilh, ratio, ifn)
  outs src, src

endin
</CsInstruments>
<CsScore>
// ACCCI: 43_21_1.SCO
// coded: jpg 10/93

// GEN functions

// score

//         idur   iamp   ifqc
i 1 0  10 .244 220
i 1 11 1  .    .
i 1 +  2  .    .
i 1 .  4  .    110

e
</CsScore>
</CsoundSynthesizer>
