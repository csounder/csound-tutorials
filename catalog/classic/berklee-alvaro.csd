<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-alvaro.csd: Piece with a Phasing Synth
; Alvaro. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; REVERB INITIALIZATION

garvbsig  init      0

; RATCHET

          instr     1
icf       =         cpspch(p5)
ifc       =         (p10 == 0 ? sr/4 : p10)       ; HP CUTOFF DEFAULT: SR/4
iq        =         (p11 == 0 ? 1 : p11)          ; FILTER Q CAN'T BE ZERO
ibw       =         icf/iq

kgate     oscili    1, p6, p7, 0
kenv      oscil1i   0, 1, p3, p8
kpan      oscil1i   0, .5, p3, p9
kpan      =         .5+kpan

anoise    rand      p4
asig      reson     anoise, cpspch(p5), ibw, 2  ; BAND PASS...
asig      atone     asig, ifc                   ; ...THEN HIGH PASS...
asig      atone     asig, ifc                   ; ...SHARPLY
asig      balance   asig, anoise

asig      =         asig*kgate*kenv             ; APPLY ENV AFTER BALANCE
kleft     =         sqrt(kpan)
kright    =         sqrt(1-kpan)
          outs      (asig*kleft)/42556, (asig*kright)/42556

garvbsig  =         garvbsig+(asig*.2)

          endin

; BASS 01
          instr     5

iamp      =         ampdb(p4)                   ; P4=AMBDB
inote     =         cpspch(p5)                  ; P5=OCT.PITCH
ionecycl  =         1/p3

k1        oscil     iamp, ionecycl, 21
a1        oscil     k1, inote, 1

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/42556, aright/42556

          endin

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

          outs      aleft/42556, aright/42556

          endin

; HEART
          instr     04
anoise    randi     p4, 360
kbw1      oscil1    p7, p5, p3, p6
kbw       =         kbw1+30
aflt      reson     anoise, 0, kbw, 2
abal      balance   aflt, anoise
asig      linen     abal, .01, p3, .01
a1        =         asig

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/42556, aright/42556
          endin

; (GRAIN)

          instr     6

iamp      =         p4
iatk      =         p13
idur      =         p3
irel      =         p14

k1        linen     iamp, iatk, idur, irel
a1        grain     k1, p5, p6, p7, p8, p9, p10, p11, p12

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/42556, aright/42556

garvbsig  =         garvbsig+(a1*.1)

          endin

; (WAVESHP)

          instr     3
idur      =         p3
iamp      =         p4
ihertz    =         cpspch(p5)

kgate     linen     1, .01, idur, .1            ; OVERALL AMP ENVELOPE
kctrl     linseg    0, idur/2, .999, idur/2, 0
aindex    oscili    kctrl/2, ihertz, 1
asignal   tablei    .5+aindex, 4, 1
knormal   tablei    kctrl, 5, 1                 ; AMP NORMALIZATION FUNC
a1        =         asignal*knormal*iamp*kgate

aleft     =         a1*.5
aright    =         a1*.5

          outs      aleft/42556, aright/42556
          endin

; GLOBAL REVERB

          instr     99

a1        reverb2   garvbsig, p4, p5
          outs      a1/42556, a1/42556

garvbsig  =         0

          endin
</CsInstruments>
<CsScore>
f 81 0.0 512 10 1
; LINEAR RISE
f 82 0.0 513 7 0 513 1
; LINEAR FALL
f 83 0.0 513 7 1 513 0
; EXPONENTIAL RISE
f 84 0.0 513 5 0.01 513 1
; EXPONENTIAL FALL
f 85 0.0 513 5 1 513 0.01
; FULL VALUE
f 86 0.0 513 7 1 513 1
; HEART

f 10 0 4096 10 1
f 30 0 4097 20 2 1
; (GRAIN)

f 1 0 16384 10 1
; ( bass 01, ring mod hi hat, phasing synth)

f 3 0 16384 10 1 0 .9 0 .8 0 .7 0 .6 0 .5 0 .4 0 .3 0 .2 0 .1
; (PHASING SYNTH)

