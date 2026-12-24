<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-wayne-modern.csd: Tied Notes, Step by Step
// MIT, examples from the class. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// The idea is to use
// p7=0 :    an isolated note.
// p7=1 :    the beginning of a series of tied notes.
// p7=2 :    the middle of tied note series
// p7>2 :    end of a tied note series.

instr 1
  if p7 != 0 goto tistart
  // no tied note, normal atk, dcy.
  sst:i = p3 - 0.3  // chop with kgate
  gate:k = linseg:k(0., 0.1, 0.854, sst, 0.854, 0.1, 0., 0.1, 0.)
  goto sing
tistart:
  if p7 != 1 goto tikeep
  // hold the final amplitudes, no init
  ihold
  sst = p3 - 0.1    // chop with kgate
  gate = linseg:k(0, 0.1, 0.854, sst, 0.854)
  goto sing
tikeep:
  if p7 != 2 goto tistop
  // middle of a tied (held) series
  ihold
  gate = 0.854
  goto sing
tistop:
  sst = p3 - 0.2    // chop with kgate
  // end a tied series
  gate = linseg:k(0.854, sst, 0.854, 0.1, 0, 0.1, 0)
  goto sing
sing:
  kf0:k = expseg:k(p4, p3 * 0.25, p4, p3 * 0.5, p5, p3 * 0.25, p5)
  gsig@global:a = oscili:a(gate, kf0, 1)
  outall gsig
endin
</CsInstruments>
<CsScore>
i 1 1 1 220 440 0 0
i 1 + . 220 440 0 1
i 1 + . 440 110 0 2
i 1 + . 110 330 0 3
i 1 + . 220 440 0 0
i 1 + . 220 440 0 1
i 1 + . 440 880 0 2
i 1 + . 880 110 0 2
i 1 + . 110 440 0 3
i 1 + . 220 440 0 0
e
</CsScore>
</CsoundSynthesizer>
