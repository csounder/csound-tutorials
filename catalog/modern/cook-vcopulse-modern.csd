<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-vcopulse-modern.csd: Pulse with Any Width
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -7, 0, 8192, 1)  // Ramp
Tab2@global:i = ftgen(2, 0, 4096, 7, 1, 2048, 1, 0, -1, 2048, -1)  // Square

instr 1                // Variable Pulse VCO

  levl:i = p4 * 0.5    // Output level
  freq:i = cpspch(p5)  // Pitch
  shape:i = p6         // Pulsewidth

  saw:a = oscili:a(1, freq, 1)
  saw1:a = limit:a(saw, 0, shape)
  saw2:a = limit:a(saw, shape, 1)

  ramp:a = saw1 * (0.5 / shape) + (saw2 - shape) * (0.5 / (1 - shape))

  pulse:a = table:a(ramp, 2, 1)

  outall pulse * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Pitch Pulsewidth
i 1 0.00 1.00 1.00 06.00 0.25
i 1 +    .    .    .     0.50
i 1 +    .    .    .     0.75
i 1 +    .    .    .     0.999
e
</CsScore>
</CsoundSynthesizer>
