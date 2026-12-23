<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_01_4-modern.csd: FOF Tutorial 4: from Grains to Timbre
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_01_4.orc
// synthesis:    FOF (45)
// Tutorial FOF(01)
// granular to timbre(4)
// coded:        jpg 3/94

instr 1                                                // *****************************************************************
  dur:i = p3

  afq:a = expseg:a(5, dur * 0.8, 200, dur * 0.2, 150)  // fund. frequency contour

  // koct                        ifna    idur
  // xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
  a1:a = fof(0.458, afq, 650, 0, 40, 0.003, 0.02, 0.007, 5, 1, 19, dur)
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_01_4.SCO
// coded: jpg 3/94

// GEN functions

// score

// istart idur

i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
