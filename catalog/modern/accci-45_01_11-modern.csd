<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_01_11-modern.csd: FOF Tutorial 11: Width of the Formant
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_01_11.orc
// synthesis:    FOF (45)
// Tutorial FOF(01)
// bandwidth and skirtwidth of successive FOF granules(11)
// coded:        jpg 3/94

instr 1  // *********************************************************************
  dur:i = p3

  band:k = linseg:k(100, dur / 4, 0, dur / 4, 100, dur / 2, 100)
  ris:k = linseg:k(0.003, dur / 2, 0.003, dur / 4, 0.01, dur / 4, 0.003)

  // koct                       ifna     idur
  // xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
  a1:a = fof(0.427, 100, 440, 0, band, ris, 0.02, 0.007, 3, 1, 19, dur)
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_01_11.SCO
// coded: jpg 3/94

// GEN functions

// score

// istart idur

i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
