<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-ianaro-phases-modern.csd: Phases
// Glenn Ianaro. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// phases
// 2000 Glenn Ianaro

grvb@global:a init 0
grvb2@global:a init 0
gpan1@global:a init 0
gpan2@global:a init 0
gtone@global:a init 0
gtone2@global:a init 0

instr 11                                                  // tone generator
  iamp:i = 1
  pch:i = cpspch(p4 - 2.00)
  kamp:k = linseg:k(0, 0.03 * p3, 1, 0.1 * p3, 0.7, 0.3 * p3, 0.7, 0.57 * p3, 0.1)
  a1:a = oscil:a(kamp * iamp, pch, 2)
  a2:a = oscil:a(kamp * iamp, pch - 0.5, 2)
  a3:a = oscil:a(kamp * (0.5 * iamp), pch * 0.5, 2)
  gtone = a1 + a2 + a3

endin

instr 12                                                  // tone generator
  iamp:i = 1
  pch:i = cpspch(p4 - 2.00)
  kamp:k = linseg:k(0, 0.03 * p3, 1, 0.1 * p3, 0.7, 0.3 * p3, 0.7, 0.57 * p3, 0.1)
  a1:a = oscil:a(kamp * iamp, pch, 2)
  a2:a = oscil:a(kamp * iamp, pch - 0.5, 2)
  a3:a = oscil:a(kamp * (0.5 * iamp), pch * 0.5, 2)
  gtone2 = a1 + a2 + a3

endin

instr 13                                                  // filter
  // afilt  tone gatone, 1000
  // afilt2  tone gatone2, 1000
  filt:k = oscili:k(1.1, 1 / p3, 3)
  filt2:k = oscili:k(1, 1.2 / p3, 3)
  grvb = moogvcf(gtone, filt * 5009, 0.7)
  grvb2 = moogvcf(gtone2, filt2 * 4000, 0.8)
  // garvb  = afilt3
  // garvb2  = afilt4
  // garvb = 0
  // garvb2 = 0
  // gapan1 = 0
  // gapan2 = 0
  gtone = 0
  gtone2 = 0
endin

instr 14                                                  // global reverb
  rvbtm:i = 2
  hiatn:i = 0.8
  rvb1:k = linseg:k(0.01, p3 / 14, 0.01, p3 / 14, 1, p3 / 7, 0.01, p3 / 14, 0.01, p3 / 14, 1, p3 / 14, 1, p3 / 14, 0.01, p3 / 14, 0.01, p3 / 14, 1, p3 / 7, 0.01, p3 / 7, 0.5) // Causes high pitched ringing sound when irvbtm is small
  krvb2:k = linseg:k(0.01, p3 / 8, 1, p3 / 8, 0.01, p3 / 8, 1, p3 / 8, 0.01, p3 / 16, 0.01, p3 / 16, 1, p3 / 8, 0.01, p3 / 8, 1, p3 / 8, 0.5) // P3/7 for 504 seconds... may need small subdivision for longer piece

  rvb:a = nreverb(grvb, rvb1 * rvbtm, hiatn)
  arvb2:a = nreverb(grvb2, rvbtm, hiatn)

  gpan1 = rvb * 0.244
  gpan2 = arvb2 * 0.244

endin

instr 15                                                  // panning
  pan1:k = oscil:k(1, 0.01, 1)
  kpan2:k = oscil:k(1, 0.002, 1)
  rtl:k = sqrt(2) / 2 * cos(pan1) + sin(pan1)             // constant power panning
  rtr:k = sqrt(2) / 2 * cos(pan1) - sin(pan1)             // from roads "computer music tutorial"
  rtl2:k = sqrt(2) / 2 * cos(kpan2) + sin(kpan2)          // constant power panning
  rtr2:k = sqrt(2) / 2 * cos(kpan2) - sin(kpan2)          // from roads "computer music tutorial"
  // outs gapan1*krtl, gapan1*(1-kpan1)+gapan2*kpan2   ; MIXED PANNING
  // outs gapan1*krtl+gapan2*krtl2, gapan1*krtr+gapan2*krtr2
  outs (gpan1 * pan1 + gpan2 * (1 - kpan2))*0.741, (gpan1 * (1 - pan1) + gpan2 * kpan2)*0.741 // "hole in the middle" panning

endin
</CsInstruments>
<CsScore>
// PHASES

// 2000 Glenn Ianaro

f 1 0 4096 10 1

f 2 0 4096 10 1 3 1 3 1 1 3

f 3 0 16 2 6 7 5 8 5 6 4 8 4 5 9 7 6 7 1 10

t 0 300

i 13 0 1311  // when p3=1500 "Negative Time?" occurs around time 427

i 14 0 1311  // when p3=1400 no errors occur

i 15 0 1311  // Total notecount of piece = 1580 (These #'s and errors apply to i13, i14 & i15

// a 0 0 1270

i 11 0 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

i 11 + 1 9.00

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.05

i 11 + 1 9.03

i 11 + 1 9.02

i 11 + 1 9.03

i 11 + 1 9.07

// Delete the #include statements to hear the reverb ringing.

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

#include  "mel1.inc"

b 27

v 1.01

// i13 0 1416

// i14 0 1416

// i15 0 1416

i 12 0 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

// V 1.01

i 12 + 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

// V 1

i 12 + 1 9.00

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.05

i 12 + 1 9.03

i 12 + 1 9.02

i 12 + 1 9.03

i 12 + 1 9.07

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

// V 1

#include  "mel2.inc"

#include  "mel2.inc"

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

// V 1

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

// V 1

#include  "mel2.inc"

#include  "mel2.inc"

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

// V 1

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

#include  "mel2.inc"

// V 1

#include  "mel2.inc"

#include  "mel2.inc"

// V 1.01

#include  "mel2.inc"

#include  "mel2.inc"

// V 1
</CsScore>
</CsoundSynthesizer>
