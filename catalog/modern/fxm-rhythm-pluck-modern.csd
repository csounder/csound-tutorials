<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-rhythm-pluck-modern.csd: The Voice Plays a String
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  frq:i = cpspch(p4)
  in1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  in2:a = in1
  ain:a = in1 + in2
  aenv:a = follow(ain, 0.001)            // take the amplitude every 1/1000th of a second
  low:a = tone(aenv, 25)                 // lowpass-filter (25 Hz) for a clean signal
  kenv:k = downsamp(low)
  sig:a = pluck(kenv, frq, 15, 0, 1)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 10 6
i 1 + .  5
i 1 + .  7
i 1 + .  6
</CsScore>
</CsoundSynthesizer>
