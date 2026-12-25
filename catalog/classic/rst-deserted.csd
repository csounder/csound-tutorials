<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-deserted.csd: Deserted
; Jen Scaturro. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; DESERTED by Jen Scaturro
; created 5/97
; updated 9/97

; INITS

gapansig1 init      0
gapansig2 init      0

; CHOWDRUM 01
          instr     30

iamp      =         ampdb(p4)                ; p4=AMPDB
inote     =         cpspch(p5)               ; p5=OCT.PITCH
ionecycl  =         1/p3                     ; p6=MOD FREQ
iamp2     =         p6*p7                    ; p7=IMAX
ifunc1    =         p8                       ; p8=FUNC TABLES 31,32,33,34
ifunc2    =         p9                       ; p9=SAME AS p8

k1        oscil     iamp, ionecycl, ifunc1
k2        oscil     iamp2, ionecycl, ifunc2
a1        oscil     k1, p6, 1
a2        oscil     k2, inote+p6, 1

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/32768, aright/32768

          endin

; DRUM 01 (J. Fitch)
; INSTRUMENT 4
; PITCHED DRUM
          instr     4
idur      =         p3                       ; p4=AMP
iamp7     =         p4                       ; p5=PITCH IN CPS
iamp2     =         p4 * .8                  ; p6=PITCH IN CPS
iamp4     =         p4 * .3

a5        randi     p4, 1500
a5        oscili    a5, 1/idur, 52
a5        oscili    a5, p5*1.006, 1

a3        oscili    iamp4, 1/idur, 52
a3        oscili    a3, 33.1, 11

a1        oscili    iamp2, 1/idur, 51
a1        oscili    a1, p6*.998, 1
aright    =         (a1+a3+a5)*.5
aleft     =         (a1+a3+a5)*.5

          outs      aleft/32768, aright/32768

gapansig2 =         (a1+a3+a5)

          endin

; DRUM 02
; (spinoff of drum01 with no panning feature)

; INSTRUMENT 44
; PITCHED DRUM
          instr     44

idur      =         p3                       ; p4=AMP
iamp7     =         p4                       ; p5=PITCH IN CPS
iamp2     =         p4 * .8                  ; p6=PITCH IN CPS
iamp4     =         p4 * .3

a5        randi     p4, 1500
a5        oscili    a5, 1/idur, 52
a5        oscili    a5, p5*1.006, 1

a3        oscili    iamp4, 1/idur, 52
a3        oscili    a3, 33.1, 11

a1        oscili    iamp2, 1/idur, 51
a1        oscili    a1, p6*.998, 1
aright    =         ((a1+a3+a5)*.5)*p7
aleft     =         ((a1+a3+a5)*.5)*(1-p7)

          outs      aleft/32768, aright/32768
          endin

; NOIZ 02
          instr     2

iamp      =         ampdb(p4)                ; p4=AMPDB
inote     =         cpspch(p5)               ; p5=OCT.PITCH

k1        linseg    1, .05, 100, .2, 100, 2, 1, p3, 1
k2        rand      500, 1
a1        buzz      iamp*.3, inote, k1, 1
a2        buzz      iamp, inote*.5, k1, 1
a3        buzz      iamp, inote*.501, k1, 1

a4        oscil     (a1+a2+a3)*.3, k2, 1

aleft     =         .5*(a4)
aright    =         .5*(a4)

          outs      aleft/32768, aright/32768

          endin

; BASS 01
          instr     50

iamp      =         ampdb(p4)                ; p4=AMBDB
inote     =         cpspch(p5)               ; p5=OCT.PITCH
ionecycl  =         1/p3

k1        oscil     iamp, ionecycl, 21
a1        oscil     k1, inote, 1

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/32768, aright/32768
          endin

; RING MOD HI HAT
          instr     20

iamp      =         ampdb(p4)                ; p4=AMPDB
inote     =         cpspch(p5)               ; p5=OCT.PITCH
ifunc1    =         p6                       ; p6=f TABLE (1, 4, 5)

k1        linen     iamp, 0, p3, 0           ; AMP ENV
k2        randi     k1, 1000                 ; RANDOM NUMBER GENERATOR
a1        oscil     k2, inote, ifunc1

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/32768, aright/32768

          endin

