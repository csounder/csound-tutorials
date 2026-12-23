<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_01_2-modern.csd: FOF Tutorial 2: an Amplitude Envelope
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_01_2.orc
// synthesis:    FOF (45)
// Tutorial FOF(01)
// LINSEG envelope(2)
// coded:        jpg 3/94

instr 1  // *****************************************************************
  dur:i = p3
  ifq:i = p4

  env:a = linseg:a(0, dur * 0.3, 0.61, dur * 0.4, 0.458, dur * 0.3, 0)

  // koct                       ifna     idur
  // xamp  xfund  xform  kband kris  kdur kdec iolaps ifnb
  a1:a = fof(env, ifq, 650, 0, 40, 0.003, 0.02, 0.007, 5, 1, 19, dur)
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_01_2.SCO
// coded: jpg 3/94

// GEN functions

// score

// istart idur ifq

i 1 0 3 200

e
</CsScore>
</CsoundSynthesizer>
