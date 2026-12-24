<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mvchpf-modern.csd: Voltage-Controlled High-Pass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  env:k = linen:k(p4, 0.1, p3, 0.1)
  ain:a = rand:a(env)
  kfr:k = expon:k(220, p3, 1760)
  sig:a = mvchpf(ain, kfr)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 5 0.9
</CsScore>
</CsoundSynthesizer>
