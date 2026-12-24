<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-akbari-drums.csd: The Minute Long Note
; David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0
gacmb     init      0

          instr     1             ; snare drum

; init

idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         p5
iatk      =         p6
irvbsnd   =         p7
icmbsnd   =         p8

; synth

kampenv   expseg    iatk, .5, .001
klfo      oscil     .5, .25, 1

asnare    oscil     kampenv, ifrq, 5

garvb     =         garvb+(asnare*irvbsnd)
gacmb     =         gacmb+(asnare*icmbsnd)
klfo      =         klfo+.5

          outs      (asnare*klfo)/32768, (asnare*(1-klfo))/32768

          endin

          instr     2             ; kick drum

; init

idur      =         p3
indx      =         p4
ivel      =         p5
irvbsnd   =         p6
icmbsnd   =         p7

; synth

kpenv     expon     60, 1, 40
kampenv   expseg    .001, .01, ivel, 1, .001

akick     foscil    kampenv, kpenv, 1, 4, indx, 1
alpf      butterlp  akick, 80

garvb     =         garvb+(akick*irvbsnd)
gacmb     =         gacmb+(akick*irvbsnd)

          outs      alpf/32768, alpf/32768

          endin

          instr     3             ; hi hat

; init

idur      =         p3
iamp      =         p4
ifrq      =         p5
idrum     =         p6
irvbsnd   =         p7
icmbsnd   =         p8
ipan      =         .5
ilforate  =         p9
iseed     =         p10
          if (idrum == 1) kgoto closed
          if (idrum == 2) kgoto open

; synth

closed:
kampenv   expseg    p4+5000, .2, .01
          kgoto contin

open:
kampenv   linseg    p4+5000, .2, .01
          kgoto contin

contin:
kamplfo   oscil     .5, ilforate, 1
kpan      oscil     .5, idur/4, 1
kamplfo   =         kamplfo+.5

ahhat     oscil     ((kampenv + ampdb(kamplfo))/2), ifrq, 5

afilt2    atone     ahhat, 8000
afilt1    atone     afilt2, 8000
kpan      =         kpan+.5

          outs      (afilt1+kpan)/32768, (afilt1+(1-kpan))/32768

garvb     =         garvb+(afilt1*irvbsnd)
gacmb     =         gacmb+(afilt1*icmbsnd)

          endin

          instr     4             ; pluck bass

; init

idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
irvbsnd   =         p6
icmbsnd   =         p7
ilforate  =         p8
iseed     =         p9
imeth     =         p10
          if (imeth == 0) kgoto lfo
          if (imeth == 1) kgoto random

; synth

lfo:
kindx     phasor    ilforate
kfrq      table     kindx*7, 6
          kgoto contin

random:
kindx     randh     int(7), ilforate, iseed
kfrq      table     abs(kindx), 6
          kgoto contin

contin:
klfo      oscil     .5, idur, 1
kndx2     randh     int(7), ilforate, iseed
kamp      table     abs(kndx2), 6
kampenv   linen     kamp, .1, idur, .01
knh       line      1, 2, 12

abass     foscil    iamp, ifrq, 1, 1, 1, 9

alpf      butterlp  abass, 800

garvb     =         garvb+(abass*irvbsnd)
gacmb     =         gacmb+(abass*icmbsnd)

klfo      =         klfo+.5
kenv      expon     .1, 1/idur, .6

          outs      ((alpf*klfo)*kenv)/32768, ((alpf*(1-klfo))*kenv)/32768

          endin

          instr     5             ; chords

; init

idur      =         p3
iamp      =         p4
ifrq      =         cpspch(p5)
ipan      =         .5
ilforate  =         p6
irvbsnd   =         p7
icmbsnd   =         p8

; synth

kpan      oscil     .5, ilforate, 1
kvib      oscil     .2, ilforate, 1
kenv      linen     iamp, idur/4, idur/2, .75

achord    oscil     kenv, ifrq, 8
achord2   oscil     kenv, ifrq + cpspch(kvib), 8
achord3   oscil     kenv, ifrq + cpspch(-1*kvib), 8

amix      =         achord+achord2+achord3

afilt     butterlp  amix, 1200
afilt2    butterhp  afilt, 250

kpan      =         kpan+.5

garvb     =         garvb+(afilt2*irvbsnd)
gacmb     =         gacmb+(afilt2*icmbsnd)

          outs      (afilt2*kpan)/32768, (afilt2*(1-kpan))/32768

          endin

          instr     6             ; wind storm

; init
; synth

          endin

          instr     10            ; fm bass

; init

