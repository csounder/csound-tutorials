<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-graintoot-modern.csd: A Grain TOOTorial
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 2)
Tab3@global:i = ftgen(3, 0, 1024, 7, 0, 512, 1, 512, 0)
Tab4@global:i = ftgen(4, 0, 16384, 1, "hamlet.aif", .01, 1, 1)

instr 1
  amp:k = line:k(0, p3, 32000)
  agr:a = grain(amp, 1000, 10, 0, 0, 0.05, 1, 2, 0.05)
  outall agr / 37664
endin

instr 2
  agr:a = grain(0, 1000, 10, 32000, 0, 0.05, 1, 2, 0.05)
  outall agr / 37664
endin

instr 3
  freq:k = line:k(0, p3, 6000)
  agr:a = grain(20000, freq, 10, 0, 0, 0.05, 1, 2, 0.05)
  outall agr / 37664
endin

instr 4
  freqoff:k = line:k(0, p3, 6000)
  agr:a = grain(10000, 100, 10, 0, freqoff, 0.05, 1, 2, 0.05)
  outall agr / 37664
endin

instr 5
  dens:k = line:k(1, p3, 200)
  agr:a = grain(5000, 1000, dens, 0, 0, 0.005, 1, 2, 0.005)
  outall agr / 37664
endin

instr 6
  len:k = line:k(0.001, p3, 0.2)
  grl:a = grain(20000, 1000, 10, 0, 0, len, 1, 2, 0.2)
  outall grl / 37664
endin

instr 7
  agr:a = grain(32000, 1000, 10, 0, 0, 0.05, 1, 3, 0.05)
  outall agr / 37664
endin

instr 8
  agr:a = grain(2000, 1 / 0.55, 40, 30000, 2 / 0.55, 0.1, 4, 2, 0.1)
  outall agr / 37664
endin

instr 9
  tri:k = oscil:k(3000, 1 / p3, 3)
  a1:a = grain(tri, 1000, 100, 100, 1000, 0.1, 1, 2, 0.1)
  a2:a = grain(tri, 600, 80, 50, 1000, 0.1, 1, 2, 0.1)
  a3:a = grain(tri, 200, 130, 10, 1000, 0.1, 1, 2, 0.1)
  a4:a = line:a(0, p3, 1)
  a5:a = pow:a(a4, 2, 1)
  a6:a = vdelay((a1 + a2 + a3), a5, 1.1)
  a7:a = reverb2(a6, 1.5, 0.2)
  outall ((a6 * (a5 - 0.1) + a7 * (0.9 - a5 - 0.1) / 4)) / 37664
endin
</CsInstruments>
<CsScore>
i 1 1 1
s
i 2 1 1
s
i 3 1 1
s
i 4 1 5
s
i 5 1 5
s
i 6 1 5
s
i 7 1 1
s
i 8 1 5
s
i 9 0 3
</CsScore>
</CsoundSynthesizer>
