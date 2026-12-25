<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-petermann-peace.csd: Peace
; Darius Petermann. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sr        =         44100
; kr        =         4410

gadisto   init      0
gadelay   init      0
garvbL    init      0
garvbR    init      0
garvbLDly init      0
garvbRDly init      0
gaMelo    init      0

gklastRandom init      0

          turnon    99
          turnon    100
          turnon    101
          turnon    102

gisaw     ftgen     0, 0, 4096, 11, 80, 1, 0.9
gicos     ftgen     0, 0, 4096, 11, 1
gieqffn   ftgen     0, 0, 4097, 7, -1, 4096, 1
gieqlfn   ftgen     0, 0, 4097, 7, -1, 4096, 1
gieqqfn   ftgen     0, 0, 4097, 7, -1, 4096, 1

gifn      ftgen     0, 0, 257, 9, .5, 1, 270, 1.5, .33, 90, 2.5, .2, 270, 3.5, .143, 90, 4.5, .111, 270
          instr     1999                       ; the end
          event_i   "e", 0, 141
          endin

          instr     1

aDownExp  =         (1-abs(40*gaMelo))         ; downward expander variable defined here according to the signal of the melody

kcps      =         p4
kamp      =         0.9
iattack   =         p5
ivolumeEnv =         p6
iSustain  =         p7
irelease  =         p8
kcutoff   =         p9
iEnvelopeFlag =         p10

aL        oscbnk    kcps, 0, 0.005*kcps, 0, 10, rnd(1), 0, 1, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, gisaw, gicos, gicos, gieqffn, gieqlfn, gieqqfn
aR        oscbnk    kcps, 0, 0.005*kcps, 0, 10, rnd(1), 0, -1, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, gisaw, gicos, gicos, gieqffn, gieqlfn, gieqqfn

kamp      port      kamp, 0.05
aamp      interp    kamp

kcfoct    =         (8*kamp)+6

aL        tonex     aL, cpsoct(kcfoct), 2      ; APPLY LOW PASS FILTERING (TONE CONTROL)
aR        tonex     aR, cpsoct(kcfoct), 2      ; APPLY LOW PASS FILTERING (TONE CONTROL)

kadsr     linseg    0, iattack, ivolumeEnv, iSustain, ivolumeEnv, irelease, 0

aL        =         aL * kadsr * aamp * 0.9
aR        =         aR * kadsr * aamp * 0.9

          if(iEnvelopeFlag == 0)then
kenvFilter linseg    0, 2*(p3/3), 1.0

          else
kenvFilter linseg    0, 10, 1.0

          endif

aLadderL  lowpass2  aL, kenvFilter*kcutoff, 1  ; APPLY LOW PASS FILTERING TO SMOOTH OUT TRANSITION IN THE SCORE
aLadderR  lowpass2  aR, kenvFilter*kcutoff, 1  ; APPLY LOW PASS FILTERING TO SMOOTH OUT TRANSITION IN THE SCORE

aoutL     clip      aLadderL, 0, 0dbfs
aoutR     clip      aLadderR, 0, 0dbfs

adly      delay     (aoutL+aoutR), 0.002
anewDownExp lowpass2  aDownExp, 40, 1

; printk 0.1, k(aDownExp)
          outs      (aoutL+adly)*anewDownExp, (aoutR+adly)*anewDownExp
          vincr     garvbL, aoutL
          vincr     garvbR, aoutR
          vincr     gadelay, aoutL
          vincr     gadelay, aoutR

          endin

          instr     2
knoteArray[] init      16
knoteArray fillarray 196*2, 220*2, 246*2, 261*2, 293*2, 329*2, 369*2, 392*2, 220*4, 246*4, 261*4, 329*4, 369*4

kpitch    =         p4
iamp      =         p5
ifn       =         p6
iattack   =         p7
isustain  =         p8
irelease  =         p9
kreverbLvl =         p10
kdelayLvl =         p11
kdistoLvl =         p12
kcutoff   =         p13

aenv      linseg    0, iattack, 0.2, isustain, 0.2, irelease, 0
a2        oscil     aenv, knoteArray[kpitch], ifn
a3        oscil     aenv, (knoteArray[kpitch]/2.0), 2
a1        lowpass2  (a2+a3), kcutoff, 1
a1        dcblock   a1
          outs      a1*iamp, a1*iamp

