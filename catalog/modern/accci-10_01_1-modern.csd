<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-10_01_1-modern.csd: Noise from rand
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// accci:        10_01_1.orc
// timbre:       various controlled noise spectra
// synthesis:    Random Number Generation(10)
// rand(01)
// LINEN envelope(1)
// coded:        jpg 10/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  rise:i = 0.4
  dec:i = 0.4

  k1:k = linen:k(amp, rise, dur, dec)
  a1:a = rand:a(k1)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 10_01_1.SCO
// coded: jpg 10/93

// score
// RAND
//        idur  iamp
i 1 0 4 .244

e
</CsScore>
</CsoundSynthesizer>
