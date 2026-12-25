<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-grains-from-a-delay-modern.csd: Granular Delay
// Giorgio Zucco. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 20, 1, 1)  // Hamming
Tab2@global:i = ftgen(2, 0, 8192, 20, 3, 1)  // Bartlett
Tab3@global:i = ftgen(3, 0, 8192, 20, 4, 1)  // Blackman
Tab4@global:i = ftgen(4, 0, 8192, 20, 5, 1)  // Blackman-Harris
Tab5@global:i = ftgen(5, 0, 8192, 20, 6, 1)  // Gaussian
Tab6@global:i = ftgen(6, 0, 8192, -20, 8, .1)  // Rectangle
Tab7@global:i = ftgen(7, 0, 4096, -20, 9, .75)  // sync

// GranularDelay by Giorgio Zucco (2012)
// Csound5 plugin M4L
// Copyright (c) 2012 Giorgio Zucco,some rights reserved.
// www.csoundforlive.com

// Header

gfun1@global:i = ftgen(0, 0, 131072, 7, 0, 131072, 0)
gfun2@global:i = ftgen(0, 0, 131072, 7, 0, 36, 1, 131000, 1, 36, 0)

// Udo grain delay

opcode Grain_delay(ain:a, amp:k, freq:k, kpitch:k, grsize:k, timescale:k, env:i, fun1:i, fun2:i, kdelay:k, fback:i):a

  buf1:a delayr 1
  del1:a = deltap3(kdelay)
  feed1:a = fback * del1 + ain
  delayw feed1

  awp:a = phasor:a(sr / ftlen(fun1))
  win:a = tablei:a(awp, fun2, 1)
  tablew del1 * win, awp, gfun1, 1

  aout:a = syncgrain(amp, freq, kpitch, grsize + rnd(0.5), timescale, fun1, env, 100)

  xout aout

endop

// instruments

instr 10
  trig:k = metro(100)
  if (trig == 1) then
  gdel1@global:k init 0.3    // Delay left, 0.02 to 0.9
  gdel2@global:k init 0.45   // Delay right, 0.02 to 0.9
  gfback1@global:k init 0.4
  gfback2@global:k init 0.4
  gdrywet@global:k init 0.7  // Mix, 0 to 1

  // granular

  gfreq@global:k init 20     // Grains per second, 2 to 80
  gpitch@global:k init 1.5   // Pitch of the grains, 0.25 to 4
  gsize@global:k init 0.1    // Size of a grain, 0.02 to 0.5
  gtime@global:k init 0.5    // Speed through the sound, -2 to 2
  gselEnv@global:k init 0
  endif
endin

instr 1

  // outputs
  left:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  right:a = left

  amp:k = 1

  freq:k = portk(gfreq, 0.1)
  kpitch:k = portk(gpitch, 0.1)
  size:k = portk(gsize, 0.1)
  time:k = portk(gtime, 0.1)

  // kchange changed gkselEnv
  // if kchange=1 then
  // reinit play
  // endif
  // play:

  // fx processor
  al:a = Grain_delay(left, amp, freq, kpitch, size, time, 1 + i(gselEnv), gfun1, gfun2, gdel1, i(gfback1))
  ar:a = Grain_delay(right, amp, freq, kpitch, size, time, 1 + i(gselEnv), gfun1, gfun2, gdel2, i(gfback2))

  masterL:a = clip(al, 0, 0dbfs)
  masterR:a = clip(ar, 0, 0dbfs)

  fxL:a = left * (1 - gdrywet) + masterL * gdrywet
  fxR:a = right * (1 - gdrywet) + masterR * gdrywet

  outs fxL, fxR

endin
</CsInstruments>
<CsScore>
i 10 0   12
i 1  .01 11.99
e
</CsScore>
</CsoundSynthesizer>
