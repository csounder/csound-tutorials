<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-nuclear.csd: Nuclear Energy, Our Misunderstood Friend
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; NUCLEAR ENERGY - OUR "MISUNDERSTOOD" FRIEND     (MAY 6, 1998)
; COMPOSED BY  JACOB JOAQUIN
; e-mail

gidrum    =         .4
ga100     init      0
ga101     init      0
ga102     init      0
ga103     init      0
          instr     1999  ; the end
          event_i   "e", 0, 36
          endin

          instr     1
idur      =         p3
ipch      =         p4
iamp      =         p5
ifn       =         p6
ipat      =         p7
iacc      =         p8
ienv      =         p9
ifilter   =         p10
ipan      =         p11
iwet      =         p12

it        =         16 / idur

kosc      oscil1    0, 1, idur, ipat
kosc      =         cpspch((ipch-2) + .24 + (kosc * .01))

kosc2     oscil1    0, 1, idur, iacc
kosc2     =         iamp * (kosc2)

kosc3     oscil     1, it, ienv

aosc      oscil     kosc2, kosc, ifn, -1
aosc2     oscil     kosc2, kosc * .004, ifn, -1
aosc3     oscil     kosc2, kosc * .996, ifn, -1

asig      =         (aosc+aosc2+aosc3)*.333*kosc3

kosc5     oscil     .9, it, ifilter
kosc5     =         kosc5 + .1

asig      butterlp  asig * kosc5, 5000

knin      oscil1    0, 1, idur, ipan
aleft     =         asig * (sqrt(1 - knin))
aright    =         asig * (sqrt(knin))
          outs      aleft/32768, aright/32768
ga100     =         (ga100 + asig) * iwet
          endin

          instr     2
idur      =         p3
ipch      =         cpspch(p4)
iamp      =         p5
ipan      =         p6

kenv      linseg    1, .01, iamp, idur - .01, 1
aosc      oscil     kenv, 440, 4

kenv      expon     2, idur, .01
aosc2     butterbp  aosc, ipch, ipch * kenv
aosc2     butterbp  aosc2, ipch, ipch * kenv

aosc      balance   aosc2, aosc
aosc      =         aosc * .5

aleft     =         aosc * (sqrt(1-ipan))
aright    =         aosc * (sqrt(ipan))
          outs      aleft/32768, aright/32768
ga101     =         ga101 + aosc
          endin

          instr     3
idur      =         p3
ipch      =         cpspch(p4)
iamp      =         p5
ipan      =         p6

kenv      linseg    0, .01, iamp, idur - .02, iamp * .5, .01, 0

kenv2     expon     19, idur, 1
kenv2     =         kenv2 - 1

afm       foscil    kenv, ipch, 1, .5, kenv2, 1

aleft     =         afm * (sqrt(1-ipan))
aright    =         afm * (sqrt(ipan))
          outs      aleft/32768, aright/32768
ga102     =         ga102 + afm
          endin

          instr     4
idur      =         p3
ipch      =         cpspch(p4)
ipch2     =         cpspch(p5)
iamp      =         p6
iamp2     =         p7
ires      =         p8

ifn       =         4

kenv2     expon     ipch, idur, ipch2
kenv3     line      iamp, idur, iamp2

aosc      oscil     kenv3, 440, ifn
abp       butterbp  aosc, kenv2, kenv2 * ires
abp       butterbp  abp, kenv2, kenv2 * ires

aosc      balance   abp, aosc

kenv      linseg    0, idur * .125, 1, idur * .875, 0
aosc      =         aosc * kenv

          outs      aosc/32768, aosc/32768
          endin

          instr     5
idur      =         p3
ipch      =         cpspch(p4)
ipch2     =         cpspch(p5)
iamp      =         p6 + 1
iamp2     =         p7 + 1
iport     =         p8

kenv      expseg    ipch2, iport, ipch, idur - iport, ipch
kenv2     expseg    iamp, idur * .25, iamp2, idur * .75, iamp2
kenv2     =         kenv2 - 1

kosc      oscil     .5, 6, 1, -1
kosc      =         kosc + .5

afm       foscili   kenv2, kenv, 1, .5, 2 + kosc, 1, -1
afm2      foscili   kenv2, kenv * .004, 1, .5, 2 + kosc, 1, -1
afm3      foscili   kenv2, kenv * .996, 1, .5, 2 + kosc, 1, -1

amix      =         (afm + afm2 + afm3) * .333
ga103     =         ga103 + amix
          endin

          instr     6
isnd      =         p4
ilvl      =         p5

asig      soundin   isnd
asig      =         asig*32768
asig      =         asig * ilvl * gidrum
          outs      asig/32768, asig/32768
          endin

          instr     100
idur      =         p3
iwet      =         p4
idecay1   =         p5
idecay2   =         p6

asig      =         ga100 * iwet

aleft     reverb2   asig, idecay1, .5
aright    reverb    asig, idecay2

          outs      aleft/32768, aright/32768
ga100     =         0
          endin

          instr     101
idur      =         p3
iwet      =         p4
idecay1   =         p5
idecay2   =         p6
idelay    =         p7

asig      =         ga101 * iwet

aleft     reverb2   asig, idecay1, .5
aright    reverb    asig, idecay2

aright    delay     aright, idelay

          outs      aleft/32768, aright/32768
ga101     =         0
          endin

          instr     102
idur      =         p3
iwet      =         p4
idecay    =         p5
idecay2   =         p6
idelay    =         p7
idelay2   =         p8

asig      =         ga102 * iwet

