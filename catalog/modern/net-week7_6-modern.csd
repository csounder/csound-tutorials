<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-week7_6-modern.csd: Lesson 7: Noise That Glides
// Keith Hamel. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // A SINE WAVE

instr 1

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)  // up-down ramp envelope
  ran:k = randh:k(50, kr)                        // produce values between -50 and 50
  kcent:k = line:k(1000, p3, 200)                // rampcentre freqency 1000 to 200
  ran = ran + kcent                              // shift rand values to base frequency
  sig:a = oscil:a(env * p4, ran, 1)              // generate a band of noise
  outall sig

endin
</CsInstruments>
<CsScore>
//       st      dur     amp

i 1 0 2 .854
</CsScore>
</CsoundSynthesizer>
