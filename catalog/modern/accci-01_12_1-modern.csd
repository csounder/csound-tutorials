<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_12_1-modern.csd: Random Amplitude
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)

// accci:     01_12_1.orc
// synthesis: simple(01), basic instrument + random amp variation(12)
// coded:     jpg 10/93

instr 1                                    // ****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = p6
  if2:i = p7
  perc:i = p8                              // random amplitude in percent of iamp
  fqr:i = p9                               // frequency of new random numbers

  a3:a = randi:a((amp / 100) * perc, fqr)  // % of amplitude variation

  a2:a = oscili:a(a3 + amp, 1 / dur, if2)  // envelope

  a1:a = oscili:a(a2, fq1, if1)            // waveform
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_12_1.SCO
// coded: jpg 10/93

// GEN functions
// waveform

// envelopes

//  score                                       RANDI
//instr 1  idur iamp ifq1 if1 if2 iperc ifqr
i 1     1  1.5  .244 1109 1   31  1     40
i 1     4  .    .    .    .   .   50    .
i 1     7  .    .    .    .   .   80    .
i 1     10 .    .    .    .   .   200   .
i 1     13 .    .    .    .   .   300   .

e
</CsScore>
</CsoundSynthesizer>
