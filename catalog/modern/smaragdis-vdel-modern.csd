<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-vdel-modern.csd: Four Vibrating Echoes
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 65536, 1, "dl_break1.aif", 0, 4, 0)

instr 1
  ims:i = 100
  // a1       oscil     5000, 1737, 2
  a1:a = oscil:a(0.397, 1 / 1.3113, 2)
  // a1       rand      5000
  a2:a = oscil:a(ims - 40, 0.3, 1)
  a2 = pow:a(a2, 2, ims - 40)
  a2 = a2 + 20
  a3:a = vdelay(a1, a2, ims)
  a4:a = vdelay(a3, a2, ims)
  a5:a = vdelay(a4, a2, ims)
  a6:a = vdelay(a5, a2, ims)
  outall a1 + a3 + a4 + a5 + a6
endin
</CsInstruments>
<CsScore>
// f2 0 1024 7 -.5 24 .5 1000 -.5

i 1 0 3
</CsScore>
</CsoundSynthesizer>
