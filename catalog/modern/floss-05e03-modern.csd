<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05e03-modern.csd: A Room from nreverb
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1                                  // sound generating instrument (sparse noise bursts)
  Env:k = loopseg(0.5, 0, 0, 1, 0.003, 1, 0.0001, 0, 0.9969, 0) // amplitude envelope: a repeating pulse
  Sig:a = pinkish(Env)                   // pink noise. pulse envelope applied
  outs Sig, Sig                          // send audio to outputs
  RvbSendAmt:i = 0.4                     // reverb send amount (try range 0 - 1)
  chnmix Sig * RvbSendAmt, "ReverbSend"  // write audio into the named software channel
endin

instr 5                                  // reverb - always on
  InSig:a = chnget:a("ReverbSend")       // read audio from the named software channel
  Time:k init 4                          // reverb time
  HDif:k init 0.5                        // 'high frequency diffusion' - control of a filter within the feedback loop 0=no damping 1=maximum damping
  Rvb:a = nreverb(InSig, Time, HDif)     // create reverberated version of input signal (note stereo input and output)
  outs Rvb, Rvb                          // send audio to outputs
  chnclear "ReverbSend"                  // clear the named channel
endin
</CsInstruments>
<CsScore>
i 1 0 10  // noise pulses (input sound)
i 5 0 12  // start reverb
e
</CsScore>
</CsoundSynthesizer>
