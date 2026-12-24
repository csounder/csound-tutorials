<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-mover.csd: Sound Mover, Reverb Mover
; Altin. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbl    init      0
garvbr    init      0
garvbrm   init      0
galeft    init      0
garight   init      0
galeft2   init      0
garight2  init      0
; MOVERS
          instr     1                               ; SOUND MOVER
idur      =         p3
itab      =         p6
idiststrt =         p4
idiststop =         p5

apan      oscil     1, 1/idur, itab
galeft    =         sqrt(apan)
garight   =         sqrt(1-apan)
gkdist    line      idiststrt, idur, idiststop
          endin

          instr     2                               ; REVERB MOVER
idur      =         p3
itab      =         p4

apan      oscil     1, idur, itab
galeft2   =         sqrt(apan)
garight2  =         sqrt(1-apan)

          endin

; SOUND SOURCES
          instr     10
iamp      =         p4
ifreq     =         p5
itab      =         p6
irvbgain  =         p7
irmgain   =         p8

asig      loscil    iamp, ifreq, itab, 440, 1, 20, 88000 ; LOOPING OSCIL !!BE SURE TO CHECK THE SS DIR!!

garvbrm   =         garvbrm   + asig * irmgain      ; SEND OUTPUT TO THE GLOBAL ROOM REVERB.
adummy    delayr    4                               ; DELAY LINE FOR DOPPLER

aecho     deltapi   gkdist/250
          delayw    asig

kdist     =         1/(gkdist * gkdist)
kctrl     =         96000/(gkdist*gkdist+4)         ; CUTOFF FREQ FOR THE DISTANCE
afilt     tone      aecho, kctrl                    ; DISTANCE FILTER
afilt     tone      afilt, kctrl                    ; MORE FILTERING
afilt     =         afilt * kdist                   ; AMPLITUDE SCALING
aleft     =         afilt*galeft                    ; ADD GLOBAL MOVEMENT FOR LEFT...
aright    =         afilt*garight                   ; ...AND RIGHT SIDES
garvbl    =         garvbl + aleft * irvbgain       ; SEND SIGNAL TO GLOBAL LEFT AND...
garvbr    =         garvbr + aright     * irvbgain  ; ...GLOBAL RIGHT REVERBS

          outs      aleft, aright

          endin

; REVERBS
          instr     98
ihz1      =         1/p6
ihz2      =         1/p7
ihz3      =         1/p8
ihz4      =         1/p9
ihz5      =         1/p10
ihz6      =         1/p11
a1        =         garvbl
asig      =         a1*p4
alp1      alpass    asig, p5, ihz1
alp2      alpass    alp1, (p5*.909), ihz2
alp3      alpass    alp2, (p5*.877), ihz3
alp4      alpass    alp3, (p5*.768), ihz4
alp5      alpass    alp4, (p5*.643), ihz5
alp6      alpass    alp5, (p5*.531), ihz6
aenvl     linen     alp6, .003, p3, .1
aenvl     =         aenvl * 1/ gkdist

a1        =         garvbr
alp1      alpass    asig, p5, ihz1
alp2      alpass    alp1, (p5*.909), ihz2
alp3      alpass    alp2, (p5*.877), ihz3
alp4      alpass    alp3, (p5*.768), ihz4
alp5      alpass    alp4, (p5*.643), ihz5
alp6      alpass    alp5, (p5*.531), ihz6
aenvr     linen     alp6, .003, p3, .1
aenvr     =         aenvr * 1/gkdist
          outs      aenvl, aenvr
garvbl    =         0
garvbr    =         0
          endin

          instr     99
ihz1      =         1/p6
ihz2      =         1/p7
ihz3      =         1/p8
ihz4      =         1/p9
ihz5      =         1/p10
ihz6      =         1/p11
a1        =         garvbrm
asig      =         a1*p4
alp1      alpass    asig, p5, ihz1
alp2      alpass    alp1, (p5*.909), ihz2
alp3      alpass    alp2, (p5*.877), ihz3
alp4      alpass    alp3, (p5*.768), ihz4
alp5      alpass    alp4, (p5*.643), ihz5
alp6      alpass    alp5, (p5*.531), ihz6
aenv      linen     alp6, .003, p3, .1
aenv      =         aenv * 1/sqrt(gkdist)
aleft     =         aenv * galeft2
aright    =         aenv * garight2
          outs      aleft, aright
garvbrm   =         0

          endin

          instr     100
idur      =         p3
irvbtime  =         p4
ihfrqroll =         p5                              ; 0 ->1: 0 = NONE, 1 = ALL

arvbl     reverb2   garvbl, irvbtime, ihfrqroll
arvbl     =         arvbl * 1/gkdist
arvbr     reverb2   garvbr, irvbtime, ihfrqroll
arvbr     =         arvbr * 1/gkdist

          outs      arvbl, arvbr
garvbl    =         0
garvbr    =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 262144 -1 "drumloop.aif" 0 4 1  ; UNNORMALIZED SOUND FILE
f 2 0 8192 -7 0 8192 .5  ; LINE LEFT -> CENTER
f 3 0 8192 -7 1 8192 .5  ; LINE RIGHT-> CENTER
f 4 0 8192 -7 .5 8192 0  ; LINE CENTER -> LEFT
f 5 0 8192 -7 .5 8192 1  ; LINE CENTER ->RIGHT
f 6 0 4 -7 .5 4 .5  ; CENTER LINE
f 7 0 8192 8 0.000000 1586 0.750000 1719 0.111675 673 0.800000 806 0.101523 1204 0.659898 2204
    0.000000  ; SPLINER CURVE
f 9 0 9 -2 0 1 .5 .75 .3 0 .87 1 .5  ; SET OF NON-CONTINOUS VALUES
f 10 0 256 7 0.440 118 0.000 138 0.500  ; LINES CENTER->LEFT->CENTER
f 11 0 256 7 0.500 118 1.000 138 0.500  ; LINES CENTER->RIGHT->CENTER
f 12 0 256 7 0.500 40 0.000 39 0.470 41 1.000 30 0.500 37 0.000 69 0.580
f 13 0 256 -7 5 40 1 39 5 41 1 30 5 37 1 69 5
f 14 0 256 -7 1 256 10
;  MOVER     P4    P5            P6
;  controls     diststrt  diststop  table
i 1 0 2 1 1  2
i 1 + 2 1 1  5
i 1 + 2 1 1  3
i 1 + 2 1 15 4

i 2 0 15 6
;  sound             p4   p5        p6    p7       p8
; controls    amp freq   table rvblr  rvbrm
i 10 0 8 1 440 1 .4 .1
; REVERB
; CONTROLS -- SEE REVERB INSTR
; I98 0.0 10 1.00 0.6 12.0 29.7 43.1 74.73 249 418 1

; I99 0.0 15 1.00 0.3 12.0 29.7 43.1 74.73 249 418 1
; i100 0    12 10    0
e
</CsScore>
</CsoundSynthesizer>
