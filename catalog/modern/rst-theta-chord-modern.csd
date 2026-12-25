<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-theta-chord-modern.csd: Theta Beats in Two Octaves
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

instr 1
  aL:a = oscil:a(0.153, 243.75, 1)
  outall aL
endin

instr 2
  aR:a = oscil:a(0.153, 240, 1)
  outall aR
endin

instr 3
  aRL:a = oscil:a(0.153, 480, 1)
  outall aRL
endin

instr 4
  aRR:a = oscil:a(0.153, 483.75, 1)
  outall aRR
endin

instr 5
  aC:a = oscil:a(0.153, 123.75, 1)
  outall aC
endin

instr 6
  LFE1:a = oscil:a(0.153, 60, 1)
  outall LFE1
endin

instr 7
  LFE2:a = oscil:a(0.153, 63.75, 1)
  outall LFE2
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave

// inst start duration
i 1 0 30
i 2 0 30
i 3 0 30
i 4 0 30
i 5 0 30
i 6 0 30
i 7 0 30
</CsScore>
</CsoundSynthesizer>
