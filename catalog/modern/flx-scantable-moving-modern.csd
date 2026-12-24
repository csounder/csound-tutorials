<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-scantable-moving-modern.csd: A String That Changes Its Shape
// Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gpos@global:i = ftgen(1, 0, 128, 10, 1)                   // Initial Shape, sine wave range -1 to 1;
gmass@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)          // Masses(adj.), constant value 1
gstiff@global:i = ftgen(3, 0, 128, -7, 50, 64, 100, 64, 0) // Stiffness; unipolar triangle range 0 to 100
gdamp@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)          // Damping; constant value 1
gvel@global:i = ftgen(5, 0, 128, -7, 0, 128, 0)           // Initial Velocity; constant value 1
instr 1
  amp:i = 0.7
  frq:k = 440
  a0:a = scantable(amp, frq, gpos, gmass, gstiff, gdamp, gvel)
  a1:a = oscil3:a(amp, frq, gpos)
  a1 = dcblock2(a1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
