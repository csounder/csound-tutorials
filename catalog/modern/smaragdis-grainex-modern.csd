<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-grainex-modern.csd: Grains, Louder and Softer
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 6)
Tab3@global:i = ftgen(3, 0, 32768, 1, "dl_break1.aif", .01, 1, 1)

instr 1
  amp:k = linseg:k(0, p3 / 2, 0.787, p3 / 2, 0)
  agrain:a = grain(amp, 0, 1000, 0, 10, 0.005, 1, 2, 0.005)
  outall agrain
endin

instr 2
  freq:k = linseg:k(0, p3 / 2, 10000, p3 / 2, 0)
  agrain:a = grain(0.787, 0, freq, 0, 100, 0.005, 1, 2, 0.005)
  outall agrain
endin

instr 3
  poff:k = linseg:k(0, p3 / 2, 2000, p3 / 2, 0)
  agrain:a = grain(0.787, 0, 1000, poff, 5, 0.05, 1, 2, 0.005)
  outall agrain
endin

instr 4
  dns:k = line:k(0, p3, 2000)
  agrain:a = grain(0.0787, 0, 1000, 0, dns, 0.05, 1, 2, 0.005)
  outall agrain
endin
</CsInstruments>
<CsScore>
i 1 0 2
e
i 2 0 2
s
i 3 0 2
s
i 4 0 2
e
</CsScore>
</CsoundSynthesizer>
