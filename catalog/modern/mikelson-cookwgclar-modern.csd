<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-cookwgclar-modern.csd: Perry Cook's Clarinet
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, 1, 80, 1, 156, -1, 20, -1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 1)

// Physical Models
// coded:   1/22/97 Hans Mikelson

// clarinet instrument based on perry cook's clarinet

instr 4
  reedbell:a init 0
  fqc:i = cpspch(p5)
  fco:i = p7
  bore:i = 1 / fqc - 15 / sr

  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * p6, p3 - 0.015, 0.55 + 0.3 * p6, 0.01, 0)
  envibr:k = linseg:k(0, 0.1, 0, 0.9, 1, p3 - 1, 1)  // vibrato envelope

  emboff:k = p8                                      // can be used to adjust reed stiffness.

  avibr:a = oscil:a(0.1 * envibr, 5, 3)              // breath pressure.
  pressm:a = env1 + avibr

  refilt:a = tone(reedbell, fco)                     // reflection filter from the bell is lowpass.

  bellreed:a = delay(refilt, bore)                   // the delay from bell to reed.

  // back pressure and reed table look up.

  sum2:a = -pressm - 0.95 * refilt - emboff
  reedtab:a = tablei:a(sum2 / 4 + 0.34, p9, 1, 0.5)
  mult1:a = sum2 * reedtab

  // forward pressure

  sum1:a = pressm + mult1
  reedbell = delay(sum1, bore)
  ofilt:a = atone(reedbell, fco)
  outall ofilt * p4
endin
</CsInstruments>
<CsScore>
// Table for Reed Physical Model

// Sine

// Clarinet
//        Start  Dur      Amp    Pitch   Press  Filter    Embouchure  Reed Table
// (20000)(8.0-9.0) (0-2) (500-1200) (0-1)
i 4 0 1 .183 8.00 1.5 1000 .2 1
i 4 + 1 .    8.01 1.8 1000 .2 1
i 4 . 1 .    8.03 1.6 1000 .2 1
i 4 . 1 .    8.04 1.7 1000 .2 1
i 4 . 1 .    8.05 1.7 1000 .2 1
i 4 . 1 .    8.07 1.7 1000 .2 1
i 4 . 1 .    8.10 1.7 1000 .2 1
i 4 . 1 .    9.00 1.8 1000 .2 1
</CsScore>
</CsoundSynthesizer>
