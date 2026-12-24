<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vcella-modern.csd: Cellular Automaton in a Table
// Anthony Kozar. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab10@global:i = ftgen(10, 0, 16, -2, 0, 1, 0, 0, 1, 0, 0, 2, 2, 0, 0, 1, 0, 0, 1, 0)
Tab11@global:i = ftgen(11, 0, 16, -2, 1, 0, 3, 2, 1, 0, 0, 2, 1, 0)

// vcella.csd
// by Anthony Kozar

// This file demonstrates some of the new opcodes available in
// Csound 5 that come from Gabriel Maldonado's CsoundAV.

// Cellular automata-driven oscillator bank using vcella and adsynt
instr 1
  dur:i = p3
  CArate:i = p4                           // number of times per second the CA calculates new values

  // f-tables for CA parameters
  CAinit:i = p5                           // CA initial states
  CArule:i = p6                           // CA rule values
  // The rule is used as follows:
  // the states (values) of each cell are summed with their neighboring cells within
  // the specied radius (+/- 1 or 2 cells).  Each sum is used as an index to read a
  // value from the rule table which becomes the new state value for its cell.
  // All new states are calculated first, then the new values are all applied
  // simultaneously.

  elements:i = ftlen(CAinit)
  numrules:i = ftlen(CArule)
  radius:i = 1

  // create some needed tables
  CAstate:i = ftgen(0, 0, elements, -2, 0) // will hold the current CA states
  freqs:i = ftgen(0, 0, elements, -2, 0)  // will hold the oscillator frequency for each cell
  amps:i = ftgen(0, 0, elements, -2, 0)   // will hold the amplitude for each cell

  // calculate cellular automata state
  trig:k = metro(CArate)                  // trigger the CA to update iCArate times per second
  vcella trig, 0, CAstate, CAinit, CArule, elements, numrules, radius

  // scale CA state for use as amplitudes of the oscillator bank
  vcopy amps, CAstate, elements
  vmult amps, (1 / 3), elements           // divide by 3 since state values are 0-3

  vport amps, 0.01, elements              // need to smooth the amplitude changes for adsynt
  // we could use adsynt2 instead of adsynt, but it does not seem to be working

  // i-time loop for calculating frequencies
  ndex:i = 0
  new:i = 1
  ratio:i = 1.125                         // just major second (creating a whole tone scale)
loop1:
  tablew new, ndex, freqs, 0              // 0 indicates integer indices
  new = new * ratio
  ndex = ndex + 1
  if (ndex < elements) igoto loop1

  // create sound with additive oscillator bank
  freqbase:i = 64
  wavefn:i = 1
  iphs:i = 2                              // random oscillator phases

  env:k = linseg:k(0.0, 0.5, 1.0, dur - 1.0, 1.0, 0.5, 0.0)
  osc:a = adsynt(env, freqbase, wavefn, freqs, amps, elements, iphs)

  outall osc * 0.0767
endin
</CsInstruments>
<CsScore>
// This example uses a 4-state cellular automata
// Possible state values are 0, 1, 2, and 3

// CA initial state
// We have 16 cells in our CA, so the initial state table is size 16

// CA rule
// The maximum sum with radius 1 (3 cells) is 9, so we need 10 values in the rule (0-9)

// Here is our one and only note!
i 1 0 20 4 10 11

e
</CsScore>
</CsoundSynthesizer>
