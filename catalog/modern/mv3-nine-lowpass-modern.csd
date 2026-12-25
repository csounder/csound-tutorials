<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-nine-lowpass-modern.csd: Nine Low-Pass Filters in a Stack
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1 - play the sawtooth waveform through a
// stack of filters.
instr 1
  // Use a nice sawtooth waveform.
  sig:a = vco(10000, 440, 1)
  gate:k = linen:k(1, 0.01, p3, 0.1)
  // Vary the cutoff frequency from 30 to 300 Hz.
  cutoff:k = line:k(30, p3, 1000)
  resonance:k = 8
  numlayer:i = 9

  alr:a = lowresx(sig, cutoff, resonance, numlayer)
  alr = balance(alr, sig, 1)
  // It gets loud, so clip the output amplitude to 30,000.
  a1:a = clip(alr, 1, 30000)
  outall (a1 * gate) / 32768

endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave for the vco opcode.

// Play Instrument #1 for two seconds.
i 1 0 4
e
</CsScore>
</CsoundSynthesizer>
