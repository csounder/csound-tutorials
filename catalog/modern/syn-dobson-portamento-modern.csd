<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-dobson-portamento-modern.csd: Legato and Portamento
// Richard Dobson. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// Richard Dobson
// portamento.orc
// p7 is the amp of the next note, for us to ramp towards
// p8 is amp of previous note, to ramp from.
// p9 is the peak amp (expression)

instr 1
  dur:i = abs(p3)
  pch:k = p5
  pramp:i = 0.1
  i1:i = -1                                       // phase for tied note
  iamp:i = p4                                     // tied note starts at score amp
  ir:i = tival()
  tigoto start
  i1 = 0                                          // first note, reset phase
  iamp = 0                                        // set start amp
start:
  // base amplitude ramp from previous note to next note
  amp:a = linseg:a(iamp, 0.05, p4, dur - 0.1, p4, 0.05, p7)
  // skip pitch ramp generation if not needed
  if ir == 0 || p6 == p5 kgoto slur
  pchramp:k = linseg:k(p6, pramp, p5, dur - pramp, p5)
  pch = pchramp
slur:
  aslur:a = linseg:a(0, dur / 2, p8, dur / 2, 0)  // expression envelope
  aamp:a = amp + aslur
  sig:a = oscili:a(aamp, pch, 1, i1)
  outall sig / 32768
endin
</CsInstruments>
<CsScore>
// portamento.sco

// p8 sets size of expression swell (additive),
// p4 sets base amp for note
// use + notation to ensure notes connect cleanly as monophonic
// 1      2     3       4     5     6     7         8
//No. start dur base-amp pch ppch nextamp expramp
i 1   0     -1  5000     333 333  np4     10000
i 1   +     -2  2000     523 pp5  np4     3000
i 1   +     -1  11000    417 pp5  np4     4000
i 1   +     2   2000     465 pp5  0       10000
// second legato voice at the octave, using fractional i1 notation
i 1.1 0 -1 5000  666  333 np4 10000
i 1.1 + -2 2000  1046 pp5 np4 3000
i 1.1 + -1 11000 834  pp5 np4 4000
i 1.1 + 2  2000  930  pp5 0   10000
e
</CsScore>
</CsoundSynthesizer>
