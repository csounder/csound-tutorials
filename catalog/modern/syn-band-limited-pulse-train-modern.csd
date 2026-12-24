<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-band-limited-pulse-train-modern.csd: Pulse Train, Plain and Bright
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  // Generate a band-limited pulse train.
  src:a = buzz(0.61, 440, 20, 1)
  outall src
endin

instr 2
  // Generate a band-limited pulse train.
  src:a = buzz(0.61, 440, 20, 1)
  // Emphasize the highs.
  a1:a = diff:a(src)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 2 2 1
e
</CsScore>
</CsoundSynthesizer>
