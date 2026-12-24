<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lowresx-modern.csd: A Stack of Low-Pass Filters
// Kevin Conder. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// lowresx.orc
// Written by Kevin Conder
// Initialize the global variables.

// Instrument #1 - play the sawtooth waveform through a
// stack of filters.
instr 1
  // Use a nice sawtooth waveform.
  sig:a = diskin2:a("dl_break2.aif", 1, 0, 1)
  sig = sig * 32768

  // Vary the cutoff frequency from 30 to 300 Hz.
  cutoff:k = line:k(30, p3, 300)
  resonance:k = 3
  numlayer:i = 2

  alr:a = lowresx(sig, cutoff, resonance, numlayer)

  // It gets loud, so clip the output amplitude to 30,000.
  a1:a = clip(alr, 1, 20000)
  outall a1 / 32768
endin

// lowresx.orc
</CsInstruments>
<CsScore>
// lowresx.sco
// Written by Kevin Conder
// Table #1, a sine wave for the vco opcode.

// Play Instrument #1 for two seconds.
i 1 0 8
e
// lowresx.sco
</CsScore>
</CsoundSynthesizer>
