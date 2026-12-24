<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05e01-modern.csd: A Room from freeverb
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gRvbSend@global:a init 0                                  // global audio variable initialized to zero

instr 1                                                   // sound generating instrument (sparse noise bursts)
  Env:k = loopseg(0.5, 0, 0, 1, 0.003, 1, 0.0001, 0, 0.9969, 0) // amplitude envelope: a repeating pulse
  Sig:a = pinkish(Env)                                    // pink noise. pulse envelope applied
  outs Sig, Sig                                           // send audio to outputs
  RvbSendAmt:i = 0.4                                      // reverb send amount (try range 0 - 1)
  gRvbSend = gRvbSend + (Sig * RvbSendAmt)                // add a proportion of the audio from this instrument to the global reverb send variable
endin

instr 5                                                   // reverb - always on
  roomsize:k init 0.85                                    // room size (range zero to 1)
  HFDamp:k init 0.5                                       // high frequency damping (range zero to 1)
  RvbL:a, RvbR:a freeverb gRvbSend, gRvbSend, roomsize, HFDamp // create reverberated version of input signal (note stereo input and output)
  outs RvbL, RvbR                                         // send audio to outputs
  clear gRvbSend
endin
</CsInstruments>
<CsScore>
i 1 0 40  // noise pulses (input sound)
i 5 0 40  // start reverb
e
</CsScore>
</CsoundSynthesizer>
