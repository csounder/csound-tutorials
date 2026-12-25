<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-risset-clarinet-keys-modern.csd: Risset's Clarinet on the Keys
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, -1, 200, -.5, 112, .5, 200, 1)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

instr 1

  pch:i = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.5, 0.01)

  i1:i = pch
  i2:i = 0.64
  if 0.75 > 0.75 igoto start
  i2 = 0.75 - 0.085

start:
  a1:a = linenr:a(255, 0.085, 0.75, i2)
  a1 = oscili:a(a1, i1, 3)
  a1 = tablei:a(a1 + 256, 1)
  outs (0.33 * a1) * gate, (0.33 * a1) * gate

  ga1@global:a = (20000 * a1) * gate
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
