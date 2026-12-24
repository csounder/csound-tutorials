<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-steppedwave-modern.csd: A Wave That Redraws Itself
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 7, 1, 256, 0, 3584, 0, 256, 1)  // 1:8 Pulse.

instr 1                  // Random stepped wave generator.

  levl:i = p4            // Output level
  ipitch:i = cpspch(p5)  // Pitch
  imode:i = p6           // Mode: 0=Stepped 1=Interpolated

  dclick:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0)

  k1:k = randi:k(1, 01)
  k2:k = randi:k(1, 02)
  k3:k = randi:k(1, 03)
  k4:k = randi:k(1, 04)
  k5:k = randi:k(1, 05)
  k6:k = randi:k(1, 06)
  k7:k = randi:k(1, 07)
  k8:k = randi:k(1, 08)

  a1:a = oscil:a(k1, ipitch, imode)
  a2:a = oscil:a(k2, ipitch, imode, 0.125)
  a3:a = oscil:a(k3, ipitch, imode, 0.25)
  a4:a = oscil:a(k4, ipitch, imode, 0.375)
  a5:a = oscil:a(k5, ipitch, imode, 0.5)
  a6:a = oscil:a(k6, ipitch, imode, 0.625)
  a7:a = oscil:a(k7, ipitch, imode, 0.75)
  a8:a = oscil:a(k8, ipitch, imode, 0.875)

  aout:a = sum:a(a1, a2, a3, a4, a5, a6, a7, a8)

  outall aout * dclick * levl

endin
</CsInstruments>
<CsScore>
//      Strt  Leng  Levl  Pitch
i 1 0.00 4.00 1.00 05.00 1
e
</CsScore>
</CsoundSynthesizer>
