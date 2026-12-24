<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-resonbnk-modern.csd: Resonators from a Voice
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifw@global:i = ftgen(0, 0, 1024, 20, 2, 1)
instr 1
  a1:a = diskin:a("fox.wav", 1, 0, 1)
  kcfs:k[], krms:k, kerr:k, kcps:k lpcanal a1, 1, 512, 1024, 50, gifw
  a2:a = rand:a(0dbfs)
  kpar:k[] = apoleparams(kcfs)
  kmin:k = expseg:k(8000, p3 / 4, 200, 3 * p3 / 4, 600)
  a3:a = resonbnk(a2 * krms * kerr / 4, kpar, kmin, 16000 - kmin, 512, 1)
  outall a3 * 0.86
endin
</CsInstruments>
<CsScore>
i 1 0 32
</CsScore>
</CsoundSynthesizer>
