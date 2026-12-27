<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-lorenz-pad-modern.csd: Lorenz Pad
// Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(8, 0, 8192, 10, 1)
instr 1           // Lorenz FM
  mod:k init 3    // Index, 0 to 24
  ksv:k init 4    // Sigma: the Prandtl number, 0.1 to 8
  krv:k init 5.2  // Rho: the Rayleigh number, 2 to 10
  kbv:k init 0.8  // Beta: length to width of the box, 0.1 to 1.667
  Atk:k init 0.05 // Attack in seconds, 0.001 to 14
  Dec:k init 0.4  // Decay in seconds, 0.001 to 1
  Sus:k init 0.8  // Sustain, 0 to 1
  Rel:k init 1.5  // Release in seconds, 0.1 to 4
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.24
  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)
  env:k = madsr:k(i(Atk), i(Dec), i(Sus), i(Rel))
  afm:a = foscil(env * amp, cps + kx, 1, 1 + kz * 0.02, mod * ky * 0.3, gSine)
  outs afm, afm
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0 1.2 48 100
i 1 1 1.2 55 80
i 1 2 1.2 60 90
i 1 3 1.2 63 85
i 1 4 1.2 67 95
i 1 5 1.2 72 110
i 1 6 1.2 70 90
i 1 7 1.2 67 80
i 1 8 4   48 80
i 1 8 4   60 80
i 1 8 4   63 80
i 1 8 4   67 80
e
</CsScore>
</CsoundSynthesizer>
