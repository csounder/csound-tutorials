<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-3-modern.csd: Generative Workshop, Step 3: Flexible Duration
// Joachim Heintz. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed (0)
instr 1999  // the end
  event_i "e", 0, 180
endin

instr SimpleSelf

  // create random duration between minimum and maximum
  Dur:i = random:i(1, 4)

  // set this instance's duration (p3) to it
  p3 = Dur

  Env:a = transeg:a(0.2, p3, -3, 0)
  Sine:a = poscil:a(Env, 500)
  outall (Sine)

  // call another instance after this instances has finished
  schedule("SimpleSelf", p3, 1)

endin

schedule("SimpleSelf", 0, 1)
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
