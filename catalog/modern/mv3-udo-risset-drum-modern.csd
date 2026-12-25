<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-drum-modern.csd: Risset's Drum as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// RissDrum-Udo by Giorgio Zucco

opcode RissDrum(kveloc:k, note:k):a

  gtemp1@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)
  gtemp2@global:i = ftgen(0, 0, 512, 5, 4096, 512, 1)
  gtemp3@global:i = ftgen(0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
  gtemp4@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)
  gtemp5@global:i = ftgen(0, 0, 512, 5, 256, 512, 1)

  gate:k = linenr:k(kveloc / 2, 0, 0.2, 0.01)
  i1:i = 6000 * 0.3
  i2:i = 500 * 0.1
  i3:i = 1
  i4:i = 6000 * 0.8
  i5:i = 500
  a1:a = randi:a(6000, 4000)
  a1 = poscil:a(a1, i3, gtemp2)
  a1 = poscil:a(a1, 3000, gtemp1)
  a2:a = poscil:a(i1, i3, gtemp2)
  a2 = poscil:a(a2, note * 0.01, gtemp3)
  a3:a = poscil:a(i4, i3, gtemp5)
  a3 = poscil:a(a3, note, gtemp4)
  aout:a = (a1 + a2 + a3) * 0.0001
  xout aout * gate

endop

instr 1
  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissDrum(level, freq)

  k1:k = madsr:k(0.000000001, 2, 1.3, 1)

  outs a1 / 32768, a1 / 32768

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
