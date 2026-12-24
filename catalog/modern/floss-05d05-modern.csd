<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05d05-modern.csd: A Flanger from the Ground Up
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)   // a sine wave
gLFOShape@global:i = ftgen(0, 0, 2^12, 19, 0.5, 1, 180, 1) // u-shaped parabola

instr 1
  Sig:a = pinkish(0.1)                      // pink noise

  Mod:a = poscil:a(0.005, 0.05, gLFOShape)  // oscillator that makes use of the positive domain only u-shape parabola with function table number gilfoshape

  Offset:i = ksmps / sr                     // minimum delay time
  Fdback:i = 0.9                            // amount of signal that will be fed back into the input
  // create a delay buffer
  BufOut:a delayr 0.5                       // read audio from end of 0.5 buffer
  Tap:a = deltap3(Mod + Offset)             // tap audio from within delay buffer with a modulating delay time
  delayw Sig + (Tap * Fdback)               // write audio into the delay buffer

  // send audio to ther output (mix the input signal with the delayed signal)
  outall Sig + Tap
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
