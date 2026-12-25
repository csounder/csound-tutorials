<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-heintz-generative-6-modern.csd: Generative Workshop, Step 6: Overlaps and Pauses
// Joachim Heintz. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed (0)
instr 1999                     // the end
  event_i "e", 0, 180
endin

instr SimpleSelf

  // set p3 to random duration between minimum and maximum
  p3 = random:i(1, 4)

  // set start to another random range
  // if smaller than the duration range, overlaps will occur
  // if larger than the duration range, pauses will occur
  iStart:i = random:i(0.5, 2)  // compare to (2,8)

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