gaMelo    =         a1*iamp

          vincr     garvbL, a1*kreverbLvl
          vincr     garvbR, a1*kreverbLvl
          vincr     gadelay, a1*kdelayLvl
          vincr     gadelay, a1*kdelayLvl
          vincr     gadisto, a1*kdistoLvl
          vincr     gadisto, a1*kdistoLvl
          endin

          instr     3
irandL    random    0, 1
irandR    =         (1.0-irandL)

ifreq     =         p4
ihrd      =         0.3
ipos      =         0.561
imp       =         3
kvibf     =         2.0
kvamp     =         0.05
ivibfn    =         1
idec      =         0.5
kreso     =         p5
kcutoff   =         p6
iamp      =         p7
kreverbLvl =         p8
kdelayLvl =         p9
kdistoLvl =         p10

a1        marimba   1.5, ifreq, ihrd, ipos, imp, kvibf, kvamp, ivibfn, idec, 0.1, 0.1
alow, ahigh, aband svfilter  a1, kcutoff, kreso
kEnvAmp   linseg    0, 0.001, iamp, 0.2, 0
aoutFnl   clip      ahigh, 0, 0dbfs
aoutFnlL  =         aoutFnl*irandL*0.5
aoutFnlR  =         aoutFnl*irandR*0.5
          outs      kEnvAmp*aoutFnlL, kEnvAmp*aoutFnlR

          vincr     garvbL, aoutFnlL*kreverbLvl
          vincr     garvbR, aoutFnlR*kreverbLvl
          vincr     gadelay, aoutFnlL*kdelayLvl
          vincr     gadelay, aoutFnlR*kdelayLvl
          vincr     gadisto, aoutFnlL*kdistoLvl
          vincr     gadisto, aoutFnlR*kdistoLvl

          endin

          instr     4
knoteArray[] init      13
knoteArray fillarray 196*2, 220*2, 246*2, 261*2, 329*2, 329*2, 369*2, 392*2, 220*4, 246*4, 329*4, 329*4, 369*4

kmetro    =         p4
kreso     =         p5
iamp      =         p6
kreverbLvl =         p9
kdelayLvl =         p10
kdistoLvl =         p11

kpitchRand random    0, 12                     ; here I produce a random number that goes from 0-7 to be able to choose from the noteArray randomly
kcutoffRand random    p7, p8                   ; random number is assigned to cutoff freq of instrument2, the min and max values have been assigned to pfield

          if(gklastRandom == 2 || gklastRandom == 9)then
kpitchRand =         4
          endif

gklastRandom =         kpitchRand
kpitchPickUp =         knoteArray[kpitchRand]
ktrig     metro     kmetro
          if ktrig == 1 then
          event     "i", 3, 0, 3, kpitchPickUp, kreso, kcutoffRand, iamp/10.0, kreverbLvl, kdelayLvl, kdistoLvl
          endif
ktrig     =         0

          endin

          instr     5

irelease  =         p5
kreverbLvl =         p6
kdelayLvl =         p7
kdistoLvl =         p8
kcutoff   =         p9
iamp      =         p10

kenv      linseg    1, irelease, 0
kPitchenv expon     1, 0.9, 0.001
a1        oscil     kenv, p4*kPitchenv, 1

a2        lowpass2  a1, kcutoff, 1
a3        clip      a2, 0, 0dbfs
          outs      a3*iamp, a3*iamp
          vincr     garvbL, a3*kreverbLvl
          vincr     garvbR, a3*kreverbLvl
          vincr     gadelay, a3*kdelayLvl
          vincr     gadelay, a3*kdelayLvl
          vincr     gadisto, a3*kdistoLvl
          vincr     gadisto, a3*kdistoLvl
          endin

          instr     6
kreverbLvl =         p5
kdelayLvl =         p6
kdistoLvl =         p7
iamp      =         p8
ims       =         1000

