<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-notch-sweep-modern.csd: A Notch Passes By
// Erik Spjut. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 1, 1, 1)

instr 1
  freq:k = expseg:k(5 * p4, p3 / 2, 0.9 * p4, p3 / 2, 5 * p4)
  a1:a = oscil:a(0.61, p4, 1)
  a2:a = butterbr(a1, freq, freq / 5)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 30 220
</CsScore>
</CsoundSynthesizer>
