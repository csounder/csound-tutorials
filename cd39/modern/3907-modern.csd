<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3907-modern.csd: Phase Quadrature
// Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // SINE
Cosine@global:i = ftgen(2, 0, 8193, 9, 1, 1, 90)  // COSINE
Pair30@global:i = ftgen(30, 0, 8193, 15, 1, 1, 1, 0, 1, 0, 1, 180, 1, 180, 1, 0, 1, 0, 1, 180, 1, 180, 1, 0, 1, 0, 1, 180, 1, 180)  // GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
Pair32@global:i = ftgen(32, 0, 8193, 15, 1, 1, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0, 1, 180, 1, 0)  // GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
Pair34@global:i = ftgen(34, 0, 8193, 15, 1, 1, 1, 0, 1, 0, .9, 180, .5, 270, .75, 90, .4, 45, .2, 225, .1, 0)  // GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
Pair36@global:i = ftgen(36, 0, 8193, 15, 1, 1, 1, 0, 1, 0, .5, 0, .9, 0, .3, 0, .75, 0, .2, 180, .6, 180, .15, 180, .5, 180, .1, 180)  // GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES
Pair38@global:i = ftgen(38, 0, 8193, 15, 1, 1, 1, 180, 1, 180, .5, 180, .9, 180, .3, 180, .75, 180, .2, 0, .6, 0, .15, 0, .5, 0, .1, 0)  // GEN13 AND GEN14 TABLES IN ONE STATEMENT, WITH PHASES

instr 19                           // phase quadrature
  i1:i = cpspch(p4)
  i2:i = p6 + 1                    // the GEN14 partner of the table
  k1:k = line:k(0, p3, 0.5)        // the distortion index
  a1:a = oscili:a(k1, i1, 2)       // cosine
  a2:a = tablei:a(a1, p6, 1, 0.5)  // GEN13 spectrum
  a3:a = tablei:a(a1, i2, 1, 0.5)  // GEN14 spectrum
  a4:a = oscili:a(k1, i1, 1)       // sine
  a5:a = a3 * a4
  a6:a = a5 + a2
  k10:k = expseg:k(0.0001, p3 / 20, p5, 0.85 * p3, p5 * 0.8, p3 / 10, 0.0001) // amp env
  final:a = a6 * k10
  outall final
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  pch   amp  func
i 19   0     5    8.00  0.5  30
i 19   5     5    8.00  0.5  32
i 19   10    5    8.00  0.5  34
i 19   15    5    8.00  0.5  36
i 19   20    5    8.00  0.5  38
</CsScore>
</CsoundSynthesizer>
