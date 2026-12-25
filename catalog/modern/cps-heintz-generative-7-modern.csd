<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-7-modern.csd: Generative Workshop, Step 7: Mean Values
// Joachim Heintz. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed (0)
instr 1999         // the end
  event_i "e", 0, 180
endin

instr SimpleSelf

  // set a mean value for the duration
  MeanDuration:i = 2

  // minimum for random selection is mean/2, maximum is mean*2
  p3 = random:i(MeanDuration / 2, MeanDuration * 2)

  // set a mean value for start
  MeanStart:i = 1  // compare to 3

  // again random selection based on this mean value
  iStart:i = random:i(MeanStart / 2, MeanStart * 2)

  // create random pitch (in MIDI notes) and convert
  Freq:i = mtof:i(random:i(70, 80))

  // create random volume in decibel
  iDb:i = random:i(-20, -10)

  // convert to amplitude
  Amp:i = ampdb:i(iDb)

  Env:a = transeg:a(Amp, p3, -3, 0)
  Sine:a = poscil:a(Env, Freq)
  outall (Sine)

  // call another instance after this instances has finished
  schedule("SimpleSelf", iStart, 1)

endin

schedule("SimpleSelf", 0, 1)
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
