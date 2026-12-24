<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-planets-modern.csd: A Planet Orbits the Listener
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// planet.orc
// Initialize the global variables.

// Instrument #1 - a planet oribiting in 3D space.
instr 1
  // Create a basic tone.
  amp:k init 5000
  cps:k init 440
  ifn:i = 1
  snd:a = oscil:a(amp, cps, ifn)

  // Figure out its X, Y, Z coordinates.
  km1:k init 0.5
  km2:k init 0.35
  sep:k init 2.2
  ix:i = 0
  iy:i = 0.1
  iz:i = 0
  ivx:i = 0.5
  ivy:i = 0
  ivz:i = 0
  ih:i = 0.0003
  fric:i = -0.1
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

  outs left / 32768, right / 32768
endin

// planet.orc
</CsInstruments>
<CsScore>
// planet.sco
// Table #1 a sine wave.

// Play Instrument #1 for 10 seconds.
i 1 0 10
e
// planet.sco
</CsScore>
</CsoundSynthesizer>
