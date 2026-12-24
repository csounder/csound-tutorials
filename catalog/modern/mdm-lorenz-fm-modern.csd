<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-lorenz-fm-modern.csd: Lorenz FM
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(8, 0, 8192, 10, 1)

instr 1               // Lorenz FM - dr.B.
  cps:i = cpsmidinn(p4)
  amp:i = 0.269 * p5 / 127

  mod:k init 2.07874  // controller 73, 0 to 24

  ksv:k init 3.33465  // controller 72, .1 to 8
  krv:k init 4.96063  // controller 74, 2 to 10
  kbv:k init 0.679913 // controller 74, .1 to 1.667

  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)

  matk:i = 0.001      // controller 5, .001 to 14
  mdec:i = 0.433638   // controller 84, .001 to 1
  msus:i = 0.818898   // controller 93, 0 to 1
  mrel:i = 1.91181    // controller 10, .1 to 4

  env:k = madsr:k(matk, mdec, msus, mrel)
  afm:a = foscil(env * amp, cps + kx, 1, 1 + kz, mod * ky, gsin)
  outall afm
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
