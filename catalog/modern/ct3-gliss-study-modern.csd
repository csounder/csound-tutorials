<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-gliss-study-modern.csd: Glissando Study
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 5, 1, 256, .001)

instr 1

  env:k = oscil:k(p4, 1 / p3, 2)
  penv:k = line:k(p6, p3, 1)

  a1:a = oscil:a(env, p5 * penv, 1)
  outall a1
endin

instr 2

  ke1:k = linseg:k(0, p4, p5, p6, p7, p8, p9, p10, p11)
  ke2:k = expseg:k(p12, p13, p14, p15, p16)

  a1:a = oscil:a(ke1, ke2, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// I2 0   2   .25 10000   .25 8000    1   6000    .50 0   440 1   880 1   440
// e

i 1 0 3 .165 440 2
i 1 0 . .    440 0
i 1 0 . .    440 .5
i 1 0 . .    440 1.5
i 1 0 . .    440 .3
i 1 0 . .    440 1.3
e
</CsScore>
</CsoundSynthesizer>
