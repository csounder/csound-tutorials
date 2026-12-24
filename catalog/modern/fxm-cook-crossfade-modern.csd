<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cook-crossfade-modern.csd: Crossfade at Audio Rate
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // GEN10/Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 8192, 1)  // GEN7/Linear Ramp
Tab3@global:i = ftgen(3, 0, 8193, 7, 1, 4080, 1, 16, 0, 4080, 0, 16, 1)  // GEN7/Switcher

instr 1        // Crossfades between 2 inputs at audio or LFO rates

  levl:i = p4  // Output level
  rate:i = p5  // Rate
  tabl:i = p6  // Waveshape

  in1:a = diskin2:a("sa_BT_Fast_Satellite.wav", 1, 0, 1)
  in2:a = diskin2:a("sa_Flavio_Arpeggio03.wav", 1, 0, 1)

  osc:a = oscili:a(1, rate, tabl)
  aout:a = in1 * osc + in2 * (1 - osc)
  outall (aout * levl) * 0.64

endin
</CsInstruments>
<CsScore>
//  Strt  Leng Levl Rate Table
i 1 0.00  4    1.00 8.00 3
i 1 5.00  .    .    0.68 2
i 1 10.00 .    .    500  1
e
</CsScore>
</CsoundSynthesizer>
