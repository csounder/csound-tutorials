<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pinkish-modern.csd: Pink Noise
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// Instrument #1.
instr 1
  white:a = unirand:a(2.0)

  // Normalize to +/-1.0
  white = white - 1.0

  pink:a = pinkish(white, 1, 0, 0, 1)

  outall pink * 0.916
endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for one second.
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