idur      =         p3
iamp      =         p4
inote     =         cpspch(p5)
irvbsnd   =         p6
iatt      =         p7
irel      =         p8
ipan      =         p9

; synth

k1        line      2500, idur*.8, 1500
k3        line      6000, idur*.5, 500 ; res sweep
k2        linen     k3, .08, idur*.5, .5

a1        oscil     iamp*.2, inote*0.998-.12, 10
a2        oscil     iamp*.2, inote*1.002-.12, 1
a3        oscil     iamp*.2, inote*1.002-.12, 10
a4        oscil     iamp*.5, inote-.24, 1
a5        oscil     iamp, inote - cpspch(2), 1

amix      =         a1+a2+a3+a4+a5

a6        butterlp  amix, k2, 20  ; input, freq, Q
a8        butterlp  (a6), k2, 20
a9        butterhp  a8, 65
a10       butterhp  a9, 65
a11       butterlp  a10, 800

aenv      linen     a11, iatt, idur, irel

          outs      (aenv*ipan)/32768, (aenv*(1-ipan))/32768

garvb     =         garvb+(aenv)*irvbsnd

          endin

          instr     198           ; reverb bus

; init

idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
ipan      =         .5

; synth

arvb      nreverb   garvb, irvbtim, ihiatn

          outs      (arvb*ipan)/32768, (arvb*(1-ipan))/32768

garvb     =         0

          endin

          instr     199           ; comb filter bus

; init

idur      =         p3
itime     =         p4
iloop     =         p5
ityp      =         p6
ims       =         8
          if (ityp == 0) kgoto up
          if (ityp == .5) kgoto down
          if (ityp == 1) kgoto lin
          if (ityp == 2) kgoto ham

; synth

up:
kenv      expon     .01, idur, 1
          kgoto contin

down:
kenv      expon     1, idur, .01
          kgoto contin

lin:
kenv      linen     1, .01, idur, .01
          kgoto contin

ham:
kenv      oscil     1, idur, 4
          kgoto contin

contin:
adelfo    oscil     .5, .75, 1
acomb     comb      gacmb, itime, iloop, 0
adely     vdelay    acomb, adelfo+.5, ims

amix      =         acomb+adely

          outs      (amix*kenv)/32768, (amix*(-1*kenv))/32768

gacmb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw
f 3 0 16384 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 4 0 16384 11 1  ; Cosine
f 5 0 16384 21 6 1  ; Noise
f 6 0 8 -2 4.02 5.11 5.02 5.04 5.04 5.11 6.04 5.04

f 7 0 16384 20 2 1
f 8 0 16384 10 1 .5 .333333 .25 .2
f 9 0 16384 10 1 0 0.25 0.0625 0 0.125 0 0.03125  ; gnarly bass
f 10 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; pulse

; BASSIN 4
; PROG1 1.5 E7sus
; PROG2 1.5 A7sus
; PROG3 2 C7sus
; PROG4 2 D7sus
; PROG5 2 B7sus
; REALSNARE 8
; BACKBEAT 8
; KICKIT 4
; KICKIN 4
; HAT8S 4
; HAT16S 4

t 0 93

b 0
i 10 0   .5 9500 6.04 .01 .02 .01 .5
i 10 +   1  .    7.02 .   .   .   .
i 10 +   .5 .    7.01 .   .   .   .
i 10 3.5 .5 .    6.09 .   .   .   .
i 10 4.5 .5 .    6.11 .   .   .   .
s

