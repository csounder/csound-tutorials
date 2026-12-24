<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04h04-hammer-modern.csd: A New Hammer Every Second
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  pos:i = ftgen(1, 0, 128, 10, 1)                     // Initial Shape, sine wave range -1 to 1;
  mass:i = ftgen(2, 0, 128, -7, 1, 128, 1)            // Masses(adj.), constant value 1
  stiff:i = ftgen(3, 0, 128, -7, 50, 64, 100, 64, 0)  // Stiffness; unipolar triangle range 0 to 100
  damp:i = ftgen(4, 0, 128, -7, 1, 128, 1)            // ;Damping; constant value 1
  vel:i = ftgen(5, 0, 128, -7, 0, 128, 0)             // Initial Velocity; constant value 0
  amp:i = 0.5
  a1:a = scantable(amp, 60, pos, mass, stiff, damp, vel)
  outs a1 * 0.34, a1 * 0.34
endin
</CsInstruments>
<CsScore>
i 1 0 14
f 1 1 128 10 1 1 1 1 1 1 1 1 1 1 1
f 1 2 128 10 1 1 0 0 0 0 0 0 0 1 1
f 1 3 128 10 1 1 1 1 1
f 1 4 128 10 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1
f 1 5 128 10 1 1
f 1 6 128 13 1 1 0 0 0 -.1 0 .3 0 -.5 0 .7 0 -.9 0 1 0 -1 0
f 1 7 128 21 6 5.745
</CsScore>
</CsoundSynthesizer>
