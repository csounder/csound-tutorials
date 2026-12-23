<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_01_10-modern.csd: FOF Tutorial 10: Length and End of the Grains
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_01_10.orc
// synthesis:    FOF (45)
// Tutorial FOF(01)
// duration and decay of successive FOF granules(10)
// coded:        jpg 3/94

instr 1                            // *********************************************************************
  dur:i = p3

  k1:k = expon:k(0.3, dur, 0.003)  // kdur & kdec contour

  // koct                       ifna     idur
  // xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
  a1:a = fof(0.458, 2, 300, 0, 0, 0.003, 0.01 + k1, k1, 2, 1, 19, dur)
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_01_10.SCO
// coded: jpg 3/94

// GEN functions

// score

// istart idur

i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
