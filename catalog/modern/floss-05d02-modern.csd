<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05d02-modern.csd: Echoes of Echoes
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1
  // create an input signal
  kEnv:k = loopseg(0.5, 0, 0, 0, 0.0005, 1, 0.1, 0, 1.9, 0) // repeating envelope
  Cps:k = randomh:k(400, 600, 0.5)         // 'held' random values
  aEnv:a = interp(kEnv)                    // interpolate kEnv to create a-rate version
  Sig:a = poscil:a(aEnv, Cps, gSine)       // generate audio

  // create a delay buffer
  Fdback:i = 0.5                           // this value defines the amount of delayed signal fed back into the delay buffer
  BufOut:a delayr 0.3                      // read audio from end of 0.3s buffer
  delayw Sig + (BufOut * Fdback)           // write audio into buffer (mix in feedback signal)

  // send audio to ther output (mix the input signal with the delayed signal)
  outall (Sig + (BufOut * 0.2)) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
