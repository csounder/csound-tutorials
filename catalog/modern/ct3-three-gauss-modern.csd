<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-three-gauss-modern.csd: Three Sines and Chance
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  seed p7
  k1:k = gauss:k(p5)
  k2:k = gauss:k(p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4 / 2, 333, 1)
  a2:a = oscili:a(p4 / 2, 333 + k1, 1)
  a3:a = oscili:a(p4 / 2, 333 + k2, 1)
  outall (a1 + a2 + a3) * env
endin
</CsInstruments>
<CsScore>
i 1 0 2 .58 3000 5 10000
i 1 4 2 .58 3000 5 5000
</CsScore>
</CsoundSynthesizer>
