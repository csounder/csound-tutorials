<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-4-modern.csd: Generative Workshop, Step 4: Flexible Pitch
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

  // set p3 to random duration between minimum and maximum
  p3 = random:i(1, 4)

  // create random pitch (in MIDI notes)
  iPitch:i = random:i(70, 80)

  // convert MIDI pitch to frequency (Hz)
  Freq:i = mtof:i(iPitch)

  Env:a = transeg:a(0.2, p3, -3, 0)
  Sine:a = poscil:a(Env, Freq)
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
