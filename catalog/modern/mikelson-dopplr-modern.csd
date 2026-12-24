<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-dopplr-modern.csd: Things That Pass By
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "hamlet.aif", 0, 4, 0)

// some noise based doppler effect sounds.
instr 1
  // initializations
  dlen:i = 0.2                                          // length of the delay line.
  phaz:i = 0.01                                         // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                    // convert pitch to frequency.

  // envelopes
  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1) // pan left
  panr:k = 1 - panl                                     // pan right
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3) // doppler envelope
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1) // the sound is quieter
  // the farther away it is.

  // generate noise bands
  noize:a = rand:a(p4)                                  // take a noise
  af1:a = reson(noize, fqc, 10)                         // and generate some frequency
  af2:a = reson(noize, fqc * 2, 20)                     // bands to add together
  af3:a = reson(noize, fqc * 8, 100)                    // for input to the doppler effect.
  samp:a = af1 + af2 + af3

  // doppler effects
  del1:a delayr dlen                                    // there has to be enough room for
  tap1:a = deltapi(dlen / 2 + dopl)                     // an object coming from a long ways
  tap2:a = deltapi(dlen / 2 + dopl + phaz)              // away. take two taps for right and
  delayw samp * dist                                    // left ears.

  // scale and output
  outs (tap1 * panl) / 32768, (tap2 * panr) / 32768

endin

// some noise based doppler effect sounds.
instr 2
  // initializations
  dlen:i = 0.2                                          // length of the delay line.
  phaz:i = 0.01                                         // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                    // convert pitch to frequency.

  // envelopes
  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1) // pan left
  panr:k = 1 - panl                                     // pan right
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3) // doppler envelope
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1) // the sound is quieter
  // the farther away it is.

  // generate noise bands
  noize:a = rand:a(p4)                                  // take a noise
  af1:a = reson(noize, fqc, 10)                         // and generate some frequency
  af2:a = reson(noize, fqc * 2, 20)                     // bands to add together
  af3:a = reson(noize, fqc * 8, 100)                    // for input to the doppler effect.
  samp:a = af1 + af2 + af3

  // doppler effects
  del1:a delayr dlen                                    // there has to be enough room for
  tap1:a = deltapi(dlen / 2 + dopl)                     // an object coming from a long ways
  tap2:a = deltapi(dlen / 2 + dopl + phaz)              // away. take two taps for right and
  delayw samp * dist                                    // left ears.

  // scale and output
  outs (tap2 * panr) / 32768, (tap1 * panl) / 32768

endin

// sample based doppler effects.
instr 3

  dlen:i = 0.2
  phaz:i = 0.01
  fqc:i = p5

  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1)
  panr:k = 1 - panl
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3)
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1)

  // sampler
  samp:a loscil p4, p5, p6, 440, 1, p7, p8

  del1:a delayr dlen
  tap1:a = deltapi(dlen / 2 + dopl)
  tap2:a = deltapi(dlen / 2 + dopl + phaz)
  delayw samp * dist

  outs (tap1 * panl) / 32768, (tap2 * panr) / 32768

endin

// sample based doppler effects.
instr 4

  dlen:i = 0.2
  phaz:i = 0.01
  fqc:i = p5

  panl:k = linseg:k(0, p3 / 3, 0.1, p3 / 3, 0.9, p3 / 3, 1)
  panr:k = 1 - panl
  dopl:k = expseg:k(dlen / 3, p3 / 2, dlen / 10, p3 / 2, dlen / 3)
  dist:k = linseg:k(0.1, p3 / 2 - dlen / 2, 1, p3 / 2 - dlen / 2, 0.1)

  // sampler
  samp:a loscil p4, p5, p6, 440, 1, p7, p8

  del1:a delayr dlen
  tap1:a = deltapi(dlen / 2 + dopl)
  tap2:a = deltapi(dlen / 2 + dopl + phaz)
  delayw samp * dist

  outs (tap2 * panr) / 32768, (tap1 * panl) / 32768

endin

