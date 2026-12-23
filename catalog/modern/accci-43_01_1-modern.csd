<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-43_01_1-modern.csd: Buzz with linen
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)

// accci:        43_01_1.orc
// synthesis:    (g)buzz(43)
// basic instrument(01)
// LINEN envelope(1)
// coded:        jpg 10/93
// note:
// shows how buzz reacts to different frequencies...
// very low range... buzzy indeed
// stems from the fact that all amps are 1 ...

// some octaves buzz with linen

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = p5
  nmh:i = int(sr / 2 / fqc)

  env:a = linen:a(amp, 0.2, dur, 0.2)
  src:a = buzz(env, fqc, nmh, 1)
  outall src

endin
</CsInstruments>
<CsScore>
// ACCCI: 43_01_1.SCO
// coded: jpg 10/93

// GEN functions

// score

//      idur  iamp  ifqc
i 1 0 2 .244 55
i 1 + . .    110
i 1 . . .    440
i 1 . . .    1760
i 1 . . .    3520
i 1 . . .    7040

e
</CsScore>
</CsoundSynthesizer>
