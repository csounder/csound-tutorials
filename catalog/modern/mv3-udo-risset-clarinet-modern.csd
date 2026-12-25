<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-clarinet-modern.csd: Risset's Clarinet as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// risset's clarinet

// RissClar-Udo by Giorgio Zucco

opcode RissClar(kveloc:k, note:k):a

  gsine1@global:i = ftgen(0, 0, 512, 7, -1, 200, -0.5, 112, 0.5, 200, 1)
  gsine3@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)

  gate:k = linenr:k(kveloc, 0, 0.2, 0.01)
  a1:a = linen:a(255, 0.085, 0.75, 100)
  a1 = poscil:a(a1, note, gsine3)
  a1 = table:a(a1 + 256, gsine1)
  xout a1 * gate
endop

instr 1

  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissClar(level, freq)

  outs a1 / 44888, a1 / 44888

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
