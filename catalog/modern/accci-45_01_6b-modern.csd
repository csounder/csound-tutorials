<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_01_6b-modern.csd: FOF Tutorial 6B: Formant Moving Smoothly
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_01_6b.orc
// synthesis:    FOF (45)
// Tutorial FOF(01)
// smooth variation of formant(6B)
// ifmode = 1.
// coded:        jpg 3/94

instr 1  // **********************************************************************
  dur:i = p3

  form:a = line:a(400, dur, 800)

  // koct                       ifna  idur ifmode
  // xamp  xfund  xform  kband kris kdur kdec iolaps ifnb  iphs
  a1:a = fof(0.458, 5, form, 0, 1, 0.003, 0.5, 0.1, 3, 1, 19, dur, 0, 1)
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_01_6B.SCO
// coded: jpg 3/94

// GEN functions

// score

// istart idur

i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
