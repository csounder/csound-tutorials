<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-pulse1-modern.csd: Pulse Wave from a Square Root
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  cps:i = p4
  ic:i = 50
  dutyc:i = 0.25
  phasor1:a = phasor:a(cps)
  phasor2:a = phasor:a(cps, dutyc)
  ramp1:a = 2 * phasor1 - 1
  ramp2:a = 2 * phasor2 - 1
  saw1:a = ramp1 - ramp1 * sqrt(ic * ic + 1) / sqrt(ic * ic * ramp1 * ramp1 + 1)
  saw2:a = ramp2 - ramp2 * sqrt(ic * ic + 1) / sqrt(ic * ic * ramp2 * ramp2 + 1)
  aout:a = 0.5 * (saw1 - saw2)
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outall declick * aout
endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
