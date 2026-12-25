<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-soprano-modern.csd: Chowning's Soprano as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 9, 1, 1, 0, 1, 2, 3, 2)

opcode CHOWSoprano(kveloc:k, note:k, func:i):a

  gate:k = linenr:k(kveloc, 0, 2, 0.01)
  k7:k = note
  k2:k = 7000
  k2 = (k2 / k7) + 0.5
  k2 = int(k2)
  k3:k = 0.04
  k4:k = 0.25
  k5:k = 5 * 0.4
  k6:k = 5
  k8:k = k5 / k4
  k9:k = exp(1.5 * log(7000 / 32767))
  k10:k = 0.00311 * log(k7)
  k11:k = sqrt(7000 / 32767)
  k12:k = (1 - k3) * k11
  k13:k = k4 * k7
  k14:k = k9 * k3
  a1:a = linen:a(k12, 0.1, 3, 0.08)
  a2:a = poscil:a(k13, k7, func)
  a8:a = k7 + a2
  a4:a = linenr:a(k10, 0.6, 3, 0.1)
  a4 = poscil:a(a4, k6, func)
  a5:a = randi:a(k10, 16)
  a6:a = linseg:a(-0.03, 0.07, 0.03, 0.03, 0, 3 - 0.1, 0)
  a6 = a4 + a5 + a6 + 1.
  a1 = oscili:a(a1, (a8 + a2) * a6, func)
  a7:a = (a2 * k8) + k2
  a3:a = linseg:a(0, 0.07, 0.1, 0.03, 1., 3 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (k9 * k3)
  a3 = oscili:a(a3, a7 * a6, func)

  aout:a = (a1 + a3) * gate

  xout aout

endop

instr 1

  iampmidi:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  klfo:k = lfo:k(6, 0.5, 5)

  a1:a = CHOWSoprano(iampmidi, freq + klfo, 1)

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