kenv      linseg    0, .4, 1, 0.4, 0
a1        oscili    kenv*.58, 2*p4, 1
a2        oscili    kenv*.12, p4*20, 1
a3        oscili    kenv*.60, p4*2, 1
a4        oscili    kenv*.75, p4*8, 1
a5        oscili    kenv*.67, p4*2, 1
a6        oscili    kenv*.32, p4*4, 1
a7        oscili    kenv*.78, p4*4, 1
a8        oscili    kenv*.56, p4*6, 1
a9        oscili    kenv*.63, p4*2, 1
a10       oscili    kenv*.89, p4*4, 1
abell     =         (a1+a2+a3+a4+a5+a6+a7+a8+a9+a10)/20
aoutFnl   clip      abell, 0, 0dbfs

          outs      aoutFnl*iamp, aoutFnl*iamp

gaMelo    =         aoutFnl*iamp

          vincr     garvbL, aoutFnl*kreverbLvl
          vincr     garvbR, aoutFnl*kreverbLvl
          vincr     gadelay, aoutFnl*kdelayLvl
          vincr     gadelay, aoutFnl*kdelayLvl
          vincr     gadisto, aoutFnl*kdistoLvl
          vincr     gadisto, aoutFnl*kdistoLvl
          endin

          instr     99

          denorm    garvbL
          denorm    garvbR
aoutL, aoutR reverbsc  garvbL*0.4, garvbR*0.4, 0.95, 15000, 44100, 0.4

          outs      aoutL, aoutR

; aoutL dcblock aoutL
; aoutR dcblock aoutR
aoutLFnl  clip      aoutL, 0, 0dbfs
aoutRFnl  clip      aoutR, 0, 0dbfs
          clear     garvbL
          clear     garvbR

          endin

          instr     100

idellevel =         .5
ideltime  =         1 * 0.33333

gadelay   =         gadelay * idellevel
asec      delay     gadelay, ideltime

aoutFnl   clip      asec, 0, 0dbfs

          outs      aoutFnl, aoutFnl

          clear     gadelay
          endin

          instr     101

          denorm    gadisto
kfreq     oscili    5500, 7000, 1
aout      distort   gadisto*0.8, 1, gifn
aoutFnl   clip      aout, 0, 0dbfs
          outs      aoutFnl*0.5, aoutFnl*0.5
          clear     gadisto
          endin

          instr     102

          endin
</CsInstruments>
<CsScore>
i 1999 0 141  ; stops after 141 seconds
f 1 0 4096 10 1
f 2 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 3 0 0 1 "marmstk1.wav" 0 4 0
f 4 0 4096 10 1 0.333 0.2 0.143 0.111 0.0909 0.077 0.0666 0.0588

; P4=freq p5=attack p6=amp p7=sustain p7=release p8=cutoff p9=envflag

{ 2 CNT
i 1 [0.00 + 24 * $CNT.] 16 165 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0
i 1 [0.00 + 24 * $CNT.] 16 196 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0
i 1 [0.00 + 24 * $CNT.] 16 392 9.0 0.9 3.0 1.0 [25 + 20 * $CNT.] 0

i 1 [11.00 + 24 * $CNT.] 8 [147+($CNT*147)] 0.1 0.95 4.0 1.0 [25 + 50 * $CNT.] 0
i 1 [11.00 + 24 * $CNT.] 8 185              0.1 0.9  4.0 1.0 [25 + 20 * $CNT.] 0
i 1 [11.00 + 24 * $CNT.] 8 370              0.1 0.9  4.0 1.0 [25 + 20 * $CNT.] 0

i 1 [12.00 + 24 * $CNT.] 19 165 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
i 1 [12.00 + 24 * $CNT.] 19 196 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
i 1 [12.00 + 24 * $CNT.] 19 392 0.1 0.9 16.0 1.0 [25 + 20 * $CNT.] 0
}

{ 3 CNT2
i 1 [48.00 + 24 * $CNT2.] 16 165 3.0 0.4 9.0 1.0 50 0
i 1 [48.00 + 24 * $CNT2.] 16 196 3.0 0.4 9.0 1.0 50 0
i 1 [48.00 + 24 * $CNT2.] 16 392 3.0 0.4 9.0 1.0 50 0

i 1 [48 + 11.00 + 24 * $CNT2.] 8 [147+($CNT2*147)] 0.1 0.4 4.0 1.0 50 0
i 1 [48 + 11.00 + 24 * $CNT2.] 8 185               0.1 0.4 4.0 1.0 50 0
i 1 [48 + 11.00 + 24 * $CNT2.] 8 370               0.1 0.4 4.0 1.0 50 0

i 1 [48 + 12.00 + 24 * $CNT2.] 19 [165+($CNT2*(165))] 0.1 0.4 17.0 1.0 50 0
i 1 [48 + 12.00 + 24 * $CNT2.] 19 196                 0.1 0.4 17.0 1.0 50 0
i 1 [48 + 12.00 + 24 * $CNT2.] 19 392                 0.1 0.4 17.0 1.0 50 0
}

