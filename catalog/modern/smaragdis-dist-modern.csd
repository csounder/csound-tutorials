<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-dist-modern.csd: Guitar through a Drawn Curve
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 1, "guitar.aif", 0, 1, 1)
Tab2@global:i = ftgen(2, 0, 4096, -8, -0.490000, 1326, -0.340000, 754, 0.000000, 546, 0.300000, 1470, 0.600000)

instr 1
  igain:i = 1.5
  ims:i = 100

  ag1:a = oscil:a(igain, 1 / 9.05, 1)
  ag2:a = table:a(ag1 + igain / 2, 2, 1)
  a1:a = butterlp(ag2 * 0.916, sr / 4)
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
