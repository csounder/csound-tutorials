<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05g03-modern.csd: A Guitar in 64 Voices
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Iain McCurdy

// waveforms used for granulation
gSoundL@global:i = ftgen(1, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 0, 1)
gSoundR@global:i = ftgen(2, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 0, 2)

seed 0   // seed the random generators from the system clock
gSendL@global:a init 0
gSendR@global:a init 0

instr 1  // generates granular synthesis textures
  // define the input variables
  amp:k = linseg:k(0, 1, 0.1, p3 - 1.2, 0.1, 0.2, 0)
  ivoice:i = 64
  ratio:i = 0.5
  imode:i = 1
  thd:i = 0
  pshift:i = p8
  gskip:i = 0.1
  gskip_os:i = 0.5
  length:i = nsamp(gSoundL) / sr
  gap:k = transeg:k(0, 20, 14, 4, 5, 8, 8, 8, -10, 0, 15, 0, 0.1)
  gap_os:i = 50
  gsize:k = transeg:k(0.04, 20, 0, 0.04, 5, -4, 0.01, 8, 0, 0.01, 15, 5, 0.4)
  gsize_os:i = 50
  att:i = 30
  dec:i = 30
  seedL:i = 0
  seedR:i = 0.21768
  pitch1:i = p4
  pitch2:i = p5
  pitch3:i = p6
  pitch4:i = p7
  // create the granular synthesis textures; one for each channel
  SigL:a = granule(amp, ivoice, ratio, imode, thd, gSoundL, pshift, gskip, gskip_os, length, gap, gap_os, gsize, gsize_os, att, dec, seedL, pitch1, pitch2, pitch3, pitch4)
  SigR:a = granule(amp, ivoice, ratio, imode, thd, gSoundR, pshift, gskip, gskip_os, length, gap, gap_os, gsize, gsize_os, att, dec, seedR, pitch1, pitch2, pitch3, pitch4)
  // send a little to the reverb effect
  gSendL = gSendL + (SigL * 0.3)
  gSendR = gSendR + (SigR * 0.3)
  outs SigL, SigR
endin

instr 2  // global reverb instrument (always on)
  // use reverbsc opcode for creating reverb signal
  RvbL:a, RvbR:a reverbsc gSendL, gSendR, 0.85, 8000
  outs RvbL, RvbR
  // clear variables to prevent out of control accumulation
  clear gSendL, gSendR
endin
</CsInstruments>
<CsScore>
// p4 = pitch 1
// p5 = pitch 2
// p6 = pitch 3
// p7 = pitch 4
// p8 = number of pitch shift voices (0=random pitch)
//  p1 p2  p3   p4  p5    p6    p7    p8    p9
i 1 0 48 1 1     1     1     4
i 1 + .  1 0.5   0.25  2     4
i 1 + .  1 2     4     8     4
i 1 + .  1 [3/4] [5/6] [4/3] 4
i 1 + .  1 1     1     1     0

i 2 0 [48*5+2]  // reverb instrument
e
</CsScore>
</CsoundSynthesizer>