; PLUCK SYNTH 01

          instr     100

iamp      =         ampdb(p4)
inote     =         cpspch(p5)
inote2    =         cpspch(p6)
idur      =         1/p3

k1        oscil     iamp, idur, 22
a1        pluck     k1, inote2, inote, 0, 3
aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/32768, aright/32768

          endin

; WIND
; INSTRUMENT 2
; White noise at 333Hz with declicking

          instr     21

iamp      =         ampdb(p4)
iwinds    =         p10
iwinde    =         1-p10
ivalu1    =         100
ivalu2    =         50

kfreq     line      p7, p3, p8
kband     line      p5, p3, p6
kfreq2    line      p7-ivalu1, p3, p8+ivalu2
kband2    line      p5+ivalu1, p3, p6-ivalu2

aenv      linseg    0, p3*(iwinds), 1, p3*(iwinde), 0
a1        rand      iamp
a2        butterbp  a1, kfreq, kband
a3        butterbp  a2, kfreq2, kband2

aleft     =         (a2+a3)*aenv*p9
aright    =         (a2+a3)*aenv*(1-p9)

          outs      aleft/32768, aright/32768

          endin

; CHIMES (J. Fitch)

          instr     14                       ; SIMPLE MARIMBA
; p5=PCH p4=AMP p6=BIAS
iamp      =         ampdb (p4)

i1        =         cpsoct(p5)*1.2
i2        =         log(i1)/10.0 - p6
k1        expseg    .0001, .03, iamp*.7, p3-.03, .001 ; ENV
k25       linseg    1, .03, 1, p3-.03, 3
k1        =         k25*k1
k10       linseg    2.25, .03, 3, p3-.03, 2  ; POWER TO PARTIALS
a1        gbuzz     k1, i1, k10, 0, 35, 44
a2        reson     a1, 500, 50, 1           ; filt
a3        reson     a2, 1500, 100, 1         ; filt
a4        reson     a3, 2500, 150, 1         ; filt
a5        reson     a4, 3500, 150, 1         ; filt
a6        balance   a5, a1
i6        =         p6
a7        =         a6*i2
a8        =         a6*(1-i2)

          outs      (a7*p7)/32768, (a8*(1-p7))/32768

          endin

; p1 = instr #
; p2 = start time
; p3 = duration
; p4 = amp
; p5 = pitch
; p6 = panning

; PHASING SYNTH

          instr     77

iamp      =         ampdb(p4)
inote     =         cpspch(p5)

k1        linen     iamp, p6, p3, p7

a1        oscil     k1*.18, inote, 1
a2        oscil     k1*.18, inote*1.008, 3, .02
a3        oscil     k1*.18, inote *.992, 1, .04
a4        oscil     k1*.18, inote*2, 3, .06
a5        oscil     k1*.18, inote, 3, .08
a6        oscil     k1*.18, inote, 1, .1

kosc1     oscil     10000, 1/p3, 1
kosc2     oscil     10000, 1/p3, 1, .4
kosc3     oscil     20000, 1/p3, 1, .8

afilt     butterbp  (a1+a2+a3+a4+a5+a6), kosc1, 1000
afilt2    butterbp  (a1+a2+a3+a4+a5+a6), kosc2, 300
afilt3    butterbp  (a1+a2+a3+a4+a5+a6), kosc3, 20

aleft     =         ((afilt+afilt2+afilt3) + (a1+a2+a3+a4+a5+a6)*.5)*p8
aright    =         ((afilt+afilt2+afilt3)+ (a1+a2+a3+a4+a5+a6)*.5)*(1-p8)

          outs      aleft/32768, aright/32768

          endin

; PANNING MACHINE

          instr     40

ibeg      =         p4
iend      =         p5
isus1     =         ((p3-iend)*(.5))-((ibeg)*(.5))
iplace    =         p11

kline     linseg    p6, ibeg, p7, isus1, p8, isus1, p9, iend, p10 ; PAN TRICK CONTROL
kpanb     oscil     1, kline, 1              ; PAN OSCIL

aleft1    =         ((1-iplace)-kpanb)*gapansig1
aright1   =         (iplace+kpanb)*gapansig1

          outs      aleft1/32768, aright1/32768

