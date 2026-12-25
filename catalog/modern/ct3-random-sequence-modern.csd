<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-random-sequence-modern.csd: Random Steps on the Harmonic Series
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gir@global:i = ftgen(1, 0, 1024, 10, 1)
gir = ftgen(2, 0, 8, -2, 110, 220, 330, 440, 550, 660, 770, 880)

instr 1
  k1:k = randh:k(8, 4)
  k2:k = tab:k(abs(k1), 2)
  a3:a = oscil:a(1, k2, 1)
  outall a3 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
