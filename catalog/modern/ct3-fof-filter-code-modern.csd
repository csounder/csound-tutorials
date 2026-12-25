<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fof-filter-code-modern.csd: fofilter, Written Out
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

opcode fofilter(sig:a, kcf:k, ris:k, kdec:k):a

  setksmps 1

  piosr:i = 4 * taninv(1) / sr     // pi/sr
  f1z1:a init 0                    // filter delays
  f1z2:a init 0
  f2z1:a init 0
  f2z2:a init 0

  ang:k = 2 * piosr * kcf          // pole angle
  fsc:k = sin(ang) - 3             // freq scl
  rad1:k = 10^(fsc / (kdec * sr))  // filter radii
  rad2:k = 10^(fsc / (ris * sr))

  aw1:a = sig + 2 * rad1 * cos(ang) * f1z1 - rad1 * rad1 * f1z2
  adec:a = aw1 - f1z2
  f1z2 = f1z1
  f1z1 = aw1

  aw2:a = sig + 2 * rad2 * cos(ang) * f2z1 - rad2 * rad2 * f2z2
  att:a = aw2 - f2z2
  f2z2 = f2z1
  f2z1 = aw2

  xout adec - att

endop

instr 1
  kfe:k = expseg:k(10, p3 * 0.9, 180, p3 * 0.1, 175)
  env:k = linen:k(1000, 0.05, p3, 0.05)
  sig:a = buzz(env, kfe, sr / (2 * kfe), 1)
  fil:a = fofilter(sig, 900, 0.007, 0.04)
  outall fil / 2521
endin
</CsInstruments>
<CsScore>
i 1 0 6
</CsScore>
</CsoundSynthesizer>
