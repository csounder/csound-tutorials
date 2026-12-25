<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-lorenz-tone-modern.csd: Lorenz FM under Your Fingers
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(8, 0, 8192, 10, 1)

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 0.305 * p5 / 127

  mod:k init 2.26772  // controller 4, 0 to 24

  vol:k init 0.8      // controller 7, 0 to 1
  ksv:k init 4.0811   // controller 1, .1 to 8
  krv:k init 5.02362  // controller 2, 2 to 10
  kbv:k init 0.889669 // controller 3, .1 to 1.667

  matk:i = 0.001      // controller 11, .001 to 14
  mdec:i = 0.504433   // controller 12, .001 to 1
  msus:i = 0.503937   // controller 13, 0 to 1
  mrel:i = 1.08268    // controller 14, .1 to 4

  env:k = madsr:k(matk, mdec, msus, mrel)

  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)

  afm:a = foscil(env * amp, cps + kx, 1, 1 + kz, mod * ky, gsin)

  outall afm * vol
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
