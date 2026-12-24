<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-schedule-modern.csd: An Instrument Starts Another
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1 - oscillator with a high note.
instr 1
  // Play Instrument #2 at the same time.
  schedule 2, 0, p3

  // Play a high note.
  a1:a = oscils(10000, 880, 1)
  outall a1 / 32768
endin

// Instrument #2 - oscillator with a low note.
instr 2
  // Play a low note.
  a1:a = oscils(10000, 220, 1)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

// Play Instrument #1 for half a second.
i 1 0 0.5
// Play Instrument #1 for half a second.
i 1 1 0.5
e
</CsScore>
</CsoundSynthesizer>
