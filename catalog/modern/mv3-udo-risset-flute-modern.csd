<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-flute-modern.csd: Risset's Flute as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// RissFlute-Udo by Giorgio Zucco

opcode RissFlute(amp:k, freq:k):a

  gtemp1@global:i = ftgen(0, 0, 512, 9, 1, 0.26, 0)
  gtemp2@global:i = ftgen(0, 0, 512, 10, 1, 0.4, 0.2, 0.1, 0.1, 0.05)

  k1:k = randi:k((amp * 0.01), 5)
  k1 = k1 + amp
  k2:k = poscil:k(k1, 1 / 0.24, gtemp1)
  k2 = k2 + 0.74
  a1:a = oscili:a(k2, freq, gtemp2)
  declick:k = linsegr:k(0.1, 0.01, 1, 0.33 * 1, 0)
  xout a1 * declick
endop

instr 1

  level:i = 15000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissFlute(level, freq)

  k1:k = madsr:k(0.5, 2, 1.3, 1)

  outs (a1 * k1) / 58514, (a1 * k1) / 58514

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
