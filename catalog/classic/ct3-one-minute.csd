<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-one-minute.csd: One Minute Piece
; Sherman. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1                                           ; CHORDS

idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
irise     =         .1
idec      =         .03

aenv      linen     iamp, irise, idur, idec

asig1     oscil     aenv, ifrq, 1
asig2     oscil     aenv, ifrq*1.004, 1
asig3     oscil     aenv, ifrq*.996, 1

klfopan   oscil     .5, .5, 1
klfopan   =         klfopan+.5

aleftoutput =         asig1+(asig2*klfopan)+(asig3*(1-klfopan)) ; aleft and aright mix the 3 panned signals
arightoutput =         asig1+(asig2*(1-klfopan))+(asig3*klfopan) ; to easily scale their output
          outs      (aleftoutput*.2)/14895, (arightoutput*.2)/14895
          endin

          instr     5                                           ; SPACESHIP NOISE

idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
irise     =         15
idec      =         .001

aenv      linen     iamp, irise, idur, idec
avib      oscil     aenv, 10, 1

asig1     oscil     aenv, ifrq+avib, 1

apan      linseg    1, 2, 0, 2, .5

          outs      ((asig1*apan)*.4)/14895, ((asig1*1-apan)*.4)/14895
          endin

          instr     2                                           ; HIHAT
iamp      =         ampdb(p4)
idur      =         p3
irvbsnd   =         p5

kenv      linen     iamp, .0001, idur/1.3, .2
krand     random    90, 80
asig1     foscil    kenv, krand, 55, 3.4, 4+(iamp/500), 1
          outs      (asig1*.6)/14895, (asig1*.2)/14895
garvb     =         garvb+asig1*irvbsnd
          endin

          instr     3                                           ; BD
ivol      =         p4
kenv      linseg    (ivol*35), .25, 0
anoise    rand      kenv

kcf       expon     (300+(ivol*2)), .05, 20
afiltl    reson     anoise, kcf, (150+(ivol*2)), 2
afilth    areson    afiltl, kcf, 150, 2
          outs      (afilth*.35)/14895, (afilth*.35)/14895
          endin

          instr     4                                           ; SNARE
ivol      =         (p4)

kenv      linseg    (ivol*100), .3, 0
anoise    rand      kenv

kcf       expon     (2000+(ivol*15)), .3, 200
afilt     reson     anoise, kcf, (1500+(ivol*50)), 2
          outs      (afilt*.3)/14895, (afilt*.5)/14895
          endin

          instr     121                                         ; MELODY
idur      =         p3
iamp      =         ampdb(p4)
ifrq      =         cpspch(p5)
ifun      =         p6
ifadetime =         p9
ipan      =         p10                                         ; (0 to 1)

kpluck    linseg    iamp, .4, 1
asig1     pluck     kpluck, ifrq*1.003, ifrq/2, 3, 1

kdepth    linseg    0, .3, 0, p7, p8                            ; p7=vib delay time
kvib      oscil     kdepth, 5, 1
kdecay    linseg    iamp, (p3-.5), iamp, .5, 0                  ; p8=vib depth

asig2     oscil     kdecay, ifrq+kvib, 1
asig3     oscil     kdecay, ifrq+kvib, 4

kfade     linseg    1, .5, 1, ifadetime, 0
afunc1    =         kfade * (asig3)
afunc2    =         (1 - kfade) * (asig2)
          outs      ((asig1+ afunc1 + afunc2)*(ipan))/14895, ((asig1+ afunc1 + afunc2)*(1-ipan))/14895

          endin

          instr     199                                         ; REVERB

arvbl, arvbr freeverb  garvb, garvb, .8, 0
          outs      arvbl/14895, arvbr/14895
garvb     =         .6
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .15  ; sine
f 2 0 2048 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111  ; Sawtooth
f 3 0 2048 10 1 0 0.3 0 0.2 0 0.14 0 .111  ; Square
f 4 0 2048 10 1 1 1 1 0.7 0.5 0.3 0.1  ; Pulse

; hihat INTRO

; ins strt dur  amp rvrbsend
i 2   0    .2   30  .7
i .   +    .    49
i .   +    .1   20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .066 20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .05  30
i .   0    .    30
i .   +    .    49
i .   +    .1   20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .066 20
i .   +    .    30
i .   +    .    40
i .   +    .    43
i .   +    .    46
i .   +    .    35
i .   +    .    49
i .   +    .05  30

