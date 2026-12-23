<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2501b-modern.csd: A Fly-By, with Doppler Shift and Distance
// Elijah Breder and David McIntyre. From The Csound Book, chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2501                                   // a buzzing thing flies past you
  x:k = line(-p4, p3, p4)                    // from the left to the right, in meters
  far:k = sqrt(x * x + p5 * p5)
  azimuth:k = taninv2(x, p5) * 57.29578      // where it is, in degrees
  buzz:a = tone(vco2:a(0.3 + lfo:k(0.09, 11), 95), 3000)
  // the sound needs time to reach you: the changing delay makes the Doppler shift
  time:a = interp(far / 344)
  air:a delayr 1
  moved:a = deltap3(time)
  delayw(buzz)
  dull:a = tone(moved * 5 / (1 + far), 12000 / (1 + far * 0.1))      // far sounds are soft and dull
  left:a, right:a hrtfmove2 dull, azimuth, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
  room:a = reverb(moved * 0.015, 1.5)
  outch(1, left + room, 2, right + room)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  far  near
i 2501  0     7    60   2
i 2501  8     4    60   1
</CsScore>
</CsoundSynthesizer>
