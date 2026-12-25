<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fantasy-markov.csd: Fantasy by Markov
; Kim, after A. D. Hanna and M. Vigorito. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; THIS ORCHESTRA IS AN ATTEMPT AT REALISING PITCH AND ONSET-TIME
; USING MARKOV PROCESSES.  THE CURRENT PROBLEM HAS TO DO
; WITH CLICKING OF ENVELOPES    A.D. HANNA
; MODIFIED ENVELOPES TO REDUCE POPPING M VIGORITO

ga1       init      0

          instr     1
itablesize =         32               ; PITCH TABLES 2 AND 3 ARE INDEXED FROM 0 TO 31
iratchoose =         p9               ; DETERMINES WHICH OF TWO TEMPOS ARE USED

kdclick   linseg    0, .04, 1, p3-.08, 1, .04, 0

; A NEAT WAY TO REPRESENT MARKOV CHAINS.
; CHOOSE BETWEEN TWO SUBSETS OF THE SET "FURNITURE"
          if (iratchoose == 0) igoto furnituretositon
          if (iratchoose == 1) igoto furnituretoputstuffin

furnituretositon:
; BEING HERE DEPENDS ON OUTCOME OF p9

kindex    phasor    p5*p6
plantatulip:
kenv      linen     1, .04, 1/p5, 1/p5*.5

inotechoose =         p8
; CHOOSE BETWEEN TWO PITCH TABLES
; THE SECOND OF WHICH IS A TRANSPOSITION
; OF THE FIRST IN THE ORDER OF 1 SEMITONE.
          if (inotechoose == 1) igoto chair
          if (inotechoose == 0) igoto sofa

chair:                                ; BEING HERE DEPENDS ON THE OUTCOME OF p9 AND p8
iipitch   table     i(kindex)*itablesize, 2
          igoto resume

sofa:                                 ; BEING HERE DEPENDS ON THE OUTCOME OF p9 AND p8
iipitch   table     i(kindex)*itablesize, 3
          igoto resume

resume:
          timout    0, 1/p5, pluckatulip
          reinit    plantatulip

furnituretoputstuffin:
; BEING HERE DEPENDS ON OUTCOME OF p9
kindex    phasor    (p5*p6)*1.125     ; varies phase of lfo vs beat
; THUS CREATING MELODIC PATTERNS
plantadaisy:
kenv      linen     1, .04, 1/p5, 1/p5*.5

inotechoose =         p8
          if (inotechoose == 1) igoto bookcase
          if (inotechoose == 0) igoto wardrobe

bookcase:                             ; BEING HERE DEPENDS ON THE OUTCOME OF p9 AND p8
iipitch   table     i(kindex)*itablesize, 2
          igoto goon

wardrobe:                             ; BEING HERE DEPENDS ON THE OUTCOME OF p9 AND p8
iipitch   table     i(kindex)*itablesize, 3
          igoto goon

goon:
          timout    0, 1/p5, pluckatulip
          reinit    plantadaisy

pluckatulip:

a2        oscili    ampdbfs(p4)*kenv*kdclick, cpspch(iipitch+p7), 1 ; p7 = OCTAVE TRANSPOSITION
ga1       =         a2+ga1
          outs      a2, a2

          endin

          instr     50

kfreq     expseg    0.01, p3*.2, .4, p3*.2, 1, p3*.2, 1.5, p3*.2, .1, p3*.2, .05
k1        oscili    .5, kfreq*p4, 1   ; kfreq*p4=cps of pan
k2        =         .5+k1
k3        =         1-k2
a1        reverb2   ga1, 2.1, .5
          outs      k2*a1, a1*k3*(-1)
ga1       =         0
          endin

          instr     2
ileng     =         3
ilevl     =         p4*.389
ivcf1     =         p5
ivcf2     =         p6
iband     =         p7
k1        expseg    ivcf1, ileng*.5, ivcf2, ileng*.5, ivcf1
k2        linseg    0, .01, 1, ileng-.02, 1, .01, 0
anoise    rand      ilevl
a1        reson     anoise, k1, iband, 2
          outs      a1*k2, a1*k2
          endin

          instr     3
iamp      =         p4
ifc       =         cpspch(p5)        ; S = fc +- ifm1 +- kfm2 +- lfm3
ifm1      =         ifc
ifm2      =         ifc*3
ifm3      =         ifc*4
indx1     =         7.5/log(ifc)      ; RANGE FROM CA 2 TO 1
indx2     =         15/sqrt(ifc)      ; RANGE FROM CA 2.6 TO .5
indx3     =         1.25/sqrt(ifc)    ; RANGE FROM CA .2 TO .038
kvib      init      0

          timout    0, p8, transient  ; DELAYS VIBRATO FOR p8 SECONDS
