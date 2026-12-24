<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05g02-modern.csd: A Guitar Becomes a Landscape
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Iain McCurdy

// the name of the sound file used is defined as a string variable
// as it will be used twice in the code.
// The simplifies the task of adapting the orchestra
// to use a different sound file
gSfile@global:S = "ClassicalGuitar.wav"

// waveform used for granulation
gSound@global:i = ftgen(1, 0, 2097152, 1, gSfile, 0, 0, 0)

// window function - used as an amplitude envelope for each grain
// (first half of a sine wave)
gWFn@global:i = ftgen(2, 0, 16384, 9, 0.5, 1, 0)

seed 0                                 // seed the random generators from the system clock
gSendL@global:a init 0
gSendR@global:a init 0

instr 1                                // triggers instrument 2
  ktrigger:k = metro(0.08)             // metronome of triggers. One every 12.5s
  schedkwhen ktrigger, 0, 0, 2, 0, 40  // trigger instr. 2 for 40s
endin

instr 2                                // generates granular synthesis textures
  // define the input variables
  fn1:i = gSound
  len:i = nsamp(fn1) / sr
  PtrStart:i = random:i(1, len - 1)
  PtrTrav:i = random:i(-1, 1)
  timewarp:k = line:k(PtrStart, p3, PtrStart + PtrTrav)
  amp:k = linseg:k(0, p3 / 2, 0.2, p3 / 2, 0)
  resample:i = random:i(-24, 24.99)
  resample = semitone(int(resample))
  fn2:i = gWFn
  beg:i = 0
  wsize:i = random:i(400, 10000)
  randw:i = wsize / 3
  overlap:i = 50
  timemode:i = 1
  // create a stereo granular synthesis texture using sndwarp
  SigL:a, SigR:a sndwarpst amp, timewarp, resample, fn1, beg, wsize, randw, overlap, fn2, timemode
  // envelope the signal with a lowpass filter
  kcf:k = expseg:k(50, p3 / 2, 12000, p3 / 2, 50)
  SigL = moogvcf2(SigL, kcf, 0.5)
  SigR = moogvcf2(SigR, kcf, 0.5)
  // add a little of out audio signals to the global send variables
  // these will be sent to the reverb instrument (2)
  gSendL = gSendL + (SigL * 0.4)
  gSendR = gSendR + (SigR * 0.4)
  outs SigL, SigR
endin

instr 3                                // global reverb instrument (always on)
  // use Sean Costello's high quality reverbsc opcode for creating reverb signal
  RvbL:a, RvbR:a reverbsc gSendL, gSendR, 0.85, 8000
  outs RvbL, RvbR
  // clear variables to prevent out of control accumulation
  clear gSendL, gSendR
endin
</CsInstruments>
<CsScore>
// p1 p2 p3
i 1 0 40  // triggers instr 2
i 3 0 40  // reverb instrument
e
</CsScore>
</CsoundSynthesizer>
