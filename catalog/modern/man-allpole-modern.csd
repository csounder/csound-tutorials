<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-allpole-modern.csd: Robot by Linear Prediction
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifw@global:i = ftgen(0, 0, 1024, 20, 2, 1)

instr 1
  a1:a = diskin:a("fox.wav", 1, 0, 1)
  kcfs:k[], krms:k, kerr:k, cps:k lpcanal a1, 1, 128, 1024, 64, gifw
  cps = limit:k(cps, 50, sr)
  if cps > 180 then
  cps = 180
  endif
  a2:a = buzz(0dbfs, cps, sr / (cps * 2), -1)
  a3:a = allpole(a2 * krms * kerr, kcfs)
  a3 = dcblock(a3)
  outall a3 * 29
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
