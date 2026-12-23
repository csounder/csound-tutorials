<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-45_33_1-modern.csd: FOF Male Voice Singing A
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// accci:        45_33_1.orc
// synthesis:    FOF(45)
// Summed FOF generators(33)
// aaaah.. (1)
// coded:        jpg 3/94

instr 1                                       // *****************************************************************
  dur:i = p3
  ifq:i = p4

  k1:k = oscil:k(2, 4, 1)                     // vibrato
  k2:k = linseg:k(0, dur / 2, 0, dur / 2, 1)  // octaviation coefficient

  // koct                      iolaps  ifnb
  // xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur

  a1:a = fof(0.305, ifq + k1, 500, k2, 120, 0.003, 0.017, 0.005, 2, 1, 19, dur)
  a2:a = fof(0.244, ifq + k1, 850, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur)
  a3:a = fof(0.183, ifq + k1, 2500, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur)
  a4:a = fof(0.122, ifq + k1, 3500, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur)
  a5:a = a1 + a2 + a3 + a4

  display a5, 0.1
  outs a5, a5
endin
</CsInstruments>
<CsScore>
// ACCCI: 45_33_1.SCO
// coded: jpg 3/94

// GEN functions

// score

//  istart idur ifq
i 1 0      2    100
i 1 +      .    110
e
</CsScore>
</CsoundSynthesizer>