kvbctl    linen     1, .5, p3-p8, .1  ; VIBRATO CONTROL ENVELOPE
krnd      randi     .0075, 15         ; RANDOM DEVIATION IN VIB WIDTH
kvib      oscili    kvbctl*p9+krnd, p10*kvbctl, 1 ; VIBRATO GENERATOR

transient:
          timout    .2, p3, goon      ; EXECUTE FOR .2 SECS ONLY
ktrans    linseg    1, .2, 0, 1, 0    ; TRANSIENT ENVELOPE
anoise    randi     ktrans, .2*ifc    ; NOISE...
attack    oscil     anoise, 2000, 1   ; ...CENTERED AROUND 2kHz

goon:
amod1     oscili    ifm1*(indx1+ktrans), ifm1, 1
amod2     oscili    ifm2*(indx2+ktrans), ifm2, 1
amod3     oscili    ifm3*(indx3+ktrans), ifm3, 1
asig      oscili    iamp, (ifc+amod1+amod2+amod3)*(1+kvib), 1
asig      linen     asig+attack, p6, p3, p7
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
; SCORE

f 1 0 8192 10 1
f 2 0 64 -2 7.10 7.02 7.07 8.05 9.02 7.05 8.10 8.02 7.07 8.07 8.05 8.02 8.10 9.02 7.07 9.07 8.00
    7.02 8.02 8.10 7.07 7.05 8.00 8.02 9.02 9.02 8.10 7.07 8.05 9.02 8.02 9.07
f 3 0 64 -2 7.11 7.03 7.08 8.06 9.03 7.06 8.11 8.03 7.08 8.08 8.06 8.03 8.11 9.03 7.08 9.08 8.01
    7.03 8.03 8.11 7.08 7.06 8.01 8.03 9.03 9.03 8.11 7.06 8.06 9.03 8.03 9.08

; syk
f 1 33 8192 10 1
f 2 33 64 -2 7.10 7.02 7.07 8.05 9.02 7.05 8.10 8.02 7.07 8.07 8.05 8.02 8.10 9.02 7.07 9.07 8.00
    7.02 8.02 8.10 7.07 7.05 8.00 8.02 9.02 9.02 8.10 7.07 8.05 9.02 8.02 9.07
f 3 33 64 -2 7.11 7.03 7.08 8.06 9.03 7.06 8.11 8.03 7.08 8.08 8.06 8.03 8.11 9.03 7.08 9.08 8.01
    7.03 8.03 8.11 7.08 7.06 8.01 8.03 9.03 9.03 8.11 7.06 8.06 9.03 8.03 9.08

i 50 0 40 10

; BEGIN OF FIELD 1  SECONDS: 0.00 - 28.00
; ins    time    dur     p4      p5      p6      p7      p8      p9

i 1 0      0.25  -26.4 3.29 0.46 -1 0 1
i 1 0.25   0.375 -26.4 3.36 0.78 1  1 0
i 1 0.625  1     -26.4 6.95 0.39 1  1 1
i 1 1.625  1.25  -26.4 3.32 0.53 -1 1 0
i 1 2.75   0.25  -26.4 4.2  0.86 1  0 1
i 1 3.75   1.25  -26.4 7.36 0.15 1  0 0
i 1 4.125  1     -26.4 6.2  0.99 -1 0 0
i 1 4.375  0.375 -26.4 1.12 0.69 1  0 0
i 1 4.75   0.25  -26.4 4.28 0.42 -1 0 1
i 1 5.75   0.375 -26.4 1.69 0.18 1  0 1
i 1 6.875  1     -26.4 8.19 0.91 1  1 0
i 1 7.875  1.25  -26.4 3.28 0.34 -1 0 1
i 1 8.25   0.25  -26.4 3.3  0.11 1  0 0
i 1 8.5    1.25  -26.4 1.97 1    1  1 0
i 1 8.875  1     -26.4 2.82 0.11 -1 0 0
i 1 9.875  0.375 -26.4 3.4  0.21 1  1 0
i 1 11     0.25  -26.4 3.01 0.97 1  1 1
i 1 12     0.375 -26.4 5.54 0.18 -1 1 0
i 1 12.375 1     -26.4 1.44 0.98 1  1 1
i 1 12.625 1.25  -26.4 4.33 0.86 1  1 1
i 1 13     0.25  -26.4 6.15 0.77 -1 1 1
i 1 14     1.25  -26.4 6.48 0.24 1  1 0
i 1 15.125 1     -26.4 3.91 0.62 -1 1 1
i 1 16.125 0.375 -26.4 1.12 0.33 1  0 1
i 1 16.5   0.25  -26.4 7.43 0.73 1  1 1
i 1 16.75  0.375 -26.4 2.59 0.9  -1 0 0
i 1 17.125 1     -26.4 5.57 0.13 1  0 1
i 1 18.125 1.25  -26.4 4.08 0.77 1  0 0
i 1 19.25  0.25  -26.4 8.57 0.37 -1 0 1
i 1 20.25  1.25  -26.4 2.42 0.3  1  1 0
i 1 20.625 1     -26.4 4.24 0.52 1  0 1
i 1 20.875 0.375 -26.4 5.75 0.67 -1 1 1
i 1 21.25  0.25  -26.4 1.24 0.64 1  0 0
i 1 22.25  0.375 -26.4 8.26 0.75 1  1 0
i 1 23.375 1     -26.4 7.23 0.24 -1 0 0
i 1 24.375 1.25  -26.4 3.9  0.62 1  1 1
i 1 24.75  0.25  -26.4 6.14 0.58 -1 1 0
i 1 25     1.25  -26.4 7.11 0.96 1  0 0
i 1 25.375 1     -26.4 6.33 0.14 1  1 0
i 1 26.375 0.375 -26.4 8.53 0.92 -1 0 0
i 1 27.5   0.25  -26.4 7.9  0.4  1  0 1
; END OF FIELD 1  NUMBER OF EVENTS: 41

