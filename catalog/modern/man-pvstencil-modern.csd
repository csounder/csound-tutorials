<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvstencil-modern.csd: Spectral Mask
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, -7, 0, 128, 0.01, 256, 0, 128, 0.9)

// By Stefano Cucchi - 2021

instr 1

  fsource:f = pvsdiskin("fox.pvx", 1, 0.2)
  gain1:k = randomh:k(p4, p5, p6)
  fstencil1:f = pvstencil(fsource, gain1, 1, 1)
  out1:a = pvsynth(fstencil1)
  gain2:k = randomh:k(p7, p8, p9)
  fstencil2:f = pvstencil(fsource, gain2, 1, 1)
  out2:a = pvsynth(fstencil2)
  outs out1 * 0.2, out2 * 0.2
endin
</CsInstruments>
<CsScore>
i 1 0 10 4 70 4.2 12 95 3.8
e
</CsScore>
</CsoundSynthesizer>
