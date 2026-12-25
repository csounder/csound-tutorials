<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-lorenz-fm-modern.csd: FM Shaken by the Lorenz Attractor
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(8, 0, 8192, 10, 1)

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1              // Lorenz FM - dr.B.
  cps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  vol:k init 0.5     // controller 21, 0 to 1
  mod:k init 12      // controller 22, 0 to 24
  trns:k init 10.05  // controller 28, .1 to 20

  ksv:k init 4.05    // controller 23, .1 to 8
  krv:k init 6       // controller 24, 2 to 10
  kbv:k init 0.8835  // controller 25, .1 to 1.667

  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)

  matk:i = 7.0005    // controller 26, .001 to 14
  mrel:i = 2.05      // controller 27, .1 to 4

  env:k = madsr:k(matk, 0.2, 0.7, mrel)
  afm:a = foscil(env * amp * vol, trns * cps + kx, 1, 1 + kz, mod * ky, gsin)
  outs afm, afm
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
