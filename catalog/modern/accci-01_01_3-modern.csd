<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_3-modern.csd: Linear and Exponential Decay
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab31@global:i = ftgen(31, 0, 1024, 7, 0, 128, 10, 256, 10, 256, -10, 256, -10, 128, 0)  // ca. square wave
Tab11@global:i = ftgen(11, 0, 1024, 10, 1, .5, .3, .2, .15, .12)  // six weighted sinusoids
Tab12@global:i = ftgen(12, 0, 1024, 10, 1, .2, .05)  // three weighted sinusoids
Tab32@global:i = ftgen(32, 0, 8192, 7, 1, 8192, 0)
Tab51@global:i = ftgen(51, 0, 8193, 5, 8192, 8192, 1)

// accci:     01_01_3.orc
// synthesis: simple(01),
// basic instrument(01)
// complex waveform created with GEN 10
// envelope are line functions taken from GEN 07 tables
// source:    #300  Linear  and  Exponential  Decay  Experiments,
// Risset(1969)
// coded:     jpg 8/93

instr 1                               // ****************************************************************
  dur:i = p3
  amp:i = p4
  fq1:i = p5
  if1:i = p6
  if2:i = p7

  a2:a = oscili:a(amp, 1 / dur, if2)  // if2 chooses lin or exp decay
  a1:a = oscili:a(a2, fq1, if1)       // if1 chooses waveform
  outall a1

endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_3.SCO
// source: #300 Linear and Exponential Decay Experiments,
// Risset(1969)
// coded: jpg 8/93

// GEN functions
// waveforms

// envelopes

// score

//  start idur iamp ifq1 if1 if2
i 1 1     2    .244 440  11  32  // middle
i 1 4     .    .    .    .   51

i 1 7  4 . . . 32  // long
i 1 12 . . . . 51

i 1 17 1 . . . 32  // short
i 1 19 . . . . 51

i 1 21 .51 . . . 32  // shorter
i 1 23 .   . . . 51
e
</CsScore>
</CsoundSynthesizer>
