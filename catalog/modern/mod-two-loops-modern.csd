<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-two-loops-modern.csd: Two Ways to Write a Loop
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                            // makes the random choice each time different

instr 100                         // Oscillator
  setksmps 1
  irand:i = random:i(0, p4)
  Env:k = madsr:k(0.1, 0.1, 0.9, 0.1)
  a1:a = oscils(0.1, 440 * (2^(irand / 12)), 0) // Sine-Osc, producing random freqs between 440 and 1760 hz
  outs a1 * Env, a1 * Env
endin

// The "if" method..
instr 1
  setksmps 1
  Index:i = 0                     // index
  iLimit:i = p4
loop1:                            // label
  event_i "i", 100, 0, 1, iLimit  // this generates a scoreline from the instrument..
  Index = Index + 1
  if (Index < 5) igoto loop1
endin

// Using loop_lt..
instr 2
  setksmps 1
  Index:i = 0                     // index
  iLimit:i = p4
loop2:                            // label
  event_i "i", 100, 0, 1, iLimit  // this generates a scoreline from the instrument..
  loop_lt Index, 1, 5, loop2
endin
</CsInstruments>
<CsScore>
i 1 0 2 24
i 2 3 2 24
i 2 5 2 12
i 2 7 2 2
e
</CsScore>
</CsoundSynthesizer>
