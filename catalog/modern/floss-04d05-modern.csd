<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d05-modern.csd: FM Trumpet
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1  // simple way to generate a trumpet-like sound
  CarFreq:k = 440
  ModFreq:k = 440
  Index:k = 5
  IndexM:k = 0
  MaxDev:k = Index * ModFreq
  MinDev:k = IndexM * ModFreq
  VarDev:k = MaxDev - MinDev
  Env:a = expseg:a(0.001, 0.2, 1, p3 - 0.3, 1, 0.2, 0.001)
  ModAmp:a = MinDev + VarDev * Env
  Modulator:a = poscil:a(ModAmp, ModFreq, 1)
  Carrier:a = poscil:a(0.3 * Env, CarFreq + Modulator, 1)
  outs Carrier * 2.8, Carrier * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
