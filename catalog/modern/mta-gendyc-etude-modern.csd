<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-gendyc-etude-modern.csd: mta-gendyc-etude
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// gendyc etude (2021) Richard Boulanger
// based on the extreme noise instrument from 'On it's Dark Side' by John ffitch

grvbL@global:a init 0
grvbR@global:a init 0

alwayson 99

instr 6

  bottom:i = 1000

  amp:i = p4
  rate:i = p5
  LowL:i = p6
  HighL:i = p7
  LowR:i = p8
  HighR:i = p9

  kbi:k init 0

  kbi += birnd(p5)
  if (kbi < 0) then
  kbi += bottom
  endif
  if kbi > bottom then
  kbi -= bottom
  endif

  lowerL:i = bottom + LowL
  upperL:i = bottom + HighL
  lowerR:i = bottom + LowR
  upperR:i = bottom + HighR

  // printk2 kbi
  // printk2 (28+ilowerL/kbi)

  outL:a = gendyc:a(amp, 1, 1, 1, 1, 28 + lowerL / kbi, 39 + upperL / kbi, 1, 1, 100, 12)
  outR:a = gendyc:a(amp, 1, 1, 1, 1, 28 + lowerR / kbi, 39 + upperR / kbi, 1, 1, 100, 11)

  vincr grvbL, outL
  vincr grvbR, outR

endin

instr 99
  denorm grvbL, grvbR
  aL:a, aR:a freeverb grvbL, grvbR, 0.8765, 0.01
  outs grvbL + (aL * 0.56), grvbR + (aR * 0.56)
  clear grvbL, grvbR
endin

instr 1999  // the end
  event_i "e", 0, 0
endin
</CsInstruments>
<CsScore>
i 1999 40 1

i 6 0 .88 .22 0.1 5000 10000 1000 2000
i 6 0 .78 .22 .81 1000 5000  100  500

i 6 .1 33 .18 0.003 1 10 1 100

s  // 2

i 6 0   1 .12 0.09 100 1000 10  200
i 6 .21 2 .22 0.02 10  1000 1   100
i 6 .53 3 .22 0.1  500 100  300 1000

s  // 3

i 6 0  18 .16 4.10 10 100  1   200
i 6 8  1  .19 0.17 10 1000 400 800
i 6 12 1  .11 0.17 10 1000 400 800

s  // 4

i 6 0   1   .32 0.08  10 1000 1   100
i 6 .01 9.9 .02 13.01 10 1000 40  400
i 6 3   1   .22 0.07  10 1000 40  400
i 6 5   1   .12 0.07  10 1000 400 800
i 6 8   1   .12 0.07  10 1000 400 800

s  // 5

i 6 0   1   .22 0.08  10 1000 1    100
i 6 .01 9.9 .09 0.001 10 1000 40   400
i 6 8   .9  .22 0.02  10 1000 1    100
i 6 8.1 13  .02 13.01 10 1000 1000 2000

s  // 6

i 6 0   1  .32 0.09 10 200  1  100
i 6 .02 40 .02 4.73 10 200  1  100
i 6 12  1  .32 0.09 10 200  1  100
i 6 22  1  .42 0.09 5  50   2  20
i 6 23  2  .11 0.03 40 4000 21 8000

s  // 7

i 6 0    1 .32 3.1   5000 10000 1000 2000
i 6 1    1 .32 1.91  1000 5000  100  500
i 6 1.01 8 .06 10.08 10   1000  1    100

s  // 8

i 6 0    .6 .28 2.1   5000 10000 1000 2000
i 6 1    .6 .28 0.91  1000 5000  100  500
i 6 1.01 8  .05 10.08 10   1000  1    100

s  // 9

i 6 0   1  .12 1.1   5000 10000 1000 2000
i 6 0   1  .12 0.51  1000 5000  100  500
i 6 0.2 33 .13 0.005 1    10    1    100

s  // 10

i 6 0    .6 .28 2.1   5000 10000 1000 2000
i 6 1    .6 .28 0.91  1000 5000  100  500
i 6 1.01 8  .04 10.08 10   1000  1    100

s  // 11

i 6 0 1 .32 1.1 5000 10000 1000 2000
i 6 0 1 .32 .91 1000 5000  100  500

s  // 12

i 6 0    .68  .2  1.91  2000 3000 10 20
i 6 0    .78  .2  1.91  2000 3000 10 20
i 6 .1   60   .09 14.10 300  400  30 40
i 6 28   .7   .35 0.91  2000 3000 10 20
i 6 28.1 23.9 .18 0.1   10   1000 40 400

s  // 13

i 6 0 .8 .32 .1 5000 10000 1000 2000

i 6 0.1 53 .13 0.009 .1 .2 .3 .4
i 6 0.1 92 .13 0.003 1  10 1  100

i 6 9   .8 .21 1.91  2000 3000 10 20
i 6 9   .8 .21 1.91  2000 3000 10 20
i 6 9.1 18 .04 13.10 300  400  30 40

i 6 33   1  .22 0.1  5000 10000 1000 2000
i 6 33   1  .22 0.2  5000 10000 1000 2000
i 6 33.1 30 .06 9.05 1    10    1    100

s  // 14

i 6 0   1 .11 0.19 10  1000 400 800
i 6 0   1 .11 0.19 100 500  200 1200
i 6 0.1 8 .02 4.10 10  100  1   200

i 6 8   1 .11 0.17 10 1000 400 800
i 6 8   1 .11 0.17 10 1000 400 800
i 6 8.1 8 .04 4.09 10 100  1   200

i 6 16   1 .20 0.17 10 1000 400 800
i 6 16.1 8 .02 4.10 10 100  1   200

i 6 24   1  .2  0.17 10 1000 400 800
i 6 24.1 10 .03 4.08 10 100  1   200

i 6 34 1 .1 0.15 10 1000 400 800

s
s

e
</CsScore>
</CsoundSynthesizer>