gapansig1 =         0

          endin

; PANNING MACHINE CLONE
          instr     41

ibeg      =         p4
iend      =         p5
isus1     =         ((p3-iend)*(.5))-((ibeg)*(.5))
iplace    =         p11

kline     linseg    p6, ibeg, p7, isus1, p8, isus1, p9, iend, p10 ;
kpanb     oscil     1, kline, 1              ; PAN OSCIL

aleft2    =         ((1-iplace)-kpanb)*gapansig2
aright2   =         (iplace+kpanb)*gapansig2

          outs      aleft2/32768, aright2/32768

gapansig2 =         0

          endin

; p1 = i#
; p2 = pan start
; p3 = pan dur
; p4 = sus time of note before pan trik
; p5 = sus time of note after pan trik
; p6 = starting panning freq
; p7 = mid 1 panning freq
; p8 = mid 2 panning freq
; p9 = mid 3 panning freq
; p10 = ending panning freq
; p11 = placement of pan start (0=L, .5=C, 1=R)

; END OF ORCHESTRA FILE
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
; (chowdrum 01, drum 01, noiz 02, bass 01, ring mod hi hat, phasing synth)

f 3 0 16384 10 1 0 .9 0 .8 0 .7 0 .6 0 .5 0 .4 0 .3 0 .2 0 .1
; (PHASING SYNTH)

f 4 0 4096 10 1 0 .5 0 .3 0 .1 0 .01 0 .001
f 5 0 4096 10 1 .9 .8 .7 .6 .5 .4 .3 .2 .1
; (RING MOD HI HAT)

f 21 0 512 5 1 456 .0001
; (BASS 01)

f 22 0 512 5 1 512 .004
; (PLUCK SYNTH 01)

f 31 0 512 7 75 80 90 20 100 20 90 60 60 76 30 128 10 256 0
f 32 0 512 7 100 120 0
; (CHOWDRUM 01)

f 44 0 513 9 1 1 90
; (CHIMES)

f 11 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0
f 51 0 513 5 256 512 1
f 52 0 513 5 4096 512 1
; (DRUM 01, DRUM 02, WIND)

; f7 0 512 7 0 96 1 224 1 92 0 ;(FM synth)

; f12 0 512 5 1 512 .0001
; (additive synth 01)

; f2 0 4096 7 0 500 1 500 .5 1500 1 2096 0 ;(fof synth 02, fof synth 01)

; f81 0 512 5 1 512 .004
; (ring mod kik 01)
; f82 0 512 5 1 512 .00012
; (ring mod kik 01)
; F83 0 4096 10 0 0 0 0 0 0 0 0 0 1 0 0 0 0 0 1.5 0 0 0 0 0 2 1.5
; (ring mod kik 01)

t 0 100 60 60 160 60 161 100

; WIND
; p1 p2  p3 p4 p5  p6 p7  p8  p9 p10
i 21 0   12 60 500 0  555 111 0  .2
i 21 4   8  70 400 .  444 .   .3 .6
i 21 6   8  75 300 .  333 .   .7 .7
i 21 8.5 7  77 .   .  222 .   .9 .9

i 21 12 12 70 500 0 666 444 .1 .4
i 21 15 15 76 600 . 333 333 .5 .7
i 21 17 7  73 500 . 444 .   .7 .7
i 21 18 .  70 400 . 333 333 .9 .8

i 21 20   12 72 500 0 555 333 .0 .4
i 21 24   8  74 600 . 444 .   .1 .6
i 21 28   6  71 500 . 333 .   .5 .7
i 21 28.5 7  70 .   . 666 .   .9 .9

i 21 32 12 76 500 0 666 222 .1 .6
i 21 35 15 72 500 . 333 333 .5 .7
i 21 37 7  74 600 . 444 .   .7 .7
i 21 38 .  72 300 . 333 333 .9 .8

i 21 40   15 70 500 0 555 111 0  .4
i 21 44   10 74 600 . 444 .   .5 .6
i 21 48   8  77 500 . 333 .   .7 .7
i 21 48.5 9  76 .   . 222 .   .9 .9