i 1 120 16 165 3.0 0.5 9.0 1.0 70 0
i 1 120 16 196 3.0 0.5 9.0 1.0 70 0
i 1 120 16 392 3.0 0.5 9.0 1.0 70 0

i 1 131 8 147 0.1 0.5 4.0 1.0 70 0
i 1 131 8 185 0.1 0.5 4.0 1.0 70 0
i 1 131 8 370 0.1 0.5 4.0 1.0 70 0

i 1 132 4 165 0.1 0.5 2.0 1.0 70 0
i 1 132 4 196 0.1 0.5 2.0 1.0 70 0
i 1 132 4 392 0.1 0.5 2.0 1.0 70 0

i 1 133 8 165 0.2 0.5 4.0 1.0 70 0
i 1 133 8 196 0.2 0.5 4.0 1.0 70 0
i 1 133 8 392 0.2 0.5 4.0 1.0 70 0

; P4=metro p5=reso p6=amp p7=minrand p8=maxrand  p9=filtertype p10=rvb p11=delay  p12=disto
i 4 0 1  5 1 0.0 5000 6000 0.2 0.0 0
i 4 + 1  5 1 0.0 <    <    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 <    <    <   <   0
i 4 . 1  5 1 0.0 8000 9000 0.5 0.0 0
i 4 + 1  5 1 0.0 >    >    <   <   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 .    .    .   .   0
i 4 . 1  5 1 0.0 >    >    <   <   0
i 4 . 1  5 1 0.0 8000 9000 0.3 0.0 0
i 4 . 36 5 1 0.0 8000 9000 0.3 0.0 0

; a 0 0 132
; OSTINATO USING INSTR 2
; P4=freq p5=amp p6=fn p7=attack p8=sustain p9=release p10=rverb p11=delay p12=disto   p13=cutoff
i 2 56   5 11 0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 60.5 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 69   5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 72.5 5 5  0.3 4 1 1 3 0.5 0.0 0.0 200

i 2 83 5 11 0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 87 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 95 5 9  0.3 4 1 1 3 0.5 0.0 0.0 200
i 2 98 5 5  0.3 4 1 1 3 0.5 0.0 0.0 200

i 2 124 3 7 0.3 4 1 0.2 1.0 0.5 0.0 0.0 300
i 2 126 3 9 0.3 4 1 0.2 1.0 0.5 0.0 0.0 250
i 2 128 3 5 0.3 4 1 0.2 1.0 0.5 0.0 0.0 300
i 2 130 3 8 0.3 4 1 0.2 1.0 0.5 0.0 0.0 350
i 2 132 3 4 0.3 4 1 0.2 1.0 0.5 0.0 0.0 400
i 2 135 7 5 0.3 4 1 0.2 3   0.5 0.0 0.0 450

; DEEP KICK USING INSTR 5
; P4=punch p5=release p6=rvb p7=delay p8=disto p9=cutoff p10=amp

i 5 0 11 100 10 0.3 0.0 0.1 70 0.0

; FM BELL KICK USING INSTR 6
; P4=freq  p5=rvb  p6=delay p7=disto     p8=amp

i 6 105   3 196   0.1 0 0 0
i 6 106.1 3 246.5 0.1 0 0 0
i 6 107.2 3 164.5 0.1 0 0 0
i 6 108.5 3 220   0.1 0 0 0
i 6 110   3 146.5 0.1 0 0 0
i 6 112   7 164.5 0.1 0 0 0

i 6 133 3 293   0.1 0 0 0
i 6 142 3 146.5 0.1 0 0 0
i 6 148 7 164.5 0.1 0 0 0
</CsScore>
</CsoundSynthesizer>