; syk
i 1 30     0.25  -26.4 3.29 0.46 -1 0 1
i 1 30.25  0.375 -26.4 3.36 0.78 1  1 0
i 1 30.625 1     -26.4 6.95 0.39 1  1 1
i 1 31.625 1.25  -26.4 3.32 0.53 -1 1 0
i 1 32.75  0.25  -26.4 4.2  0.86 1  0 1
i 1 33.75  1.25  -26.4 7.36 0.15 1  0 0
i 1 34.125 1     -25.4 6.2  0.99 -1 0 0
i 1 34.375 0.375 -25.4 1.12 0.69 1  0 0
i 1 34.75  0.25  -25.4 4.28 0.42 -1 0 1
i 1 35.75  0.375 -24.4 1.69 0.18 1  0 1
i 1 36.875 1     -24.4 8.19 0.91 1  1 0
i 1 37.875 1.25  -24.4 3.28 0.34 -1 0 1
i 1 38.25  0.25  -23.4 3.3  0.11 1  0 0
i 1 38.5   1.25  -23.4 1.97 1    1  1 0
i 1 38.875 1     -23.4 2.82 0.11 -1 0 0
;  ins st  dur  levl vcf1  vcf2  bandwidth
;  p1  p2  p3   p4   p5    p6    p7

i 2 0.00  6.00 0.20 10  300   50
i 2 5.00  5.00 0.20 20  50    40
i 2 5.00  5.00 0.20 30  40    40
i 2 2.50  6.00 0.15 50  440   100
i 2 3.00  7.00 .    .   329.8 90
i 2 6.00  5.00 0.25 100 300   60
i 2 6.00  5.00 0.15 400 523   50
i 2 4.00  5.00 0.20 300 35    100
i 2 7.00  4.00 0.15 30  300   60
i 2 8.00  7.00 0.25 100 400   90
i 2 8.00  5.00 0.15 40  100   40
i 2 9.00  6.00 0.15 70  220   100
i 2 10.00 6.00 0.20 10  300   50
i 2 15.00 5.00 0.20 20  50    40
i 2 15.00 5.00 0.20 30  40    40
i 2 12.50 6.00 0.15 50  440   100
i 2 13.00 7.00 .    .   329.8 90
i 2 16.00 5.00 0.25 100 300   60
i 2 16.00 5.00 0.15 400 523   50
i 2 11.00 6.00 0.20 300 50    70
i 2 19.00 5.00 0.25 40  50    100
i 2 19.00 5.00 0.15 30  329.8 50
i 2 20.00 7.00 0.15 100 300   40
i 2 17.50 4.00 0.20 200 50    60
i 2 18.00 5.00 0.25 400 100   100
i 2 24.00 4.00 .    40  100   60
i 2 24.00 4.00 .    30  70    50
i 2 25.00 3.00 0.20 30  70    100
i 2 26.00 3.00 0.15 20  40    40
i 2 26.00 2.00 .    20  40    50

; Test Score for Schottstaedt String
f 1 0 8192 10 1
; parms: start   dur     amp     pch     rise    dec    vibdel vibwth vibrate

i 3 25 6 .13   5.20  .6 .6 .35 .02 6.5
i 3 29 8 .182  5.225 .6 .6 .35 .02 6.5
i 3 35 8 .0778 5.19  .6 .6 .35 .02 6.5

e
</CsScore>
</CsoundSynthesizer>
