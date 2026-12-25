<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-lorenz-fm-journal-modern.csd: Lorenz FM for the Raspberry Pi
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(8, 0, 512, 10, 1)
grvbL@global:a init 0
grvbR@global:a init 0

maxalloc 1, 6
instr 1                // Lorenz FM

  cps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127

  htim:i = 0.01        // port time

  vol:k init 0.251969  // controller 7, 0 to .5
  pvol:k = port(vol, htim)

  ksv:k init 3.33465   // controller 11, .1 to 8
  psv:k = port(ksv, htim)

  mod:k init 5.66929   // controller 12, 0 to 24
  pmod:k = port(mod, htim)

  kbv:k init 0.235724  // controller 13, .1 to 1.667
  pbv:k = port(kbv, htim)

  krv:k init 4.96063   // controller 14, 2 to 10
  prv:k = port(krv, htim)

  ax:a, ay:a, az:a lorenz psv, prv, pbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)

  matk:i = 0.001       // controller 15, .001 to 4
  mdec:i = 0.504433    // controller 16, .001 to 1
  msus:i = 0.503937    // controller 17, 0 to 1

  env:k = madsr:k(matk, mdec, msus, 0.01)
  afm:a = foscil(env * amp, cps + kx, 1, 1 + kz, pmod * ky, gsin)
  outall afm * pvol
  grvbL = grvbL + (afm * 0.5)
  grvbR = grvbR + (afm * 0.5)

endin

instr 999              // reverb
  // vibrato amount
  rev:k init 0.251969  // controller 18, 0 to .5
  aL:a, aR:a reverbsc grvbL, grvbR, 0.8 + 0.15 * rev, 15000
  outs aL * rev, aR * rev
  grvbL = 0
  grvbR = 0
endin
</CsInstruments>
<CsScore>
i 999 0 14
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
</CsScore>
</CsoundSynthesizer>
