<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-akbari-138-drum-simple.csd: Drums and an FM Lead
; David Akbari. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     101
ilevel    =         1
idrum     =         p6
ipan      =         .5
ispc      =         p7
irvbsend  =         0
; idelsend = .2
          if (idrum == 1) kgoto kick
          if (idrum == 2) kgoto snare
          if (idrum == 3) kgoto hihat

kick:
kpenv     linseg    60, 1, 40
kampenv   expseg    .001, .01, p4, 1, .001
a1        foscil    kampenv, kpenv, 1, 4, p5, 1
          kgoto contin

snare:
kampenv   expseg    p4, .5, .001
; a1 pluck kampenv, 1, p5, 2, 3, .5
a1        oscil     kampenv, p5, 2
          kgoto contin

hihat:
kampenv   linseg    p4+5000, .2, 0
asig      oscil     kampenv, p5, 2
afilt2    atone     asig, 8000
afilt1    atone     afilt2, 8000
a1        =         afilt2
          kgoto contin

contin:
a1        =         a1 * ilevel+ipan
a2        =         a1 * ilevel-ipan
          outs      (a1*(ipan))/32768, (a2*(1-ipan))/32768
garvb     =         garvb+a1 * irvbsend
; gadelay = gadelay + a1 * idelsend
          endin

          instr     138  ; sweeping fm with vibrato & discrete pan

idur      =         p3

iamp      =         ampdb(p4)

ifrq      =         cpspch(p5)

ifc       =         p6

ifm       =         p7

iatk      =         p8

irel      =         p9

indx1     =         p10

indx2     =         p11

indxtim   =         p12

ilfodep   =         p13

ilfofrq   =         p14

ipan      =         p15

irvbsnd   =         p16

kampenv   expseg    .01, iatk, iamp, idur/9, iamp*.6, idur-(iatk+irel+idur/9), iamp*.7, irel, .01

klfo      oscil     ilfodep, ilfofrq, 1

kindex    expon     indx1, indxtim, indx2

asig      foscil    kampenv, ifrq+klfo, ifc, ifm, kindex, 1

          outs      (asig*ipan)/32768, (asig*(1-ipan))/32768

garvb     =         garvb+(asig*irvbsnd)

          endin

          instr     199

idur      =         p3

irvbtim   =         p4

ihiatn    =         p5

arvb      nreverb   garvb, irvbtim, ihiatn

          outs      arvb/32768, arvb/32768

garvb     =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 16384 21 6 1  ; Noise
f 3 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw

t 0 96

; st dur rvbtim hfroll

i 199 0 30 1.3 .1

;  st dr  amp frq  fc fm atk rel ndx1  ndx2  ndxtim   lfodep lfofrq pan rvbsnd

i 138 0 2 80 5.09 1 2 .01 .2 20 4 .5 7 5 1 .1

; I 138 2 2 80 .  2 1 .  .  10  1  .8  .  6  0 .2

; I 138 5 1 80 .  1 2 .  .1 30  .  .01  9  4  1 .1

; i 138 + 1 79 . 2 1 . . < < < < < < <

; i 138 + 1 78 . 1 3 . . . . . . . . .

; i 138 + 1 77 . 3 1 . . . . . . . . .

b 0

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 + 1 72 5.09 1 6 . . . . . . . . .

b 6

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 + 1 72 5.09 1 6 . . . . . . . . .

b 12

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 13

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 18

i 138 + .5 76 5.09 1 4 . . . . . . . . .

i 138 + 1 75 6 4 1 . . . . . . . . .

i 138 + .5 74 5.04 1 5 . . . . . . . . .

i 138 + 1 73 5.07 5 1 . . . . . . . . .

i 138 + .5 72 5.04 1 6 . . . . . . . . .

i 138 + 1 71 5.09 6 1 . . 10 3 .2 4 10 0 .04

i 138 + .5 71 5.04 6 1 . . < < < < < < <

i 138 +    1   72    5.09 1 6 . . . . . . . . .
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .

b 19
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 23
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 24
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .

b 28
i 101 0    .75 15000 0    1 0
i .   .75  .25 15000 .    . .
i .   2.5  .5  15000 .    . .
i .   3.5  .   .     .    . .
i 101 0    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 2    1   20000 1289 2 .
i 101 3.25 .   .     .    . .
b 29
i 101 1    .75 15000 0    1 1
i .   1.75 .25 15000 .    . .
i .   3.5  .5  15000 .    . .
i .   4.5  .   .     .    . .
i 101 1    .5  5000  1289 3 .
i .   +    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i .   .    .   .     .    . .
i 101 3    1   20000 1289 2 .
i 101 4.25 .   .     .    . .
</CsScore>
</CsoundSynthesizer>
