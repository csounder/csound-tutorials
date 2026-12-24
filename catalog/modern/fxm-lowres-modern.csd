<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lowres-modern.csd: Loop through a Resonant Low-Pass
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// lowres.orc
// Initialize the global variables.

// Instrument #1.
instr 1
  // Use a nice sawtooth waveform.
  sig:a = diskin2:a("dl_break2.aif", 1, 0, 1)

  // Vary the cutoff frequency from 30 to 300 Hz.
  cutoff:k = line:k(30, p3, 300)
  resonance:k = p4

  // Apply the filter.
  a1:a = lowres(sig * 0.4, cutoff, resonance)

  outall a1 * 0.86
endin

// lowres.orc
</CsInstruments>
<CsScore>
i 1 0 7 10
i 1 8 7 3
e
</CsScore>
</CsoundSynthesizer>
