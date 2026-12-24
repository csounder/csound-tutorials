<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-triangle-modern.csd: Triangle with a Movable Peak
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  cps:i = p4
  ic:i = 50
  dutycycle:i = 0.25
  phasor1:a = phasor:a(cps)
  phasor2:a = phasor:a(cps, dutycycle)
  ramp1:a = 2 * phasor1 - 1
  ramp2:a = 2 * phasor2 - 1
  parabolic1:a = 0.5 * ramp1 * ramp1 - sqrt(ic * ic + 1) * sqrt(ic * ic * ramp1 * ramp1 + 1) / (ic * ic)
  parabolic2:a = 0.5 * ramp2 * ramp2 - sqrt(ic * ic + 1) * sqrt(ic * ic * ramp2 * ramp2 + 1) / (ic * ic)
  aout:a = parabolic1 - parabolic2
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outall (declick * aout) * 2.4
endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