// some more noise based doppler effect sounds.
instr 5
  // initializations
  dlen:i = 0.5                                          // length of the delay line.
  phaz:i = 0.01                                         // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                    // convert pitch to frequency.

  // use the lorenz attractor for the motion of the sound
  kx:k init p10
  ky:k init p11
  kz:k init p12
  kh:k init p6
  ks:k init p7
  kr1:k init p8
  kb:k init p9
  doplr:k init dlen / 2

  kdx:k = kh * ks * (ky - kx)
  kdy:k = kh * (-kx * kz + kr1 * kx - ky)
  kdz:k = kh * (kx * ky - kb * kz)

  kx = kx + kdx
  ky = ky + kdy
  kz = kz + kdz

  xscale:k = kx
  yscale:k = ky
  dxscale:k = kdx
  dyscale:k = kdy

  // sound modifications.
  // PANNING GOES TO 1,0 AT -inf, 0,1 AT +inf AND 1/2,1/2 AT 0
  panl:k = 1 / (1 + exp(xscale / 10))                   // compute pan left
  panr:k = 1 / (1 + exp(-xscale / 10))                  // compute pan right
  dist:k = sqrt(xscale * xscale + yscale * yscale + 1)  // find the distance to the source.
  ddoplr:k = (xscale * dxscale + yscale * dyscale) * 10 / dist // doppler effect or deltap increment.
  doplr = doplr + ddoplr / 20000

  // generate noise bands
  // anoize  rand      p4                       ; TAKE A NOISE
  // af1     reson     anoize, ifqc, 10         ; AND GENERATE SOME FREQUENCY
  // af2     reson     anoize, ifqc*2, 20       ; BANDS TO ADD TOGETHER
  // af3     reson     anoize, ifqc*8, 100      ; FOR INPUT TO THE DOPPLER EFFECT.
  // asamp   =         af1+af2+af3
  samp:a = buzz(p4, fqc, 10, 2)

  // doppler effects
  del1:a delayr dlen                                    // there has to be enough room for
  tap1:a = deltapi(doplr)                               // an object coming from a long ways
  tap2:a = deltapi(doplr + phaz)                        // away. take two taps for right and
  delayw samp / dist                                    // left ears.

  // scale and output
  outs (tap1 * panl) / 32768, (tap2 * panr) / 32768

  // ax      =         kx
  // ay      =         ky

  // outs      ax*100, ay*100

endin

// some more noise based doppler effect sounds.
instr 6
  // initializations
  dlen:i = 0.5                                          // length of the delay line.
  phaz:i = 0.01                                         // phase difference between right and left ears.
  fqc:i = cpspch(p5)                                    // convert pitch to frequency.

  // INITIALIZE x, y, dx, dy
  kx:k init p6
  ky:k init p7
  kdx:k init p8
  kdy:k init p9
  doplr:k init dlen / 2

  kx = kx + kdx
  ky = ky + kdy

  // sound modifications.
  // PANNING GOES TO 1,0 AT -inf, 0,1 AT +inf AND 1/2,1/2 AT 0
  panl:k = 1 / (1 + exp(kx / 20))                       // compute pan left
  panr:k = 1 / (1 + exp(-kx / 20))                      // compute pan right
  dist:k = sqrt(kx * kx + ky * ky + 1)                  // find the distance to the source.
  ddoplr:k = (kx * kdx + ky * kdy) / dist               // doppler effect or deltap increment.
  doplr = doplr + ddoplr / 4000

  // generate noise bands
  // anoize  rand p4                            ; TAKE A NOISE
  // af1     reson     anoize, ifqc, 10         ; AND GENERATE SOME FREQUENCY
  // af2     reson     anoize, ifqc*2, 20       ; BANDS TO ADD TOGETHER
  // af3     reson     anoize, ifqc*8, 100      ; FOR INPUT TO THE DOPPLER EFFECT.
  // asamp   =         af1+af2+af3
  samp:a = buzz(p4, fqc, 10, 2)

  // doppler effects
  del1:a delayr dlen                                    // there has to be enough room for
  tap1:a = deltapi(doplr)                               // an object coming from a long ways
  tap2:a = deltapi(doplr + phaz)                        // away. take two taps for right and
  delayw samp / dist                                    // left ears.

  // scale and output
  outs (tap1 * panl) / 32768, (tap2 * panr) / 32768

endin
</CsInstruments>
<CsScore>
t 0 300

//  Start Dur Amp Frqc
i 1 0     40  20  7.00
i 2 30    20  30  8.00
i 1 46    5   25  7.06
i 1 48    5   15  7.02
i 2 52    5   25  7.06
i 2 54    5   15  7.02
i 2 50    30  20  9.00

// I1 0      12   30000  420   1     .      .
//  Start Dur Amp   Frqc Table Loopi Loopf
i 3 20    30  10000 330  1     0     25966
i 3 46    5   10000 660  1     0     25966
i 4 52    5   10000 660  1     0     25966
</CsScore>
</CsoundSynthesizer>