s

; REVERB
; ins strt dur
i 199 0 122

t 0 120

; HIHAT LOOP
{ 32 CNT
; ins strt            dur amp(1-100) verb
i 2   [0.07+($CNT*4)] 1   57         .4
i 2   [1.07+($CNT*4)] 1   55         .4
i 2   [2.07+($CNT*4)] 1   63         .4
i 2   [3.07+($CNT*4)] .72 60         .4
i 2   [3.81+($CNT*4)] .28 53         .4
}

; 1st BD hit

i 3 0 .5 120

; BD AND SNARE LOOP

; ins        strt    dur  amp(1-100)
{ 8 CNT
i 4 [2     +($CNT*16)]  .5  60
i 3 [4.8   +($CNT*16)]  .3  20
i 3 [5     +($CNT*16)]  .5  50
i 4 [6     +($CNT*16)]  .5  60
i 4 [6.7   +($CNT*16)]  .5  45
i 4 [7.45  +($CNT*16)]  .5  20
i 4 [8.2   +($CNT*16)]  .5  10
i 4 [8.93  +($CNT*16)]  .5  5
i 4 [9.72  +($CNT*16)]  .5  2
i 3 [7.8   +($CNT*16)]  .15 20
i 3 [8     +($CNT*16)]  .5  50
i 4 [10    +($CNT*16)]  .5  60
i 3 [12    +($CNT*16)]  .5  55
i 3 [12.6  +($CNT*16)]  .5  45
i 3 [13.4  +($CNT*16)]  .5  30
i 3 [14.4  +($CNT*16)]  .5  15
i 3 [15.6  +($CNT*16)]  .5  5
i 4 [15    +($CNT*16)]  .1  1
i 4 [15.1  +($CNT*16)]  .   >
i 4 [15.2  +($CNT*16)]  .   >
i 4 [15.3  +($CNT*16)]  .   >
i 4 [15.4  +($CNT*16)]  .   >
i 4 [15.5  +($CNT*16)]  .   >
i 4 [15.6  +($CNT*16)]  .   >
i 4 [15.7  +($CNT*16)]  .   >
i 4 [15.8  +($CNT*16)]  .   >
i 4 [15.9  +($CNT*16)]  .   >
i 4 [16    +($CNT*16)]  .   >
i 4 [16.1  +($CNT*16)]  .   >
i 4 [16.2  +($CNT*16)]  .   >
i 4 [16.3  +($CNT*16)]  .   >
i 4 [16.4  +($CNT*16)]  .   >
i 4 [16.6  +($CNT*16)]  .   >
i 4 [16.7  +($CNT*16)]  .   >
i 4 [16.8  +($CNT*16)]  .   >
i 4 [17    +($CNT*16)]  .   >
i 4 [17.1  +($CNT*16)]  .   >
i 4 [17.2  +($CNT*16)]  .   >
i 4 [17.3  +($CNT*16)]  .   >
i 4 [17.4  +($CNT*16)]  .   >
i 4 [17.5  +($CNT*16)]  .   23
i 3 [16     +($CNT*16)] .5  50
}

; SPACE SHIP NOISE

; ins strt dur amp frq

i 5 0 16 70 7.00
i 5 . .  65 7.07
i 5 . .  50 8.035

i 5 32 16 75 6.00
i 5 50 6  75 9.00
i 5 56 6  75 10.00
i 5 62 6  75 4.00
i 5 68 6  75 8.00
i 5 72 6  75 11.00
i 5 76 6  75 4.03
i 5 79 6  75 2.07
i 5 85 6  75 6.00
i 5 90 6  75 3.00

; BASSLINE
{ 2 CNT
; ins strt    dur amp     frq     fn  vibdelay vibdepth    fadetime pan (o to 1)
i 121 [31.00+($CNT*64)] 1  73 5.08 2 2 4 3 .6
i 121 [32.00+($CNT*64)] 10 73 6.00 2 2 4 3

i 121 [47.00+($CNT*64)] 1  73 5.08 2 2 4 3 .4
i 121 [47.70+($CNT*64)] 1  66 6.08 2 2 4 3
i 121 [48.10+($CNT*64)] 10 73 6.00 2 2 4 3
}
i 121 63.00 1  73 5.08 2 2 4 3 .6
i 121 64.00 10 73 6.00 2 2 4 3

