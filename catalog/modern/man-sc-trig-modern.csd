<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sc-trig-modern.csd: A Click Becomes a Gate
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  km:k = metro(1)
  kt:k = timeinsts()
  trig:k = sc_trig(km, 0.5)
endin

instr 2
  am:a = upsamp(metro(1))
  env:a = sc_trig(am, 0.5)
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
