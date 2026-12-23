<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-10_02_1-modern.csd: Noise from randi
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:        10_02_1.orc
// timbre:       various controlled noise spectra
// synthesis:    Random Number Generation(10)
// randi(03)
// LINEN envelope(1)
// notes:        serves to produce input files for PLUCK
// coded:        jpg 10/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  ifr:i = p5
  rise:i = 0.4
  dec:i = 0.4

  k1:k = linen:k(amp, rise, dur, dec)
  a1:a = randh:a(k1, ifr)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 10_02_1.SCO
// coded: jpg 10/93

// score
// RANDI
//        idur  iampr    ifr
i 1 0 1 .244 10000
i 1 + . .    5000
i 1 . . .    2500
i 1 . . .    2000
i 1 . . .    1000
i 1 . . .    500
i 1 . . .    250
i 1 . . .    125
i 1 . . .    50
i 1 . . .    25

e
</CsScore>
</CsoundSynthesizer>
