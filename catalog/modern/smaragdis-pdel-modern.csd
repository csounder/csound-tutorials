<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-pdel-modern.csd: Four Uses of a Delay
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  ims:i = 1.1
  a1:a = oscil:a(0.854, 1737, 1)
  k2:k = oscil:k(ims, 1 / p3, 2)
  a4:a = vdelay(a1, k2, ims)
  outall a4
endin

instr 2
  ims:i = 100
  a1:a = oscil:a(0.854, 1737, 1)
  a2:a = oscil:a(ims / 2, 1 / p3, 1)
  a2 = a2 + ims / 2
  a3:a = vdelay(a1, a2, ims)
  outall a3
endin

instr 3
  k1:k = linseg:k(0.854, 0.1, 0, p3 - 0.1, 0)
  a1:a = oscil:a(k1, 1373, 1)
  a2:a = multitap(a1, 0.4, 1, 0.1, 0.5)  // , .6, .24, .5, .73, .9
  outall a2
endin

instr 4
  ims:i = 10
  a1:a = oscil:a(0.854, 1737, 3)
  ams:a = oscil:a(ims, 1 / p3, 2)
  a4:a = vdelay(a1, ams, ims)
  outall a4
endin
</CsInstruments>
<CsScore>
// f3 0 32768 1 4 0 1 1
// f3 0 1024 10 1
// f3 0 1024 7 -.5 24 .5 1000 -.5
// F2 0 8192 8  0.000000 2002 0.750000 1820 0.010000 1769 0.620000 2601 0.010000

i 2 0 2
</CsScore>
</CsoundSynthesizer>
