<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-saw1-modern.csd: Sawtooth from a Square Root
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  cps:i = p4
  ic:i = 50
  aphasor:a = phasor:a(cps)
  ramp:a = 2 * aphasor - 1
  aout:a = ramp - ramp * sqrt(ic * ic + 1) / sqrt(ic * ic * ramp * ramp + 1)
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outall declick * aout
endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
