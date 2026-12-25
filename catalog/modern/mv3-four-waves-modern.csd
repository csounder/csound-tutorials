<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-four-waves-modern.csd: Sine, Square, Saw, Triangle
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, 0.333333, 0, 0.2, 0, 0.142857, 0, 0.111111, 0, 0.090909, 0, 0.076923, 0, 0.066667)  // square
Tab3@global:i = ftgen(3, 0, 4096, 10, 1, 0.5, 0.333333, 0.25, 0.2, 0.166667, 0.142857, 0.125, 0.111111, 0.1, 0.090909, 0.083333, 0.076923, 0.071429)  // saw
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0, 0.111111, 0, 0.04, 0, 0.020408, 0, 0.012346)  // triangle

// Waveforms

instr sine
  a1:a = poscil:a(0.6, 220, 1)
  outall a1
endin

instr square
  a1:a = poscil:a(0.6, 220, 2)
  outall a1
endin

instr saw
  a1:a = poscil:a(0.6, 220, 3)
  outall a1
endin

instr triangle
  a1:a = poscil:a(0.6, 220, 4)
  outall a1
endin
</CsInstruments>
<CsScore>
i "sine" 0 4

i "square" 5 4

i "saw" 10 4

i "triangle" 15 4
</CsScore>
</CsoundSynthesizer>
