<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-baxthree.csd: Three-Part Piece
; David Bax. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THREE
; BY DAVID BAX

gadly     init      0
gadly2    init      0
garev     init      0

          instr     1
aw2       linen     p5, .0001, p3, p3
aw1       oscili    aw2, cpspch(p4), 1
          outs      aw1/44888, aw1/44888
gadly     =         gadly + aw1

          endin

          instr     2
aw1       line      .000000001, p3, 40
aw2       oscil     10000, aw1, 2
aw3       oscil     200, aw1, 2
aw6       oscil     aw2, aw3, 2
aw5       linen     1, .001, p3, p3 * .1
aw4       =         (aw6) * (aw5)
          outs      aw4/44888, aw4/44888
          endin

          instr     3
aw1       expon     p4, p5, .0001
aw2       rand      aw1
aw4       butterlp  aw2, 500
aw3       reverb2   aw4, 3, .2
aw6       reverb2   aw4, 2.5, .25
aw5       =         (aw4) + (aw6)
aw7       =         aw4 + aw3
          outs      aw5/44888, aw7/44888
          endin

          instr     4
kw3       expon     .1, p3, 100
kw1       oscil     kw3, 5, 2
aw2       pluck     20000, p4, p4*2, 1, 1
kw2       =         (kw1) + (p4)
aw7       pluck     20000, kw2, p4*2, 1, 6
aw1       randh     p4/16, 6.6666
aw3       =         (aw1) * (aw2)
aw9       line      5000, p3/2, 200
aw4       =         (aw3) + (p4)
aw5       oscil     aw9, aw4, 2
aw8       =         (aw5) + (aw7)
aw6       =         (aw5) + (aw7)
          outs      aw6/44888, aw8/44888
          endin

          instr     5
aw1       linen     p5, .05, p3, p3 - .05
aw2       oscili    aw1, cpspch(p4), 2
aw3       oscili    aw1, cpspch(p4) - 4*(cpspch(p4)/100), 2
aw4       =         (aw2) + (aw3)
          outs      aw4/44888, aw4/44888
gadly     =         gadly + aw4
          endin

          instr     6
aw3       randh     50, 3.33333
aw5       randh     1000, 6.66666, .2
aw6       =         (aw5) + (70)
aw4       =         (70) + (aw3)
kw1       randi     1000, 3.33333
aw2       oscil     3000, aw4, 3
aw1       oscil     3000, aw6, 1
kw3       =         (200) + (kw1)
aw9       =         (aw2) + (aw1)
kw2       =         abs(kw3)
aenv1     linen     p4, p5, p3, p6
aw7       oscil     aenv1, aw9, 2
aw8       butterlp  aw7, kw2
          outs      aw8/44888, aw8/44888
garev     =         garev + aw8
          endin

          instr     7
aw2       linen     100, 2.5, 1, 2.5

aw8       oscil     3 * (p4/100), .5, 4, .25

aenv1     linen     2500, 1, p3, 1
aenv2     linen     3000, 1, p3, 1
aw9       oscil     aenv1, .5, 4, .25
aw7       oscil     aenv2 + aw9, p4 + aw8, 3
aw1       butterlp  aw7, 500
aw4       oscil     .5, .5, 4
aw3       =         aw1 * (aw4 + .5)
aw5       =         aw1 *  (1-(aw4 +.5))

          outs      aw3/44888, aw5/44888
garev     =         garev + (aw1 * .1)
          endin

          instr     8
aw2       linen     p5, .0001, p3, p3
aw1       oscili    aw2, cpspch(p4), 1
          outs      aw1/44888, aw1/44888
gadly2    =         gadly2 + aw1

          endin

          instr     97
aw3       multitap  gadly2, .3, .7, .6, .5, .9, .3, 1.2, .1, 1.5, .05, 1.8, .01

          outs      aw3/44888, aw3/44888
gadly2    =         0
          endin

          instr     98

aw1       reverb2   garev, 3, .5
aw2       reverb2   garev, 3, .3
          outs      aw1/44888, aw2/44888
garev     =         0
          endin

          instr     99
aw3       multitap  gadly, .3, .7, .6, .5, .9, .3, 1.2, .1, 1.5, .05, 1.8, .01

          outs      aw3/44888, aw3/44888
gadly     =         0
          endin
</CsInstruments>
<CsScore>
; THREE
; BY DAVID BAX

f 1 0 256 10 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1
f 2 0 8192 10 1
f 3 0 129 5 1 129 .01
f 4 0 4096 10 1 .5 .1

i 1 0  .5 4.00 5000
i 1 .3 .5 5.00 5000
i 1 .9 .5 5.03 5000

i 1 3.0 .5 4.00 5000
i 1 3.3 .5 5.00 5000
i 1 3.9 .5 5.03 5000

i 99 0 6

