<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d04-modern.csd: FM with a Ratio of 3 to 2
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1
  CarFreq:k = 660  // 660:440 = 3:2 -> harmonic spectrum
  ModFreq:k = 440
  Index:k = 15     // high Index.. try lower values like 1, 2, 3..
  IndexM:k = 0
  MaxDev:k = Index * ModFreq
  MinDev:k = IndexM * ModFreq
  VarDev:k = MaxDev - MinDev
  ModAmp:k = MinDev + VarDev
  Modulator:a = poscil:a(ModAmp, ModFreq, 1)
  Carrier:a = poscil:a(0.3, CarFreq + Modulator, 1)
  outs Carrier * 2.8, Carrier * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 15
</CsScore>
</CsoundSynthesizer>
