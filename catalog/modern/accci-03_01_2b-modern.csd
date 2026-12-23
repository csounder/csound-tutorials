<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-03_01_2b-modern.csd: Pitched Drum with rand
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab11@global:i = ftgen(11, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 256, 512, 1)
Tab52@global:i = ftgen(52, 0, 513, 5, 4096, 512, 1)

// accci:     03_01_2b.orc
// modified:  changed randi to rand: brighter noise quality
// timbre:    pitched noise instrument, drum like
// synthesis: additive different units(03)
// units: noise/inharm/fundamental
// coded:     jpg 9/93

instr 1  // *****************************************************************
  dur:i = p3
  amp7:i = p4
  fq1:i = p5
  amp2:i = p4 * 0.8
  fq3:i = p5 * 0.1
  amp4:i = p4 * 0.3

  a5:a = rand:a(amp7, 1500)
  a5 = oscili:a(a5, 1 / dur, 52)
  a5 = oscili:a(a5, 4000, 1)

  a3:a = oscili:a(amp4, 1 / dur, 52)
  a3 = oscili:a(a3, fq3, 11)

  a1:a = oscili:a(amp2, 1 / dur, 51)
  a1 = oscili:a(a1, fq1, 1)

  outall a1 + a3 + a5
endin
</CsInstruments>
<CsScore>
// ACCCI: 03_01_2B.SCO
// source: risset2.sco, M.I.T.(1993)
// coded: jpg 8/93

// GEN functions
// waveforms

// envelopes

// score
t0 60 10 120

//  start idur iamp7 ifq1
i 1 0     1    .183  100
i 1 +     .    .     200
i 1 .     .    .     300
i 1 .     .    .     400
i 1 .     .    .     500
i 1 .     .    .     600
i 1 .     .    .     700
i 1 .     .    .     800
i 1 .     .    .     900
i 1 .     .    .     1000
s

t0 480

i 1 0 1 .183 1000
i 1 + . .    900
i 1 . . .    800
i 1 . . .    700
i 1 . . .    600
i 1 . . .    500
i 1 . . .    400
i 1 . . .    300
i 1 . . .    200
i 1 . . .    100

e
</CsScore>
</CsoundSynthesizer>
