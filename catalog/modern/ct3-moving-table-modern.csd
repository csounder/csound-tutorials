<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-moving-table-modern.csd: The Shape Moves
// Madanes. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 3, -1, 1, 0, 0, 3, 0, -10.5, 0, 6)

instr 1
  amp:k = linen:k(256, (p3 / 8), p3, (p3 / 8))
  tabmov:k = linseg:k(0, (p3 / 2), 512, (p3 / 3), 1024, (p3 / 6), 1536)
  wtosc:a = oscil:a(amp, cpspch(p4), 1)
  aout:a = table:a(wtosc + 256 + tabmov, 2, 0, 0, 1)
  outall aout * 0.427
endin
</CsInstruments>
<CsScore>
i 1 0  8  8.00
i 1 10 10 8.09
i 1 15 5  9.01
e
</CsScore>
</CsoundSynthesizer>
