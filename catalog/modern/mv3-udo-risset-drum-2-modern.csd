<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-drum-2-modern.csd: Risset's Second Drum as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// RissDrum2-Udo by Giorgio Zucco

opcode RissDrum2(kveloc:k, note:k):a

  gtemp1@global:i = ftgen(0, 0, 512, 5, 1, 512, 0.004)
  gtemp2@global:i = ftgen(0, 0, 512, 5, 1, 512, 0.00012)
  gtemp3@global:i = ftgen(0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
  gtemp4@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)

  gate:k = linenr:k(kveloc / 2, 0, 0.2, 0.01)

  i3:i = 23000 / 2
  i4:i = 23000 / 6
  i5:i = 3000 / 2.5

  a1:a = oscili:a(i3, 1, gtemp2)
  a1 = randi:a(a1, 400)
  a1 = oscili:a(a1, 500, gtemp4)
  a2:a = oscili:a(i4, 1, gtemp2)
  a2 = oscili:a(a2, note * 0.1, gtemp3)
  a3:a = oscili:a(i5, 1, gtemp1)
  a3 = oscili:a(a3, note, gtemp4)
  a4:a = linseg:a(1, 1 - 0.05, 1, 0.05, 0, 0.01, 0)
  aout:a = (a4 * (a1 + a2 + a3)) * 0.0002
  xout aout * gate

endop

instr 1
  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissDrum2(level, freq)

  outs a1 / 46811, a1 / 46811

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
