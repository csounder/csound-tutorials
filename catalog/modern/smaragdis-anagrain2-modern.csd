<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-anagrain2-modern.csd: Grain Clouds from a Breath
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 20, 6)
Tab3@global:i = ftgen(3, 0, 8192, 7, 0, 192, 1, 8000, 0)
Tab1@global:i = ftgen(1, 0, 32768, 1, "smaragdis4.aif", .05, 1, 1)

instr 1
  ims:i = 100
  ifr:i = 2 * 1.3113
  a1:a = linseg:a(2000, 5, 100, 3, 100, 5, 0)
  k1:k = linseg:k(0.0005, 5, 0.3, p3 - 5, 0.3)
  kf:k = linseg:k(0, 8, 0, 0, ifr / 2, 5, 0)
  a3:a = grain(0.305, ifr, a1, 0, kf, k1, 1, 2, 0.4)
  outall a3
endin

instr 2
  ims:i = 100
  ifr:i = 1.3113
  a1:a = linseg:a(10, p3 / 2, 50, p3 / 2, 1)
  a3:a = grain(0.305, ifr / 2, a1, 0.122, ifr, 0.05, 1, 3, 0.05)
  outall a3
endin

instr 3
  a1:a = oscil:a(0.61, 2.5, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
i 2 0 6
// i1 5 8
// i3 0 3
</CsScore>
</CsoundSynthesizer>
