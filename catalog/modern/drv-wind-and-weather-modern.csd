<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-wind-and-weather-modern.csd: Wind and Weather
// Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
seed 0

// Written by Rory Walsh, 2016.

instr 1
  kGain:k init 0.5  // gain, 0 to 1

  aNoise:a = pinker()

  Low:a = butterlp(aNoise, 100 + randi:k(50, 0.5, 1))
  Mid1:a = butterbp(aNoise, 200 + randi:k(100, 0.2, 1), 100)
  Mid2:a = butterbp(aNoise, 800 + randi:k(300, 0.4, 1), 400)
  High:a = butterbp(aNoise, 2000 + randi:k(500, 0.3, 1), 500)

  LowL:a, LowR:a pan2 Low * 1, random(0, 1)
  Mid1L:a, Mid1R:a pan2 Mid1 * 0.6, random(0, 1)
  Mid2L:a, Mid2R:a pan2 Mid2 * 0.15, random(0, 1)
  HighL:a, HighR:a pan2 High * 0.1, random(0, 1)

  Left:a = LowL + Mid1L + Mid2L + HighL
  Right:a = LowR + Mid1R + Mid2R + HighR
  outs (Left * kGain) * 4, (Right * kGain) * 4

endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
