<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05d04-modern.csd: Three Taps from One Delay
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
  Cps:k = randomh:k(400, 1000, 0.5)        // 'held' random values
  aEnv:a = interp(kEnv)                    // interpolate kEnv to create a-rate version
  Sig:a = poscil:a(aEnv, Cps, gSine)       // generate audio

  // create a delay buffer
  BufOut:a delayr 0.5                      // read audio from end of 0.3s buffer
  Tap1:a = deltap(0.1373)                  // delay tap 1
  Tap2:a = deltap(0.2197)                  // delay tap 2
  Tap3:a = deltap(0.4139)                  // delay tap 3
  delayw Sig + (Tap3 * 0.4)                // write audio into buffer (mix in feedback signal)

  // send audio to ther output (mix the input signal with the delayed signals)
  outall (Sig + ((Tap1 + Tap2 + Tap3) * 0.4)) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
