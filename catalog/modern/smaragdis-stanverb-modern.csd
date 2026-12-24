<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-stanverb-modern.csd: First Echoes of a Concert Hall
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  ga2@global:a init 0

  a1:a = ga2
  a2:a = reverb2(a1, 2.1, 0.5)
  outall (a2) * 0.55
  ga2 = 0
endin

instr 2
  ga1@global:a init 0

  ir:i = 2.1
  a1:a = ga1

  a2:a = comb(a1, 0.822, 1237./sr)
  a3:a = comb(a1, 0.802, 1381./sr)
  a4:a = comb(a1, 0.773, 1607./sr)
  a5:a = comb(a1, 0.753, 1777./sr)
  a6:a = comb(a1, 0.753, 1949./sr)
  a7:a = comb(a1, 0.753, 2063./sr)
  a8:a = a2 + a3 + a4 + a5 + a6 + a7

  a9:a = alpass(a8, 0.7 * ir, 307./sr)
  a10:a = alpass(a9, 0.7 * ir, 97./sr)
  a11:a = alpass(a10, 0.7 * ir, 71./sr)
  a12:a = alpass(a11, 0.7 * ir, 53./sr)
  a13:a = alpass(a12, 0.7 * ir, 37./sr)

  outall (a13) * 0.55
  ga1 = 0
endin

instr 3
  a1:a = soundin("dl_break1.aif")
  ga1 = a1 * p4
  ga2 = a1 * p5
  // out a1
endin

instr 4
  a1:a = soundin("dl_break1.aif")
  // a2 multitap   a1, .0199, 1.02, .0354, .818, .0389, .0635, .0414, .719, .0699, .267, .0796, .242
  a2:a = multitap(a1, 0.0043, 0.841, 0.0215, 0.504, 0.0225, 0.491, 0.0268, 0.379, 0.0270, 0.380, 0.0298, 0.346, 0.0458, 0.289, 0.0485, 0.272, 0.0572, 0.192, 0.0587, 0.193, 0.0595, 0.217, 0.0612, 0.181, 0.0707, 0.180, 0.0708, 0.181, 0.0726, 0.176, 0.0741, 0.142, 0.0753, 0.167, 0.0797, 0.134)
  outall (a2) * 0.55
endin
</CsInstruments>
<CsScore>
// i1 2 6
// i2 0 6

// i3 0 3 .3 0
// i3 + 3 0 .3
i 4 0 3
</CsScore>
</CsoundSynthesizer>
