<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-risset-drum-modern.csd: Expression: the Drum of Risset
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 400, 2, 112, 1)

// This code is based on the Drum Instrument based on
// Risset's Introductory Catalog of Computer Synthesized Sounds
// see pp.93-94 and figure 3.26 in "Computer Music" - Dodge

instr 1

  // using a oscillator as amp envelope
  // note a1 is input into a1
  // note shape of f2
  // note freq of first a1 is 1/p3 which
  // allows the shape of f2 to 'fit' within dur of p3
  // note first osc is used as amp to second osc
  // note second osc used sine as waveform and standard freq for pitch

  // a1      oscili  p5,1/p3,2
  // kpitch = cpsmidinn(p4)
  // a1 oscili  a1,kpitch ,1
  // kpitch = cpsmidinn(p4)
  // printk2 kpitch
  // out a1

  // expressed as function
  outall oscili(oscili:k(p5, 1 / p3, 2), cpsmidinn(p4), 1)

endin
</CsInstruments>
<CsScore>
// oscili waveform

// amp envelopes
// uses Gen05
// f2 0 512 5 1 512 2

//  start dur freq           amp
i 1 1.00  1   [~ * 40 + 60 ] .75
i 1 3.00  2   [~ * 40 + 60 ] .75
i 1 6.00  .75 [~ * 40 + 60 ] .75
i 1 8.00  .8  [~ * 40 + 60 ] .75
i 1 10.00 4   [~ * 40 + 60 ] .75

e
</CsScore>
</CsoundSynthesizer>
