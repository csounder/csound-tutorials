<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-grainstd-modern.csd: Falling Grains with Reverb
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 6)

instr 1
  amp:k = linseg:k(0, p3 / 4, 0.061, 3 * p3 / 4, 0)
  kp:k = expon:k(1, p3, 0.5)
  a1:a = grain(amp, 1000 * kp, 500, 0, 10, 0.05, 1, 2, 0.1)
  a2:a = grain(amp, 2000 * kp, 500, 0, 10, 0.05, 1, 2, 0.1)
  a3:a = grain(amp, 1600 * kp, 500, 0, 10, 0.05, 1, 2, 0.1)
  gsnd@global:a = a1 + a2 + a3
  outall gsnd / 2
endin

instr 2
  aout:a = reverb(gsnd, 2)
  amp:k = line:k(1, p3, 0)
  outall aout / 4
endin
</CsInstruments>
<CsScore>
i 2 0 4

i 1 0 2
</CsScore>
</CsoundSynthesizer>
