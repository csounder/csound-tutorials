<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-327-modern.csd: Endless Glissando in Ten Voices
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2049, 1, "bellfunc.aif", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .001)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

// fig 3.27.orc

instr 1
  i1:i = 1 / p3
  i2:i = p5 / 3
  i3:i = p4

  a1:a = oscili:a(i2, i1, 1, 0)
  a2:a = oscili:a(i3, i1, 2, 0)
  a1 = oscili:a(a1, a2, 3)
  a2 = oscili:a(i2, i1, 1, 0.1)
  a3:a = oscili:a(i3, i1, 2, 0.1)
  a2 = oscili:a(a2, a3, 3)
  a3 = oscili:a(i2, i1, 1, 0.2)
  a4:a = oscili:a(i3, i1, 2, 0.2)
  a3 = oscili:a(a3, a4, 3)
  a4 = oscili:a(i2, i1, 1, 0.3)
  a5:a = oscili:a(i3, i1, 2, 0.3)
  a4 = oscili:a(a4, a5, 3)
  a5 = oscili:a(i2, i1, 1, 0.4)
  a6:a = oscili:a(i3, i1, 2, 0.4)
  a5 = oscili:a(a5, a6, 3)
  a6 = oscili:a(i2, i1, 1, 0.5)
  a7:a = oscili:a(i3, i1, 2, 0.5)
  a6 = oscili:a(a6, a7, 3)
  a7 = oscili:a(i2, i1, 1, 0.6)
  a8:a = oscili:a(i3, i1, 2, 0.6)
  a7 = oscili:a(a7, a8, 3)
  a8 = oscili:a(i2, i1, 1, 0.7)
  a9:a = oscili:a(i3, i1, 2, 0.7)
  a8 = oscili:a(a8, a9, 3)
  a9 = oscili:a(i2, i1, 1, 0.8)
  a10:a = oscili:a(i3, i1, 2, 0.8)
  a9 = oscili:a(a9, a10, 3)
  a10 = oscili:a(i2, i1, 1, 0.9)
  a11:a = oscili:a(i3, i1, 2, 0.9)
  a10 = oscili:a(a10, a11, 3)
  outall a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10
endin
</CsInstruments>
<CsScore>
// C FIG 3.27.SCR
// C must read in a floating point function gen.100
// C CREATED VIA 327FUNC.ORC 327FUNC.SCO

f 0 1
f 0 2
f 0 3
f 0 5
f 0 8
f 0 13
f 0 21
f 0 34
f 0 55
f 0 89
i 1 0.000 120.000 3900 .244
</CsScore>
</CsoundSynthesizer>
