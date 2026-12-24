<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-circle-modern.csd: Circular Pan
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine ; GEN10

instr 1                        // Circular Pan

  levl:i = p4                  // Output level
  rate:i = p5                  // Pan rate
  ilr:i = p6 / 2               // Left to Right depth
  ifb:i = p7 / 2               // Front to Back depth
  pos:i = p8 / 360             // Start position in degrees: 0/360=Nearest
  dir:i = p9 / 2               // Direction

  ain:a = diskin2:a("sa_Flavio_Arpeggio03.wav", 1, 0, 1)

  lfo1:k = oscili:k(ilr, rate, 1, pos + dir) // L to R sine
  lfo1 = lfo1 + 0.5            // Scale
  lfo2:k = oscili:k(ifb, rate, 1, pos + 0.75) // F to B cosine
  lfo2 = 1 - (lfo2 + ifb)      // Scale
  ain = ain * lfo2             // F to B modulation
  al:a = ain * sqrt(lfo1)      // L pan
  ar:a = ain * sqrt(1 - lfo1)  // R pan
  outs al * levl, ar * levl    // Level and output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Rate L-R  F-B Start Direction
i 1 0.00 19   1.00 0.68 1.00 .60 0     0  // Start (position) in degrees: 0/360=Nearest
e
</CsScore>
</CsoundSynthesizer>