aleft     reverb    asig, idecay
aright    reverb2   asig, idecay2, .5

aleft     delay     aleft, idelay
aright    delay     aright, idelay2

          outs      aleft/32768, aright/32768
ga102     =         0
          endin

          instr     103
asig      =         ga103
asig2     delay     asig, .05

          outs      asig/32768, asig2/32768
ga103     =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
; Nuclear energy - our "misunderstood" friend (may 6, 1998)

;     COMPOSED BY  JACOB JOAQUIN

; e-mail

f 1 0 8192 10 1

f 2 0 8192 7 -1 8192 1

f 3 0 8192 7 1 4096 1 0 -1 4096 -1

f 4 0 8192 21 1

; Pan

f 20 0 16 -2 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5 .5

f 21 0 16 -2 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1 0

f 22 0 16 -2 .5 .6 .4 .7 .3 .8 .2 .9 .1 .8 .2 .7 .3 .6 .4 .5

f 23 0 16 -2 0 .25 .5 .75 1 .75 .5 .25 0 .25 .5 .75 1 .75 .5 .25

; ENVELOPES

f 50 0 256 7 1 256 1

f 51 0 256 7 0 128 1 128 0

f 52 0 256 7 0 256 1

f 53 0 256 7 1 200 1 56 0

f 54 0 256 7 0 16 1 240 0

f 55 0 256 7 0 10 1 190 1 56 0

f 56 0 256 5 .01 10 1 246 .01

; ACCENT TABLES

f 80 0 16 -2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

f 81 0 16 -2 2 1 1 2 1 2 1 1 2 1 1 2 1 1 2 1

f 82 0 16 -2 2 1 2 1 2 1 1 2 1 1 2 1 1 2 2 2

f 83 0 16 -2 2 1 1 2 1 2 1 1 1 2 1 2 1 1 2 1

f 84 0 16 -2 2 1 2 1 1 2 1 2 1 1 2 1 1 2 1 1

f 85 0 16 -2 1 2 1 2 1 1 2 1 1 2 1 1 2 1 2 1

f 86 0 16 -2 2 1 1 2 1 1 2 1 2 1 2 1 1 2 1 2

; PATTERN TABLES

f 100 0 16 -2 12 0 13 12 0 10 0 4 5 0 10 4 0 0 -2 10

f 101 0 16 -2 12 0 10 12 0 13 0 5 4 0 4 10 0 0 -2 13

f 102 0 16 -2 12 0 13 10 0 12 0 10 5 0 4 5 0 0 -2 0

f 103 0 16 -2 12 0 10 -2 0 4 0 10 5 0 4 19 0 0 10 13

t 0 90

i 100 0 30 .05 1.5 1.7

i 101 0 30 .2 2.1 2 .25

i 102 0 30 .3 2 2.2 .15 .175

i 103 0 30

Dur Root Amp Shape Pat Acc Env Filter Pan Wet

; 1   2    3    4    5    6    7    8    9    10   11   12

i 1 0 4 6.04 15000 2 100 81 50 56 20 1

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 . 2 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 10000 2 100 . . 55 22 .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 . 2 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 15000 2 102 . . 56 20 .

i 2 32 1 9.00 8000 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 56 1 9.00 . 0

i 2 + . 10.00 . 1

i 2 60 1 9.00 . 0

i 2 + . 10.00 . 1

i 2 64 8 9.00 5000 .8

i 3 16 4 6.04 4000 .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 5 16 .5 9.16 9.12 5000 5000 .02

i 5 + .25 9.17 pp4 pp7 . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.14 . . . .

i 5 + .25 9.08 . . . .

i 5 + .5 9.09 . . . .

i 5 + .25 9.14 . . . .

i 5 + .75 9.08 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.17 . . . .

i 5 + .25 9.09 . . . .

i 5 + .75 9.08 . . . .

i 5 + .75 9.14 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.17 . . . .

i 5 24 .5 9.16 9.12 5000 5000 .01

i 5 + .25 9.17 pp4 pp7 . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.14 . . . .

i 5 + .25 9.08 . . . .

i 5 + .5 9.09 . . . .

i 5 + .25 9.14 . . . .

i 5 + .75 9.08 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.17 . . . .

i 5 + .25 9.09 . . . .

i 5 + .75 9.08 . . . .

i 5 + .75 9.14 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.17 . . . .

i 5 64 4 9.04 9.04 0 5000 .1

i 6 32 1 1 1  ; Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 33 2 2 1.2  ; Snare

i 6 + . . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 32.5 1 3 1.3  ; Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 32 1 4 .8  ; Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 40 1 1 1  ; Kick

i 6 + .75 . .

i 6 + .25 . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 + 1 . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 41 2 2 1.2  ; Snare

i 6 + .5 . .

i 6 + 1.5 . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 40.5 1 3 1.3  ; Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 40 1 4 .8  ; Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 48 1 1 1  ; Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 49 2 2 1.2  ; Snare

i 6 + . . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 48.5 1 3 1.3  ; Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 48 1 4 .8  ; Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 56 1 1 1  ; Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 57 2 2 1.2  ; Snare

i 6 + .5 . .

i 6 + 1.5 . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 56.5 1 3 1.3  ; Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 56 1 4 .8  ; Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 64 1 1 1  ; Kick

i 6 + .75 . .

i 6 + .25 . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 65 2 2 1.2  ; Snare

i 6 64.5 1 3 1.3  ; Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 64 1 4 .8  ; Closed Hi-Hat

i 6 + . . .

i 6 + . . .
</CsScore>
</CsoundSynthesizer>
