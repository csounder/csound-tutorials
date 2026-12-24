<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-scan-balance-modern.csd: Scanned Synthesis without Surprises
// Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab8@global:i = ftgen(8, 0, 8192, 10, 1)

// note this csd will not run unless
// IT IS IN THE SAME FOLDER AS THE FILE "string-128"

instr 1
  ipos:i = ftgen(1, 0, 128, 10, 1)
  rate:i = 0.007
  fnvel:i = ftgen(6, 0, 128, -7, 0, 128, 0.1)
  fnmass:i = ftgen(2, 0, 128, -7, 1, 128, 1)
  fnstif:i = ftgen(3, 0, 16384, -23, "string-128")
  fncentr:i = ftgen(4, 0, 128, -7, 1, 128, 2)
  fndamp:i = ftgen(5, 0, 128, -7, 1, 128, 1)
  mass:k = 1
  stif:k = 0.1
  centr:k = 0.01
  damp:k = -0.01
  left:i = 0
  right:i = 1
  kpos:k = 0
  strngth:k = 0.
  ain:a = a(0)
  disp:i = 1
  id:i = 22
  scanu ipos, rate, fnvel, fnmass, fnstif, fncentr, fndamp, mass, stif, centr, damp, left, right, kpos, strngth, ain, disp, id
  amp:k = 0dbfs * 0.2
  freq:k = 200
  ifn:i = ftgen(7, 0, 128, -5, 0.001, 128, 128.)
  a1:a = scans(amp, freq, ifn, id)
  a1 = dcblock2(a1)
  fnsine:i = ftgen(8, 0, 8192, 10, 1)
  a2:a = poscil:a(amp, freq, fnsine)
  a1 = balance(a1, a2)
  att:i = 0.005
  dec:i = 1
  slev:i = 1
  rel:i = 2
  env:a = adsr:a(att, dec, slev, rel)
  outs (a1 * env) * 0.27, (a1 * env) * 0.27
endin
</CsInstruments>
<CsScore>
i 1 0 5
</CsScore>
</CsoundSynthesizer>
