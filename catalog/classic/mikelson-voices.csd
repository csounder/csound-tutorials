<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-voices.csd: A Voice That Begins with a Consonant
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VOICES
; SUMMED FOF GENERATORS
; CODED: 3/1/97 HANS MIKELSON

          instr     1
; MALE VOICE
idur      =         p3
ifq       =         p4

k1        oscil     2, 4, 1                    ; VIBRATO
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; OCTAVIATION COEFFICIENT

; MALE EEE
imeef1    =         270
imeef2    =         2290
imeef3    =         3010

; MALE I
imif1     =         390
imif2     =         1990
imif3     =         2550

; MALE AHH
imahhf1   =         55
imahhf2   =         120
imahhf3   =         200

; CONSONANT
kmf1      linseg    1800, .2, imahhf1, p3, imeef1
kmf2      linseg    1800, .2, imahhf2, p3, imeef2
kmf3      linseg    1800, .2, imahhf3, p3, imeef3

; xamp  xfund   xform kband kris kdur  kdec           ifna   idur
a1        fof       .305, ifq+k1, kmf1, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       .209, ifq+k1, kmf2, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       .0563, ifq+k1, kmf3, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1

asum      =         (a1 + a2 + a3) * p5 / 10
aout      butterlp  asum, 200
          outall    aout

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_33_1.SC
; CODED: JPG 3/94
; GEN FUNCTIONS
t 0 240
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5
; SCORE

; istart idur ifq ivol  (1-10)
i 1      0    4   55    5
i 1      2    6   240   5
i 1      8    8   174.6 5
i 1      10   6   440   3
i 1      16   8   132.8 4
i 1      20   4   174.6 4
i 1      24   2   196   3
i 1      26   2   132.8 4

e
</CsScore>
</CsoundSynthesizer>
