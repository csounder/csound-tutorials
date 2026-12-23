<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_1b-modern.csd: Electric Piano, Manhattan Blues
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 1024, 10, .158, .316, 1, 1, .282, .112, .063, .079, .126, .071)
Tab12@global:i = ftgen(12, 0, 1024, 10, 1, .282, .089, .1, .071, .089, .050)
Tab31@global:i = ftgen(31, 0, 1024, 7, 0, 20, .99, 380, .4, 400, .2, 224, 0)  // duration < .2sec
Tab51@global:i = ftgen(51, 0, 1025, 5, .0156, 3, 1, 1021, .0156)  // duration > .2sec

// accci:     01_01_1b.orc
// timbre:    electronic piano-like
// synthesis: additive with same units(02)
// basic instrument(01)
// source:    #301 Piano-like Excerpt, Risset(1969)
// coded:     jpg 8/93

instr 1                               // *****************************************************************
  dur:i = p3
  fq1:i = p4
  if1:i = p5
  amp:i = p6
  if2:i = p7

  a2:a = oscili:a(amp, 1 / dur, if2)  // envelope varies with note length
  a1:a = oscili:a(a2, fq1, if1)       // & harmonic richness with pitch
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_1B.SCO
// source: #301 Piano-like Excerpt, Risset(1969)
// coded: jpg 8/93

// GEN functions
// carriers
// f11 is for ifq1 < 250 Hz: ten weighted sinusoids
// f12 is for ifq1 > 250 Hz: seven weighted sinusoids

// envelopes

// score

t 0 150  // tempo is 150 beats per minute:
// durations below change according to ratio 60/150 = idur * .4

//  start idur ifq1 if1 iamp  if2
i 1 0     1.66 104  11  .0916 51  // time 0: pedal on ...
i 1 .     .    175
i 1 .     .    233
i 1 .     .    277  12
i 1 .     .    330

i 1 0.5 1.16 207 11 .0763 51
i 1 .   .    349 12
i 1 .   .    440
i 1 .   .    554  // time 1.66: pedal off

i 1 1.66 .34 104 11 .0916 31
i 1 1.66 .   175
i 1 1.66 .   233
i 1 1.66 .   277 12
i 1 1.66 .   330

i 1 2 1 207 11 .122 51
i 1 . . 349 12
i 1 . . 440
i 1 . . 554

i 1 3 2 104 11 .0763  // time 3: pedal on ...
i 1 . . 147
i 1 . . 165
i 1 . . 196
i 1 . . 233

i 1 4 1 207 11 .0916
i 1 . . 294 12
i 1 . . 330
i 1 . . 392
i 1 . . 494  // time 5: pedal off

s
// section 2: da capo of section 1

t 0 150  // tempo is 150 beats per minute:
// durations below change according to ratio 60/150 = idur * .4

//  start idur ifq1 if1 iamp  if2
i 1 0     1.66 104  11  .0916 51  // time 0: pedal on ...
i 1 .     .    175
i 1 .     .    233
i 1 .     .    277  12
i 1 .     .    330

i 1 0.5 1.16 207 11 .0763 51
i 1 .   .    349 12
i 1 .   .    440
i 1 .   .    554  // time 1.66: pedal off

i 1 1.66 .34 104 11 .0916 31
i 1 1.66 .   175
i 1 1.66 .   233
i 1 1.66 .   277 12
i 1 1.66 .   330

i 1 2 1 207 11 .122 51
i 1 . . 349 12
i 1 . . 440
i 1 . . 554

i 1 3 2 104 11 .0763  // time 3: pedal on ...
i 1 . . 147
i 1 . . 165
i 1 . . 196
i 1 . . 233

i 1 4 1 207 11 .0916
i 1 . . 294 12
i 1 . . 330
i 1 . . 392
i 1 . . 494  // time 5: pedal off

e
</CsScore>
</CsoundSynthesizer>
