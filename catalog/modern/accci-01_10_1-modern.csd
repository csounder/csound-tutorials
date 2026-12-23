<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_10_1-modern.csd: Tremolo
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // fundamental
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .2, .08, .07)  // four harmonics
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, .4, .2, .1, .1, .05)  // six harmonics
Tab4@global:i = ftgen(4, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 1, 0, 49, .2, 100, .6, 50, .99, 150, .2, 162, 0)
Tab6@global:i = ftgen(6, 0, 512, 7, 0, 1, 0, 49, .2, 200, .5, 100, .2, 162, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 0, 1, 0, 79, .5, 60, .5, 20, .99, 120, .4, 140, .6, 92, 0)
Tab8@global:i = ftgen(8, 0, 512, 7, 0, 1, 0, 149, .4, 200, .99, 50, .5, 50, .24, 62, 0)

// accci:     01_10_1.orc
// synthesis: simple(01),
// LFO modulating amplitude of basic instrument(10)
// coded:     jpg 10/93

instr 1                          // ****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5                     // frequency of note event
  if1:i = p6                     // choose waveform
  if2:i = p7                     // choose envelope shape
  fq3:i = p8                     // LFO frequency

  a3:a = oscili:a(amp, fq3, 1)   // vibrato

  a2:a = oscili:a(a3, 1 / dur, if2) // envelope

  a1:a = oscili:a(a2, fq1, if1)  // waveform
  outall a1 * 10
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_10_1.SCO
// coded: jpg 10/93

// GEN functions
// waveforms

// envelopes

//  score                                   LFO
//instr 1 idur iamp  ifq1 if1 if2 ifq3
i 1     1 1.5  .0244 1109 1   5   4  // 3 different waveforms
i 1     3 1.5  .0244 1109 2   5   4
i 1     5 1.5  .0244 1109 3   5   4

s

i 1 1 1.5 .0244 1109 1 4 4  // 5 different envelopes
i 1 3 1.5 .0244 .    . 5 4
i 1 5 1.5 .0244 .    . 6 4
i 1 7 1.5 .0244 .    . 7 4
i 1 9 1.5 .0244 .    . 8 4

s

i 1 1 1.5 .0244 1109 1 8 1  // 5 different LFO rates
i 1 3 1.5 .0244 .    . 8 2
i 1 5 1.5 .0244 .    . 8 3
i 1 7 1.5 .0244 .    . 8 4
i 1 9 1.5 .0244 .    . 8 5

e
</CsScore>
</CsoundSynthesizer>
