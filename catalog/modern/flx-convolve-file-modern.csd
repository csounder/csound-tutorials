<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-convolve-file-modern.csd: Partitioned Convolution
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsig@global:a init 0

instr 1  // sound file player
  gsig = diskin2:a(p4, 1, 0, 1)
endin

instr 2  // convolution reverb
  // Define partion size.
  // Larger values require less CPU but result in more latency.
  // Smaller values produce lower latency but may cause
  // realtime performance issues
  partitionsize:i = 256
  ar1:a, ar2:a pconvolve gsig, p4, partitionsize
  // create a delayed version of the input signal that will sync
  // with convolution output
  del:a = delay(gsig, partitionsize / sr)
  // create a dry/wet mix
  MixL:a = ntrpol:a(del, ar1 * 0.1, p5)
  MixR:a = ntrpol:a(del, ar2 * 0.1, p5)
  outs MixL, MixR
  gsig = 0
endin
</CsInstruments>
<CsScore>
// instr 1. sound file player
// p4=input soundfile
// instr 2. convolution reverb
// p4=impulse response file
// p5=dry/wet mix (0 - 1)

i 1 0 8.6 "loop.wav"
i 2 0 10  "stairwell.wav" 0.3

e
</CsScore>
</CsoundSynthesizer>
