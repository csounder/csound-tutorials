<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-buzz-modern.csd: Gbuzz Bass
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, 1, 1, 90)  // Cosine

instr 1                  // Gbuzz instrument.

  levl:i = p4 * 0.95     // Output level
  ipitch:i = cpspch(p5)  // Pitch
  high:i = int((0.5 * sr) / ipitch * p6) // Highest harmonic < nyquist
  low:i = p7             // Lowest harmonic
  harm1:i = p8           // Start harmonic curve
  harm2:i = p9           // End harmonic curve

  k1:k = line:k(harm1, p3, harm2)
  a1:a = gbuzz(1, ipitch, high, low, k1, 1, -1)
  outall a1 * levl

endin
</CsInstruments>
<CsScore>
t 0 480  // 4*Tempo

// Harmonics
//  Strt Leng Levl Pitch Num. Low. Harm1 Harm2
i 1 0.00 1.00 1.00 07.00 1    1    1.00  0.10
i 1 +    .    .    06.07 .    .    ~     ~
i 1 +    .    .    06.09 .    .    ~     ~
i 1 +    .    .    07.09 .    .    ~     ~
i 1 +    .    .    07.00 .    .    ~     ~
i 1 +    .    .    07.03 .    .    ~     ~
i 1 +    2.00 .    07.05 .    .    0.10  1.00
e
</CsScore>
</CsoundSynthesizer>
