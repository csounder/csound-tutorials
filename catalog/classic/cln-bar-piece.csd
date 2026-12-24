<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-bar-piece.csd: Piece for Bars and Pulses
; Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasend1   init      0
gasend2   init      0

          instr     bar
abarL     barmodel  1, 1, p5, 0.0001+rnd(p9), 0.0001+rnd(p9), 10+rnd(10), p6, p7, p8
abarR     barmodel  1, 1, p5, 0.0001+rnd(p10), 0.0001+rnd(p10), 10+rnd(11), p6, p7, p8
kenvelope expseg    1, p3, .01
abarL     =         abarL * kenvelope * p4
abarR     =         abarR * kenvelope * p4
gasend1   =         gasend1 + (abarL * p12)
gasend2   =         gasend2 + (abarR * p11)
          endin

          instr     pls
idenStart =         p5
kdensity  expseg    p5, p3, 0.001
apulse    mpulse    1, rnd(kdensity)
kenvelope expseg    1, p3, .001
apulse    =         apulse * kenvelope * p4
gasend1   =         gasend1 + apulse * p7
gasend2   =         gasend2 + apulse * p6
          endin

          instr     gat
idryLeft  =         p4
idryRight =         p5
kgate     adsr      p6, .01, 1, p7
          outs      (gasend1 * kgate) * idryLeft, (gasend2 * kgate) * idryRight
          endin

          instr     vrb
aphsL     phaser1   gasend1, 100*rnd(p7), 4, -.9
aphsR     phaser1   gasend1, 200*rnd(p8), 4, -.9
aRevL     reverb2   aphsL, .618+rnd(p5), .21
aRevR     reverb2   aphsR, .618+rnd(p6), .21
          outs      aRevL * p4, aRevR * p4
          clear     gasend1
          endin

          instr     del
afold     fold      gasend2, 26
adelfoldL multitap  afold, .42+rnd(p5), 0.52, 1.7+rnd(p6), 0.44, .6+rnd(p7), 0.34
adelfoldR multitap  afold, 1.1+rnd(p6), 0.64, 0.3+rnd(p5), 0.54, .2+rnd(p8), 0.43
          outs      adelfoldL * p4, adelfoldR * p4
          clear     gasend2
          endin
</CsInstruments>
<CsScore>
t 0 40 5 76

i "vrb" 0 12 .4  2.1   3    17   19
i "del" 0 12 .6  2.12  2.26 2.39 3.02
i "pls" 0 10 .04 .0001 .87  .5

i "gat" 5 4 .5 .43 1.21 .1
i "bar" 5 4 .2 21  .13  1100 0.13 .038 .001 .88 .86

s  ; sec 2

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

s  ; sec 3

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
