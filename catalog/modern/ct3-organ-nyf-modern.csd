<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-organ-nyf-modern.csd: Drawbar Organ
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1, .02, .01)

instr 1
  frq:i = cpspch(p5)

  env:k = linseg:k(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  a1:a = oscil:a(8, 1 * frq, 1)
  a2:a = oscil:a(8, 2 * frq, 1)
  a3:a = oscil:a(8, 2.9966 * frq, 1)
  a4:a = oscil:a(8, 4 * frq, 1)
  a5:a = oscil:a(3, 5.9932 * frq, 1)
  a6:a = oscil:a(2, 8 * frq, 1)
  a7:a = oscil:a(1, 10.0794 * frq, 1)
  a8:a = oscil:a(1, 11.9864 * frq, 1)
  a9:a = oscil:a(4, 16 * frq, 1)

  organ:a = env * (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9)

  outs organ, organ
endin
</CsInstruments>
<CsScore>
t 0 30

i 1 0 1 .0061 7.00
i 1 0 1 .     7.04
i 1 0 1 .     7.07
i 1 0 1 .     7.10

i 1 1 1 . 7.00
i 1 1 1 . 7.03
i 1 1 1 . 7.05
i 1 1 1 . 7.09

i 1 2    1    .     7.00
i 1 2    0.05 .     7.03
i 1 2.05 0.95 .     7.04
i 1 2    1    .0061 7.07
</CsScore>
</CsoundSynthesizer>
