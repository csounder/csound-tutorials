<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-two-wave-pad-modern.csd: First Cabbage Synthesizer
// Richard Boulanger. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// instrument will be triggered by keyboard widget
instr 1
  kGain:k init 0.7       // Gain, 0 to 1
  SawGain:k init 0.7     // Saw G, 0 to 1
  SawLFO:k init 0.7      // Saw LFO, 0 to 1
  SquareGain:k init 0.7  // Square G, 0 to 1

  SquareLFO:k init 0.7   // Square LFO, 0 to 1

  Env:k = madsr:k(0.1, 0.2, 0.6, 0.4)
  LFO1:k = lfo:k(SawLFO, 1, 1)

  Saw:a = vco2((p5 / 127 * 0dbfs) * 0.5, cpsmidinn(p4), 0)
  LFO2:k = lfo:k(SquareLFO, 0.6, 1)

  Square:a = vco2((p5 / 127 * 0dbfs) * 0.5, cpsmidinn(p4), 10)
  Mix:a = Saw * (SawGain * LFO1) + Square * (SquareGain * LFO2)
  outs Mix * Env * kGain, Mix * Env * kGain
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.55 48 100
i 1 0.6 0.55 55 80
i 1 1.2 0.55 60 90
i 1 1.8 0.55 63 85
i 1 2.4 0.55 67 95
i 1 3   0.55 72 110
i 1 3.6 0.55 70 90
i 1 4.2 1.1  67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
