<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-bell-modern.csd: Risset's Bell as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// RissBell-Udo by Giorgio Zucco

opcode RissBell(amp:i, fqc:k):a

  gsine@global:i = ftgen(0, 0, 32768, -9, -2, 1, 1, 1, 1, 1, 1)

  dur:i = amp
  func:i = gsine
  level:i = amp / 11
  ae1:k = expon:k(level, dur, func)
  ae2:k = expon:k((level * 0.67), (dur * 0.9), func)
  ae3:k = expon:k(level, (dur * 0.65), func)
  ae4:k = expon:k((level * 1.8), (dur * 0.55), func)
  ae5:k = expon:k((level * 2.67), (dur * 0.325), func)
  ae6:k = expon:k((level * 1.67), (dur * 0.35), func)
  ae7:k = expon:k((level * 1.46), (dur * 0.25), func)
  ae8:k = expon:k((level * 1.33), (dur * 0.2), func)
  ae9:k = expon:k((level * 1.33), (dur * 0.15), func)
  ae10:k = expon:k(level, (dur * 0.1), func)
  ae11:k = expon:k((level * 1.33), (dur * 0.075), func)

  a1:a = poscil:a(ae1, (fqc * 0.56), gsine)
  a2:a = poscil:a(ae2, (fqc * 0.56 + 1), gsine)
  a3:a = poscil:a(ae3, (fqc * 0.92), gsine)
  a4:a = poscil:a(ae4, (fqc * 0.92 + 1.7), gsine)
  a5:a = poscil:a(ae5, (fqc * 1.19), gsine)
  a6:a = poscil:a(ae6, (fqc * 1.7), gsine)
  a7:a = poscil:a(ae7, (fqc * 2), gsine)
  a8:a = poscil:a(ae8, (fqc * 2.74), gsine)
  a9:a = poscil:a(ae9, (fqc * 3), gsine)
  a10:a = poscil:a(ae10, (fqc * 3.76), gsine)
  a11:a = poscil:a(ae11, (fqc * 4.07), gsine)

  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) * 0.5
  declick:k = linsegr:k(1, 0.01, 1, 0.33 * 1, 0)

  xout aout * declick

endop

instr 1

  level:i = 15000 * p5 / 127

  freq:i = cpsmidinn(p4)

  a1:a = RissBell(level, freq)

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
