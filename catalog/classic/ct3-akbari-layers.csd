<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-layers.csd: Chapter 1, Altered: Two Samples Crossfade
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; |
; Dave Akbari   0242640   SB-3376  |
; |
; 09/30/2004     |
; |
; |
; |
; Inspired by "Exercises for Etude 4"   |
; |
; Instrument 121 with delayed vibrato   |
; and personalized samples.   |
; |
; |

          instr     121

idur      =         p3

iamp      =         p4

ifrq      =         cpspch(p5)

ienvfun   =         p6

iwav1     =         p7

iwav1gn   =         p8

iwav2     =         p9

iwav2gn   =         p10

ifn2      =         p11

; klfo   oscil iamp, (idur*2), 1

; kdly   oscil iamp*kenv, klfo, ifn2

; klin  linen  iamp, idur*.75, (1/idur), idur*.25

kenv      oscil     iamp, (1/idur), ienvfun

; vvv DELAYED VIBRATO ALGORITHM

kshp      oscil     5, 1/idur, ifn2                             ; shape of the delay

klfo      oscil     kshp, idur/2, 1                             ; lfo, amp scaled by delay shape

; ^^^ DELAYED VIBRATO ALGORITHM

awav1     loscil    iamp, ifrq+(klfo), iwav1

awav2     loscil    iamp, ifrq-(klfo), iwav1

          outs      ((awav1)*(kenv))*3.4, ((awav2)*(kenv))*3.4  ; stereo for distinction of vibrato

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062

f 5 0 0 1 "loop.wav" 0 4 0

f 8 0 1024 5 .01 32 1 288 .8 512 .7 192 .01

f 9 0 513 5 .001 128 .8 128 .6 256 1

f 10 0 513 5 .01 64 1 64 .5 64 .99 64 .6 64 .98 64 .7 64 .97 32 .8 32 1

f 11 0 0 -1 "loop.wav" 0 4 0

f 12 0 0 -1 "loop.wav" 0 4 0

f 13 0 0 -1 "loop.wav" 0 4 0

f 14 0 0 -1 "loop.wav" 0 4 0

f 15 0 512 5 1 64 .7 136 .65 312 .001

f 16 0 513 7 0 256 1 256 0

f 17 0 513 7 0 10 1 246 1 10 0 246 0

f 18 0 513 7 0 10 1 502 0

f 19 0 8192 11 1

f 20 0 1024 5 .01 24 .8 1000 .01

f 21 0 1024 7 0 10 1 1000 1 14 0

f 22 0 1024 7 0 128 1 128 .6 512 .6 256 0

f 23 0 1024 5 .01 256 1 192 .5 256 .5 64 .01

f 24 0 1024 19 .5 .5 270 .5

t 0 50

; ins  strt dur  amp frq   envfun  wv1 wv1gn wv2 wv2gn  ifn2

i 121 0 5 .5 8.02 22 11 1 12 1 24
i 121 . 4 .  8.07 .  .  . .  . .
i 121 . 3 .  8.11 .  .  . .  . .
i 121 . 2 .  9    .  .  . .  . .
i 121 . 1 .  9.04 .  .  . .  . .

i 121 5 5 . 7.10 22 . . . . .
i 121 . 4 . 8.03 .  . . . . .
i 121 . 3 . 8.07 .  . . . . .
i 121 . 2 . 8.08 .  . . . . .
i 121 . 1 . 9    .  . . . . .

i 121 10 5 . 8    22 . . . . .
i 121 .  4 . 8.05 .  . . . . .
i 121 .  3 . 8.09 .  . . . . .
i 121 .  2 . 8.10 .  . . . . .
i 121 .  1 . 9.02 .  . . . . .

i 121 15 5 . 8.02 22 11 1 12 1 .
i 121 .  4 . 8.07 .  .  . .  . .
i 121 .  3 . 8.11 .  .  . .  . .
i 121 .  2 . 9    .  .  . .  . .
i 121 .  1 . 9.04 .  .  . .  . .

i 121 20 5 . 7.10 22 . . . . .
i 121 .  4 . 8.03 .  . . . . .
i 121 .  3 . 8.07 .  . . . . .
i 121 .  2 . 8.08 .  . . . . .
i 121 .  1 . 9    .  . . . . .

i 121 25 5 . 8    22 . . . . .
i 121 .  4 . 8.05 .  . . . . .
i 121 .  3 . 8.09 .  . . . . .
i 121 .  2 . 8.10 .  . . . . .
i 121 .  1 . 9.02 .  . . . . .

e
</CsScore>
</CsoundSynthesizer>
