<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-voices-modern.csd: A Voice That Begins with a Consonant
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voices
// summed FOF generators
// coded: 3/1/97 hans mikelson

instr 1
  // male voice
  dur:i = p3
  ifq:i = p4

  k1:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.9, 0, dur * 0.1, 1)  // octaviation coefficient

  // male eee
  meef1:i = 270
  meef2:i = 2290
  meef3:i = 3010

  // male i
  mif1:i = 390
  mif2:i = 1990
  mif3:i = 2550

  // male ahh
  mahhf1:i = 55
  mahhf2:i = 120
  mahhf3:i = 200

  // consonant
  mf1:k = linseg:k(1800, 0.2, mahhf1, p3, meef1)
  mf2:k = linseg:k(1800, 0.2, mahhf2, p3, meef2)
  mf3:k = linseg:k(1800, 0.2, mahhf3, p3, meef3)

  // xamp  xfund   xform kband kris kdur  kdec           ifna   idur
  a1:a = fof(0.305, ifq + k1, mf1, k2, 200, 0.003, 0.017, 0.005, 10, 1, 19, dur, 0, 1)
  a2:a = fof(0.209, ifq + k1, mf2, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(0.0563, ifq + k1, mf3, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)

  asum:a = (a1 + a2 + a3) * p5 / 10
  aout:a = butterlp(asum, 200)
  outall aout

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_33_1.SC
// CODED: JPG 3/94
// GEN FUNCTIONS
t 0 240
// SCORE

//istart idur ifq ivol  (1-10)
i 1      0    4   55    5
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