i 21 50 12 72 500 0 666 222 .1 .6
i 21 55 15 74 500 . 333 333 .5 .7
i 21 58 8  73 600 . 444 .   .7 .7
i 21 65 9  72 300 . 333 333 .9 .8

i 21 58 12 74 500 0 666 222 .1 .6
i 21 61 15 76 500 . 333 333 .5 .7
i 21 63 12 73 600 . 444 .   .7 .7
i 21 64 .  72 300 . 333 333 .9 .8

; end

; p1 = instr #
; p2 = start time
; p3 = duration
; p4 = rand amp (in db)
; p5 = line start amp
; p6 = line end amp
; p7 = line start freq
; p8 = line end freq
; p9 = left channel percentage
; p10 = wind time amount to get to max percentage

; CHIMES
; P1       p2        p3   p4        p5        p6   p7
; ins st   dur dB note  0   pan
i 14  10.6 20  10 10.25 .15 .97
i 14  11.9 .   15 9.72  .   1
i 14  13   .   25 9.65  .   1
i 14  14.3 .   25 10.69 .   .92
i 14  16   20  25 10    .   .96
i 14  16.8 .   30 10.25 .   .97
i 14  16.8 .   30 10.25 .   .97
i 14  17   .   35 9.68  .   1
i 14  17.5 .   45 10.64 .   .92
i 14  19   .   55 9.65  .   1
i 14  20   .   50 10.15 .   .97
i 14  20.5 20  65 10    .   .96
i 14  21.6 20  70 10.02 .15 .96
i 14  21.9 .   45 9.72  .   1
i 14  22.8 .   40 10.25 .   .97
i 14  23.4 .   80 10.60 .   .92
i 14  23.9 20  75 10.22 .15 .96
i 14  24.3 .   55 10.69 .   .92
i 14  25.5 20  80 10.28 .15 .96
i 14  26   20  75 10    .15 .96
i 14  26.8 .   60 10.25 .   .97
i 14  27.5 .   35 10.60 .   .92
i 14  29   .   45 9.65  .   1
i 14  30   .   50 10.15 .   .97
i 14  27   .   75 9.69  .   1
i 14  27.5 .   35 10.60 .   .92
i 14  29   .   45 9.65  .   1
i 14  30   .   50 10.15 .   .97
i 14  30.6 .   70 10.25 .   .97
i 14  31.9 .   45 9.78  .   1
i 14  33   .   80 9.68  .   1
i 14  33.7 .   75 10.60 .   .92
i 14  35.5 20  80 10.28 .15 .96
i 14  36   20  80 10.05 .15 .96
i 14  36.8 .   60 10.25 .   .97
i 14  43   .   80 9.65  .   1
i 14  25   20  80 10    .15 .96
i 14  25.2 20  75 10.02 .15 .96
i 14  26.2 .   40 10.29 .   .97
i 14  27   .   80 10.60 .   .92
i 14  28.2 20  75 10.22 .15 .96
i 14  29.7 .   80 10.61 .   .92
i 14  33.3 .   55 10.69 .   .92
i 14  34.5 20  80 10.28 .15 .96
i 14  35   20  80 10    .15 .96
i 14  36.8 .   60 10.25 .   .97

i 14 37   . 75 9.68  . 1
i 14 37.5 . 35 10.60 . .92
i 14 39   . 45 9.65  . 1

i 14 40   .       50 10.15 .   .97
i 14 40.6 .       70 10.25 .   .97
i 14 41.9 .       45 9.72  .   1
i 14 43.7 .       80 10.60 .   .92
i 14 44.3 .       55 10.69 .   .92
i 14 45.5 20      80 10.28 .15 .96
i 14 46   20      55 10    .15 .96
i 14 46.8 .       60 10.29 .   .97
i 14 46.8 .       60 10.25 .   .97
i 14 47   .       75 9.68  .   1
i 14 52.6 .       70 10.25 .   .97
i 14 53.9 .       65 10.62 .   1
i 14 54   .       60 9.68  .   1
i 14 55.5 .       55 10.60 .   .92
i 14 56   .       50 9.65  .   1
i 14 56   .       45 10.04 .   .97
i 14 57.6 9.06667 40 10.25 .   .97
i 14 58.9 7.76667 35 9.72  .   1
i 14 59   7.66667 30 9.65  .   1
i 14 60.7 5.96667 25 10.60 .   .92
i 14 61.3 5.36667 20 10.69 .   .92
i 14 62.5 4.16667 15 10.28 .15 .96
i 14 63   3.66667 10 10    .15 .96
i 14 64.8 1.86667 5  10.25 .   .97