i 121 79.00 1  73 5.08 2 2 4 3 .4
i 121 79.70 1  66 6.08 2 2 4 3
i 121 80.10 10 73 6.00 2 2 4 3

; CHORDS
{ 7 CNT
; ins strt           dur amp(1-100) frequency
i 1   [16+($CNT*16)] 4   80         7.00
i 1   [16+($CNT*16)] .   75         7.07
i 1   [16+($CNT*16)] .   60         8.035
i 1   [20+($CNT*16)] 4   80         7.03
i 1   [20+($CNT*16)] .   75         7.10
i 1   [20+($CNT*16)] .   60         8.065
i 1   [24+($CNT*16)] 8   70         6.09
i 1   [24+($CNT*16)] .   65         7.04
i 1   [24+($CNT*16)] .   60         8.005
}

; MELODY
; ins strt  dur amp     frq     fn  vibdelay vibdepth    fadetime pan (o to 1)
i 121 80.5  .2 73 8.09  2 2 4 3 .5
i 121 80.75 .2 71 8.09  2 2 4 3 .
i 121 81    .2 69 8.09  2 2 4 3 .
i 121 81.25 .2 73 8.035 2 2 4 3 .

i 121 82    .2 73 8.05  2 2 4 3 .7
i 121 82.25 .2 73 8.025 2 2 4 3 .
i 121 82.5  .2 73 8.06  2 2 4 3 .
i 121 82.75 .2 73 8.005 2 2 4 3 .

i 121 83.25 .2 73 8.00 2 2 4 3 .3
i 121 83.50 .2 73 8.00 2 2 4 3 .
i 121 83.75 .2 73 8.00 2 2 4 3 .

i 121 84.00 .7 73 8.05 2 2 4 3
i 121 84.50 .2 73 8.00 2 2 4 3
i 121 84.75 .2 73 8.00 2 2 4 3
i 121 85.00 .2 73 8.00 2 2 4 3
i 121 85.32 .2 73 8.00 2 2 4 3
i 121 85.50 .2 73 8.00 2 2 4 3

i 121 89   6 65 8.005 2 2 4 2   .4
i 121 89.1 6 65 8.035 2 2 4 2   >
i 121 89.2 6 65 7.09  2 2 4 2.5 >
i 121 89.3 6 65 8.11  2 2 8 1   .6

i 121 92.00 .2  73 7.06  2 2 4 3
i 121 92.50 .2  73 7.06  2 2 4 3
i 121 92.75 .2  73 7.06  2 2 4 3
i 121 93.05 .2  73 8.025 2 2 4 3
i 121 93.25 .15 73 8.028 2 2 4 3
i 121 93.40 .4  73 8.035 2 2 4 3
i 121 93.75 .2  73 8.01  2 2 4 3
i 121 94.00 .2  73 8.035 2 2 4 3
i 121 94.35 .2  73 7.11  2 2 4 3

i 121 102.00 .2  68 7.06  2 2 4 3 .7
i 121 102.50 .2  68 7.06  2 2 4 3
i 121 102.75 .2  68 7.06  2 2 4 3
i 121 103.05 .2  68 8.025 2 2 4 3
i 121 103.25 .15 68 8.028 2 2 4 3
i 121 103.40 .4  68 8.035 2 2 4 3
i 121 103.75 .2  68 8.01  2 2 4 3
i 121 104.00 .2  68 8.035 2 2 4 3
i 121 104.35 .2  68 7.11  2 2 4 3

i 121 108.00 .2  64 7.06  2 2 4 3 .4
i 121 108.50 .2  .  7.06  2 2 4 3
i 121 108.75 .2  .  7.06  2 2 4 3
i 121 109.05 .2  .  8.025 2 2 4 3
i 121 109.25 .15 .  8.028 2 2 4 3
i 121 109.40 .4  .  8.035 2 2 4 3
i 121 109.75 .2  .  8.01  2 2 4 3
i 121 110.00 .2  .  8.035 2 2 4 3
i 121 110.35 .2  .  7.11  2 2 4 3

e
</CsScore>
</CsoundSynthesizer>
