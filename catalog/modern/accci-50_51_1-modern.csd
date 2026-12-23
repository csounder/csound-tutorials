<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-50_51_1-modern.csd: Louder Is Brighter
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 8192, 11, 1)

// accci:     50_51_1.orc
// synthesis: subtractive synthesis(50)
// spectrum proportional to amplitude(51)
// source:    Dodge (1985)
// coded:     jpg 11/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  ifq:i = cpspch(p5)
  rise:i = 0.2
  dec:i = 0.2
  nmh:i = sr / 2 / ifq
  iscale:i = 0.1

  env:k = linen:k(amp, rise, dur, dec)
  abuzz:a = gbuzz(env, ifq, nmh, 1, 0.9, 5)
  a1:a = reson(abuzz, 0, env * iscale, 2)
  outall a1 / 32768

endin
</CsInstruments>
<CsScore>
// ACCCI: 50_51_1.SCO
// coded: jpg 11/93

// GEN functions
// envelopes

// score
t 0 80

//  start idur iamp ipch
i 1 0     1    4000 7.00
i 1 +     .    6000 .
i 1 .     .    8000 .
i 1 .     .    8000 7.04
i 1 .     .    8000 7.07
i 1 .     .    .    .
i 1 .     .    7000 7.04
i 1 .     .    4000 7.00

e
</CsScore>
</CsoundSynthesizer>
