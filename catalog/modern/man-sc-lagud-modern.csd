<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sc-lagud-modern.csd: Lag, Up and Down
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  kx:k = randh(2, 1)
  kx2:k = sc_lagud(kx, 1.0, 0.1, 1)
endin

instr 2
  kmidis:k[] = fillarray:k(60, 65, 60, 65, 60)
  len:i = lenarray(kmidis)
  idx:k = int(linseg(0, len * 2, len - 0.00000001))
  midi:k = mtof(kmidis[idx])
  afreq:a = sc_lagud(a(midi), 1, 0.1)
  a0:a = oscili(0.7, afreq)
  kfreq:k = sc_lagud(midi, 1, 0.1)
  a1:a = oscili(0.7, kfreq)
  outch 1, a0
  outch 2, a1
endin
</CsInstruments>
<CsScore>
// i 1 0 10
i 2 0 12
</CsScore>
</CsoundSynthesizer>
