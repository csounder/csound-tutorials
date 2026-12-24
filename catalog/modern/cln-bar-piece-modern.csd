<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cln-bar-piece-modern.csd: Piece for Bars and Pulses
// Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsend1@global:a init 0
gsend2@global:a init 0

instr bar
  barL:a = barmodel(1, 1, p5, 0.0001 + rnd(p9), 0.0001 + rnd(p9), 10 + rnd(10), p6, p7, p8)
  barR:a = barmodel(1, 1, p5, 0.0001 + rnd(p10), 0.0001 + rnd(p10), 10 + rnd(11), p6, p7, p8)
  envelope:k = expseg:k(1, p3, 0.01)
  barL = barL * envelope * p4
  barR = barR * envelope * p4
  gsend1 = gsend1 + (barL * p12)
  gsend2 = gsend2 + (barR * p11)
endin

instr pls
  denStart:i = p5
  density:k = expseg:k(p5, p3, 0.001)
  pulse:a = mpulse(1, rnd(density))
  envelope:k = expseg:k(1, p3, 0.001)
  pulse = pulse * envelope * p4
  gsend1 = gsend1 + pulse * p7
  gsend2 = gsend2 + pulse * p6
endin

instr gat
  dryLeft:i = p4
  dryRight:i = p5
  gate:k = adsr:k(p6, 0.01, 1, p7)
  outs (gsend1 * gate) * dryLeft, (gsend2 * gate) * dryRight
endin

instr vrb
  phsL:a = phaser1(gsend1, 100 * rnd(p7), 4, -0.9)
  phsR:a = phaser1(gsend1, 200 * rnd(p8), 4, -0.9)
  RevL:a = reverb2(phsL, 0.618 + rnd(p5), 0.21)
  RevR:a = reverb2(phsR, 0.618 + rnd(p6), 0.21)
  outs RevL * p4, RevR * p4
  clear gsend1
endin

instr del
  afold:a = fold(gsend2, 26)
  delfoldL:a = multitap(afold, 0.42 + rnd(p5), 0.52, 1.7 + rnd(p6), 0.44, 0.6 + rnd(p7), 0.34)
  delfoldR:a = multitap(afold, 1.1 + rnd(p6), 0.64, 0.3 + rnd(p5), 0.54, 0.2 + rnd(p8), 0.43)
  outs delfoldL * p4, delfoldR * p4
  clear gsend2
endin
</CsInstruments>
<CsScore>
t 0 40 5 76

i "vrb" 0 12 .4  2.1   3    17   19
i "del" 0 12 .6  2.12  2.26 2.39 3.02
i "pls" 0 10 .04 .0001 .87  .5

i "gat" 5 4 .5 .43 1.21 .1
i "bar" 5 4 .2 21  .13  1100 0.13 .038 .001 .88 .86

s  // sec 2

t 0 76 6 43 12 90

i "vrb" 0 17 .4  4.1   4    27   39
i "del" 0 17 .6  3.12  3.26 3.39 3.02
i "pls" 0 10 .05 .0002 .77  .65

i "gat" 3 5 .5  .12 1.21 .1
i "bar" 3 5 .12 9   .13  3100 0.15 .028 .002 .68 .56

i "gat" 5 5 .5 .12 1.21 .1
i "bar" 5 5 .2 13  .13  1100 0.13 .038 .001 .58 .6

i "gat" 6 6 .74 .03 .31 .81
i "pls" 6 6 .84 .2  .6  .6

s  // sec 3

t 0 40 7 100

i "vrb" 0 14 .4  2.1   3    17   19
i "del" 0 14 .6  2.12  2.26 2.39 3.02
i "pls" 0 11 .04 .0001 .87  .5

i "gat" 5 4 .65 .3 1.21 .1
i "bar" 5 4 .31 18 .13  1100 0.13 .038 .001 .88 .56

i "gat" 7 4 .65 .3 1.21 .1
i "bar" 7 4 .41 14 .13  1000 0.12 .036 .0009 .68 .46
</CsScore>
</CsoundSynthesizer>
