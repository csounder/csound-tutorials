<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-spat3d-modern.csd: A Sound That Moves in a Room
// Istvan Varga. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

dep:i = 3

tmp:i = ftgen(1, 0, 64, -2, dep, 48, -1, 0.01, 0.25, 123, 1, 21.982, 0.05, 0.87, 4000.0, 0.6, 0.7, 2, 1, 1.753, 0.05, 0.87, 3500.0, 0.5, 0.7, 2, 1, 15.220, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 9.317, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 17.545, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 12.156, 0.05, 0.87, 5000.0, 0.8, 0.7, 2)

instr 1

  a1:a = phasor:a(150)          // oscillator
  a1 = butterbp(a1, 500, 200)   // filter
  a1 = taninv(a1 * 100)
  a2:a = phasor:a(3)            // envelope
  a2 = mirror:a(40 * a2, -100, 5)
  a2 = limit:a(a2, 0, 1)
  a1 = a1 * a2 * 9000

  azim:k = line:k(0, 2.5, 360)  // move sound source around
  dist:k = line:k(1, 10, 4)     // distance

  // convert polar coordinates
  kX:k = sin(azim * 3.14159 / 180) * dist
  kY:k = cos(azim * 3.14159 / 180) * dist
  kZ:k = 0

  a1 = a1 + 0.000001 * 0.000001 // avoid underflows

  imode:i = 1                   // change this to 3 for 8 spk in a cube,
  // or 1 for simple stereo

  aW:a, aX:a, aY:a, aZ:a spat3d a1, kX, kY, kZ, 1.0, 1, imode, 2, 2

  aW = aW * 1.4142

  // stereo
  aL:a = aW + aY
  aR:a = aW - aY

  // quad (square)
  // aFL     =  aW + aX + aY
  // aFR     =  aW + aX - aY
  // aRL     =  aW - aX + aY
  // aRR     =  aW - aX - aY

  // eight channels (cube)
  // aufl   =  aw + ax + ay + az
  // aufr   =  aw + ax - ay + az
  // aurl   =  aw - ax + ay + az
  // aurr   =  aw - ax - ay + az
  // alfl   =  aw + ax + ay - az
  // alfr   =  aw + ax - ay - az
  // alrl   =  aw - ax + ay - az
  // alrr   =  aw - ax - ay - az

  outs aL / 32768, aR / 32768

endin
</CsInstruments>
<CsScore>
// spat3d_stereo.sco
// Written by Istvan Varga
i 1 0 10
e
// spat3d_stereo.sco
</CsScore>
</CsoundSynthesizer>
