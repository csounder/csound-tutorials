<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-flutes-in-orbit-modern.csd: Flutes in Orbit
// Brian Redfern. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Initialize the global variables.

// Instrument #1 - a planet oribiting in 3D space.
instr 1
  // Create our basic tone, using the waveguide flute opcode
  // to generate an interesting tone, adding 200 to our random
  // pitch to make sure you can hear it.
  amp:k = 0.27
  freq:k = rnd(700) + 100
  jet:k = rnd(0.9) + 0.1
  att:i = rnd(0.9) + 0.1
  detk:i = rnd(0.9) + 0.1
  ngain:k = rnd(0.3) + 0.1
  vibf:k = rnd(20) + 1
  vamp:k = rnd(0.09) + 0.01
  ifn:i = 1

  snd:a = wgflute(amp, freq, jet, att, detk, ngain, vibf, vamp, ifn)

  // Figure out its X, Y, Z coordinates.
  km1:k init 0.55
  km2:k init 0.535
  sep:k init 0.72
  ix:i = 0
  iy:i = 0.1
  iz:i = 0
  ivx:i = 0.5
  ivy:i = 0
  ivz:i = 0
  ih:i = 0.0001
  fric:i = -0.01
  ax1:a, ay1:a, az1:a planet km1, km2, sep, ix, iy, iz, ivx, ivy, ivz, ih, fric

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

  // Clip the output to prevent distortion
  a1:a = clip(left, 2, 1)
  a2:a = clip(right, 2, 1)
  outs a1 * 0.33, a2 * 0.33
endin
</CsInstruments>
<CsScore>
// Table #1 a sine wave.
// Play Instrument #1 for 10 seconds.
i 1 0 100
i 1 1 100
i 1 2 100
e
</CsScore>
</CsoundSynthesizer>
