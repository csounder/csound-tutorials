<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04h03-scantable-pvsmaska-modern.csd: A Swinging Filter
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gpos@global:i = ftgen(1, 0, 128, 10, 1)                   // Initial Shape, sine wave range -1 to 1;
gmass@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)          // Masses(adj.), constant value 1
gstiff@global:i = ftgen(3, 0, 128, -7, 50, 64, 100, 64, 0) // Stiffness; unipolar triangle range 0 to 100
gdamp@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)          // Damping; constant value 1
gvel@global:i = ftgen(5, 0, 128, -7, 0, 128, 0)           // Initial Velocity; constant value 0
gsin@global:i = ftgen(6, 0, 8192, 10, 1)                  // Sine wave for buzz opcode

instr 1
  amp:i = 0.7
  frq:k = 110
  a1:a = buzz(amp, frq, 32, gsin)
  outs a1, a1
endin

instr 2
  amp:i = 0.7
  frq:k = 110
  a0:a = scantable(1, 10, gpos, gmass, gstiff, gdamp, gvel)
  fftsize:i = 128
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window
  a1:a = buzz(amp, frq, 32, gsin)
  fftin:f = pvsanal(a1, fftsize, overlap, winsize, winshape) // fft-analysis of file
  fmask:f = pvsmaska(fftin, 1, 1)
  a2:a = pvsynth(fmask)                                   // resynthesize
  outs a2, a2
endin
</CsInstruments>
<CsScore>
i 1 0 3
i 2 5 10
e
</CsScore>
</CsoundSynthesizer>
