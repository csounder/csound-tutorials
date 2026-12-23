<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_01_1-modern.csd: Bare FM
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// accci:     20_01_1.orc
// synthesis: FM(20),
// simple FM (01), basic design(1)
// source:    Chowning (1973)
// coded:     jpg 8/92

instr 1                                   // *****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = 1
  imax:i = p6
  fq2:i = p7
  if2:i = 1
  mod:a = oscili:a(imax * fq2, fq2, if2)  // modulator
  env:a = linen:a(amp, 0.1, dur, 0.1)     // prevent clicks
  a1:a = oscili:a(env, fq1 + mod, if1)    // carrier
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_01_1.SCO
// coded: jpg 8/92

// GEN functions
// carrier

// score
//       idur iamp   ifq1  imax  ifq2                             c:m = 1:1
i 1 1 1 .244 200 1 200
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .

s
// section 2
//       idur iamp   ifq1  imax  ifq2                             c:m = 1:2
i 1 1 1 .244 200 1 400
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .
s
// section 3
//       idur iamp   ifq1  imax  ifq2                             c:m = 1:3
i 1 1 1 .244 200 1 600
i 1 + . .    .   2 .
i 1 . . .    .   3 .
i 1 . . .    .   4 .
i 1 . . .    .   5 .
s
// section 4
//       idur iamp   ifq1  imax  ifq2          c:m = 1:1, 1:2, 1:3, 1:4, 1:5
i 1 1 1 .244 200 1 200
i 1 + . .    .   . 400
i 1 . . .    .   . 600
i 1 . . .    .   . 800
i 1 . . .    .   . 1000
e
</CsScore>
</CsoundSynthesizer>
