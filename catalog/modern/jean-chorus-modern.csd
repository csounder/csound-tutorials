<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-chorus-modern.csd: Mono to Stereo Chorus
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode m_chorus(Source:a, Amount:k, kFx:k):(a, a)

  // Set up the dry and wet signal levels
  Wet:k = linlin(kFx, 0, 0.75)
  Dry:k = linlin(kFx, 1, 0.25)

  // The triangular table for the LFO shape
  Tri:i = ftgenonce(0, 0, 32768, 7, 0, 16384, 1, 16384, 0)

  // Calculate depth and rate of the LFOs from amount
  Depth:k = linlin(Amount, 0.001, 0.012)
  Rate:k = linlin(Amount, 2.1, 0.3)

  // Create the LFOs (at a-rate, because flanger varies delay at a-rate)
  LFO1:a = oscil(Depth, Rate, Tri)
  LFO2:a = Depth - LFO1

  // Create the two chorused versions
  Chorus1:a = flanger(Source, LFO1 + 0.01, 0, 0.6)
  Chorus2:a = flanger(Source, LFO2 + 0.01, 0, 0.6)

  // Create the left and right outputs and output them
  Left:a = (Source) * Dry + butterhp((Chorus1 - Chorus2) * Wet, 300)
  Right:a = (Source) * Dry + butterhp((Chorus2 - Chorus1) * Wet, 300)
  xout Left, Right
endop

gSound@global:a init 0  // global input signal for the chorus

// Produce a tonal input signal
// p4 = iPch pitch class
instr Sound
  Freq:i = cpspch(p4)

  // A simple envelope
  Env:k = linsegr(0, 0.2, 0.3, (p3 - 0.2), 0.3, 0.2, 0)
  aVco:a = vco2(Env, Freq, 0)

  // Lowpass filter the oscillator for less harsh tones
  aLp:a = mvclpf3(aVco, Freq * 15, 0.05)

  // Add result to global sound
  gSound += aLp
endin

// Add the chorus to the global sound
instr Chorus
  // Vary amount over time
  Amount:k = linseg(0, 4, 0, 2, 0.2, 4, 0.2, 2, 0.4, 4, 0.4, 2, 0.6, 4, 0.6, 2, 0.8, 4, 0.8, 2, 1, 8.5, 1)
  DryWet:k init 0.5

  // Pass the sound through the chorus and output the result
  Left:a, Right:a m_chorus gSound, Amount, DryWet
  outs Left, Right
  gSound = 0
endin
</CsInstruments>
<CsScore>
i "Chorus" 0 38.5
//Create  a  few chords
i "Sound" 0  2   6.04
i .       0  2   7.11
i .       0  2   8.07
i .       2  2   6.02
i .       .  .   7.11
i .       .  .   8.06
i .       4  .   6.00
i .       .  .   7.11
i .       .  .   8.04
i .       6  .   5.11
i .       .  .   7.09
i .       .  1   8.04
i .       7  .   8.03
i .       8  2   5.09
i .       .  .   8.00
i .       .  .   8.04
i .       10 .   5.07
i .       .  .   7.11
i .       .  .   8.04
i .       12 .   5.06
i .       .  .   7.09
i .       .  .   8.04
i .       14 .   5.06
i .       .  .   8.04
i .       .  1   7.11
i .       15 .   7.10
i .       16 2   5.11
i .       .  .   7.06
i .       .  .   8.02
i .       18 .   5.09
i .       .  .   7.06
i .       .  .   8.01
i .       20 .   5.07
i .       .  .   7.11
i .       .  1   7.06
i .       21 .   7.04
i .       22 2   5.06
i .       .  .   7.02
i .       .  .   7.09
i .       24 .   5.04
i .       .  .   7.00
i .       .  .   7.07
i .       26 .   5.02
i .       .  .   7.00
i .       .  .   7.06
i .       28 .   5.02
i .       .  .   6.11
i .       .  .   7.06
i .       30 .   5.00
i .       .  .   6.11
i .       .  .   7.04
i .       32 4   4.11
i .       .  .   6.11
i .       .  .   7.06
e
</CsScore>
</CsoundSynthesizer>
