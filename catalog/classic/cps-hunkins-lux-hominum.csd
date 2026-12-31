<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-lux-hominum.csd: Lux Hominum
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; LUX HOMINUM ARTHUR B. HUNKINS 1995
; PROGRAMMED IN CSOUND
; VERSION WITHOUT SCORE11 PREPROCESSING
; USE WITH lux.sco

; In him was life
; and that life was the light of men.
; John 1:4

; sr        =         44100
; quality/clarity deteriorates below about 30000
; kr        =         4410
; set to sr / 10
; ksmps     =         10

gitrans   =         0  ; transpose range (1.0=octave): -.25 to +.58
giwave    =         1  ; wave choices: 1=sine, 2=pseudo-triangle
givers    =         1  ; version choices: 1, 2, 3 (diff mod indexes)
givers    =         (giwave == 1? givers: givers + 3)

          instr     1, 16

kamp      linen     1, 12, p3, 12
kamp2     table     kamp * 511, 5
ifreq     =         cpsoct(8.00 + gitrans)
ifreq     =         (p1 == 1? ifreq: ifreq * 2)
iamult    =         (p1 == 1? 6000: 4500)
kamp3     =         kamp2 * iamult
kamp4     randi     kamp3 * .075, 22
a1        oscil     kamp3 + kamp4, ifreq, 1
kpan      linseg    0, 12, .5, p3 - 24, .5, 12, .42
a2, a3, a4, a5 pan       a1, (p1 == 1? 1 - kpan: kpan), 1, 13, 1
          outs      (a2/10923)*0.143, (a3/10923)*0.143
          endin

          instr     2, 15

kamp      linen     1, 12, p3, 12
kamp2     table     kamp * 511, 5
ifreq     =         cpsoct(8.00 + gitrans)
iamult    =         (p1 == 2? 8500: 9000)
kamp3     =         kamp2 * iamult
kamp4     randi     kamp3 * .09, 22
a1        oscil     kamp3 + kamp4, ifreq, (p1 == 2? 3: 4)
kpan      linseg    0, 12, .5, p3 - 24, .5, 12, .42
a2, a3, a4, a5 pan       a1, (p1 == 2? kpan: 1 - kpan), 1, 13, 1
          outs      (a2/10923)*0.143, (a3/10923)*0.143
          endin

          instr     3, 4

kamp      linen     1, 12, p3, 12
kamp2     table     kamp * 511, 5
icar      table     p4 * 2 - 2, givers + 6
iamult    table     p4 * 2 - 1, givers + 6
kamp3     =         kamp2 * iamult
kamp4     randi     kamp3 * .04, 22
imod      table     p4 - 1, 6
ifreq     =         cpsoct(8.00 + gitrans)
ifreqc    =         ifreq * icar
ifreqm    =         ifreq * imod
kindex    randi     .15, 20
a1        oscil     ifreqm * kamp * (4.85 + kindex), ifreqm, giwave
a2        oscil     10000 * (kamp3 + kamp4), ifreqc + a1, 1
kpan      linseg    .5, 12, 1, p3 - 24, 1, 12, .85
a3, a4, a5, a6 pan       a2, (p1 == 3? 1 - kpan: kpan), 1, 13, 1
          outs      (a3/10923)*0.143, (a4/10923)*0.143
          endin
</CsInstruments>
<CsScore>
; LUX HOMINUM ARTHUR B. HUNKINS 1995
; PROGRAMMED IN CSOUND
; FIXED START TIMES
; THIS SCORE NOT PROCESSED BY SCORE11
; FOR USE WITH lux.orc

f 1 0 2048 10 1  ; hi-res sine
f 2 0 2048 9 1 1 0 3 .111 180 5 .004 0  ; hi-res pseudo-triangle
f 3 0 2048 -8 -1 1 -.995 511 1 511 -.995 1 -1  ; single peak hi-res sine
f 4 0 2048 -8 -1 1 -.995 511 1 511 -.995 1 -1 1 -.995 511 1 511 -.995 1 -1  ; double peak hi-res sine
f 5 0 512 -8 0 256 .3 256 1 256 3.33 256 11  ; sone curve conversion table
f 6 0 16 -2 .5 1 2 3 4 5 6 7 8 9 10 12  ; mod freq mult fac
f 7 0 32 -2 .5 1.05 2 1.35 1 1.05 .5 .75 2 .95 1 .9 .5 1.15 2 1.25 1 1.3 .5 1.3 2 1.45 1 1.15  ; carrier freq mult fac 1
f 8 0 32 -2 1 1.3 .5 .95 2 1 1 .85 .5 .9 2 1.2 1 1.4 .5 1.1 2 1.1 1 1.25 .5 1.4 2 1.45  ; carrier freq mult fac 2
f 9 0 32 -2 2 .9 1 1.05 .5 .95 2 .9 1 .95 .5 1.1 2 1.1 1 1.2 .5 1.25 2 1.2 1 1.15 .5 1.15  ; carrier freq mult fac 3
f 10 0 32 -2 .5 .85 2 .95 1 1.3 .5 .8 2 1.05 1 .85 .5 .8 2 1.15 1 1.2 .5 1.15 2 1.2 1 1.3  ; carrier freq mult fac 1--triangle
f 11 0 32 -2 1 1 .5 1.15 2 .9 1 1 .5 .8 2 .95 1 1 .5 .95 2 1 1 1.15 .5 1.05 2 1.15  ; carrier freq mult fac 2--triangle
f 12 0 32 -2 2 1.05 1 1.1 .5 1.1 2 .85 1 .9 .5 .95 2 1.1 1 1.15 .5 1.2 2 1.25 1 1.1 .5 1.2  ; carrier freq mult fac 3--triangle
f 13 0 8193 -9 .25 1 0  ; first quad sin

; The tempo indicated below (60) may be changed to any speed between 40-66

t0 40

; modify the final (tone color) values for i3 and i4 lines below as follows:
; if 1-6, any other integer between 1-6 (i3)
; if 7-12, any other integer between 7-12 (i4)
; use each integer ONCE ONLY

i 1  1   56
i 2  25  72
i 3  65  72 1  ; exchange 1 with any exclusive integer 1-6
i 4  105 72 7  ; exchange 7 with any exclusive integer 7-12
i 3  145 72 2  ; exchange 2 with any exclusive integer 1-6
i 4  185 72 8  ; exchange 8 with any exclusive integer 7-12
i 3  225 72 3  ; exchange 3 with any exclusive integer 1-6
i 4  265 72 9  ; exchange 9 with any exclusive integer 7-12
i 3  305 72 4  ; exchange 4 with any exclusive integer 1-6
i 4  345 72 10  ; exchange 10 with any exclusive integer 7-12
i 3  385 72 5  ; exchange 5 with any exclusive integer 1-6
i 4  425 72 11  ; exchange 11 with any exclusive integer 7-12
i 3  465 72 6  ; exchange 6 with any exclusive integer 1-6
i 4  505 72 12  ; exchange 12 with any exclusive integer 7-12
i 15 545 72
i 16 585 54
</CsScore>
</CsoundSynthesizer>
