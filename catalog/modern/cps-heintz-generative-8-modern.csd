<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-8-modern.csd: Generative Workshop, Step 8: A Master
// Joachim Heintz. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed (1)
instr 1999    // the end
  event_i "e", 0, 180
endin

instr Master  // shapes the big movements of parameters

  // apply complementary movement for duration and start
  gMeanStart@global:k = loopseg:k(1 / 20, 0, 0, 2, 1, 0.2, 1)
  // gkMeanSart = randomi:k(0.2,2,1/10,3) // uncomment this to try as alternative
  gMeanDur@global:k = 2.3 - gMeanStart
  // have the first schedule here to avoid zero start values
  schedule("SimpleSelf", 1 / kr, 1)

endin

schedule("Master", 0, -1)

instr SimpleSelf

  // get a mean value for the duration as current state of gkMeanDur
  MeanDuration:i = i(gMeanDur)

  // get a mean value for start as current state of gkMeanStart
  MeanStart:i = i(gMeanStart)

  // minimum for random selection is mean/2, maximum is mean*2
  p3 = random:i(MeanDuration / 2, MeanDuration * 2)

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
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
