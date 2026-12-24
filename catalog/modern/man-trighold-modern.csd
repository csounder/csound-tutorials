<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trighold-modern.csd: Hold a Trigger
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  km:k = metro(1)
  kt:k = timeinsts()
  trig:k = trighold(km, 0.5)
  // printks "t=%f  km=%f    ktrig=%f\n", 0.01, kt, km, ktrig
endin

instr 2
  am:a = upsamp(metro(1))
  env:a = trighold(am, 0.5)
  sig:a = pinker()
  outch 1, sig * env
  outch 2, sig
endin
</CsInstruments>
<CsScore>
i 1 0 10
i 2 0 10
</CsScore>
</CsoundSynthesizer>
