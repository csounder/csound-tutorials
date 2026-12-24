<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-schedule-patterns-modern.csd: Notes That Start Patterns
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 1)  // GEN10

instr 1  // Simple Oscillator + Envelope

  gate:k = linen:k(p4, 0.1, p3, 0.1)
  sig:a = oscil:a(gate, p5, 1)
  outall sig / 49648

endin

instr 2  // Simple Oscillator + Envelope

  gate:k = linen:k(p4, 0.1, p3, 0.1)
  sig:a = oscil:a(gate, p5, 2)
  outall sig / 49648

endin

instr MyPat1

  schedule 1, 0, 0.5, 10000, 1400
  schedule 1, 0.5, 0.5, 12000, 500
  schedule 1, 1, 0.5, 14000, 600

endin

instr MyPat2

  schedule 1, 0, 0.5, 10000, 1400
  schedule 1, 0.5, 0.5, 12000, 500
  schedule 1, 1, 0.5, 14000, 600
  schedule 2, 1.5, 0.5, 10000, 110
  schedule 2, 2, 0.5, 20000, 3000

endin
</CsInstruments>
<CsScore>
// score
i "MyPat1" 0 4
i "MyPat1" 3 4
i "MyPat2" 3 4
i "MyPat2" 3 4
</CsScore>
</CsoundSynthesizer>
