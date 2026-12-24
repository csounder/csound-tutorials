<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-expsegb-modern.csd: Exponential Segments with Absolute Times
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1.
instr 1
  // p4 = frequency in pitch-class notation.
  cps:k = cpspch(p4)

  // Create an amplitude envelope.
  env:k = expsegb:k(0.01, p3 * 0.25, 1, p3, 0.01)
  amp:k = env * 0.916

  a1:a = oscil:a(amp, cps, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

// Play Instrument #1 for a half-second, p4=8.00
i 1 0 0.5 8.00
// Play Instrument #1 for a half-second, p4=8.01
i 1 1 0.5 8.01
// Play Instrument #1 for a half-second, p4=8.02
i 1 2 0.5 8.02
// Play Instrument #1 for a half-second, p4=8.03
i 1 3 0.5 8.03
e
</CsScore>
</CsoundSynthesizer>
