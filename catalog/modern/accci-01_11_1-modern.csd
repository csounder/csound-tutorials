<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_11_1-modern.csd: Tremolo with Random Variation
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 1, 0, 49, .8, 100, .9, 50, .7, 150, .2, 162, 0)

// accci:     01_11_1.orc
// synthesis: simple(01),
// LFO modulating amplitude of basic instrument + % random
// amplitude variation (11)
// coded:     jpg 10/93

instr 1                              // ****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = p6
  if2:i = p7
  fq3:i = p8
  perc:i = p9                        // random amplitude in percent of iamp
  fqr:i = p10                        // frequency of bingo

  a4:a = randi:a((amp / 100) * perc, fqr) // % random amplitude variation

  a3:a = oscili:a(a4 + amp, fq3, 1)  // LFO modulating amplitude

  a2:a = oscili:a(a3, 1 / dur, if2)  // envelope

  a1:a = oscili:a(a2, fq1, if1)      // waveform
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_11_1.SCO
// coded: jpg 10/93

// GEN functions
// waveform

// envelope

//  score                                   LFO     RAND
//instr 1  idur iamp ifq1 if1 if2 ifq3 iperc ifqr
i 1     1  1.5  .244 1109 1   31  4    1     40
i 1     3  .    .    .    .   .   .    50    .
i 1     6  .    .    .    .   .   .    80    .
i 1     9  .    .    .    .   .   .    1     110
i 1     12 .    .    .    .   .   .    50    .
i 1     15 .    .    .    .   .   .    80    .
e
</CsScore>
</CsoundSynthesizer>