s

i 1 0   .5 4.00 7500
i 1 .3  .5 5.00 7500
i 1 .9  .5 5.03 7500
i 1 1.5 .5 8.00 2500
i 1 1.8 .5 8.07 2500
i 1 2.4 1  9.00 2500
i 1 2.7 1  8.10 2500

i 2 3.0 24
i 1 3.0 .5 4.00 7500
i 1 3.3 .5 5.00 7500
i 1 3.9 .5 5.03 7500

i 1 6.0 .5 4.00 7500
i 1 6.3 .5 5.00 7500
i 1 6.9 .5 5.03 7500

i 1 9.0 .5 4.00 7500
i 1 9.3 .5 5.00 7500
i 1 9.9 .5 5.03 7500

i 3 10.2 3.0 1000  1.8
i 3 11.4 3   .     .
i 3 12.6 3   .     .
i 3 13.8 3   2000  .
i 3 15.0 3   3000  .
i 3 16.2 6   .     .
i 3 17.4 6   4000  3.0
i 3 18.6 8   5000  4
i 3 19.8 8   6000  5
i 3 21.0 8   7000  6
i 3 22.2 8   8000  5
i 3 23.4 3   9000  3
i 3 24.6 3   10000 2
i 3 25.8 3   12000 2
i 3 27.0 3.0 60000 1.8

i 1 27.9 .5 4.00 10000
i 1 28.2 .5 5.00 10000
i 1 28.8 .5 5.03 10000

i 99 0 30.9

s

i 1 0  .5 4.00 10000
i 1 .3 .5 5.00 10000
i 1 .9 .5 5.03 10000

i 1 3.0 .5 4.00 10000
i 1 3.3 .5 5.00 10000
i 1 3.9 .5 5.03 10000

i 4 6.0 12 110

i 1 6.0 .5 4.00 20000
i 1 6.3 .5 5.00 20000
i 1 6.9 .5 5.03 20000

i 1 9.0 .5 4.00 20000
i 1 9.3 .5 5.00 20000
i 1 9.9 .5 5.03 20000

i 99 0 12.3

s

i 5 0   .5 7.00 5000
i 5 1.2 .5 8.00 5000
i 5 1.8 .5 8.03 5000
i 5 2.1 .5 7.10 5000

i 4 3.0 3.0 440

i 5 6.0 .5 7.00 5000
i 5 7.2 .5 8.00 5000
i 5 7.8 .5 8.03 5000
i 5 8.1 .5 7.10 5000
i 5 9.0 .5 8.05 5000

i 99 0 13

s

i 6 0 20.6 250 1 .1

i 3 5    3  1000 .5
i 3 6.2  10 1000 10
i 3 7.4  3  2000 .5
i 3 8.6  10 2000 10
i 3 9.8  3  4000 .5
i 3 11.0 10 4000 10

i 3 12.2 3  6000  .5
i 3 13.4 10 6000  10
i 3 14.6 3  8000  .5
i 3 15.8 10 8000  10
i 3 17.0 3  12000 .5
i 3 18.2 10 12000 10

i 3 19.4 3  15000 .5
i 3 20.6 10 25000 10

i 6 20.6 10 2000 5 .01

i 1 31.8 .5 4.00 5000
i 1 32.1 .5 5.00 5000
i 1 32.7 .5 5.03 5000

i 98 0    34
i 99 31.8 3.0

s

i 7 0 40 70

i 1 0  .5 4.00 5000
i 1 .3 .5 5.00 5000
i 1 .9 .5 5.03 5000

i 1 3.0 .5 4.00 5000
i 1 3.3 .5 5.00 5000
i 1 3.9 .5 5.03 5000

i 1 4.5 .5 8.00 2500
i 1 4.8 .5 8.07 2500
i 1 5.4 1  9.00 2500
i 1 5.7 1  8.10 2500

i 1 6.0 .5 4.00 7500
i 1 6.3 .5 5.00 7500
i 1 6.9 .5 5.03 7500

i 1 12.0 .5 4.00 7500
i 1 12.3 .5 5.00 7500
i 1 12.9 .5 5.03 7500

i 1 18.0 .5 4.00 7500
i 1 18.3 .5 5.00 7500
i 1 18.9 .5 5.03 7500

i 4 21.0 3.0 180

i 1 27.0 .5 4.00 7500
i 1 27.3 .5 5.00 7500
i 1 27.9 .5 5.03 7500

i 1 30.0 .5 4.00 7500
i 1 30.3 .5 5.00 7500
i 1 30.9 .5 5.03 7500

i 98 0 43
i 99 0 27

s

i 8 .0 .5 4.00 7500
i 8 .3 .5 5.00 7500
i 8 .9 .5 5.03 7500

i 97 0 6
</CsScore>
</CsoundSynthesizer>
