<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-electric-priest.csd: The Electric Priest
; Tobias Enhus. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0

; The Electric Priest ***" Talking "
          instr     1
inote     =         cpspch(p5)
irvbgain  =         p8
k2        linseg    0, p3*.9, 0, p3*.1, 1      ; octaviation coefficient
a1        oscil     7, .15, 1                  ; Rubato for vibrato
a3        linen     a1, (p3-p3*.05), p3, .2    ; delay for vibrato
a2        oscil     a3, 5, 1                   ; vibrato
a5        linen     1250, p7, p3, (p3*.1)      ; amp envelope

a21       line      456, p6, 1030              ; p6: morph-time,0=instant aah
a5        linen     10000, p7, p3, (p3*.1)     ; amp envelope
a11       fof       a5, inote+a2, a21*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1

a31       line      4000, p6, 6845
a32       line      2471, p6, 1370
a6        linen     a31, p7, p3, (p3*.1)       ; amp envelope
a12       fof       a6, inote+a2, a32*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a41       line      2813, p6, 3170
a42       line      1650, p6, 1845
a7        linen     a42, p7, p3, (p3*.1)       ; amp envelope
a13       fof       a7, inote+a2, a41*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a71       line      1347, p6, 1726             ; amp line
a72       line      3839, p6, 3797             ; form line
a8        linen     a71, p7, p3, (p3*.1)       ; amp envelope
a14       fof       a8, inote+a2, a72*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a51       line      1, p6, 1250
a9        linen     a51, p7, p3, (p3*.1)       ; amp envelope
a15       fof       a5, inote+a2, 4177*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a61       line      1, p6, 5833
a10       linen     a51, p7, p3, (p3*.1)       ; amp envelope
a16       fof       a10, inote+a2, 428*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1
a7        =         (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10

          outs      (a7*.9)/32768, (a7*.6)/32768
garvbsig  =         garvbsig+(a7)*irvbgain
          endin

; The Electric Priest ***Aaah
          instr     2
inote     =         cpspch(p5)
irvbgain  =         p8
k2        linseg    0, p3*.9, 0, p3*.1, 1      ; octaviation coefficient
a1        oscil     5, .12, 1                  ; Rubato for vibrato
a3        linen     a1, (p3-p3*.02), p3, .2    ; delay for vibrato
a2        oscil     a3, 4, 1                   ; vibrato
a4        linen     (p4*.4), p6, p3, (p3*.05)  ; format env shape
a5        linen     1250, p7, p3, (p3*.15)     ; amp envelope

a21       oscil     2, 10, 1
a5        linen     9998+a21, p7, p3, (p3*.1)  ; amp envelope
a11       fof       a5, inote+a2*.5, a4+1030*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1

a22       oscil     2, 2, 1
a6        linen     6843+a22, p7, p3, (p3*.1)  ; amp envelope
a12       fof       a6, inote+a2*.5, a4+1370*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a23       oscil     1, 12, 1
a7        linen     1845, p7, p3, (p3*.1)      ; amp envelope
a13       fof       a7, inote+a2*.5, a4+3170*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a24       oscil     2, 5, 1
a8        linen     1726+a24, p7, p3, (p3*.1)  ; amp envelope
a14       fof       a8, inote+a2*.5, a4+3797*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a25       oscil     3, 4, 1
a9        linen     1250+a25, p7, p3, (p3*.1)  ; amp envelope
a15       fof       a5, inote+a2*.5, a4+4177*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a26       oscil     3, 6, 1
a10       linen     5833+a26, p7, p3, (p3*.1)  ; amp envelope
a16       fof       a10, inote+a2*.5, a4+428*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1
a7        =         (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10
          outs      (a7*p6)/32768, (a7*(1-p6))/32768
garvbsig  =         garvbsig+(a7)*irvbgain
          endin

; The Electric Priest ***" gliss "
          instr     4
inote     =         cpspch(p5)
irvbgain  =         p8
k2        linseg    0, p3*.9, 0, p3*.1, 1      ; octaviation coefficient
a1        oscil     7, .15, 1                  ; Rubato for vibrato
a3        linen     a1, (p3-p3*.05), p3, .2    ; delay for vibrato
a2        oscil     a3, 5, 1                   ; vibrato
a5        linen     1250, p7, p3, (p3*.1)      ; amp envelope
a90       oscil     30, .15625, 1              ; gliss: 1 cycle per 4 bars if 0.4sec =1 quarternote

a21       line      456, p6, 1030              ; p6: morph-time,0=instant aah
a5        linen     10000, p7, p3, (p3*.1)     ; amp envelope
a11       fof       a5, inote+a2+a90, a21*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1

a31       line      4000, p6, 6845
a32       line      2471, p6, 1370
a6        linen     a31, p7, p3, (p3*.1)       ; amp envelope
a12       fof       a6, inote+a2+a90, a32*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a41       line      2813, p6, 3170
a42       line      1650, p6, 1845
a7        linen     a42, p7, p3, (p3*.1)       ; amp envelope
a13       fof       a7, inote+a2+a90, a41*(p4/100), k2, 200, .003, .017, .005, 20, 1, 2, inote, 0, 1

a71       line      1347, p6, 1726             ; amp line
a72       line      3839, p6, 3797             ; form line
a8        linen     a71, p7, p3, (p3*.1)       ; amp envelope
a14       fof       a8, inote+a2+a90, a72*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a51       line      1, p6, 1250
a9        linen     a51, p7, p3, (p3*.1)       ; amp envelope
a15       fof       a5, inote+a2+a90, 4177*(p4/100), k2, 200, .003, .017, .005, 30, 1, 2, inote, 0, 1

a61       line      1, p6, 5833
a10       linen     a51, p7, p3, (p3*.1)       ; amp envelope
a16       fof       a10, inote+a2+a90, 428*(p4/100), k2, 200, .003, .017, .005, 10, 1, 2, inote, 0, 1
a7        =         (a11 + a12 + a13 + a14 + a15 + a16) * p9 / 10

          outs      (a7*.9)/32768, (a7*.6)/32768
garvbsig  =         garvbsig+(a7)*irvbgain
          endin

; ||||||||||||||||| ;||-Sonar Noise-|| ;|||||||||||||||||
          instr     5
irvbgain  =         p7
i1        =         cpspch(p4)
k1        expseg    .0001, .01, p5, p3-.01, .0001
a1        rand      k1
a2        reson     a1, i1, i1/25, 1
a3        balance   a2, a1
a1        =         a3*p6
a2        =         a3*(1-p6)
          outs      a1/32768, a2/32768
garvbsig  =         garvbsig+(a1+a2)*irvbgain
          endin

; Soft OSCIL/fof instrument, p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
          instr     3
irvbgain  =         p6
inote     =         cpspch(p5)
ibalance  =         p9
k1        oscil     300, .2, 1
k2        oscil     200, .5, 1
k3        oscil     400, .05, 1                ; res sweep

a1        oscil     p4*0.30, inote*0.998, 4
a2        oscil     p4*0.30, inote*1.002, 4
a3        oscil     p4*0.20, inote*1.000, 5
a4        fof       p4*0.20+k2, inote, 600, 0, 40, .003, .02, .007, 10, 1, 2, p3

amix      =         a1+a2+a3+a4
a6        butterlp  amix, k1+1000, 50          ; input, freq, Q
a7        butterlp  a6, k1+1000, 50
a8        butterhp  a7, 600
a9        reson     a8, k3+2000, 50
a10       butterhp  a9*.2+a8*1, 150
a11       butterlp  a10, 9000
aenv      linen     a11, p7, p3, p8
          outs      (aenv*ibalance)/32768, (aenv*(1-ibalance))/32768
garvbsig  =         garvbsig+(aenv)*irvbgain
          endin

; Bass OSCIL/FM instrument, p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
          instr     10
irvbgain  =         p6
inote     =         cpspch(p5)
ibalance  =         p9
k1        line      2500, p3*.8, 1500
k3        line      6000, p3*.5, 500           ; res sweep
k2        linen     k3, .08, p3*.5, .5

a1        oscil     p4*0.40, inote*0.998-.12, 06
a2        oscil     p4*0.40, inote*1.002-.12, 03
a3        oscil     p4*0.40, inote*1.002-.12, 06
a4        oscil     p4*0.70, inote-.24, 03

amix      =         a1+a2+a3+a4
a6        butterlp  amix, k2, 20               ; input, freq, Q
a8        butterlp  (a6), k2, 20
a9        butterhp  a8, 65
a10       butterhp  a9, 65
a11       butterlp  a10, 1000
aenv      linen     a11, p7, p3, p8
          outs      (aenv*ibalance)/32768, (aenv*(1-ibalance))/32768
garvbsig  =         garvbsig+(aenv)*irvbgain
          endin

; '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
; Pan Noise
; '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
          instr     21
irvbgain  =         p6
i1        =         octpch(p5)                 ; center pitch, to be modified
k1        randh     10, 10, .5                 ; 10 time/sec by random displacements up to 1 octave
a1        oscil     p7, cpsoct(i1+k1), 10
a2        reson     a1, 1000, 50
a3        butterlp  a2*.4+a1, 2500
a4        butterlp  a3, 2500
a5        butterhp  a4, 950
a6        butterhp  a5, 950
aenv      linen     a6, p3*.2, p3, p3*2
a7        oscil     1, .4, 03
          outs      (aenv*a7)/32768, (aenv*(1-a7))/32768
garvbsig  =         garvbsig+a1*irvbgain
          endin

; '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
; Hi-Hat Noise
; '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
          instr     22
irvbgain  =         p6
ibalance  =         p4
k1        expon     10000, .1, 2500
a0        expon     p7+150, .1, 10
a1        rand      a0
a3        butterlp  a1, k1
a4        butterlp  a3, k1
a5        butterhp  a4, 3500
a6        butterhp  a5, 3500
a8        linen     (a6+a1), 0, p3, .05

          outs      (a8*ibalance)/32768, (a8*(1-ibalance))/32768
garvbsig  =         garvbsig+a1*irvbgain
          endin

; '''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''

; METAL
          instr     23
irvbgain  =         p6
ibalance  =         p4
i1        =         octpch(p5)                 ; center pitch, to be modified

a1        fmmetal   31129.60*p7, p5, 1, 1.2, 0.2, 5.5, 1, 5, 5, 1, 1
a8        linen     a1, .01, p3, p3*.3

          outs      (a8*ibalance)/32768, (a8*(1-ibalance))/32768
garvbsig  =         garvbsig+a1*irvbgain
          endin

; Kick Drum
          instr     25
irvbgain  =         p4

k1        expon     120, .2, 50
k2        expon     500, .4, 200
a1        oscil     p5, k1, 03                 ; Sine wave
a2        reson     a1, k2, 50
a3        butterlp  a2+a1, k1, 20
a4        butterlp  a3, k1, 20
a5        butterlp  a4, 2500, 50
a6        butterhp  a5, 50
a7        butterhp  a6, 50
a8        linen     a7, 0.01, p3, .2

          outs      a8/32768, a8/32768
garvbsig  =         garvbsig+a1*irvbgain
          endin

; Global Reverb
          instr     99
irvbtime  =         p4
asig      reverb    garvbsig, irvbtime
          outs      asig/32768, asig/32768
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; fof
f 2 0 1024 19 .5 .5 270 .5  ; fof
f 3 0 1024 10 1  ; sine
f 4 0 1024 7 0 124 1 900 0  ; saw
f 5 0 1024 7 0 124 1 900 1 1 1 1 1 1 1 1  ; Buzz
f 6 0 2048 10 1 1 1 1 .7 .5 .3 .1  ; pulse
f 10 0 1024 21 1  ; noise

; strt dur rvrb time
i 99   0   36   2.5

; The Electric Priest ***" Talking "
;    strt  dur  form pitch p6;formant attack p7; Amp attack P8;reverb p9: amp
i 1 25.6 3.2 70 7.00 6   3.5 .1 6
i 1 +    .4  .  7.00 20  .1  .  .
i 1 +    .   .  7.00 .3  .1  .  .
i 1 +    .   .  7.02 20  .1  .  .
i 1 +    .   .  7.03 .6  .1  .  .
i 1 +    .   .  7.03 20  .1  .  .
i 1 +    1.6 .  7.05 2   .8  .  .
i 1 +    3.2 .  7.03 200 .4  .  .

;    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp
i 1 35.6 .8  . 7.08 11 .2  .0 0
i 1 +    4.0 . 7.08 11 1.8 .2 2

; 13,5 bar
; ends at 47,2

; 70,8
;    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp

; 14bar

;    strt  dur  form pitch p6: Pan           p7; Amp attack P8;reverb p9: amp

; The Electric Priest ***Aaah

;    strt  dur  form pitch p6: Pan p7; Amp attack  P8;reverb   p9: amp
i 2 4.8  4.8 70 6.03 0 4 .13 1.3
i 2 11.2 4.8 70 6.00 1 3 .   .

; The Electric Priest ***" gliss "
;    strt  dur  form pitch p6;formant attack p7; Amp attack P8;reverb p9: amp

; Bass OSCIL/FM instrument
;  strt p3:dur p4:amp p5:pitch      p6:reverb  p7:att  p8:rel  p9:bal

i 10 12.8 .4     9500 5.00 .01 .02 .01 .5
i 10 +    .      .    5.00 .   .   .   .
i 10 +    .26667 .    5.01 .   .   .   .
i 10 +    .26667 .    .    .   .   .   .
i 10 +    .26667 .    .    .   .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

; 4

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

; 8

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

; 12

i 10 + .4     . 6.00 . .02 .01 .5
i 10 + .      . 5.00 . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .2 . 6.00 . . . .
i 10 + .2 . .    . . . .

i 10 + .4     . 5.00 . .02 .01 .5
i 10 + .      . .    . .   .   .
i 10 + .26667 . 5.01 . .   .   .
i 10 + .26667 . .    . .   .   .
i 10 + .26667 . .    . .   .   .

i 10 + .4 . 5.00 . . . .
i 10 + .  . .    . . . .
i 10 + .  . .    . . . .
i 10 + .  . 5.10 . . . .

; 16

i 10 + .4     9500 5.00 .01 .02 .01 .5
i 10 + .      .    5.00 .   .   .   .
i 10 + .26667 .    5.01 .   .   .   .
i 10 + .26667 .    .    .   .   .   .

; 20

; 24

; 28

; 30 Bar= 48 sec. section end at: 60,8

; 4

; 8

; 12

; 14
; ends at 83.2

; 8

; 16

; 8

; 8

; Soft OSCIL/fof instrument, PAD
;   strt p3:dur p4:amp p5:pitch p6:reverb p7:att p8:rel p9:bal
i 3 0    40     3200   7.00     .1        4      2      .1
i 3 0    40     .      7.03     .1        .      .      .9
i 3 0    40     .      7.07     .1        .      .      .5
i 3 0    40     .      7.10     .1        .      .      .2

; High seq blipp
;  strt p3:dur p4:amp p5:pitch      p6:reverb  p7:att  p8:rel  p9:bal

; Glissando

; ends at 83.2

; 8

; 16

; 8

; 8

; 1 bar=1,6 sec

; end

; 14

; PAN BLIPP

; 1

; 2

; 3

; 4

; 5

; 6

; 7

; 8bar = 12.8 sec section ends at 60.8

; 1

; 2

; 3

; 4

; 5

; 6

; 7

; Pan noise
;    strt dur  pan pitch rev amp
i 21 0    25.6 .5  8.00  .01 100

; Hi-Hat noise
;    strt dur pan pitch rev amp
i 22 19.2 .2  .5  6.00  .01 50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200
i 22 +    .   .   .     .   50
i 22 +    .   .   .     .   200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200
; 4

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

; 6

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

; 8

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

; 10

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

i 22 + . .8 . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . <  . . 200
i 22 + . <  . . 50
i 22 + . .2 . . 200

; 12

i 22 + . .5 . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200
i 22 + . .  . . 50
i 22 + . .  . . 200

; 14

; 16

; 18
; Ends at 48

; 2

; 4

; 6

; 8
; ends at 60.8

:-------------

; 2

; 4

; 6

; 8

; 10

; 12

; 14

; Ends at 83,2

; 8

; 16

; 24

; 32

; METAL noise
;    strt dur pan pitch rev amp
i 23 0    1.6 .5  8.00  .05 .0

; Sonar noise
; strt dur note amp chnlamp rvrb

; Kick Drum
;      strt dur  rev  amp

; 8

; 16

; 24

; 32

e
</CsScore>
</CsoundSynthesizer>
