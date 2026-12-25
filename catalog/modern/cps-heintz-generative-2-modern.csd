<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-2-modern.csd: Generative Workshop, Step 2: With Sound
// Joachim Heintz. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999  // the end
  event_i "e", 0, 180
endin

instr SimpleSelf

  // say hello
  Env:a = transeg:a(0.2, p3, -3, 0)
  Sine:a = poscil:a(Env, 500)
  outall (Sine)

  // call another instance of this instrument
  schedule("SimpleSelf", 1, 1)

endin

schedule("SimpleSelf", 0, 1)
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