i 14 10   20      35 10    .15 .96
i 14 11.2 20      65 10.02 .15 .96
i 14 12.2 .       30 10.25 .   .97
i 14 13   .       65 10.60 .   .92
i 14 13.2 20      65 10.22 .15 .96
i 14 13.7 .       70 10.60 .   .92
i 14 14.8 .       45 10.69 .   .92
i 14 16.5 20      70 10.28 .15 .96
i 14 16.9 20      70 10    .15 .96
i 14 17.8 .       50 10.25 .   .97
i 14 18   .       65 9.68  .   1
i 14 18.5 .       35 10.60 .   .92
i 14 19.4 .       45 9.65  .   1
i 14 20.2 .       50 10.15 .   .97
i 14 20.9 .       60 10.25 .   .97
i 14 22.9 .       45 9.72  .   1
i 14 23.2 .       70 9.65  .   1
i 14 23.9 .       70 10.60 .   .92
i 14 24.5 .       35 10.69 .   .92
i 14 25.7 .       25 10.28 .15 .96
i 14 26.9 .       60 10.25 .   .97
i 14 27   .       60 10.25 .   .97
i 14 29   .       75 9.68  .   1
i 14 29.5 .       55 10.64 .   .92
i 14 20   .       45 9.65  .   1
i 14 22.9 .       45 9.72  .   1
i 14 25   .       75 9.69  .   1
i 14 26.5 .       35 10.60 .   .92
i 14 28   .       45 9.65  .   1
i 14 22   .       50 10.15 .   .97
i 14 22.6 .       50 10.25 .   .97
i 14 22.9 .       45 9.78  .   1
i 14 33   .       75 9.68  .   1
i 14 33.7 .       75 10.60 .   .92
i 14 34.7 .       55 10.62 .   .92
i 14 35.8 20      80 10.28 .15 .96
i 14 36.5 20      80 10.05 .15 .96
i 14 38.9 .       60 10.25 .   .97
i 14 41   .       35 9.65  .   1
i 14 42.7 .       55 10.6  .   .92
i 14 43   20      80 10    .15 .96
i 14 44.2 20      35 10.02 .15 .96
i 14 45.2 .       40 10.29 .   .97
i 14 46   .       45 10.60 .   .92
i 14 47.2 20      75 10.22 .15 .96
i 14 48   .       80 10.41 .   .92
i 14 49.3 .       55 10.69 .   .92
i 14 50.5 20      80 10.28 .15 .96
i 14 51   20      80 10    .15 .96
i 14 52.8 .       60 10.25 .   .97
i 14 53   .       75 9.68  .   1
i 14 54.5 .       35 10.30 .   .92
i 14 55   .       45 9.22  .   1
i 14 56   .       50 10.48 .   .97
i 14 57.6 9.06667 70 10.78 .   .97
i 14 58.9 7.76667 45 9.72  .   1
i 14 59   7.66667 65 9.14  .   1
i 14 60.7 5.96667 45 10.90 .   .92
i 14 61.3 5.36667 80 10.12 .   .92
i 14 62.5 4.16667 70 10.47 .15 .96
i 14 63.8 2.86667 60 10.29 .   .97
i 14 64.8 1.86667 60 10.45 .   .97
i 14 65   1.66667 75 9.98  .   1

i 14 47.2 .  60 10.49 .   .97
i 14 48   .  65 10.32 .   .92
i 14 49.2 20 65 10.07 .15 .96

i 14 54   20      60 10    .15 .96
i 14 55.8 .       55 10.97 .   .97
i 14 56   .       50 9.44  .   1
i 14 57.5 9.16667 45 10.76 .   .92

i 14 58   8.66667 40 10.35 . .97
i 14 59.6 7.06667 35 10.24 . .97

