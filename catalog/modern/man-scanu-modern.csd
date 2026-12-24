<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-scanu-modern.csd: Scanned Synthesis
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)  // Initial condition
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 64, .45, 64, 1)  // Masses
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrxB")  // Matrix, a binary one. Can be found in manual/examples
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 64, 1, 64, 0)  // Centering force
Tab5@global:i = ftgen(5, 0, 128, -7, 0, 64, 1, 64, 0)  // Damping
Tab6@global:i = ftgen(6, 0, 128, -7, 0, 128, 0)  // Initial velocity
Tab7@global:i = ftgen(7, 0, 128, -7, 0, 64, 127, 64, 0)  // Trajectory

// by Menno Knevel 2024

instr 1

  a0:a = a(0)                                       // no external input
  // scanu init, irate, ifnvel, ifnmass, ifnmatrix, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
  scanu p7, p6, 6, 2, 3, 4, 5, 2, 0.1, 0.1, -0.02, 0.1, 0.5, 0, 0, a0, 0, 2

  if (p7 == -1) then
  else
  endif
  // ar scans kamp,      kfreq,      ifntraj, id
  a1:a = scans(ampdb(p4), cpspch(p5), 7, 2)
  a2:a = scans(ampdb(p4), cpspch(p5) * 1.01, 7, 2)  // slightly out of tune
  a1 *= 0.00006                                     // lower amplitude due to 0dbfs = 1
  a2 *= 0.00006
  a1 = dcblock2(a1)                                 // remove DC offset
  a2 = dcblock2(a2)
  outs a1, a2

endin
</CsInstruments>
<CsScore>
i 1 0.0  8  86 6.00 0.001 1
i 1 8.0  8  89 6.01 0.001 -1
i 1 17.0 10 86 6.00 0.005 1
i 1 27.0 3  89 6.01 0.005 -1
e
</CsScore>
</CsoundSynthesizer>
