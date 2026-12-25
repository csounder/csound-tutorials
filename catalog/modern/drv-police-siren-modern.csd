<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-police-siren-modern.csd: Police Siren
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 16, 0, 2048, -6, 1, 2048, -3, 0)

// Initialize the global variables.

// Rory Walsh, 2016

instr SIREN
  Speed:k = line:k(0.2, p3, 0.4)
  k1:k = oscil:k(800, Speed, 1)
  a1:a = vco2(0.5 * 1, 300 + k1)
  a1 = clip(a1, 1, 1)
  outs ((a1) * 0.5) * 2.1, ((a1) * 0.5) * 2.1

endin

// this instrument is used to display graph in Cabbage..
</CsInstruments>
<CsScore>
i "SIREN" 0 15
e
</CsScore>
</CsoundSynthesizer>
