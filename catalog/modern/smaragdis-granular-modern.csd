<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-granular-modern.csd: Granular Scenes
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 20, 6)
Tab3@global:i = ftgen(3, 0, 65536, 1, "dl_break1.aif", 0, 4, 0)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 192, 1, 8000, 0)
Tab5@global:i = ftgen(5, 0, 8192, 8, 0.010000, 3822, 0.810000, 4370, 0.000000)
Tab6@global:i = ftgen(6, 0, 8192, 8, 0.930000, 3770, 0.010000, 4422, 0.960000)
Tab7@global:i = ftgen(7, 0, 8192, 8, 0.930000, 8192, 0.010000)
Tab8@global:i = ftgen(8, 0, 8192, 8, 0.000000, 8192, 1.000000)

instr 1
  ims:i = 100
  ifr:i = 2 * 1.3113
  a1:a = linseg:a(2000, 5, 100, p3 - 5, 100)
  k1:k = linseg:k(0.0005, 5, 0.3, p3 - 5, 0.3)
  a3:a = grain(4000, ifr, a1, 0, 0, k1, 3, 2, 0.4)
  outall a3 / 36818
  gfx1@global:a = a3
endin

instr 2
  a1:a = line:a(100, p3, 0)
  k1:k = line:k(20000, p3, 0)
  a2:a = grain(k1, 4000 + p4, a1, 0, 100, 0.005, 1, 2, 0.005)
  outall a2 / 36818
  gfx2@global:a = a2
endin

instr 3
  a1:a = linseg:a(0, p3 / 2, 50, p3 / 2, 0)
  k1:k = line:k(1000, p3, 20000)
  a2:a = grain(k1, 3000, a1, 1000, 1000, 0.01, 1, 4, 0.01)
  outall a2 / 36818
  gfx3@global:a = a2
endin

instr 4
  k1:k = line:k(0.01, p3, 0.0001)
  a1:a = line:a(100, p3, 0)
  a2:a = grain(15000, 3000, a1, 1000, 10, k1, 1, 2, 0.01)
  outall a2 / 36818
  gfx4@global:a = a2
endin

instr 5
  ifr:i = 4 * 1.3113
  a1:a = a(4)
  a2:a = grain(3000, p4 * ifr, a1, 3000, ifr / 2, 0.3, 3, 4, 0.3)
  outall a2 / 36818
  gfx5@global:a = a2
endin

instr 6
  k1:k = line:k(0.001, p3, 0.01)
  a1:a = line:a(10, p3, 100)
  a2:a = grain(15000, 3000 + p4, a1, 1000, 10, k1, 1, 2, 0.01)
  outall a2 / 36818
  gfx6@global:a = a2
endin

instr 99
  afx:a = (gfx1 + gfx2 + gfx3 + gfx4 + gfx5 + gfx6) / 12
  a1:a = reverb(afx, 2)
  outall a1 / 36818
endin
</CsInstruments>
<CsScore>
t 0 30

// i99 0 12
// i2 0 2 0

i 2 0   1.5 0
i 2 2   1.5 -1000
i 3 3.5 2.5
i 2 4   1.5 2000
s
f 0 1
s
t 0 30
i 2 0   2 0
i 2 1.5 2 -500
i 2 2.5 2 500
i 3 2.2 2
i 2 4   1 0
i 4 0   2
s
f 0 .5
s
t 0 30
i 2 0   2 0
i 2 1.5 2 -500
i 2 2.5 2 500
i 3 2.2 2
i 2 4   1 0
i 4 0   2
s
f 0 2
s
i 1 0  12
i 5 4  6  1
i 5 8  4  1
i 5 10 2  2

// i6 11 .4 0
// i6 11.75 .4 -500
// i6 12.75 .4 -1000
// i4 13.5  1.5
// i4 15 .5
// i6 15.75 .4 -1000
// i4 16.75 .5
// i6 17.5 1.5 -500
</CsScore>
</CsoundSynthesizer>
