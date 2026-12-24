<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-phase-mod-feedback-modern.csd: Phase Modulation with Feedback
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 8192, 10, 1)

instr PM
  CarFreq:k = 200
  ModFreq:k = 280
  ModFactor:k = CarFreq / ModFreq
  Index:k = 12 / 6.28  // 12/2pi to convert from radians to norm. table index
  Env:a = expseg:a(0.001, 0.001, 1, 0.3, 0.5, 8.5, 0.001)
  Modulator:a = poscil:a(Index * Env, ModFreq)
  Phase:a = phasor:a(CarFreq)
  Carrier:a = tablei:a(Phase + Modulator, gSine, 1, 0, 1)
  outs (Carrier * Env) * 0.85, (Carrier * Env) * 0.85
endin
</CsInstruments>
<CsScore>
i "PM" 0 9
</CsScore>
</CsoundSynthesizer>
