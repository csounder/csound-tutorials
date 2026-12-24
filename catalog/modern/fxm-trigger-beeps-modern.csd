<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-trigger-beeps-modern.csd: Every Loud Word Starts a Beep
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                               // the end
  event_i "e", 0, 36
endin

instr Analyze_and_trigger
  // get input channel 1
  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // get rms
  kRms:k = rms(Mic)
  Threshold:i = -54.9
  gTrig@global:k = metro(10)
  kPeak:k = max_k(Mic, gTrig, 1)
  Thresh:k = ampdb(Threshold)            // set this value based on input
  // look for thresh crossing and trigger beep
  kPause:k init 0                        // sec
  PreviousRms:k init 0
  if kRms > Thresh && PreviousRms <= Thresh && kPause <= 0 then
  event "i", "Beep", 0, 0.1
  kPause = 0.1                           // reset pause
  endif
  kPause -= ksmps / sr                   // count backwards
endin

schedule "Analyze_and_trigger", 0, 999

instr Beep
  aBeep:a = poscil:a(0.2, random:i(400, 800))
  Env:a = linen:a(aBeep, 0, p3, p3)
  aL:a, aR:a pan2 Env, random:i(0, 1)
  outs aL * 4.3, aR * 4.3
endin
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
