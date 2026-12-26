<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-two-noises-modern.csd: White and Pink
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 10                         // gui
  gwhiteamp@global:k init 0.154  // White amplitude, 0 to 1
  gbeta@global:k init 0.152      // Beta, 0 to 1
  gpinkamp@global:k init 0.676   // Pink amplitude, 0 to 1
endin

instr 1                          // white noise
  sig:a = noise(gwhiteamp, gbeta) // generate white noise
  outs sig, sig                  // send audio signal to outputs
endin

instr 2                          // pink noise
  sig:a = pinkish(gpinkamp)      // generate pink noise
  outs sig, sig                  // send audio signal to outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 36  // GUI
i 1  0   12
i 2  0   12
</CsScore>
</CsoundSynthesizer>
