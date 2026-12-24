<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-basic1-modern.csd: Slur with One Oscillator
// Richard Dobson. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SIMPLE SINEWAVE INSTRUMENT

// basic1.orc
// used to make a simple slurring instrument, for example
// HENCE THE abs(p3) USAGE

instr 1
  dur:i = abs(p3)                                // p3 is negative for a held note
  ir:i = tival()                                 // is this a tied note?
  att:k = line:k(p4, dur, 0)                     // primary envelope
  if ir == 0 kgoto tone                          // no expreession if first note
  slur:k = linseg:k(0, dur / 2, p4, dur / 2, 0)  // simple swell on tied notes
  att = att + slur
tone:
  sig:a = oscil:a(att, p5, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
// basic1.sco
// TO DEMO SIMPLE TIE MECHANISM FOR A SLUR

// NEG p3 FOR A HELD NOTE, NB: MUST USE abs(p3) IN ORC!
i 1 0   -3  .61  451  // HELD NOTE, BUT p3 STILL CONTROLS ENVELOPE
i 1 1.5 1.5 .153 512  // NO EXPRESSION: TIED NOTE TAKES AMP FROM PREVIOUS NOTE!
e
</CsScore>
</CsoundSynthesizer>
