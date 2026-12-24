<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-spat3d-uhj-modern.csd: A Room in Three Dimensions
// Istvan Varga. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// written by Istvan Varga

tmp:i = ftgen(1, 0, 64, -2, 3, 48, -1, 0.01, 0.25, 123, 1, 21.982, 0.05, 0.87, 4000.0, 0.6, 0.7, 2, 1, 1.753, 0.05, 0.87, 3500.0, 0.5, 0.7, 2, 1, 15.220, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 9.317, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 17.545, 0.05, 0.87, 5000.0, 0.8, 0.7, 2, 1, 12.156, 0.05, 0.87, 5000.0, 0.8, 0.7, 2)

instr 1

  p3 = p3 + 1.0

  azim:k = line:k(0.0, 4.0, 360.0)    // azimuth
  elev:k = line:k(40, p3 - 1.0, -20)  // elevation
  dist:k = 2.0                        // distance
  // convert coordinates
  kX:k = dist * cos(elev * 0.01745329) * sin(azim * 0.01745329)
  kY:k = dist * cos(elev * 0.01745329) * cos(azim * 0.01745329)
  kZ:k = dist * sin(elev * 0.01745329)

  // source signal
  a1:a = phasor:a(160.0)
  a2:a = delay1(a1)
  a1 = a1 - a2
  ffrq1:k = port(200.0, 0.8, 12000.0)
  affrq:a = upsamp(ffrq1)
  affrq = pareq(affrq, 5.0, 0.0, 1.0, 2)
  kffrq:k = downsamp(affrq)
  env4:a = phasor:a(3.0)
  env4 = limit:a(2.0 - env4 * 8.0, 0.0, 1.0)
  a1 = butterbp(a1 * env4, kffrq, 160.0)
  env:a = linseg:a(1.0, p3 - 1.0, 1.0, 0.04, 0.0, 1.0, 0.0)
  a_:a = 4000000 * a1 * env + 0.00000001

  // spatialize
  a_W:a, a_X:a, a_Y:a, a_Z:a spat3d a_, kX, kY, kZ, 1.0, 1, 2, 2.0, 2

  // convert to UHJ format (stereo)
  Wre:a, Wim:a hilbert a_W
  Xre:a, Xim:a hilbert a_X
  Yre:a, Yim:a hilbert a_Y

  WXre:a = 0.0928 * Xre + 0.4699 * Wre
  WXim:a = 0.2550 * Xim - 0.1710 * Wim

  aL:a = WXre + WXim + 0.3277 * Yre
  aR:a = WXre - WXim - 0.3277 * Yre

  outs aL / 32768, aR / 32768

endin
</CsInstruments>
<CsScore>
// Written by Istvan Varga
t 0 60

i 1 0.0 8.0
e
</CsScore>
</CsoundSynthesizer>
