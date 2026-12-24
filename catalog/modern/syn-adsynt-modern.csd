<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-adsynt-modern.csd: Ten Partials from Two Tables
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// adsynt.orc
// Initialize the global variables.

// Generate a sinewave table.
gwave@global:i = ftgen(1, 0, 1024, 10, 1)
// Generate two empty tables for adsynt.
gfrqs@global:i = ftgen(2, 0, 32, 7, 0, 32, 0)
// A table for freqency and amp parameters.
gamps@global:i = ftgen(3, 0, 32, 7, 0, 32, 0)

// Generates parameters at init time
instr 1
  // Generate 10 voices.
  cnt:i = 10
  // Init loop index.
  ndex:i = 0

  // Loop only executed at init time.
loop:
  // Define non-harmonic partials.
  freq:i = pow:i(ndex + 1, 1.5)
  // Define amplitudes.
  amp:i = 1 / (ndex + 1)
  // Write to tables.
  tablew freq, ndex, gfrqs
  // Used by adsynt.
  tablew amp, ndex, gamps

  ndex = ndex + 1
  // Do loop/
  if (ndex < cnt) igoto loop

  sig:a = adsynt(5000, 150, gwave, gfrqs, gamps, cnt)
  outall sig / 32768
endin

// Generates parameters every k-cycle.
instr 2
  // Generate 10 voices.
  cnt:i = 10
  // Reset loop index.
  index:k = 0

  // Loop executed every k-cycle.
loop:
  // Generate lfo for frequencies.
  speed:k = pow:k(index + 1, 1.6)
  // Individual phase for each voice.
  phas:k = phasorbnk:k(speed * 0.7, index, cnt)
  klfo:k = table:k(phas, gwave, 1)
  // Arbitrary parameter twiddling...
  depth:k = pow:k(1.4, index)
  freq:k = pow:k(index + 1, 1.5)
  freq = freq + klfo * 0.006 * depth

  // Write freqs to table for adsynt.
  tablew freq, index, gfrqs

  // Generate lfo for amplitudes.
  speed = pow:k(index + 1, 0.8)
  // Individual phase for each voice.
  phas = phasorbnk:k(speed * 0.13, index, cnt, 2)
  klfo = table:k(phas, gwave, 1)
  // Arbitrary parameter twiddling...
  amp:k = pow:k(1 / (index + 1), 0.4)
  amp = amp * (0.3 + 0.35 * (klfo + 1))

  // Write amps to table for adsynt.
  tablew amp, index, gamps

  index = index + 1
  // Do loop.
  if (index < cnt) kgoto loop

  sig:a = adsynt(5000, 150, gwave, gfrqs, gamps, cnt)
  outall sig / 32768
endin

// adsynt.orc
</CsInstruments>
<CsScore>
// adsynt.sco
// Play Instrument #1 for 2.5 seconds.
i 1 0 2.5
// Play Instrument #2 for 2.5 seconds.
i 2 3 2.5
e
// adsynt.sco
</CsScore>
</CsoundSynthesizer>
