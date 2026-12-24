<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bgsu-part4.csd: The Edge of the Earth, Part IV
; Adam Zygmunt. From The Csound Catalog: Bowling Green State University, students of Burton Beerman. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE EDGE OF THE EARTH, PART IV
; COPYRIGHT 1998 ADAM ZYGMUNT
; PART4.ORC CSOUND ORCHESTRA FILE
; NOTE: SOME VERSIONS OF CSOUND CANNOT USE THE ^ OPERATOR.
; FOR THESE VERSIONS, CHANGE THE IOCT=2^P6 LINES TO IOCT IPOW 2, P6

          instr     1
ibase     =         cpspch(1.0)*(8+p7)/8
ioct      =         2^p6
ipitch    =         ibase*ioct*(8+p5)/8
iamp      =         ampdb(p4)

a1        oscil     iamp, ipitch, p10
kenv      linen     1, p3*p8, p3, p3*p9
          outs      (a1*kenv)/32768, (a1*kenv)/32768
          endin

          instr     3
ibase     =         cpspch(1.0)*(8+p7)/8
ioct      =         2^p6
ipitch    =         ibase*ioct*(8+p5)/8
iamp      =         ampdb(p4)
ipan      =         (octcps(ipitch)-4)/9

kenv      linen     1, .005, p3, p3-.005
a1        wgpluck2  .3, iamp*kenv, ipitch, .2, .3-(p6-6)*.12
          outs      (a1*ipan)/32768, (a1*(1-ipan))/32768
          endin
</CsInstruments>
<CsScore>
; THE EDGE OF THE EARTH, PART IV
; COPYRIGHT 1998 ADAM ZYGMUNT
; PART4.SCO CSOUND SCORE FILE

f 1 0 8192 10 1
f 2 0 8192 10 50 10 30 20 10 5
f 3 0 8192 10 5 0 0 0 2 0 1
f 4 0 8192 10 4 1

i 1 5.253  10.592 70 2 9 0 .1 .3 1
i 1 15.522 29.210 70 1 5 0 .1 .3 2
i 1 16.388 12.763 70 1 8 0 .1 .3 1
i 1 20.514 15.425 70 0 7 0 .1 .3 1
i 1 22.260 33.971 70 4 6 0 .1 .3 3
i 1 24.111 30.562 70 7 6 0 .1 .3 1
i 1 25.138 12.187 70 0 8 0 .1 .3 1
i 1 29.358 15.567 70 0 7 0 .1 .3 2
i 1 30.675 31.993 70 1 5 0 .1 .3 1
i 1 31.485 29.942 70 2 5 0 .1 .3 1
i 1 31.891 15.702 70 4 7 0 .1 .3 1
i 1 34.958 13.475 70 1 8 0 .1 .3 1
i 1 35.306 15.932 70 0 4 0 .1 .3 3
i 1 36.626 10.261 70 7 6 0 .1 .3 1
i 1 39.064 20.029 70 4 8 0 .1 .3 4
i 1 41.230 10.020 70 6 4 0 .1 .3 3
s
i 1 0    15 70 2 9 4 .1  .3 1
i 1 4    25 78 1 5 . .   .  4
i 1 4.5  6  70 0 7 . .   .
i 1 7    30 78 0 4 . .   .  3
i 1 9    17 70 4 6 . .05 .6 2
i 1 14.2 12 68 0 9 . .2  .7 1
i 1 14.7 20 66 1 9 . .   .  .
i 1 16   7  64 7 7 . .1  .3 3
i 1 25   10 65 6 6 . .   .  4
i 1 28.7 10 63 4 8 . .   .  1
i 1 29   9  64 1 7 . .4  .4 4
s
i 1 0 3 0 1 9 2 0 0 1
s

i 1 0    15   65 2 9  2 .1 .3 1
i 1 3    20   63 1 10 . .  .  3
i 1 7    15   63 7 10 . .  .  2
i 1 8.3  10   58 6 9  . .  .  1
i 1 11.5 15   62 4 11 . .  .  1
i 1 11.8 30   57 4 10 . .  .  3
i 1 13.1 8    62 2 9  . .  .  4
i 1 13.3 7    62 1 9  . .  .  1
i 1 21   10   62 6 10 . .  .  2
i 1 21.7 20   64 4 9  . .  .  4
i 1 26   20   65 0 9  . .  .  3
i 1 32   20   57 7 9  . .  .  1
i 1 41   10   53 2 11 . .  .  4
i 1 44   18   53 1 11 . .  .  1
i 1 50   18   52 0 12 . .  .  3
i 1 58   13   50 7 12 . .  .  1
i 1 59   12   49 1 12 . .  .  1
i 1 60.5 10.5 48 2 12 . .  .  1
i 1 62   5    8  4 12 . .  .  1
i 1 62.5 7.5  46 6 12 . .  .  1
s

i 1 0    30 70 0 5 1 .1 .3 2
i 1 1    35 78 0 4 . .  .  1
i 3 4    4  63 2 8 1
i 3 6    7  75 1 6 .
i 3 6.2  10 78 1 7 .
i 3 9    4  63 0 8 .
i 3 9.5  7  75 7 6 .
i 3 14   15 78 4 6 .
i 1 17.8 10 61 2 7 1 .3 .4 3
i 1 19.3 15 58 1 9 . .  .  4
i 3 29   10 73 1 7 1
i 3 35.7 7  70 1 6 .
e
</CsScore>
</CsoundSynthesizer>
