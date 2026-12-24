<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-vcoramp-modern.csd: From Sawtooth to Triangle
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -7, 0, 8192, 1)  // Ramp

instr 1                // Variable ramp VCO

  levl:i = p4 * 0.7    // Output level
  freq:i = cpspch(p5)  // Pitch
  shape:i = p6         // Ramp shape

  ramp:a = oscili:a(1, freq, 1)
  ramp1:a = limit:a(ramp, 0, shape)
  ramp2:a = limit:a(ramp, shape, 1)

  ramp3:a = ramp1 * (1 / shape) - (ramp2 - shape) * 1 / (1 - shape)
  aout:a = (ramp3 - 0.5) * 2
  outall aout * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch Shape
i 1 0.00 1.00 1.00 08.00 0.25
i 1 +    .    .    .     0.50
i 1 +    .    .    .     0.75
i 1 +    .    .    .     0.999
e
</CsScore>
</CsoundSynthesizer>
