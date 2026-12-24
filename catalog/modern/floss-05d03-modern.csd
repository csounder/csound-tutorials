<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05d03-modern.csd: An Echo with a Moving Wall
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1
  // create an input signal
  kEnv:k = loopseg(0.5, 0, 0, 0, 0.0005, 1, 0.1, 0, 1.9, 0)
  aEnv:a = interp(kEnv)
  Sig:a = poscil:a(aEnv, 500, gSine)

  DelayTime:a = randomi:a(0.05, 0.2, 1)    // modulating delay time
  // create a delay buffer
  BufOut:a delayr 0.2                      // read audio from end of 0.3s buffer
  Tap:a = deltapi(DelayTime)               // 'tap' the delay buffer somewhere along its length
  delayw Sig + (Tap * 0.9)                 // write audio into buffer (mix in feedback signal)

  // send audio to ther output (mix the input signal with the delayed signal)
  outall (Sig + ((Tap) * 0.4)) * 0.82
endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
