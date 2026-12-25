<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fm-pad-keys-modern.csd: Slow FM Pad
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 4096, 0)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 512, 1, 512, 0, 512, 1, 1024, -1, 512, 0, 512, -1, 512, 0)
Tab3@global:i = ftgen(3, 0, 4096, 10, 1)
Tab4@global:i = ftgen(4, 0, 4096, 7, -.5, 96, .5, 4000, -.5)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1
  note:i = cpsmidinn(p4)
  iamp:i = 10000 * p5 / 127
  kamp:k = linenr:k(iamp, 0.2, 2, 0.01)

  op1:a = foscil(kamp, 1, note, note, 2, 4)
  op2:a = foscil(kamp, 1, note + 2, note + 2, 2, 4)
  op3:a = foscil(kamp, 1, note - 2, note - 2, 2, 4)

  ouf:a = op1 + op2 + op3
  frs:k = oscil:k(200, 0.2, 3)
  kfr:k = frs + 500
  oul:a = tone(ouf, kfr)
  our:a = reson(ouf, kfr * 4, 100)

  aout:a = (our / 3 + oul) / 60

  outs aout / 148945, aout / 148945
endin

instr 2
  note:i = cpsmidinn(p4)
  kamp:k = line:k(1000, 0.5, 0)

  op1:a = foscil(10 * kamp, 1, note, note, 1, 4)
  fil:a = tone(op1, kamp)

  aout:a = fil
  iamp:i = 1 * p5 / 127
  kamp = linenr:k(iamp, 0, 0.5, 0.01)
  outs (kamp * aout) / 148945, (kamp * aout) / 148945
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
