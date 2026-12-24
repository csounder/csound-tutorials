<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-phasorbnk-modern.csd: Ten Phasors in a Loop
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Generate a sinewave table.
gwave@global:i = ftgen(1, 0, 1024, 10, 1)

// Instrument #1
instr 1
  // Generate 10 voices.
  cnt:i = 10
  // Empty the output buffer.
  asum:a = a(0)
  // Reset the loop index.
  index:k = 0

  // This loop is executed every k-cycle.
loop:
  // Generate non-harmonic partials.
  cps:k = (index + 1) * 100 + 30
  // Get the phase for each voice.
  phas:a = phasorbnk:a(cps, index, cnt)
  // Read the wave from the table.
  sig:a = table:a(phas, gwave, 1)
  // Accumulate the audio output.
  asum = asum + sig

  // Increment the index.
  index = index + 1

  // Perform the loop until the index (kindex) reaches
  // the counter value (icnt).
  if (index < cnt) kgoto loop

  outall asum * 0.0916
endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
