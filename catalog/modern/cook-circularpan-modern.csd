<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-circularpan-modern.csd: Circular Pan
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine

instr 1                        // Circular Pan

  levl:i = p4                  // Output level
  rate:i = p5                  // Pan rate
  ilr:i = p6 / 2               // Left to Right depth
  ifb:i = p7 / 2               // Front to Back depth
  pos:i = p8 / 360             // Start position in degrees: 0/360=Nearest
  dir:i = p9 / 2               // Direction

  ain:a = soundin("marimba.aif")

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
// Start (position) in degrees: 0/360=Nearest

//  Strt Leng Levl Rate L-R  F-B  Start Direction
i 1 0.00 1.47 1.00 0.68 1.00 1.00 0     0
e
</CsScore>
</CsoundSynthesizer>
