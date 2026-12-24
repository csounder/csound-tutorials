<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-metro2-modern.csd: A Metronome with Swing
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, -2, 6.00, 0, 0, 7.00, 0, 0, 6.00, 0, 6.00, 0, 0, 7.00, 0, 7.01, 6.00, 0)

ga1@global:a init 0  // delay aux

instr 1              // main triggering instrument
  ndx:k init 0
  ndx2:k init -1
  // the clicks are 1/16th notes @ 137 BPM
  kT:k = metro2((4 * 137 / 60), p4, -1)
  if (kT == 0) goto Halt
  k1:k = table:k(ndx, 1, 0, 0, 1)
  ndx += 1
  if (k1 == 0) goto Next
  event "i", 2, 0, 0.35, k1
Next:
  // positive amplitude values of down-beat clicks
  // are used to trigger kick (instr 3)
  if (kT < 1) goto Halt
  ndx2 += 1
  ndx2 = wrap:k(ndx2, 0, 2)
  if ndx2 != 0 goto Halt
  event "i", 3, 0, 0.2
Halt:
endin

instr 2              // simple subtractive bass
  kAE:k = linsegr:k(0, 0.005, 1, p3 / 2, 0.7, 0.04, 0, 0.04, 0)
  kFE:k = linsegr:k(1, 0.005, 2, p3 / 2, 0.7, 0.04, 0.1, 0.04, 0.1)
  ifr:i = cpspch(p4)
  a1:a = vco2(1, ifr)
  a2:a = vco2(1, ifr * 1.005)
  a3:a = vco2(1, ifr * 0.993)
  aM:a = (a1 + a2 + a3) / 3
  aM = moogvcf(aM * kAE, 1000 * kFE, 0.5)
  outs aM, aM
  ga1 += aM * 0.25
endin

instr 3              // simple techno kick
  k1:k = linseg:k(200, p3, 10)
  k2:k = linseg:k(0, 0.001, 1, 0.25, 0)
  a1:a = oscil:a(0.3 * k2, k1)
  outs a1, a1
endin

instr 99             // feedback delay for bass
  a1:a delayr 0.5
  ab:a = deltap(0.33)
  delayw ga1 + ab * 0.3
  outs ab, ab
  ga1 = 0
endin
</CsInstruments>
<CsScore>
t 0 137
// ftable1 is the bass sequence to played with various swings
// 4 measure pattern of different swinging
i 1  0 16 0.5
i 1  + .  0.65
i 1  + .  0.4
i 99 0 46
</CsScore>
</CsoundSynthesizer>
