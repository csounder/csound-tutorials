<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-scan-matrices-modern.csd: Scanned Synthesis: Who Is Tied to Whom
// Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  pos:i = ftgen(1, 0, 128, 10, 1)
  rate:i = 0.005
  fnvel:i = ftgen(6, 0, 128, -7, 0, 128, 0)
  fnmass:i = ftgen(2, 0, 128, -7, 1, 128, 1)
  fnstif:i = ftgen(3, 0, 16384, -23, "circularstring-128")
  fncentr:i = ftgen(4, 0, 128, -7, 0, 128, 2)
  fndamp:i = ftgen(5, 0, 128, -7, 1, 128, 1)
  mass:i = 2
  stif:i = 1.1
  centr:i = 0.1
  damp:i = -0.01
  left:i = 0.
  right:i = 0.5
  pos = 0.
  strngth:i = 0.
  ain:a = a(0)
  disp:i = 0
  id:i = 8
  scanu 1, rate, fnvel, fnmass, fnstif, fncentr, fndamp, mass, stif, centr, damp, left, right, pos, strngth, ain, disp, id
  scanu 1, 0.007, 6, 2, 3, 4, 5, 2, 1.10, 0.10, 0, 0.1, 0.5, 0, 0, ain, 1, 2
  amp:i = 0.2
  freq:i = 200
  a1:a = scans(amp, freq, 7, id)
  outs a1 * 3.4, a1 * 3.4
endin
</CsInstruments>
<CsScore>
f 7 0 128 -7 0 128 128
i 1 0 5
f 7 5 128 -23 "spiral-8x16x128x2x1over2"
i 1 5 5
f 7 10 128 -7 127 64 0 64 127
i 1 10 5
</CsScore>
</CsoundSynthesizer>
