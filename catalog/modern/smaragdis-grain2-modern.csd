<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-grain2-modern.csd: Grain Cloud That Goes into the Distance
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab3@global:i = ftgen(3, 0, 1024, 20, 3)

instr 1
  amp:a = line:a(2, p3, 0)
  tri:k = oscil:k(0.11, 1 / p3, 3)
  a1:a = grain(tri, 1000, 1000, 0, 100, 0.05, 1, 2, 1)
  a2:a = grain(tri, 1000, 600, 0, 80, 0.05, 1, 2, 1)
  a3:a = grain(tri, 1000, 200, 0, 130, 0.05, 1, 2, 1)
  a4:a = expon:a(1, p3, 0.1)
  // a5  vdelay (a1+a2+a3), a4, 1
  a5:a = (a1 + a2 + a3)
  a6:a = reverb(a5, 1.5)
  outall (a5 * (a4 - 0.1) + a6 * (0.9 - a4 - 0.1) / 4)
  // out  (a5 + a6/2)/4
endin

instr 2

  a1:a = grain(0.0549, 0, 1000, 0, 100, 0.05, 1, 2, 1)
  a2:a = grain(0.0549, 0, 600, 0, 80, 0.05, 1, 2, 1)
  a3:a = grain(0.0549, 0, 200, 0, 130, 0.05, 1, 2, 1)
  outall a1 + a2 + a3
endin
</CsInstruments>
<CsScore>
i 1 0 5
// i2 1 5
// i1 1 2
e
</CsScore>
</CsoundSynthesizer>
