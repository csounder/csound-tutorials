<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-karfisfinal.csd: Final Orchestra Project
; Olivier Karfis. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FINAL  ORCHESTRA PROJECT

; NEW PANNED PLUCKED INSTRUMENT WITH
; CHOICE OF DYNAMIC PANNING, STRETCH FACTOR AND PITCH
; FOSCIL BASED INSTRUMENT WITH CHOICE OF DYNAMIC PANNING
; MODULATING CARRIER AND MODULATOR AND PITCH MODULATION
; NOISE BASED ISTRUMENT WITH DYNAMIC PANNING, CHOISE OF BAND
; WIDTH, AND MODULAR PITCH GLISSANDO

          instr     1

imethod   =         p4                              ; TYPE OF PLUCK
ipitch    =         cpspch(p5)                      ; PITCH OF THE PLUCK OPCODE

istrtpos  =         p6                              ; PANNING INFORMATION
ipantime  =         p7
istereopos =         p8

iamp      =         ampdb(p9)                       ; AMPLITUDE ID DB OF PLUCK SIGNAL

iparm1    =         p10                             ; ROUGHNESS AND STRETCH FACTORS
iparm2    =         p11

klocapan  line      istrtpos, ipantime, istereopos  ; PANNING EFFECT WITH START,RATE AND END
kloca     =         sqrt(limit(klocapan, 0, 1))     ; TRANSFORMS INTO LINEAR STEREO

asound    pluck     iamp, ipitch, ipitch, 1, imethod, iparm1, iparm2

          outs      (asound*kloca)/60681, (asound*(1-kloca))/60681

          endin

          instr     2

ipitchatk =         p4                              ; pitch glissando start time
ipitchrelease =         p5                          ; pitch release time
ipitch    =         cpspch(p6)                      ; pitch of the foscil note

istrtpos  =         p7                              ; panning information
ipantime  =         p8
istereopos =         p9

iamp      =         ampdb(p10)                      ; amplitude id dB of pluck signal

iatk      =         p11                             ; amplitude envelope attack
irelease  =         p12                             ; and its release time

kpitchenv linseg    0, ipitchatk, ipitch, p3, ipitch, ipitchrelease, 0
kampenv   linseg    0, iatk, iamp, p3, iamp, irelease, 10

kmod1     oscil     1, 6, 1                         ; modulator's modulation
kmod      =         kmod1+6

kcar1     oscil     1, 5, 1, .5                     ; carrier's modulation
kcar      =         kcar1+5

klocapan  line      istrtpos, ipantime, istereopos  ; panning effect with start,rate and end
kloca     =         sqrt(limit(klocapan, 0, 1))     ; transforms into linear stereo

asound    foscil    kampenv, kpitchenv, kcar, kmod, 1, 1

          outs      (asound*kloca)/60681, (asound*(1-kloca))/60681

          endin

          instr     3

iptchstrt =         cpspch(p4)
igliss    =         p5
inote     =         cpspch(p6)
kbw       =         p7
istrtpos  =         p8
ipantime  =         p9
istereopos =         p10
iamp      =         p11

kcfs      line      iptchstrt, igliss, 1            ; pitch glissando
klocapan  line      istrtpos, ipantime, istereopos  ; stereo positioning
kloca     =         sqrt(limit(klocapan, 0, 1))     ; linear panning

kdeclick  linen     p11, 3, p3, 0.1                 ; declicker algorithm ??????

anoise    rand      10000
apitch    =         anoise*kdeclick

apitch1   reson     apitch, inote*kcfs, kbw, 1      ; reson filter pitch and bw

afin      balance   apitch1, anoise                 ; restores gain to score's p11 value

          outs      (afin*(1-kloca))/60681, (afin*kloca)/60681

          endin
</CsInstruments>
<CsScore>
; FINAL PROJECT SCORE

; score for the final.orc file

f 1 0 1024 10 1
t 0 50

; INTRUMENT 1 : PLUCK INSTRUMENT

; ins strt dur imethod ipitch istrtpos ipantime istereopos kamp iparm1 iparm2
i 1   13   .5  4       6.0    .1       .5       1          0    .1     5
i 1   +    .   4       6.0    1        .5       .1         0    .      4
i 1   +    .   4       6.0    .1       .5       .5         0    .      3
i 1   +    .   4       6.0    .1       .5       .7         0    .      2
i 1   +    .   4       6.0    .8       .5       .8         0    .      4
i 1   +    .   4       6.0    .3       .5       1          0    .      1
i 1   +    .   4       5.0    1        .5       .3         0    .3     8
i 1   +    .   4       5.02   .1       .5       .4         60   .      6
i 1   +    .   4       7.03   .1       .5       .5         60   .      5
i 1   +    .   4       5.05   .1       .5       1          60   .8     10
i 1   +    .   4       7.11   .1       .5       .7         55   .      8
i 1   +    .   4       5.01   .1       .5       .8         65   .      6
i 1   +    .   4       7.11   1        .5       1          60   .      5
i 1   +    .   4       8.0    .1       .5       .3         65   .2     6
i 1   +    .   4       8.03   1        .5       .4         65   .      7
i 1   +    .   4       8.10   .1       .5       .5         67   .      8
i 1   +    .   4       6.10   .1       .5       .6         60   .9     9
i 1   +    .   4       8.02   1        .5       .1         60   .      10

; INSTRUMENT 2 : FOSCIL INSTRUMENT

; ins strt dur patk prel pitch strtpos pantime stereopos iamp atk release
i 2   0    10  3    2    4.00  .5      10      .1        80   1   5
i 2   +    5   3    2    4.00  .5      5       1         40   1   5
i 2   +    .   1    2    4.00  .5      5       1         40   2   0
i 2   +    .   3    1    4.00  1       4       .5        50   1   0

; INSTRUMENT 3 ; NOISE PANNING

; ins  strt     dur  ipchstrt igliss     inote kbw istrtpos  ipantime istereopos iamp

i 3 2 2 4.0 2  8.0 20 0.1 1   0.5 40
i 3 4 3 3.0 3  3.7 20 1   2.5 0.5 50
i 3 + 2 8.0 5  6.0 5  1   2   0.1 55
i 3 + 1 5.0 .5 3.0 20 .1  1   1   45

i 3 + 8 3.0 3 3.7 20 1 2.5 0.5 50
e
</CsScore>
</CsoundSynthesizer>
