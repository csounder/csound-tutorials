<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-risset-ring-keys-modern.csd: Risset's Ring Modulator on the Keys
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 43, 1, 171, 1, 84, -1, 171, -1, 43, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

instr 1
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)
  a1:a = expseg:a(0.2, 2.3, 1, 1 - 0.01, 0.001)
  a1 = oscili:a(a1, note, 3)

  a2:a = oscili:a(0.732, 1500, 2)
  outall (a1 * a2) * gate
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
