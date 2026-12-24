<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-project-modern.csd: Asymmetrical FM
// Joseph T. Kung. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 11, 1)
Tab3@global:i = ftgen(3, 0, 8192, -12, 20.0)

instr 1                                                   // new FM using j(x) and r parameter
  pch:i = cpspch(p5)                                      // convert parameter 5 to CPS.
  im:i = pch
  ic:i = pch
  kadsr:k = linseg:k(0, p3 / 6, 1.0, p3 / 6, 0.75, p3 / 2, 0.70, p3 / 6, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 6, 5, p3 / 6, 4, p3 / 2, 3, p3 / 6, 0) // ADSR envelope for i
  modr:k = linseg:k(1, p3 / 10, 0.3, p3 * 0.8, 1.7, p3 / 10, 1)
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)                              // A1*2 is argument normalized from 0-1.
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)                            // look up table is in F3, normalized index.
  ao1:a = oscil:a(a1, im, 2)                              // cosine
  a4:a = exp(-0.5 * a3 + ao1)
  ao2:a = oscil:a(a2 * im, im, 2)                         // cosine
  aout:a = oscil:a(0.256 * kadsr * a4, ao2 + ic, 1)       // final output
  outall aout
endin

instr 2                                                   // new FM using i(x) instead of j(x)
  pch:i = cpspch(p5)                                      // convert parameter 5 to CPS.
  im:i = pch
  ic:i = pch
  kadsr:k = linseg:k(0, p3 / 6, 1.0, p3 / 6, 0.75, p3 / 2, 0.70, p3 / 6, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 6, 5, p3 / 6, 4, p3 / 2, 3, p3 / 6, 0) // ADSR envelope for i
  modr:k = linseg:k(1, p3 / 10, 0.3, p3 * 0.8, 1.7, p3 / 10, 1)
  a1:a = modi * (modr + 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)                              // A1*2 is argument normalized from 0-1.
  a2:a = modi * (modr - 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 3, 1)                            // look up table is in F3, normalized index.
  ao1:a = oscil:a(a1, im, 2)                              // cosine
  a4:a = exp(-0.5 * a3 + ao1)
  ao2:a = oscil:a(a2 * im, im, 2)                         // cosine
  aout:a = oscil:a(0.256 * kadsr * a4, ao2 + ic, 1)       // final output
  outall aout
endin

instr 3                                                   // chowning FM
  pch:i = cpspch(p5)
  kadsr:k = linseg:k(0, p3 / 6, 1.0, p3 / 6, 0.75, p3 / 2, 0.70, p3 / 6, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 6, 5, p3 / 6, 4, p3 / 2, 3, p3 / 6, 0)

  aout:a = foscil(0.256 * kadsr, pch, 1, 1, modi, 1)
  outall aout
endin

instr 4                                                   // variant of chowning FM
  pch:i = cpspch(p5)
  im:i = pch
  ic:i = pch
  kadsr:k = linseg:k(0, p3 / 6, 1.0, p3 / 6, 0.75, p3 / 2, 0.70, p3 / 6, 0) // ADSR envelope
  modi:k = linseg:k(0, p3 / 6, 5, p3 / 6, 4, p3 / 2, 3, p3 / 6, 0) // ADSR envelope for I
  am:a = oscili:a(modi, im, 2)
  aout:a = oscili:a(0.256 * kadsr, am + ic, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// THE SINE WAVE FUNCTION TABLE
// THE COSINE WAVE FUNCTION TABLE
// THE STORED LOOK UP TABLE IN GEN12
// A PENTATONIC SCALE, FIRST WITH FM
i 3 0   .5 0 8.01
i 3 .5  .  . 8.03
i 3 1.0 .  . 8.06
i 3 1.5 .  . 8.08
i 3 2.0 .  . 8.10
//NEXT WITH ALGORITHM USING J(X).
i 1    2.5  .5        0     8.01
i 1    3.0  .         .     8.03
i 1    3.5  .         .     8.06
i 1    4.0  .         .     8.08
i 1    4.5  .         .     8.10
//NEXT WITH ALGORITHM USING I(X).
i 2    5.0  .5        0     8.01
i 2    5.5  .         .     8.03
i 2    6.0  .         .     8.06
i 2    6.5  .         .     8.08
i 2    7.0  .         .     8.10
e
</CsScore>
</CsoundSynthesizer>