t 0 96
b 0
i 198 0    32  3.75  0
i 10  0    .5  9500  6.04  .01   .02 .01 .5
i 10  +    1   .     7.02  .     .   .   .
i 10  +    .5  .     7.01  .     .   .   .
i 10  3.5  .5  .     6.09  .     .   .   .
i 10  4.5  .5  .     6.11  .     .   .   .
i 2   0    .5  1     15000 0     0
i .   .5   .25 .     .     .     .
i .   .75  .   .     .     .     .
i .   1.5  .5  .     .     .     .
i .   2.5  .   .     .     .     .
i .   3    .25 .     .     .     .
i .   3.25 .5  .     .     .     .
i .   3.75 .25 .     .     .     .
i 4   0    .75 10000 4.11  0     0   2   .1  0
i .   .75  .25 .     5.02  .     .   .   <   .
i .   2.5  .25 7500  .     .     .   .   .   .
i .   2.75 .   10000 5.04  .     .   .   .   .
i .   3    .25 .     4.04  .     .   .   .   .
i .   3.25 .5  .     4.11  .     .   .   .   .
i .   3.75 .25 .     5.04  .     .   .   .9  .
i 3   0    .5  20000 1289  1     0   0   .25 0
i .   +    .   .     .     .     .   .   .   .
i .   .    .   .     .     2     .   .   .   .
i .   .    .   .     .     1     .   .   .   .
i .   .    .   .     .     .     .   .   .   .
i .   .    .   .     .     .     .   .   .   .
i .   .    .   .     .     2     .   .   .   .
i .   .    .   .     .     1     .   .   .   .
i 1   1.5  1   78    1289  15000 0   0
i 1   4    .   .     .     ~     .   .
i 1   6    .   .     .     .     .   .
i 1   8    .   .     .     16000 .   .
b 4
i 2 0    .75 1     15000 0     0
i . .75  .25 .     .     .     .
i . 2.5  .5  .     .     .     .
i . 3    .25 .     .     .     .
i . 3.25 .5  .     .     .     .
i . 3.75 .25 .     .     .     .
i 4 0    .75 10000 4.11  0     0 2 .1  0
i . .75  .25 .     5.02  .     . . <   .
i . 2.5  .25 7500  .     .     . . .   .
i . 2.75 .   10000 5.04  .     . . .   .
i . 3    .25 .     4.04  .     . . .   .
i . 3.25 .5  .     4.11  .     . . .   .
i . 3.75 .25 .     5.04  .     . . .9  .
i 3 0    .5  20000 1289  1     0 0 .25 0
i . +    .   .     .     .     . . .   .
i . .    .   .     .     2     . . .   .
i . .    .   .     .     1     . . .   .
i . .    .   .     .     .     . . .   .
i . .    .   .     .     .     . . .   .
i . .    .   .     .     2     . . .   .
i . .    .   .     .     1     . . .   .
i 1 2    1   78    1289  15000 0 0
i 1 3.5  .   .     .     ~     . .
i 1 6    .   .     .     .     . .
i 1 8    .   .     .     16000 . .
b 8
i 10 0    .5  9500  6.04  .01   .02 .01 .5
i 10 +    1   .     7.02  .     .   .   .
i 10 +    .5  .     7.01  .     .   .   .
i 10 3.5  .5  .     6.09  .     .   .   .
i 10 4.5  .5  .     6.11  .     .   .   .
i 5  0    1.5 1000  8.04  .5    .7  0
i .  .    .   .     8.09  .     .   .
i .  .    .   .     9.01  .     .   .
i .  .    .   .     9.02  .     .   .
i .  .    .   .     9.06  .     .   .
i 4  0    .75 10000 4.11  0     0   2   .1  0
i .  .75  .25 .     5.02  .     .   .   <   .
i .  2.5  .25 7500  .     .     .   .   .   .
i .  2.75 .   10000 5.04  .     .   .   .   .
i .  3    .25 .     4.04  .     .   .   .   .
i .  3.25 .5  .     4.11  .     .   .   .   .
i .  3.75 .25 .     5.04  .     .   .   .9  .
i 2  0    .5  1     15000 0     0
i .  .5   .25 .     .     .     .
i .  .75  .   .     .     .     .
i .  1.5  .5  .     .     .     .
i .  2.5  .   .     .     .     .
i .  3    .25 .     .     .     .
i .  3.25 .5  .     .     .     .
i .  3.75 .25 .     .     .     .
i 3  0    .5  20000 1289  1     0   0   .25 0
i .  +    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i 1  2    1   78    1289  15000 0   0
i 1  3.5  .   .     .     ~     .   .
i 1  6    .   .     .     .     .   .
i 1  8    .   .     .     16000 .   .
b 12
i 3 0 .25 20000 1289 1 0 0 .25 0
i . + .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
b 13
i 3 0 .25 20000 1289 1 0 0 .25 0
i . + .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    2 . . .   .
i . . .   .     .    1 . . .   .
i . . .   .     .    . . . .   .
b 16
i 10 0    .5  9500  6     .01   .02 .01 .5
i 10 +    1   .     6.10  .     .   .   .
i 10 +    .5  .     6.9   .     .   .   .
i 10 3.5  .5  .     6.05  .     .   .   .
i 10 4.5  .5  .     6.07  .     .   .   .
i 4  0    .75 10000 4.11  0     0   2   .1  0
i .  .75  .25 .     5.02  .     .   .   <   .
i .  2.5  .25 7500  .     .     .   .   .   .
i .  2.75 .   10000 5.04  .     .   .   .   .
i .  3    .25 .     4.04  .     .   .   .   .
i .  3.25 .5  .     4.11  .     .   .   .   .
i .  3.75 .25 .     5.04  .     .   .   .9  .
i 2  0    .75 1     15000 0     0
i .  .75  .25 .     .     .     .
i .  2.5  .5  .     .     .     .
i .  3    .25 .     .     .     .
i .  3.25 .5  .     .     .     .
i .  3.75 .25 .     .     .     .
i 1  1.5  1   78    1289  15000 0   0
i 1  4    .   .     .     ~     .   .
i 1  6    .   .     .     .     .   .
i 1  8    .   .     .     16000 .   .
i 3  0    .5  20000 1289  1     0   0   .25 0
i .  +    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     .     .   .   .   .
i .  .    .   .     .     2     .   .   .   .
i .  .    .   .     .     1     .   .   .   .
i 5  0    2   1000  8     .25   .7  0
i .  .    .   .     8.05  .     .   .
i .  .    .   .     8.09  .     .   .
i .  .    .   .     8.10  .     .   .
i .  .    .   .     9.02  .     .   .
b 20
i 4 0    .75 10000 4.11  0 0 2 .1  0
i . .75  .25 .     5.02  . . . <   .
i . 2.5  .25 7500  .     . . . .   .
i . 2.75 .   10000 5.04  . . . .   .
i . 3    .25 .     4.04  . . . .   .
i . 3.25 .5  .     4.11  . . . .   .
i . 3.75 .25 .     5.04  . . . .9  .
i 2 0    .5  1     15000 0 0
i . .5   .25 .     .     . .
i . .75  .   .     .     . .
i . 1.5  .5  .     .     . .
i . 2.5  .   .     .     . .
i . 3    .25 .     .     . .
i . 3.25 .5  .     .     . .
i . 3.75 .25 .     .     . .
i 3 0    .25 20000 1289  1 0 0 .25 0
i . +    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     2 . . .   .
i . .    .   .     .     1 . . .   .
i . .    .   .     .     . . . .   .
b 24
i 4 0    .75 10000 4.11  0     0   2 .1  0
i . .75  .25 .     5.02  .     .   . <   .
i . 2.5  .25 7500  .     .     .   . .   .
i . 2.75 .   10000 5.04  .     .   . .   .
i . 3    .25 .     4.04  .     .   . .   .
i . 3.25 .5  .     4.11  .     .   . .   .
i . 3.75 .25 .     5.04  .     .   . .9  .
i 2 0    .75 1     15000 0     0
i . .75  .25 .     .     .     .
i . 2.5  .5  .     .     .     .
i . 3    .25 .     .     .     .
i . 3.25 .5  .     .     .     .
i . 3.75 .25 .     .     .     .
i 3 0    .5  20000 1289  1     0   0 .25 0
i . +    .   .     .     .     .   . .   .
i . .    .   .     .     2     .   . .   .
i . .    .   .     .     1     .   . .   .
i . .    .   .     .     .     .   . .   .
i . .    .   .     .     .     .   . .   .
i . .    .   .     .     2     .   . .   .
i . .    .   .     .     1     .   . .   .
i 1 2    1   78    1289  15000 0   0
i 1 3.5  .   .     .     ~     .   .
i 1 6    .   .     .     .     .   .
i 1 8    .   .     .     16000 .   .
i 5 0    2   1000  8.02  .25   .75 0
i . .    .   .     8.07  .     .   .
i . .    .   .     8.11  .     .   .
i . .    .   .     9     .     .   .
i . .    .   .     9.04  .     .   .
b 26
i 10 0   3.5 0    0    .01 .02 .01 .5
i 10 3.5 .5  9500 6.07 .01 .02 .01 .5
i 10 4   .25 .    7    .   .   .   .
i 10 +   .   .    6    .   .   .   .
i 10 4.5 .5  .    5.10 .   .   .   .
b 28
i 3 0 .25 20000 1289 1   0   0 .25 0
i . + .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i 3 0 .25 20000 1289 1   0   0 .25 0
i . + .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    2   .   . .   .
i . . .   .     .    1   .   . .   .
i . . .   .     .    .   .   . .   .
i 5 0 1.5 1000  7.09 .75 .75 0
i . . .   .     8.02 .   .   .
i . . .   .     8.04 .   .   .
i . . .   .     8.06 .   .   .
i . . .   .     8.07 .   .   .
i . . .   .     8.11 .   .   .
b 29.5
i 5 0 2 1000 8    .25 .7 0
i . . . .    8.05 .   .  .
i . . . .    8.09 .   .  .
i . . . .    8.10 .   .  .
i . . . .    9.02 .   .  .
e
</CsScore>
</CsoundSynthesizer>
