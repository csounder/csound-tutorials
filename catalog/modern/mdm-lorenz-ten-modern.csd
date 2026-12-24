<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-lorenz-ten-modern.csd: Toot 10 for MIDI: Lorenz on Channel 2
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

gsin@global:i = ftgen(8, 0, 8192, 10, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 2

  cps:i = cpsmidinn(p4)
  amp:i = 10000
  mod:k init 2.01575     // controller 10, 0 to 4

  ksv:k init 3.21811     // controller 11, .1 to 10
  krv:k init 12.2362     // controller 12, 2 to 28
  kbv:k init 1.31276     // controller 13, .1 to 2.667
  ax:a, ay:a, az:a lorenz ksv, krv, kbv, 0.01, 0.6, 0.6, 0.6, 1
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)
  env:k = madsr:k(0.1, 0.2, 0.5, 0.6)
  afm:a = foscil(env * amp, cps + kx, 1, 1, mod * ky, 8)
  outall afm / 142470

endin

instr 1

  icps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127

  vol:k init 0.866142    // controller 7, 0 to 1
  kcps:k init 5039.37    // controller 10, 0 to 10000
  dens:k init 314.967    // controller 11, .01 to 1000
  ampoff:k init 393.707  // controller 12, .01 to 1000
  ptchoff:k init 4724.41 // controller 13, .01 to 10000
  gdur:k init 0.0819079  // controller 14, .0001 to .1

  a1:a = grain(amp, icps + kcps, dens, ampoff, ptchoff, gdur, 1, 3, 0.1)
  a2:a = linenr:a(a1 * vol, 0.01, 0.4, 0.5)
  outall a2 / 142470

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 8.8  0.66 48 100
i 1 9.4  0.66 55 80
i 1 10   0.66 60 90
i 1 10.6 0.66 63 85
i 1 11.2 0.66 67 95
i 1 11.8 0.66 72 110
i 1 12.4 0.66 70 90
i 1 13   1.32 67 80
i 1 14.2 3    48 85
i 1 14.2 3    60 85
i 1 14.2 3    63 85
i 1 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
