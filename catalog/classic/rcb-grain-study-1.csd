<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-grain-study-1.csd: Granular Study with Three Reverbs
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvb     init      0
garvb2    init      0
garvb3    init      0

          instr     3
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvb      nreverb   garvb, irvbtim, ihiatn
          outs      arvb*.5, arvb*.49
garvb     =         0
          endin

          instr     4
iamp      =         p4
itime     =         p5
iresmp    =         p6
ifn1      =         p7
ibeg      =         p8
iwsize    =         p9
irandw    =         p10
ioverlap  =         p11
ifn2      =         p12
itmode    =         p13
irise     =         p14
idur      =         p3
idec      =         p16
ifn3      =         p17
icps      =         p18
irandw2   =         p19
icps2     =         p20
irise2    =         p21
idec2     =         p22

k5        linen     icps, 3, 4, .1
k6        linen     icps2, 3, 4, .1
k1        linen     iamp, irise, idur, idec
k2        oscil     k1, k5, ifn3
k3        oscil     1, k6, ifn3
k4        linen     iresmp, irise2, p3, idec2

a1        sndwarp   k2, itime, k4, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itmode
a2        sndwarp   k2, itime, k4, ifn1, ibeg, iwsize, irandw2, ioverlap, ifn2, itmode

aleft     =         a1*(k3)
aright    =         a2*(1-k3)

          outs      aleft, aright
          endin

          instr     7
idur      =         p3
irvbtim   =         p4
ikhdif    =         p5

arvb      reverb2   garvb2, irvbtim, ikhdif
          outs      arvb, arvb*1.1
garvb2    =         0
          endin

          instr     8
iamp      =         p4
itime     =         p5
iresmp    =         p6
ifn1      =         p7
ibeg      =         p8
iwsize    =         p9
irandw    =         p10
ioverlap  =         p11
ifn2      =         p12
itmode    =         p13
irise     =         p14
idur      =         p3
idec      =         p16
ifn3      =         p17
icps      =         p18
irandw2   =         p19
icps2     =         p20
irise2    =         p21
idec2     =         p22

k5        linen     icps, 3, 4, .1
k6        linen     icps2, 3, 4, .1
k1        linen     iamp, irise, idur, idec
k2        oscil     k1, k5, ifn3
k3        oscil     1, k6, ifn3
k4        linen     iresmp, irise2, p3, idec2

a1        sndwarp   k2, itime, k4, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itmode
a2        sndwarp   k2, itime, k4, ifn1, ibeg, iwsize, irandw2, ioverlap, ifn2, itmode

aleft     =         a1*(k3)
aright    =         a2*(1-k3)

          outs      aleft, aright
          endin
</CsInstruments>
<CsScore>
; first fn is sine for sineburst
;  f  #  time  size  gen  filcod  skiptime  format  channel
f 1 0 8192 10 2 0 0 2 .3 .4 .1 .3 .2 .1 .1

;    f   #    time     size   gen      pna         stra    phsa    dcoa     pnb   strb  phsb  dcob
f 2 0 4096 19 20 400 0 30000 4 900000 0 50000

f 3 0 4096 10 1
f 4 0 32 19 .5 .5 270 .5

; function 1 defines playback via GEN01
f 5 0 65536 1 "perotin.aif" 0 4 1 3 4
; function 2 defines windoe shaping ramp
f 6 0 16384 9 .5 1 0
; function3 difens the oscil shit
f 7 0 4096 10 1
; ACHTUNG! dur of linen2(iresmp) must be dur of out(p3)

; for noisefilt
f 8 0 4096 10 1

; Function 1 uses the GEN10 subroutine to compute a sine wave
; Function 2 uses GEN01 for sampel playback
; F 1  0 4097 10     1  .06   .08 .07 .6 .7
f 9 0 4096 10 1 .06 .08 .07 .6 .7
f 11 0 4096 5 1 2 .3 .2 .3 .4 .2 .1

; Ftable 10 for alt on EPiano pad
f 10 0 16384 10 2 0 0 2 .3 .4 .1 .3 .2 .1 .1 .2 .1 .1

; FOR HP SNDWRP
f 11 0 65536 1 "perotin.aif" 0 4 1 3 4

;  inst         start    dur      revtim   ihiatn

i 3 0 45 2 0

;  inst  start  dur   amp  5time 6resamp  7fn1  8beg  9wsize  10randw  11overl  12fn2  13tmod  14rise  15dur     16dec  17ifn3   18cps     19randw2      20cps2 21irise2 22idec2

i 4 12   6 .179 20 .3   5 0 240789 9000 10 6 2 .2 3 .9 7 8 8000 4 .1 0
i 4 20   4 .    .  .    . . .      .    .  . . .  . .  . . .    . .  .
i 4 25.5 3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 27   5 .    .  .    . . .      .    .  . . .  . .  . . .    . .  .
i 4 30   3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 33   6 .    .  .5   . . .      .    .  . . .  . .  . . .    . .  .
i 4 36   3 .    20 .    . . 240789 9000 10 . 2 .2 3 .9 . . 8000 . .1 0
i 4 39   7 .    .  .475 . . .      .    .  . . .  . .  . . .    . .  .

; I4     53.3  7      .   20    .350     .   .   240789   10000  10      .   2   .2   3      .9       .   .         8000   1  .1   0
; I4     53.3  7      .   20    .450     .   .   240789   10000  10      .   2   .2   3      .9       .   .         8000   5  .1   0

; end section

; I4     50   6      .   20    .3      .   .   240789   9000  10      .   2   .2   3      .9       .   .         8000   3  .1   0

; instr7= rev2 for Epiano   rvt  dif

i 7 0 36 4 .5

; inst  start  dur   amp  5time 6resamp  7fn1  8beg  9wsize  10randw  11overl  12fn2  13tmod  14rise  15dur     16dec  17ifn3   18cps     19randw2      20cps2 21irise2 22idec2
</CsScore>
</CsoundSynthesizer>
