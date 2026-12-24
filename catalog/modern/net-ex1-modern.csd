<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-ex1-modern.csd: Three Sines Bend
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  pitcheg:k = linseg:k(1, p3 / 2, p6, p3 / 2, 1)
  env:k = linen:k(p4, 1, p3, 0.25)
  sig1:a = oscil:a(env, p5 * pitcheg, 1)
  sig2:a = oscil:a(env, (p5 + 10) * pitcheg, 1)
  sig3:a = oscil:a(env, (p5 - 10) * pitcheg, 1)
  mix:a = sig1 + sig2 + sig3
  outall mix
endin
</CsInstruments>
<CsScore>
i 1 0 5 .284 440 2
s
i 1 0 5 .284 140 4
s
i 1 0 5 .284 40 8
s
i 1 0 5 .284 4444 -12
s
i 1 0 5 .284 10 202
s
e
</CsScore>
</CsoundSynthesizer>