i 14 60.8 5.86667 30 10.58 . .97
i 14 61.8 4.86667 25 10.25 . .97
i 14 62   4.66667 20 9.93  . 1
i 14 63.5 3.16667 15 10.73 . .92
i 14 64   2.66667 10 9.12  . 1
i 14 65   1.66667 10 10.63 . .97

; part 2

; end

; BASS 01
; p1       p2        p3   p4   p5
; ins st        dur  dB   note

; PHASING SYNTH
; ins st   dur  dB   note A    R    pan

; CHOW DRUM 01
; P1       p2   p3   p4   p5   p6   p7   p8   p9
; ins st   dur  dB   note modfq     IMAX F1   F2

; DRUM 02
; p1  p2   p3   p4   p5   p6   p7
; in       st        dur  amp       cps1 cps2 pan

; snares

; 2222222222222222222222222222222222222222222222222222

; PLUCK SNARE
; ins st   dur  amp  note

; WIND (USED WITH PLUCK SNARE)
; P1  p2   p3   p4   p5   p6   p7   p8   p9   p10
; i   st   dur  rand stA  endA stHz endHz     L%   t2max

; CHOWDRUM 01
; P1  p2   p3   p4   p5   p6   p7   p8   p9
; ins st   dur  dB   note modfq     IMAX F1   F2

; DRUM 01 - low snares
; p1  p2   p3   p4   p5   p6
; in  st   dur  amp  cps1 cps2

; DRUM 02 - more low snares
; P1  p2        p3   p4        p5        p6        p7
; in  st        dur  amp       cps1 cps2 pan

; NOIZ 02
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; fill:

; BASS 01
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; octave up
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; PHASING SYNTH
; ins st   dur  dB   note      A    R    pan

; ins st   dur  dB   note A    R    pan

; RING MOD HI HAT
; p1  p2   p3   p4   p5   p6
; ins st   dur  dB   note f (1,4,5)

; PANNING MACHINE

; P1  p2   p3   p4   p5   p6   p7   p8   p9   p10  p11
; i   p st p dur     susA susR Hz1  Hz2  Hz3  Hz4  Hz5  place

; p1 = i#
; p2 = pan start
; p3 = pan dur
; p4 = sus time of note before pan trik
; p5 = sus time of note after pan trik
; p6 = starting panning freq
; p7 = mid 1 panning freq
; p8 = mid 2 panning freq
; p9 = mid 3 panning freq
; p10 = ending panning freq
; p11 = placement of pan start (0=L, .5=C, 1=R)

; 3333333333333333333333333333333333333333333333333333

; PLUCK SNARE
; ins st   dur  amp  note

; WIND

; CHOWDRUM 01

; P1  p2   p3   p4   p5   p6   p7   p8   p9
; ins st   dur  dB   note modfq     IMAX F1   F2

; DRUM 01 - dull bells
; p1  p2   p3   p4   p5   p6
; in  st   dur  amp  cps1 cps2

; DRUM 02 - fast rumbling drums
; p1  p2        p3   p4   p5   p6   p7
; in  st        dur  amp  cps1 cps2 pan

; NOIZ 02
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; fill:

; BASS 01
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; octave up
; p1  p2   p3   p4   p5
; ins st   dur  dB   note

; RING MOD HI HAT
; p1  p2   p3   p4   p5   p6
; ins st   dur  dB   note f (1,4,5)

; PANNING MACHINE

; P1  p2   p3   p4   p5   p6   p7   p8   p9   p10  p11
; i   p st p dur     susA susR Hz1  Hz2  Hz3  Hz4  Hz5  place
i 40 4 3 .1 .1 10 5 3 1 0 1

i 41 12.7 15 .1 .1 .5 .3 .25 .1 0 .5

; p1 = i#
; p2 = pan start
; p3 = pan dur
; p4 = sus time of note before pan trik
; p5 = sus time of note after pan trik
; p6 = starting panning freq
; p7 = mid 1 panning freq
; p8 = mid 2 panning freq
; p9 = mid 3 panning freq
; p10 = ending panning freq
; p11 = placement of pan start (0=L, .5=C, 1=R)

e

; END OF ORCHESTRA FILE
</CsScore>
</CsoundSynthesizer>
