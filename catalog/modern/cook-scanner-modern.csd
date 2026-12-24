<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-scanner-modern.csd: Random Path through Eight Waves
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 10)
Tab2@global:i = ftgen(2, 0, 1024, 10, 10, 9)
Tab3@global:i = ftgen(3, 0, 1024, 10, 10, 0, 8)
Tab4@global:i = ftgen(4, 0, 1024, 10, 10, 0, 0, 7)
Tab5@global:i = ftgen(5, 0, 1024, 10, 10, 0, 0, 0, 6)
Tab6@global:i = ftgen(6, 0, 1024, 10, 10, 0, 0, 0, 0, 5)
Tab7@global:i = ftgen(7, 0, 1024, 10, 10, 0, 0, 0, 0, 0, 4)
Tab8@global:i = ftgen(8, 0, 1024, 10, 10, 0, 0, 0, 0, 0, 0, 3)
Tab50@global:i = ftgen(50, 0, 4096, -7, 1, 512, 0, 3072, 0, 512, 1)

instr 1                  // Random interpolation between 8 waveforms

  levl:i = p4            // Output level
  ipitch:i = cpspch(p5)  // Pitch
  rate:i = p6            // Random rate
  det:i = p7             // Detune

  iseed:i = rnd(1)
  dclick:a = linseg:a(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  a0:a = randi:a(0.5, rate, iseed)
  a0 = a0 + 0.5
  a11:a = table:a(a0, 50, 1, 0, 1)
  a22:a = table:a(a0, 50, 1, 0.125, 1)
  a33:a = table:a(a0, 50, 1, 0.25, 1)
  a44:a = table:a(a0, 50, 1, 0.375, 1)
  a55:a = table:a(a0, 50, 1, 0.5, 1)
  a66:a = table:a(a0, 50, 1, 0.625, 1)
  a77:a = table:a(a0, 50, 1, 0.75, 1)
  a88:a = table:a(a0, 50, 1, 0.875, 1)
  ipitch = ipitch + det
  a1:a = oscil:a(a11, ipitch, 1, -1)
  a2:a = oscil:a(a22, ipitch, 2, -1)
  a3:a = oscil:a(a33, ipitch, 3, -1)
  a4:a = oscil:a(a44, ipitch, 4, -1)
  a5:a = oscil:a(a55, ipitch, 5, -1)
  a6:a = oscil:a(a66, ipitch, 6, -1)
  a7:a = oscil:a(a77, ipitch, 7, -1)
  a8:a = oscil:a(a88, ipitch, 8, -1)
  asum:a = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8
  outall asum * dclick * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch Rate Detune
i 1 0.00 4.00 0.25 07.00 8.00 0.00
i 1 .    .    .    .     9.00 0.30
i 1 .    .    .    .     11.0 0.50
i 1 .    .    .    .     7.00 0.80
e
</CsScore>
</CsoundSynthesizer>