f 21 0 512 5 1 456 .0001
; (BASS 01)

; SINE
f 95 0 512 10 1
; GATEFN
f 94 0 512 7 0 64 1 16 0
; ENVFN (EXP RISE)
f 93 0 513 5 .05 512 1
; PAN RIGHT FUNC (LIN RISE)
f 92 0 129 7 -1 129 1
; PAN LEFT FUNC (LIN DECAY)
f 91 0 129 7 1 129 -1

; (RATCHET)

; SINE
f 2 0 512 10 1
; Transfer func1: h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 h16
f 104 0 513 13 1 1 0 1 -.8 0 .6 0 0 0 .4 0 0 0 0 .1 -.2 -.3 .5
; Normalizing function with midpoint bipolar offset:
f 5 0 257 4 104 1
; (WAVESHP)

; THIS IS FOR REVERB SETTINGS
; p1     p2  p3  p4  p5
; instr strt dur rvbtime hfdif
i 99    0    75  5       .15

;  rachet          p4      p5     p6    p7    p8    p9    p10   p11
;                  amp     pch    lfohz gtfn  envfn panfn ctoff Q
i 1 0   4 18000 7.09  16 94 93 92 0 12
i 1 4   3 18000 10.09 20 94 93 91 0 16
i 1 6   3 18000 11.09 10 94 93 95 0 20
i 1 6   3 18000 10.09 10 94 93 95 0 20
i 1 6.5 3 15000 7.09  16 94 93 92 0 12
i 1 6.9 3 13000 10.09 20 94 93 91 0 16
i 1 62  3 15000 7.09  16 94 93 92 0 12
i 1 64  3 16000 10.09 20 94 93 91 0 16
i 1 66  3 18000 7.09  10 94 93 95 0 20
i 1 68  3 13000 11.09 10 94 93 95 0 20

t 0 60

; BASS 01
i 5 23   3 70 7.03
i 5 23.2 3 77 6.09
i 5 23.4 3 80 6.03
i 5 23.6 3 80 5.03

i 5 23.8 . 80 5.09

i 5 24.2 . 80 5.09
i 5 25.2 . 77 5.09

i 5 26   3  70 7.03
i 5 26.2 3  77 6.09
i 5 26.4 3  80 6.03
i 5 26.6 34 80 5.03

i 5 26.8 4 80 5.09
i 5 27.2 . 80 5.09
i 5 28.2 . 80 5.09
i 5 29.2 . 80 5.09
i 5 29.7 4 77 6.09
i 5 29.8 . 80 5.09
i 5 29.9 4 77 6.09
i 5 30.2 . 80 5.09
i 5 31.2 . 80 5.09
i 5 32.2 . 80 5.09

i 5 32.7 4 77 6.09
i 5 32.8 . 80 5.09
i 5 32.9 4 80 6.09
i 5 33.2 . 80 5.09
i 5 34.2 . 80 5.09
i 5 35.2 . 80 5.09
i 5 35.7 4 80 6.09
i 5 35.8 . 80 5.09
i 5 35.9 4 77 6.09
i 5 36.2 . 80 5.09
i 5 37.2 . 80 5.09
i 5 38.2 . 80 5.09

i 5 38.7 4 81 6.09
i 5 38.8 . 80 5.09
i 5 38.9 4 82 6.09
i 5 39.2 . 80 5.09
i 5 40.2 . 80 5.09
i 5 41.2 . 80 5.09
i 5 41.7 4 80 6.09
i 5 41.8 . 80 5.09
i 5 41.9 4 82 6.09
i 5 42.2 . 80 5.09
i 5 43.2 . 80 5.09
i 5 44.2 . 80 5.09
i 5 44.7 4 80 6.09
i 5 44.8 . 80 5.09
i 5 44.9 4 82 6.09
i 5 45.2 4 80 5.09
i 5 46.2 . 80 5.09
i 5 47.2 . 80 5.09
i 5 47.7 4 80 6.09
i 5 47.8 . 80 5.09
i 5 47.9 4 72 6.09
i 5 48.2 . 70 5.09
i 5 49.2 . 60 5.09
i 5 50   . 60 5.09

