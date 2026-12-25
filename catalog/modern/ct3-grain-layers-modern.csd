<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-grain-layers-modern.csd: Layers of Grain
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 6)
Tab3@global:i = ftgen(3, 0, 1024, 20, 3)

instr 1
  tri:k = oscil:k(10000, 1 / p3, 3)
  a1:a = grain(tri, 1000, 1000, 100, 100, 0.1, 1, 2, 1)
  a2:a = grain(tri, 1000, 600, 50, 80, 0.1, 1, 2, 1)
  a3:a = grain(tri, 1000, 200, 10, 130, 0.1, 1, 2, 1)
  a4:a = line:a(0, p3, 1)
  a5:a = pow:a(a4, 2)
  a6:a = vdelay((a1 + a2 + a3), a5, 1.1)
  a7:a = reverb(a6, 1.5)
  outall ((a6 * (a5 - 0.1) + a7 * (0.9 - a5 - 0.1) / 4)) / 64251
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
