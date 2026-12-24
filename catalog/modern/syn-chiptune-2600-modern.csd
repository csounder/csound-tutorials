<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-chiptune-2600-modern.csd: The Sound Chip of the Atari 2600
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, -2, 0, 0, 1, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0, 1, 1, 1)
Tab2@global:i = ftgen(2, 0, 16, -2, 1, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 1, 1, 1, 1, 0)
Tab3@global:i = ftgen(3, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 16, -2, 0, 0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 1, 0)

grvbsig@global:a init 0  // Global "a" variable initialized to 0

// Bit Shift Register Synth
instr 1
  div:i = int(p4)        // Integer division of clock. Range 1 - 32.
  itab:i = p5            // Selects the waveform

  // Limit clock division to a range between 1 and 32
  div = limit:i(div, 1, 32)

  // Convert clock division to frequency
  freq:i = sr / 16 / div

  // Oscillator
  a1:a = oscil:a(0.1, freq, itab)

  // Output audio
  outall a1
endin

// Bit Shift Register Synth with Envelope
instr 2
  dur:i = p3             // Duration
  env1:i = p4            // Starting envelope value. Range 1 - 32
  env2:i = p5            // Ending envelope value. Range 1 - 32
  itab:i = p6            // Selects the waveform

  // Limit envelope end points to a range between 1 and 32
  env1 = limit:i(env1, 1, 32)
  env2 = limit:i(env2, 1, 32)

  // Envelope to control the clock divider
  kline:k = line:k(env1, dur, env2)

  // The original atari 2600 clock uses integers to divide the clock.
  // Thus, the envelope is quantized from a continuous signal to a
  // signal composed of whole numbers.
  kline = int(kline)

  // Convert clock division to frequency
  freq:k = sr / 16 / kline

  // Oscillator
  a1:a = oscil:a(0.1, freq, itab)

  // Output audio
  outall a1

  // 5% of the dry signal is sent to the reverb
  grvbsig = grvbsig + a1 * 0.05

endin

// Simple Csound Reverb
instr 99
  rvbtime:i = p4         // Reverb time

  sig:a = reverb(grvbsig, rvbtime) // Put global sig into reverb
  outall sig             // Output reverb
  grvbsig = 0            // Clear global signl (prevents feedback)
endin
</CsInstruments>
<CsScore>
// The register. This table stores a compound pulse wave.

// Try entering your won tables for different sounding results.

// Verb
i 99 0 12 1

// Notes
i 2 1 0.05 1 30 1

i 1 2 1 31 1
i 1 + . 30 2
i 1 + . 29 1
i 1 + . 28 2
i 1 + . 27 1
i 1 + . 26 2
i 1 + . 25 1
i 1 + . 24 2

i 2 10 0.5 1 32 3

s

// Verb
i 99 0 14 1

// Notes
i 1 0.0  1 16 1
i 1 0.5  1 16 .
i 1 1.0  1 16 .
i 1 1.25 1 8  .
i 1 2.0  1 16 .
i 1 2.5  1 4  .
i 1 3.0  1 16 .
i 1 3.25 1 8  .

i 2 4.0  0.5  1  32 1
i 2 4.5  0.8  32 31 .
i 2 4.5  0.8  16 15 .
i 2 4.75 0.45 10 11 .
i 2 4.75 0.45 12 13 .

i 2 5.5  0.8  32 31 .
i 2 5.5  0.8  16 15 .
i 2 5.75 0.45 10 11 .
i 2 5.75 0.45 12 13 .

i 2 6.5  0.8  32 31 .
i 2 6.5  0.8  16 15 .
i 2 6.75 0.45 10 11 .
i 2 6.75 0.45 12 13 .

i 2 7.5 0.8 31 30 .
i 2 7.5 0.8 15 14 .
i 2 8.0 0.5 1  32 .

i 2 8.5 1 16 8 .
i 1 9.5 1 8  1
i 1 9.5 1 16 2

i 2 10.5 1 16 4 2
i 1 11.5 1 8  3
i 1 11.5 1 4  3
e
</CsScore>
</CsoundSynthesizer>
