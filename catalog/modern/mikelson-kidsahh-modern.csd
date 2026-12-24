<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-kidsahh-modern.csd: A Small Choir
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voices
// synthesis:  FOF(45)
// Summed FOF generators(33)
// coded:   3/27/96 Hans Mikelson

instr 1
  // male aaaaah
  dur:i = p3
  ifq:i = p4
  k1:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1)  // octaviation coefficient

  // koct                          iolaps  ifnb
  // xamp  xfund  xform    kband kris kdur  kdec    ifna   idur
  // base amplitude of 20000

  a1:a = fof(0.305, ifq + k1, 1030, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(0.209, ifq + k1, 1370, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(0.0563, ifq + k1, 3170, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a4:a = fof(0.0527, ifq + k1, 3797, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a5:a = fof(0.0381, ifq + k1, 4177, k2, 200, 0.003, 0.017, 0.005, 30, 1, 19, dur, 0, 1)
  a6:a = fof(0.178, ifq + k1, 428, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)

  a7:a = (a1 + a2 + a3 + a4 + a5 + a6) * p5 / 10

  a8:a = tone(a7, 5000)
  outall a7

endin

instr 2
  // wolf howl
  dur:i = p3
  ifq:i = p4
  k4:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1)  // octaviation coefficient
  k3:k = linseg:k(-10, dur * 0.1, 0, dur * 0.9, -5)
  k1:k = k3 + k4

  fo1:k = linseg:k(684, dur * 0.3, 684, dur * 0.5, 494, dur * 0.2, 500)
  fo2:k = linseg:k(1178, dur * 0.2, 1180, dur * 0.5, 1007, dur * 0.3, 1000)
  fo3:k = linseg:k(2471, dur * 0.5, 2528, dur * 0.5, 2500)
  fo4:k = linseg:k(3497, dur * 0.3, 3500, dur * 0.4, 3060, dur * 0.3, 3060)
  fo5:k = linseg:k(3877, dur * 0.4, 3535, dur * 0.6, 3500)

  // koct      iolaps  ifnb
  // xamp  xfund  xform    kband kris kdur  kdec    ifna   idur

  a1:a = fof(0.0702, ifq + k1, fo1, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(0.0201, ifq + k1, fo2, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)
  a3:a = fof(0.032, ifq + k1, 1501, k2, 400, 0.003, 0.007, 0.005, 2, 1, 19, dur, 0, 1)
  a4:a = fof(0.0153, ifq + k1, 2033, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)
  a5:a = fof(0.018, ifq + k1, fo3, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)
  a6:a = fof(0.00641, ifq + k1, fo4, k2, 400, 0.003, 0.007, 0.005, 2, 1, 19, dur, 0, 1)
  a7:a = fof(0.00519, ifq + k1, fo5, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)
  a8:a = fof(0.0058, ifq + k1, 3535, k2, 400, 0.003, 0.007, 0.005, 10, 1, 19, dur, 0, 1)

  a5 = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8) * p5 / 5

  a6 = tone(a5, 5000)

  outall a6

endin

instr 3
  // male ooooo
  dur:i = p3
  ifq:i = p4
  k1:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1)  // octaviation coefficient

  // koct        iolaps  ifnb
  // xamp  xfund  xform    kband kris kdur  kdec    ifna   idur

  a1:a = fof(0.305, ifq + k1, 350, k2, 120, 0.003, 0.017, 0.005, 2, 1, 19, dur, 0, 1)
  a2:a = fof(0.122, ifq + k1, 640, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a3:a = fof(0.061, ifq + k1, 2550, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)

  a5:a = a1 + a2 + a3

  outall a5 * p5 / 10

endin

instr 4
  // male ohhhh
  dur:i = p3
  ifq:i = p4
  k1:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1)  // octaviation coefficient

  // koct        iolaps  ifnb
  // xamp  xfund  xform    kband kris kdur  kdec    ifna   idur

  a1:a = fof(0.305, ifq + k1, 456, k2, 120, 0.003, 0.017, 0.005, 2, 1, 19, dur, 0, 1)
  a2:a = fof(0.122, ifq + k1, 2471, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a3:a = fof(0.0504, ifq + k1, 2813, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a4:a = fof(0.0411, ifq + k1, 3839, k2, 120, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)

  a5:a = (a1 + a2 + a3 + a4) * p5 / 10

  outall a5

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_33_1.SC
// coded: jpg 3/94
// GEN functions
t 0 240
// score

//istart idur ifq ivol  (1-10)
i 1      0    10  400   5
i 1      2    6   240   5
i 1      8    8   174.6 5
i 1      10   6   440   3
i 1      16   8   132.8 4
i 1      20   4   174.6 4
i 1      24   2   196   3
i 1      26   2   132.8 4

e
</CsScore>
</CsoundSynthesizer>
