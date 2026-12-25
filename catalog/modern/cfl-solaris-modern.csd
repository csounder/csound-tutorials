<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-solaris-modern.csd: Solaris
// Trev Wignall. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1

  cps:i = cpsmidinn(p4)

  km1:k init 0.5  // mass1
  km2:k init 0.35 // mass2

  sep:k init 2.2  // starsep

  ix:i = 0        // x
  iy:i = 0.1      // y
  iz:i = 0        // z

  ivx:i = 0.5     // vx
  ivy:i = 0.6     // vy
  ivz:i = -0.1    // vz

  delta:i = 0.1   // Speed, 0.01 to 1

  id:i = delta * cps / 65
  fric:i = -0.1   // friction

  ax:a, ay:a, az:a planet km1, km2, sep, ix, iy, iz, ivx, ivy, ivz, id, fric
  mgate:k = linsegr:k(0, 0.01, 1, 0.5, 0)

  axg:a = ax * 5000 * mgate
  ayg:a = ay * 5000 * mgate
  azg:a = az * 5000 * mgate

  axl:a = limit:a(axg, -10000, 10000)
  ayl:a = limit:a(ayg, -10000, 10000)
  azl:a = limit:a(azg, -10000, 10000)
  outs ((axl + azl) / 65536) * 0.7, ((ayl - azl) / 65536) * 0.7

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
