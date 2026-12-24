<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-5lorenz-modern.csd: The Lorenz Attractor
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1 - a lorenz system in 3D space.
instr 1
  setksmps 1
  // Create a basic tone.
  amp:k init 25000
  cps:k init 1000
  ifn:i = 1
  snd:a = oscil:a(amp, cps, ifn)

  // Figure out its X, Y, Z coordinates.
  ksv:k init 10
  krv:k init 28
  kbv:k init 2.667
  kh:k init 0.0003
  ix:i = 0.6
  iy:i = 0.6
  iz:i = 0.6
  skip:i = 1
  ax1:a, ay1:a, az1:a lorenz ksv, krv, kbv, kh, ix, iy, iz, skip

  // Place the basic tone within 3D space.
  kx:k = downsamp(ax1)
  ky:k = downsamp(ay1)
  kz:k = downsamp(az1)
  dist:i = 1
  ift:i = 0
  imode:i = 1
  mdel:i = 1.018853416
  ovr:i = 2
  aw2:a, ax2:a, ay2:a, az2:a spat3d snd, kx, ky, kz, dist, ift, imode, mdel, ovr

  // Convert the 3D sound to stereo.
  left:a = aw2 + ay2
  right:a = aw2 - ay2

  outs left / 39961, right / 39961
endin
</CsInstruments>
<CsScore>
// Table #1 a sine wave.

// Play Instrument #1 for 5 seconds.
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
