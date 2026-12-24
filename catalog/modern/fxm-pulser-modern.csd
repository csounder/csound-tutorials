<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pulser-modern.csd: Pulser
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, .001, 128, 1, 256, 1, 129, .001)
Tab3@global:i = ftgen(3, 0, 8, -2, .01, .03, .06, .08, .10, .13, .15, .18)

// Pulser Orc - Developed in class on 10-17-2000
// This implements an alternative method of repetitively triggering
// an envelope, which allows the trigger (pulse) rate to vary while
// keeping the envelope duration constant. The idea is to use a
// phasor to access a table containing an envelope (gating) function.
// The table unit is set for a normalized index, and the phasor's
// output scaled in such a way that when the phasor is running at
// a preset maximum speed, its range is 0-1. Consequently, the
// entire table is read through from beginning to end in exactly
// 1/phasorhz seconds. At anything slower than the maximum speed,
// the amplitude of the phasor is made to vary in inverse proportion
// to the phasor's frequency. I.e.,
// phasor amplitude = max phasor freq / current phasor freq
// Since the table unit is set for a normalized index (0-1), and
// the optional wrap flag is not enabled, an index value that is
// greater than 1 will simply return the last value in the table.
// And since the phasor amplitude (table index) range will begin to
// exceed 1 as soon as the phasor frequency goes below its preset
// maximum, and will vary inversely in proportion to the phasor's
// frequency, the entire table will always be read from beginning to
// end at exactly the same rate, regardless of the phasor frequency.

instr 1                                                // basic pulser instrument w/random pitches
  sinefn:i = 1                                         // audio wave shape func
  gatefn:i = 2                                         // envelope (gating) func
  maxamp:i = 20                                        // highest value table index will have
  maxhz:i = 20                                         // fastest rate of pulsing
  minhz:i = 2                                          // slowest rate of pulsing
  icent:i = octpch(p5)
  maxrnd:i = 2
  plshz:k = linseg:k(maxhz, p3 / 2, minhz, p3 / 2, maxhz) // pulse freq control
  phase:a = phasor:a(plshz)                            // changing pulse freq
  index:a = phase * maxamp / plshz                     // change phase amp inv of freq
  gate:a = tablei:a(index, gatefn, 1)                  // the gate
  kpitch:k = randh:k(maxrnd, plshz)                    // get random pitch offset
  sig:a = oscili:a(gate, cpsoct(icent + kpitch), sinefn) // the sound
  outall sig * p4
endin

instr 2                                                // pulser with contstrained random pitches
  sinefn:i = 1                                         // audio wave shape func
  gatefn:i = 2                                         // envelope (gating) func
  maxamp:i = 20                                        // highest value table index will have
  maxhz:i = 20                                         // fastest rate of pulsing
  minhz:i = 2                                          // slowest rate of pulsing
  maxrnd:i = 7.999                                     // almost 8, but not quite
  pitfn:i = 3                                          // table of acceptable intervals
  last:k init 0                                        // variable to remember our last pitch with
  plshz:k = linseg:k(maxhz, p3 / 2, minhz, p3 / 2, maxhz) // pulse freq control
  phase:a = phasor:a(plshz)                            // changing pulse freq
  index:a = phase * maxamp / plshz                     // change phase amp inv of freq
  gate:a = tablei:a(index, gatefn, 1)                  // the gate
  pitno:k = randh:k(maxrnd, plshz)
  kpitch:k = table:k(pitno, pitfn, 0, 0, 1)
  // A problem to solve: how can we avoid repeating the same pitch
  // with this instrument? The following doesn't work, we learned,
  // because we need to check on each new random number, not every k.
  // kpitch = (kpitch == klast ? kpitch - 1 : kpitch)
  // klast = kpitch
  sig:a = oscili:a(gate, cpspch(p5 + kpitch), sinefn)  // the sound
  outall sig * p4
endin
</CsInstruments>
<CsScore>
// test score for the pulser instruments

// the gating (envelope) function

// the interval table for random pentatonic pitches

// nn st dur amp pch

i 1 0 20 .854 9.00

i 2 20 20 .854 9.00
</CsScore>
</CsoundSynthesizer>
