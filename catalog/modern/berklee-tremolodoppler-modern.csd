<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-tremolodoppler-modern.csd: Organ with Four Tremolos
// Juno Chen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINEWAVE & DOPPLER EFFECT
Tab101@global:i = ftgen(101, 0, 512, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // B-3 (ORGAN)
Tab50@global:i = ftgen(50, 0, 512, 7, 1, 128, 0.5, 128, 0.25, 128, 0.5, 128, 1)  // PANNING

instr 1                      // slow tremolo (1-cycle/second)
  amp:i = ampdb(p4)
  oct:i = octpch(p5)
  ktremo:k = oscil:k(1, 1, 50)
  dopp:k = oscil:k(0.0058, 1, 1)
  signal:a = oscil:a(amp, cpsoct(oct + dopp), 101)
  atremo:a = signal * ktremo
  amute:a = signal * (1 - ktremo)
  outs atremo / 36818, amute / 36818
endin

instr 2                      // fast tremolo (16-cycle/second)
  amp:i = ampdb(p4)
  oct:i = octpch(p5)
  ktremo:k = oscil:k(1, 8, 50)
  kmute:k = oscil:k(0, 0, 50)
  dopp:k = oscil:k(0.0058, 16, 1)
  signal:a = oscil:a(amp, cpsoct(oct + dopp), 101)
  atremo:a = signal * ktremo
  amute:a = signal * (1 - ktremo)
  outs atremo / 36818, amute / 36818
endin

instr 3                      // speed increase
  amp:i = ampdb(p4)
  oct:i = octpch(p5)
  incr:k = expon:k(1, p3, 8)
  ktremo:k = oscil:k(1, incr, 50)
  kmute:k = oscil:k(0, 0, 50)
  dopp:k = oscil:k(0.0058, incr, 1)
  signal:a = oscil:a(amp, cpsoct(oct + dopp), 101)
  atremo:a = signal * ktremo
  amute:a = signal * (1 - ktremo)
  outs atremo / 36818, amute / 36818
endin

instr 4                      // speed decrease
  amp:i = ampdb(p4)
  oct:i = octpch(p5)
  decr:k = expon:k(8, p3, 1)
  ktremo:k = oscil:k(1, decr, 50)
  kmute:k = oscil:k(0, 0, 50)
  dopp:k = oscil:k(0.0058, decr, 1)
  signal:a = oscil:a(amp, cpsoct(oct + dopp), 101)
  atremo:a = signal * ktremo
  amute:a = signal * (1 - ktremo)
  outs atremo / 36818, amute / 36818
endin

// eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee

instr 5                      // double bass
  // general controllor:
  amp:i = ampdb(p4)

  // operator-6
  cps6:i = cpspch(p5) * 0.5  // Modulator-6
  att6:i = 1 / 74 * p3
  dec6:i = 1 / 49 * p3
  del6:i = 1 / 75 * p3
  re6:i = 1 / 44 * p3
  sus6:i = p3 - att6 - dec6 - del6 - re6
  EG6:k = linseg:k(0, att6, amp * 0.96, dec6, amp * 0.97, del6, amp * 0, sus6, amp * 0, re6, amp * 0)
  // 6666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666666
  // operator-5
  cps5:i = cpspch(p5) * 1    // Carrier-5
  att5:i = 1 / 1 * p3
  dec5:i = 1 / 48 * p3
  del5:i = 1 / 100 * p3
  re5:i = 1 / 100 * p3
  sus5:i = p3 - att5 - dec5 - del5 - re5
  EG5:k = linseg:k(0, att5, amp * 0.99, dec5, amp * 0.74, del6, amp * 0, sus5, amp * 0, re5, amp * 0)
  // 5555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555555
  OP6:a = oscil:a(EG6 * 0.87, cps6, 1)
  OP5:a = oscil:a(EG5 * 0.75, cps5 + OP6, 1)

  // operator-4
  cps4:i = cpspch(p5) * 0.5  // pitch ratio-4
  att4:i = 1 / 19 * p3
  dec4:i = 1 / 60 * p3
  del4:i = 1 / 71 * p3
  re4:i = 1 / 46 * p3
  sus4:i = p3 - att4 - dec4 - del4 - re4
  EG4:k = linseg:k(0, att4, amp * 0.93, dec4, amp * 0.57, del4, amp * 0, sus4, amp * 0, re4, amp * 0)
  // 4444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444444
  // operator-3
  cps3:i = cpspch(p5) * 1    // pitch ratio-3
  att3:i = 1 / 26 * p3
  dec3:i = 1 / 74 * p3
  del3:i = 1 / 67 * p3
  re3:i = 1 / 69 * p3
  sus3:i = p3 - att3 - dec3 - del3 - re3
  EG3:k = linseg:k(0, att3, amp * 0.97, dec3, amp * 0.78, del3, amp * 0, sus3, amp * 0, re3, amp * 0)
  // 3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333
  OP4:a = oscil:a(EG4 * 0.99, cps4, 1)
  OP3:a = oscil:a(EG3 * 0.68, cps3 + OP4, 1)

  // operator-2
  cps2:i = cpspch(p5) * 0.51 // pitch ratio-2
  att2:i = 1 / 71 * p3
  dec2:i = 1 / 62 * p3
  del2:i = 1 / 57 * p3
  re2:i = 1 / 49 * p3
  sus2:i = p3 - att2 - dec2 - del2 - re2
  EG2:k = linseg:k(0, att2, amp * 0.99, dec2, amp * 0, del2, amp * 0, sus2, amp * 0, re2, amp * 0)
  // 2222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222
  // operator-1
  cps1:i = cpspch(p5) * 0.5  // pitch ratio-1
  att1:i = 1 / 24 * p3
  dec1:i = 1 / 62 * p3
  del1:i = 1 / 81 * p3
  re1:i = 1 / 36 * p3
  sus1:i = p3 - att1 - dec1 - del1 - re1
  EG1:k = linseg:k(0, att1, amp * 0.99, dec1, amp * 0.70, del1, amp * 0, sus1, amp * 0, re1, amp * 0)
  // 1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111
  OP2:a = oscil:a(EG2 * 0.80, cps2, 1)
  Mix3:a = oscil:a(EG1 * 0.99, cps1 + OP5, 1)
  Mix2:a = oscil:a(EG1 * 0.99, cps1 + OP3, 1)
  Mix1:a = oscil:a(EG1 * 0.99, cps1 + OP2, 1)

  sig:a = Mix1 + Mix2 + Mix3
  outs (sig * 0.7071) / 36818, (sig * (1 - 0.7071)) / 36818
endin
</CsInstruments>
<CsScore>
// ORGAN PART:
// INSTRUMENT-1: SLOW TREMOLO
// INSTRUMENT-2: FAST TREMOLO
// INSTRUMENT-3: SPEED INCREASE
// INSTRUMENT-4: SPEED DECREASE

t 0 120
// BAR-1: F-7 CHORD
i 1 0 4 72 10.00
i 1 0 4 72 9.07
i 1 0 4 72 9.02
i 1 0 4 72 8.07
i 1 0 4 72 8.03
i 1 0 4 72 7.09

//  BAR-2: B FLAT-7 CHORD
i 1 4      4 72     9.10
i 1 4      4 72     9.05
i 1 4      4 72     9.00
i 1 4      4 72     8.07
i 1 4      4 72     8.02
i 1 4      4 72     7.08

// BAR-9: G MINOR-7
i 1 32 4 72 9.05
i 1 32 4 72 9.00
i 1 32 4 72 8.09
i 1 32 4 72 8.02
i 1 32 4 72 7.10
i 1 32 4 72 7.05

// BAR-10: C ALTERED-7
i 1 36 2 72 9.03
i 1 36 2 72 9.00
i 1 36 2 72 8.08
i 1 38 2 72 9.01
i 1 38 2 72 8.10
i 1 38 2 72 8.06
i 1 36 4 72 8.03
i 1 36 4 72 7.10
i 1 36 4 72 7.04

// BAR-4: C MINOR-7 & F ALTERED-7
i 2 12 2 72 9.10
i 2 12 2 72 9.05
i 2 12 2 72 9.02
i 2 12 2 72 8.07
i 2 12 2 72 8.03
i 2 12 2 72 7.10

i 2 14 2 72 10.01
i 2 14 2 72 9.08
i 2 14 2 72 9.05
i 2 14 2 72 9.01
i 2 14 2 72 8.08
i 2 14 2 72 8.03
i 2 14 2 72 7.09

//  BAR-5: B FLAT-7 CHORD
i 2 16     4 72     9.10
i 2 16     4 72     9.05
i 2 16     4 72     9.00
i 2 16     4 72     8.07
i 2 16     4 72     8.02
i 2 16     4 72     7.08

//  BAR-6: E FLAT-7 CHORD
i 2 20     4 72     9.10
i 2 20     4 72     9.05
i 2 20     4 72     9.00
i 2 20     4 72     8.05
i 2 20     4 72     8.01
i 2 20     4 72     7.07

// BAR-7: A MINOR-7
i 2 24 4 72 9.07
i 2 24 4 72 9.02
i 2 24 4 72 8.11
i 2 24 4 72 8.04
i 2 24 4 72 8.00
i 2 24 4 72 7.07

i 2 42 2 72 9.05
i 2 42 2 72 9.02
i 2 42 2 72 8.10
i 2 42 2 72 8.05
i 2 42 2 72 8.00
i 2 42 2 72 7.06

// BAR-12: G MINOR-7
i 2 44 2 72 9.05
i 2 44 2 72 9.00
i 2 44 2 72 8.09
i 2 44 2 72 8.02
i 2 44 2 72 7.10
i 2 44 2 72 7.05

//BAR-11: F-7 & D  ALTERED
i 3       40  2 72 9.00
i 3       40  2 72 8.09
i 3       40  2 72 8.07
i 3       40  2 72 8.02
i 3       40  2 72 7.09
i 3       40  2 72 7.03

// BAR-3: F-7 CHORD
i 3 8 4 72 10.00
i 3 8 4 72 9.07
i 3 8 4 72 9.02
i 3 8 4 72 8.07
i 3 8 4 72 8.03
i 3 8 4 72 7.09

// BAR-8: D ALTERED-7
i 4 28 4 72 9.10
i 4 28 4 72 9.05
i 4 28 4 72 9.02
i 4 28 4 72 8.10
i 4 28 4 72 8.05
i 4 28 4 72 8.00
i 4 28 4 72 7.06

i 4 46 2 72 9.08
i 4 46 2 72 9.03
i 4 46 2 72 9.00
i 4 46 2 72 8.08
i 4 46 2 72 8.03
i 4 46 2 72 7.10
i 4 46 2 72 7.04
// Chord chord chord chord chord chord chord chord chord chord chord chord chord chord chord

// BASS PART:

i 5 0 1 80 6.05
i 5 + . 83 6.09
i 5 + . 80 7.02
i 5 + . 83 7.00

i 5 + . 80 6.10
i 5 + . 83 6.02
i 5 + . 80 6.07
i 5 + . 83 6.06

i 5 + . 80 6.05
i 5 + . 83 5.09
i 5 + . 80 6.02
i 5 + . 83 6.01

i 5 + . 80 6.00
i 5 + . 83 6.03
i 5 + . 80 6.05
i 5 + . 83 6.09

i 5 + . 80 6.10
i 5 + . 83 6.09
i 5 + . 80 6.05
i 5 + . 83 6.04

i 5 + . 80 6.03
i 5 + . 83 5.07
i 5 + . 80 6.00
i 5 + . 83 5.10

i 5 + . 80 5.09
i 5 + . 83 5.11
i 5 + . 80 6.00
i 5 + . 83 6.01

i 5 + . 80 6.02
i 5 + . 83 6.04
i 5 + . 80 6.05
i 5 + . 83 6.06

i 5 + . 80 6.07
i 5 + . 83 5.07
i 5 + . 80 5.10
i 5 + . 83 5.11

i 5 + . 80 6.00
i 5 + . 83 6.02
i 5 + . 80 6.03
i 5 + . 83 6.04

i 5 + . 80 6.05
i 5 + . 83 5.09
i 5 + . 80 6.02
i 5 + . 83 5.08

i 5 + . 80 5.07
i 5 + . 83 6.01
i 5 + . 80 6.00
i 5 + . 83 6.04
e
</CsScore>
</CsoundSynthesizer>
