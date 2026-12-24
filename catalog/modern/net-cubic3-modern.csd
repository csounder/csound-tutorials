<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-cubic3-modern.csd: Cubic or Straight
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4, 10, 1)  // SINE OF FOUR POINTS TO VIEW INTERPOLATION QUALITY.
Tab2@global:i = ftgen(2, 0, 2, 9, 1, 1, 90)  // SINE OF TWO POINTS TO VIEW INTERPOLATION QUALITY.
Tab3@global:i = ftgen(3, 0, 8192, 8, 0, 512, 1, 1024, -1, 1024, 1, 1024, -1, 1024, 1, 1024, -1, 1024, 1, 1024, -1, 512, 0)
Tab4@global:i = ftgen(4, 0, 8192, 8, 0, 512, 1, 1024, -1, 1024, 1, 1024, -1, 1024, 1, 1024, -1, 1024, 1, 1024, -1, 512, 0)

// unified orc/sco file example with realtime flags
// comparation of different types of interpolations

instr 1

  a1:a = oscil3:a(0.61, p4, p5)
  a2:a = oscili:a(0.61, p4, p6)
  outs a1, a2

endin
</CsInstruments>
<CsScore>
// Four cicles of two-point sine with cubic interpolation
// Four cicles of two-point sine with cubic spline interpolation

i 1 0   1 440 1 1
i 1 1.5 1 440 2 2
i 1 3   1 30  2 3

e
</CsScore>
</CsoundSynthesizer>
