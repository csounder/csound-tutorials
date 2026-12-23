<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-43_01_3-modern.csd: Buzz with expseg
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

// accci:        43_01_3.orc
// synthesis:    (g)buzz(43)
// basic instrument(01)
// EXPSEG envelope(3)
// coded:        jpg 10/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = p5
  nmh:i = p6

  env:a = expseg:a(0.1, 1 / 10 * dur, amp, 9 / 10 * dur, 0.1)
  src:a = buzz(env, fqc, nmh, 1)
  outall src / 32768
endin
</CsInstruments>
<CsScore>
// ACCCI: 43_01_3.SCO
// coded: jpg 10/93

// GEN functions

// score

//        idur   iamp   ifqc    inh
i 1 0 2 8000 125 5
i 1 + . .    .   10
i 1 . . .    .   15
i 1 . . .    .   20
i 1 . . .    .   40
e
</CsScore>
</CsoundSynthesizer>
