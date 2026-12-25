<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-risset-drum-keys-2-modern.csd: Risset's Drum with Snares
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 5, 4096, 512, 1)
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)
Tab8@global:i = ftgen(8, 0, 512, 5, 256, 512, 1)

instr 1
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)
  i1:i = 0.476 * 0.3
  i2:i = 500 * 0.1
  i3:i = 1
  i4:i = 0.476 * 0.8
  i5:i = 500

  a1:a = randi:a(0.476, 4000)
  a1 = oscil:a(a1, i3, 2)
  a1 = oscil:a(a1, 3000, 1)

  a2:a = oscil:a(i1, i3, 2)
  a2 = oscil:a(a2, note * 0.01, 3)

  a3:a = oscil:a(i4, i3, 8)
  a3 = oscil:a(a3, note, 4)

  outall (a1 + a2 + a3) * gate

endin
</CsInstruments>
<CsScore>
// c risset.scr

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
