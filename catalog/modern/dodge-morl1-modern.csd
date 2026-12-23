<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-morl1-modern.csd: Morrill Trumpet 1
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// dexter morrill's trumpet

instr 1
  i1:i = p5                         // amp for CAR1
  i2:i = p5 * 0.2                   // amp for CAR2
  i3:i = cpspch(p4)                 // car 1
  i4:i = int(1500 / i3 + 0.5) * i3  // car 2
  // MOD1 = I3
  // MOD2 = I3
  i5:i = i3 * 2.66                  // index mod 1
  i6:i = i3 * 1.8                   // index mod 2
  i7:i = (p3 < 0.33 ? 0.02 : 0.03)
  i8:i = (p3 < 0.33 ? 0.1 : 0.3)    // A2S
  i10:i = p3 - (i7 + i8)
  a1:a = randi:a(0.007, 125)
  if p3 < 0.8 goto novib            // no vibrato if the note is shorter than .8 sec
  a2:a = linseg:a(0, 0.6, 0.007, p3 - 0.8, 0.007, 0.2, 0)
  a3:a = oscili:a(a2, 7, 1)
  goto vib
novib:
  a3 = 0
vib:
  a4:a = linseg:a(-0.03, 0.06, 0.003, 0.01, 0, p3 - 0.07, 0) // cfdev
  a5:a = (1 + a1) * (1 + a3) * (1 + a4) // AA
  // carrier 1 code
  a6:a = linseg:a(0, 0.03, 1, p3 - 0.04, 0.9, 0.01, 0)
  a7:a = a6 * i5                    // INV1
  a8:a = oscili:a(a7, i3 * a5, 1)
  a9:a = linseg:a(0, 0.03, 1, p3 - 0.18, 0.9, 0.15, 0)
  a10:a = a9 * i1                   // aenv 1
  a11:a = (i3 * a5) + a8
  a12:a = oscili:a(a10, a11, 1)     // CAR1 osc
  // carrier 2 code
  a13:a = linseg:a(0, 0.03, 1, p3 - 0.04, 0.9, 0.01, 0)
  a14:a = a13 * i6
  a15:a = oscili:a(a14, i3 * a5, 1)
  a16:a = linseg:a(0, i7, 1, i8, 0.9, i10, 0)
  a17:a = a16 * i2
  a18:a = (i4 * a5) + a15
  a19:a = oscili:a(a17, a18, 1)     // car 2 osc
  ga1@global:a = a12 + a19
endin

instr 2
  a1:a = reverb(ga1 * 0.04, 2, 0)
  a2:a = ga1 + a1
  outall a2
  ga1 init 0
  ga1 = 0
endin
</CsInstruments>
<CsScore>
i 1 0.000 2.000 8.00 .488

i 2 0.000 3.000
s
i 1 0.000 0.750 6.05 .488
i . 0.750 0.250 6.02
i . 1.000 1.000 6.04
i . 2.000 0.250 7.01
i . 2.250 .     7.09
i . 2.500 .     7.01
i . 2.750 .     7.04
i . 3.000 2.000 8.03
i . 5.000 0.500 9.08
i . 5.500 .     9.05
i . 6.000
i . 6.500 0.750 6.11
i . 7.250 0.250 6.07

i 2 0.000 9.000
e
</CsScore>
</CsoundSynthesizer>
