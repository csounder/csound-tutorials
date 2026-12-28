<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mathews-pg70-modern.csd: Page 70: Three Kinds of Noise
// Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, -7, 0, 20, .99, 471, .99, 20, 0)  // GEN7
Tab2@global:i = ftgen(2, 0, 512, -10, 1)  // GEN10
Tab3@global:i = ftgen(3, 0, 512, -10, 1)  // GEN10

instr 1

  // ins 0 1
  // osc p5 p6 B2 F1 p30
  // ran B2 p8 B2 p29 p27 p26
  // osc B2 p7 B2 F2 p28
  // out B2 B1
  // end

  amp:i = p4
  icf:i = cpspch(p5) // center frequency of bandpass
  ibw:i = icf * p6  // bandwidth amount, 0 to 1

  a2:a = oscil:a(amp, 1 / p3, 1)
  a2 = randi:a(a2, ibw)
  a2 = oscil:a(a2, icf, 2)
  outall a2 * 8

endin

instr 2

  // ins 0 2
  // osc p5 p6 B2 F1 p30
  // ran p8 p9 B3 p29 p27 p26
  // AD2 P7 B3 B3
  // osc B2 B3 B2 F2 p28
  // out B2 B1
  // end

  // p4   =   amplitude
  // p5   =   not used, replaced with 1 / p3
  // p6   =   center frequency
  // p7   =   maximum instantaneous deviation of frequency of oscil
  // p8   =   rate the frequency of oscil deviates

  amp:i = p4
  icf:i = cpspch(p5)
  dev:i = icf * p6  // 0 to 1
  rate:i = dev * p7

  a2:a = oscil:a(amp, 1 / p3, 1)
  a3:a = randi:a(dev, rate)
  a3 = icf + a3
  a2 = oscil:a(a2, a3, 2)
  outall a2 * 8

endin

instr 3

  // Orignal Instrument Design by J.C. Tenny
  // ins 0 3
  // osc p5 p6 B2 F1 p30
  // osc p8 V1 B3 F3 p29
  // ran p9 V2 B4 p28 p26 p25
  // AD3 P7 B3 B4 B3
  // osc B2 B3 B2 F2 p27
  // out B2 B1
  // end

  amp:i = p4
  pch:i = int(cpspch(p5))
  vpv:i = p6        // vibrato periodic variation
  vrv:i = p7        // vibrato random variation
  rate:i = p8       // vibrato rate
  ibw:i = p9        // random bandwitdth rate

  iv1:i = 8
  iv2:i = 16

  a2:a = oscil:a(amp, 1 / p3, 1)
  a3:a = oscil:a(vpv, rate, 3)
  a4:a = randi:a(vrv, ibw)
  a3 = pch + a3 + a4
  a2 = oscil:a(a2, a3, 2)
  outall a2 * 8

endin
</CsInstruments>
<CsScore>
i 1 0 2 .108 7.00  .1
i 1 + . .    8.00  .
i 1 + . .    9.00  .
i 1 + . .    10.00 .
i 1 + . .    11.00 .
i 1 + . .    12.00 .
s
f 0 1
s
i 2 0 2 .108 7.00  .1 5
i 2 + . .    8.00  .  .
i 2 + . .    9.00  .  .
i 2 + . .    10.00 .  .
i 2 + . .    11.00 .  .
i 2 + . .    12.00 .  .
s
f 0 1
s
i 3 0 2 .108 7.00  .1 5 8 16
i 3 + . .    8.00  .  . . .
i 3 + . .    9.00  .  . . .
i 3 + . .    10.00 .  . . .
i 3 + . .    11.00 .  . . .
i 3 + . .    12.00 .  . . .
e
</CsScore>
</CsoundSynthesizer>