; PHASING SYNTH
; ins st dur dB note A R pan
i 77  30 21  63 7.03 3 1 .5  ; (Eb)
i 77  30 14  .  7.06 . . .5  ; (Gb)
i 77  30 .   .  7.10 . . .5  ; (Bb)

i 77 35 11 67 7.01 3 1 .5  ; (Db)
i 77 35 .  .  7.05 . . .5  ; (F)
i 77 35 .  .  7.08 . . .5  ; (Ab)

i 77 34 12 . 8.01 1 . .3  ; (Db)

i 77 36 12 70 7.03 . . .6  ; (Eb)
i 77 .  .  .  7.06 . . .5  ; (Gb)
i 77 .  .  .  7.10 . . .5  ; (Bb)
i 77 .  11 70 8.03 1 . .4  ; (Eb)

i 77 42 3 70 8.05 . . .5  ; (F)

i 77 43 8.5 60 7.03 . . .7  ; (Gb)
i 77 43 10  55 7.03 . . .5  ; (Eb)
i 77 .  .   .  7.03 . . .5  ; (B)
i 77 .  .   45 7.06 . . .6  ; (Gb)

; GRAIN

i 6 10 18 2500 22 110 2000 110 .08 10 30 10 4 4

i 6 14 7 100  10 110 300  1760 .08 10 30 10 3 4
i 6 19 8 700  22 440 500  440  .08 10 30 10 3 4
i 6 50 8 300  10 440 300  220  .08 10 30 10 4 4
i 6 55 7 88   10 110 300  3520 .08 10 30 10 4 4
i 6 59 5 2500 22 110 2000 110  .08 10 30 10 3 4

; HEART

i 4 0.0  0.3 18000 40 85 0.02
i 4 1.0  0.3 16000 40 85 0.02
i 4 2.0  0.3 16000 40 85 0.02
i 4 3.0  0.3 16000 40 85 0.02
i 4 4.0  0.3 16000 40 85 0.02
i 4 5.0  0.3 16000 40 85 0.02
i 4 6.0  0.3 16000 40 85 0.02
i 4 7.0  0.3 16000 40 85 0.02
i 4 8.0  0.3 16000 40 85 0.02
i 4 9.0  0.3 16000 40 85 0.02
i 4 10.0 0.3 16000 40 85 0.02

i 4 50.0 0.3 4000  40 85 0.02
i 4 51.0 0.3 7000  40 85 0.02
i 4 52.0 0.3 8000  40 85 0.02
i 4 53.0 0.3 9000  40 85 0.02
i 4 54.0 0.3 9000  40 85 0.02
i 4 55.0 0.3 10000 40 85 0.02
i 4 56.0 0.3 11000 40 85 0.02
i 4 57.0 0.3 12000 40 85 0.02
i 4 58.0 0.3 13000 40 85 0.02
i 4 59.0 0.3 14000 40 85 0.02
i 4 60.0 0.3 14000 40 85 0.02
i 4 61.0 0.3 14000 40 85 0.02
i 4 62.0 0.3 14000 40 85 0.02
i 4 63.0 0.3 14000 40 85 0.02
i 4 64.0 0.3 14000 40 85 0.02
i 4 65.0 0.3 14000 40 85 0.02
i 4 66.0 0.3 14000 40 85 0.02
i 4 67.0 0.3 14000 40 85 0.02
i 4 68.0 0.3 14000 40 85 0.02
i 4 69.0 0.3 14000 40 85 0.02
i 4 70.0 0.3 14000 40 85 0.02

;  WAVSHAPE        p4       p5
;                  amp      pch

; transfer func2: h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 h16
f 4 0 513 13 1 1 0 0 0 -.1 0 .3 0 -.5 0 .7 0 -.9 0 1 0 -1 0
i 3 55 3 2000 5.06
i 3 58 3 5000 6.06
i 3 62 3 5000 4.06

f 0 1

e
</CsScore>
</CsoundSynthesizer>
