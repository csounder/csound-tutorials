<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-hi-hat-modern.csd: Hi-Hat with Reverb
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grev1@global:a init 0
grev2@global:a init 0

// hihat

instr 1
  k1:k = linen:k(p4, 0, p3, 0.08)
  sig:a = rand:a(k1)
  a1:a = (1 - p6) * sig
  a2:a = p6 * sig
  outs (a1 * (1 - p7)) / 32768, (a2 * (1 - p7)) / 32768

  grev1 = grev1 + a1 * p7
  grev2 = grev2 + a2 * p7
endin

// reverb

instr 99
  a1:a = reverb(grev1, p4)
  a2:a = reverb(grev2, p4 + 0.03)
  outs a1 / 32768, a2 / 32768
  grev1 = 0
  grev2 = 0
endin
</CsInstruments>
<CsScore>
// HIHAT SCORE

t 0 70

s
t 0 70

i 99 0   8    1
i 1  0.5 .125 8000 880 0.0 .5
i .  1.5 .    .    .   1.0 .
i .  2.5 .    .    .   0.0 .
i .  3.5 .    .    .   1.0 .
i .  4.5 .    .    .   0.0 .
i .  5.5 .    .    .   1.0 .
i .  6.5 .    .    .   0.0 .
i .  7.5 .5   .    .   1.0 .
e
</CsScore>
</CsoundSynthesizer>
