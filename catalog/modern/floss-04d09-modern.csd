<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d09-modern.csd: The FM Bell as Phase Modulation
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1                // simple PM-Synth
  CarFreq:k = 200
  ModFreq:k = 280
  ModFactor:k = CarFreq / ModFreq
  Index:k = 12 / 6.28  // 12/2pi to convert from radians to norm. table index
  Env:a = expseg:a(0.001, 0.001, 1, 0.3, 0.5, 8.5, 0.001)
  Modulator:a = poscil:a(Index * Env, ModFreq, 1)
  Phase:a = phasor:a(CarFreq)
  Carrier:a = tablei:a(Phase + Modulator, 1, 1, 0, 1)
  outs ((Carrier * Env)) * 0.85, ((Carrier * Env)) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 9
</CsScore>
</CsoundSynthesizer>
