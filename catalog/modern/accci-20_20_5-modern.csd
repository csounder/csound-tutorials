<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_20_5-modern.csd: Morrill Trumpet, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab31@global:i = ftgen(31, 0, 512, -7, -1, 150, .1, 110, 0, 252, 0)  // portamento deviation function

// accci:     20_20_5.orc
// synthesis: FM(20),
// double-carrier FM, dynamic spectral evolution (20)
// trumpet (5)
// source:    Morrill(1977)
// coded:     jpg 10/93

instr 1               // *****************************************************************
  dur:i = p3
  amp:i = p4 / 1.2
  fq1:i = p5
  max1:i = p6
  fq2:i = p7
  max2:i = p8
  fqm:i = fq1
  ratio:i = max2 / max1

  vibwidth:i = 0.007  // vibrato generator
  randev:i = 0.007
  fqr:i = 125
  vibrate:i = 7
  portdev:i = 0.03

  // vibrato signal

  width:k = linseg:k(0, 0.6, vibwidth, dur - 0.6 - 0.2, vibwidth, 0.2, 0)
  kv1:k = randi:k(randev, fqr)
  kv2:k = oscili:k(width, vibrate, 1)
  kv3:k = oscili:k(portdev, 1 / dur, 31)
  kv:k = (1 + kv1) * (1 + kv2) * (1 + kv3)

  // double-carrier, single modulator instrument

  dyn:k = linseg:k(0, 0.03, 1, dur - 0.03 - 0.01, 0.9, 0.01, 0)
  mod:a = oscili:a(dyn * fqm * max1, fqm * kv, 1)

  amp1:k = linseg:k(0, 0.03, 1, dur - 0.03 - 0.15, 0.9, 0.15, 0)
  a1:a = oscili:a(amp1 * amp, mod + (fq1 * kv), 1)

  amp2:k = linseg:k(0, 0.03, 1, dur - 0.03 - 0.3, 0.9, 0.3, 0)
  a2:a = oscili:a(amp2 * amp * 0.2, (mod * ratio) + (fq2 * kv), 1)

  outall a1 + a2
endin
</CsInstruments>
<CsScore>
// ACCCI: 20_20_5.SCO
// coded: jpg 10/93

// GEN functions
// carriers

// envelopes

// score

//     idur iamp ifq1  imax1 ifq2  imax2

i 1 0 1 .244 250 2.66 1500 1.8
i 1 2 2 .    .   .    .    .

e
</CsScore>
</CsoundSynthesizer>
