<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-awash.csd: Awash
; Knorr, with voices by Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VOICES
; synthesis:    FOF(45)
; Summed FOF generators(33)
; coded:        3/27/96 Hans Mikelson

gacmbl    init      0
gacmbr    init      0
garvbl    init      0
garvbr    init      0
gkaosb    init      0
gkaosp    init      0
gkaost    init      0
          instr     1999                       ; the end
          event_i   "e", 0, 30
          endin

          instr     175
idur      =         p3
gkaost    randh     int(31), 10                ; RANDOM NUMBER GENERATOR FOR TABLE LOOKUP
kaos      randh     1, 10
gkaosp    =         abs(kaos)                  ; RANDOM NUMBER GENERATOR FOR PAN
gkaosb    randh     int(10), 10                ; Random number generator for bass table lookup
          endin

          instr     1
; Male Aaaaah
idur      =         p3
ifq       =         cpspch(p4)
iamp      =         ampdb(p5)
irvbsnd   =         p6
icmbsnd   =         p7

kpan      =         .1                         ; pan lfo
k1        oscil     1.1, 3, 1                  ; vibrato
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; octaviation coefficient
kenv      linseg    0, .2*idur, 1, .3*idur, 1, .4*idur, 0, .1*idur, 0 ; overall amp env
; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
; Base amplitude of 20000

a1        fof       ampdb(96), ifq+k1, 600, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       ampdb(89), ifq+k1, 1040, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       ampdb(87), ifq+k1, 2250, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       ampdb(84), ifq+k1, 2450, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       ampdb(78), ifq+k1, 2750, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a6        oscil     ampdb(96), ifq, 1
asig      =         kenv*((a1 + a2 + a3 + a4 + a5 + a6 ) * p5 / 10)

          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768

garvbl    =         garvbl+(irvbsnd*asig*kpan)
garvbr    =         garvbr+irvbsnd*(asig*(1-kpan))
gacmbl    =         gacmbl+(icmbsnd*asig*kpan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-kpan))
          endin

          instr     2
; Male OOOOH
idur      =         p3
ifq       =         cpspch(p4)
iamp      =         ampdb(p5)
irvbsnd   =         p6
icmbsnd   =         p7
kpan      =         .9
k1        oscil     1.1, 3.5, 1                ; vibrato
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; octaviation coefficient
kenv      linseg    0, .2*idur, 1, .3*idur, 1, .49*idur, 0, .01*idur, 0 ; overall amp env
; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
; Base amplitude of 20000

a1        fof       ampdb(96), ifq+k1, 350, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       ampdb(76), ifq+k1, 600, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       ampdb(77), ifq+k1, 2700, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       ampdb(84), ifq+k1, 2900, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       ampdb(70), ifq+k1, 3300, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
; a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

asig      =         kenv*((a1 + a2 + a3 + a4 + a5 ) * p5 / 10)

          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768

garvbl    =         garvbl+(irvbsnd*asig*kpan)
garvbr    =         garvbr+irvbsnd*(asig*(1-kpan))
gacmbl    =         gacmbl+(icmbsnd*asig*kpan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-kpan))
          endin

          instr     3
; alto oooo
idur      =         p3
ifq       =         cpspch(p4)
iamp      =         ampdb(p5)
irvbsnd   =         p6*2
icmbsnd   =         p7*2

kpan      oscil     1, .3, 1                   ; pan lfo
k1        oscil     1.1, 3.1, 1                ; vibrato
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; octaviation coefficient
kenv      linseg    0, .2*idur, 1, .3*idur, 1, .4*idur, 0, .1*idur, 0 ; overall amp env
knote     expseg    cpspch(p8), p9*idur, cpspch(p8), .05*idur, cpspch(p10), p11*idur, cpspch(p10), .05*idur, cpspch(p12), p13*idur, cpspch(p12)
; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
; Base amplitude of 20000

a1        fof       ampdb(96), knote+k1, 325, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       ampdb(86), knote+k1, 700, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       ampdb(66), knote+k1, 2350, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       ampdb(56), knote+k1, 3500, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       ampdb(32), knote+k1, 4950, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
; a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

asig      =         kenv*((a1 + a2 + a3 + a4 + a5 ) * p5 / 10)

          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768

garvbl    =         garvbl+(irvbsnd*asig*kpan)
garvbr    =         garvbr+irvbsnd*(asig*(1-kpan))
gacmbl    =         gacmbl+(icmbsnd*asig*kpan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-kpan))
          endin

          instr     140                        ; same as instr3 + lfo
; alto oooo
idur      =         p3
ifq       =         cpspch(p4)
iamp      =         ampdb(p5)
irvbsnd   =         p6
icmbsnd   =         p7
ilfo      =         p14                        ; lfo rate
klfo      oscil     1, ilfo, 2
krand     rand      1, 1
khum      =         abs (1/krand)
kpan      oscil     1, .3, 1                   ; pan lfo
k1        oscil     1.5, .3+khum, 1            ; vibrato with random speed variation
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; octaviation coefficient
kenv      linseg    0, .2*idur, 1, .3*idur, 1, .4*idur, 0, .1*idur, 0 ; overall amp env
knote     linseg    cpspch(p8), p9*idur, cpspch(p8), .05*idur, cpspch(p10), p11*idur, cpspch(p10), .05*idur, cpspch(p12), p13*idur, cpspch(p12)
; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
; Base amplitude of 20000

a1        fof       klfo*ampdb(96), knote+k1, 325, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       klfo*ampdb(86), knote+k1, 700, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       klfo*ampdb(66), knote+k1, 2350, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       klfo*ampdb(56), knote+k1, 3500, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       klfo*ampdb(32), knote+k1, 4950, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
; a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

asig      =         kenv*((a1 + a2 + a3 + a4 + a5 ) * p5 / 10)

          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768

garvbl    =         garvbl+(irvbsnd*asig*kpan)
garvbr    =         garvbr+irvbsnd*(asig*(1-kpan))
gacmbl    =         gacmbl+(icmbsnd*asig*kpan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-kpan))
          endin

          instr     5                          ; Based on the Volkov inst for Night from Csound Catalog:Internet
iamp      =         ampdb(p4)/2
inote     =         cpspch(p5)
ipan      =         p8
if1       =         0
if2       =         0
ind1      =         35
ind2      =         30
irvbsnd   =         p9*.5
icmbsnd   =         p10*.5
k1        linseg    0, p3/2, iamp, p3/2, 0
a3        pluck     k1, inote*.997, ind1, if1, 3
a2        pluck     k1, inote*1.003, ind1, if1, 3
; a1            pluck   k1,inote,ind1,if1,3
aplk1     =         a2+a3

k2        linseg    0, p3*.66, iamp*1.2, p3/3, 0
a6        pluck     k2, inote*.995, ind2, if2, 3
a5        pluck     k2, inote*1.005, ind2, if2, 3
; a4            pluck   k2,inote,ind2,if2,1
aplk2     =         (a5+a6)*1.2
apluck    =         aplk1+aplk2
          outs      ((apluck*ipan*.4))/32768, ((apluck*(1-ipan)*.4))/32768

garvbl    =         garvbl+(irvbsnd*apluck*ipan)
garvbr    =         garvbr+irvbsnd*(apluck*(1-ipan))
gacmbl    =         gacmbl+(icmbsnd*apluck*ipan)
gacmbr    =         gacmbr+icmbsnd*(apluck*(1-ipan))
          endin

          instr     6
; alto "i"
idur      =         p3
ifq       =         cpspch(p4)
iamp      =         ampdb(p5)
irvbsnd   =         p6
icmbsnd   =         p7
kpan      =         .9
k1        oscil     1.1, 3.5, 1                ; vibrato
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; octaviation coefficient
kenv      linseg    0, .2*idur, 1, .3*idur, 1, .49*idur, 0, .01*idur, 0 ; overall amp env
; koct                      iolaps  ifnb
; xamp  xfund  xform    kband kris  kdur  kdec    ifna    idur
; Base amplitude of 20000

a1        fof       ampdb(96), ifq+k1, 350, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       ampdb(76), ifq+k1, 1700, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       ampdb(66), ifq+k1, 2700, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       ampdb(60), ifq+k1, 3700, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       ampdb(36), ifq+k1, 4950, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
; a6 fof      5833,ifq+k1,  428, k2, 200, .003, .017, .005, 10, 1,19, idur, 0, 1

asig      =         kenv*((a1 + a2 + a3 + a4 + a5 ) * p5 / 10)

          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768
          endin

          instr     4                          ; plucked panning background inst #1
idur      =         p3
iamp      =         ampdb(p4)
itab      =         2
irvbsnd   =         p5
icmbsnd   =         p6
kpan      =         gkaosp
kindex    randh     int(31), 10
kpitch    table     abs(gkaost), 7
asig      pluck     iamp, cpspch(kpitch), 440, 6, 1
          outs      ((asig*kpan*.4))/32768, ((asig*(1-kpan)*.4))/32768
garvbl    =         garvbl+(irvbsnd*asig*kpan)
garvbr    =         garvbr+irvbsnd*(asig*(1-kpan))
gacmbl    =         gacmbl+(icmbsnd*asig*kpan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-kpan))
          endin

          instr     11                         ; panning bass inst
idur      =         p3
iamp      =         ampdb(p4)
itab      =         2
irvbsnd   =         p5
icmbsnd   =         p6
ipan      =         .5
kenv      linen     iamp, .5, idur, .5
kpitch    table     abs(gkaosb), 9
asig      oscil     kenv, cpspch(kpitch), 1
          outs      ((asig*ipan*.3))/32768, ((asig*(1-ipan)*.3))/32768
garvbl    =         garvbl+(irvbsnd*asig*ipan)
garvbr    =         garvbr+irvbsnd*(asig*(1-ipan))
gacmbl    =         gacmbl+(icmbsnd*asig*ipan)
gacmbr    =         gacmbr+icmbsnd*(asig*(1-ipan))
          endin

          instr     20                         ; KICK DRUM
idur      =         p3
inamp     =         ampdb(p4)                  ; noise amp
iffrq     =         p5                         ; ffrq = center frq or cutoff frq for butter filter
inatk     =         p6                         ; attack time for env on filter
indec     =         p7                         ; decay time for env on filter
indur     =         p8                         ; dur for noise transient
idurt     =         p9                         ; dur for oscil tone
ifrqt     =         p10                        ; frq for oscil tone
iampt     =         ampdb(p11)                 ; amp " " "
iatkt     =         p12                        ; atk " "
idect     =         p13                        ; dec " "
ioamp     =         ampdb(p14)                 ; overall amp
kenv2     linen     iampt, iatkt, idurt, idect
kline     line      ifrqt, .5*idurt, .90*ifrqt
aton      oscil     kenv2, kline, 1
kenv1     linen     iffrq, inatk, indur, indec
asig      rand      10000
afilt     butlp     asig, kenv1
amix1     =         afilt+aton
kenv      linen     ioamp, 0, idur, idur
amix      =         amix1*kenv*.2
          outs      amix/32768, amix/32768
          endin

          instr     21                         ; SNARE DRUM
idur      =         p3
inamp     =         ampdb(p4)                  ; noise amp
iffrq     =         p5                         ; ffrq = center frq or cutoff frq for butter filter
inatk     =         p6                         ; attack time for env on filter
indec     =         p7                         ; decay time for env on filter
indur     =         p8                         ; dur for snare sound
idurt     =         p9                         ; dur for oscil tone
ifrqt     =         p10                        ; frq for oscil tone
iampt     =         ampdb(p11)                 ; amp " " "
iatkt     =         p12                        ; atk " "
idect     =         p13                        ; dec " "
ioamp     =         ampdb(p14)                 ; overall amp
itransamp =         p15                        ; amp for transient
itransfrq =         p16                        ; center frq or cutoff for butter filter
itransatk =         p17                        ; attack time for env on filter
itransdur =         p18                        ; decay time for env on filter
itransdec =         p19                        ; dur of transient

kenv3     linen     iampt, iatkt, idurt, idect
kline     line      ifrqt, .2*idurt, .98*ifrqt ; ramp for dur + frq change of tone
aton      oscil     kenv3, kline, 1

kenv2     linen     iffrq, inatk, indur, indec
asig2     rand      10000
afilt     butlp     asig2, kenv2

kenv1     linen     itransfrq, itransatk, itransdur, itransdec
asig1     rand      10000
atrans    butlp     asig1, kenv1

amix1     =         afilt+aton+atrans
kenv      linen     ioamp, 0, idur, idur
amix      =         amix1*kenv*.2
          outs      amix/32768, amix/32768
          endin

          instr     22                         ; HI-HAT
idur      =         p3
inamp     =         ampdb(p4)                  ; noise amp
iffrq     =         p5                         ; ffrq = center frq or cutoff frq for butter filter
inatk     =         p6                         ; attack time for env on filter
indec     =         p7                         ; decay time for env on filter
indur     =         p8                         ; dur for snare sound
idurt     =         p9                         ; dur for oscil tone
ifrqt     =         p10                        ; frq for oscil tone
iampt     =         ampdb(p11)                 ; amp " " "
iatkt     =         p12                        ; atk " "
idect     =         p13                        ; dec " "
ioamp     =         ampdb(p14)                 ; overall amp
itransamp =         p15                        ; amp for transient
itransfrq =         p16                        ; center frq or cutoff for butter filter
itransatk =         p17                        ; attack time for env on filter
itransdur =         p18                        ; decay time for env on filter
itransdec =         p19                        ; dur of transient

kenv3     linen     iampt, iatkt, idurt, idect
kline     line      ifrqt, .2*idurt, ifrqt     ; ramp for dur + frq change of tone
aton      oscil     kenv3, kline, 1

kenv2     linen     iffrq, inatk, indur, indec
asig2     rand      10000
afilt     butbp     asig2, kenv2, iffrq/2

; kenv1    linen     itransfrq, itransatk, itransdur, itransdec
; asig1   rand      10000
; atrans  butbp     asig1, kenv1, itransfrq/2

amix1     =         aton+afilt
kenv      linen     ioamp, 0, idur, idur
amix      =         (amix1*kenv)*.2
          outs      (.75*amix)/32768, (.75*amix)/32768
          endin

          instr     198                        ; global stereo reverb
idur      =         p3
irvbtim   =         p4
ihiatn    =         p5
arvbl     nreverb   garvbl, irvbtim, ihiatn
arvbr     nreverb   garvbl, irvbtim, ihiatn
          outs      (arvbl*.4)/32768, (arvbr*.4)/32768
garvbl    =         0
garvbr    =         0
          endin

          instr     199                        ; global stereo echo
idur      =         p3
itime     =         p4
iloop     =         p5
irvbsnd   =         p6
kenv      linen     1, .01, idur, .01
acombl    comb      gacmbl, itime, iloop, 0
acombr    comb      gacmbr, itime, iloop, 0
          outs      (acombl*kenv*.4)/32768, (acombr*kenv*.4)/32768
gacmbl    =         0
gacmbr    =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
; ACCCI: 45_33_1.SC
; coded: jpg 3/94

; GEN functions

; TEMPO
; t 0 240

; ADVANCE
; a  0  0  99

; F-TABLES
f 1 0 4096 10 1
f 2 0 4096 10 1
f 3 0 65536 10 1  ; sine
f 4 0 65536 19 .5 1 270 1  ; sigmoid rise
f 6 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062
f 7 0 32 -2 4.00 4.07 4.00 4.07 4.00 5.07 5.00 5.00 5.07 5.07 6.00 6.00 6.07 6.07 6.00 7.00 7.07
    7.00 7.07 7.00 8.00 8.00 8.07 8.07 8.00 9.00 9.00 9.00 9.07 9.00 10.00 10.07
f 9 0 32 -2 6.00 6.07 6.00 6.07 6.00 6.07 6.00 6.07 7.00 7.07 6.00 6.07 6.00 6.07 6.00 6.07 6.00
    6.07 7.00 7.07 6.00 6.07 6.00 6.07 6.00 6.07 6.00 6.07 7.00 7.07 6.00 6.02

f 19 0 1024 19 .5 .5 270 .5

; score

; REVERB
; instr strt dur  rvbtime  hi-roll off
i 198 0 99 10 .01

; DELAY
; instr strt dur itime looptime rvbsnd
i 199   0    99  10    .5       .01

; inst3 lengths must equal 0.7
;   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
; C
i 1 0 10 6.00 2   .05 .05
i 2 2 10 7.04 1.5 .05 .05
i 3 4 10 9.00 2   .05 .05 9.00 .2 8.07 .3 8.04 .2

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 9   10 84 6.07 8 5 .4 .05 .05
i . 9.1 10 84 6.09 . . .5 .05 .05
i . 9.2 10 84 7.04 . . .6 .05 .05

; G
i 1 9  10 5.07 2   .05 .05
i 2 11 10 6.11 1.5 .05 .05
; I4  13     10    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6
i 3 13 10 8.02 2 .05 .05 8.02 .1 8.04 .3 8.02 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 18   10 84 6.05 8 5 .4 .05 .05
i . 18.1 10 84 6.07 . . .5 .05 .05
i . 18.2 10 84 7.00 . . .6 .05 .05

; F
i 1 18 10 6.05 2   .05 .05
i 2 20 10 7.09 1.5 .05 .05
i 3 22 10 8.09 2   .05 .05 8.04 .2 8.02 .2 8.00 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 27   10 84 6.00 8 5 .4 .05 .05
i . 27.1 10 84 6.09 . . .5 .05 .05
i . 27.2 10 84 7.04 . . .6 .05 .05

; C
i 1 27 10 6.00 2   .05 .05
i 2 29 10 7.04 1.5 .05 .05
i 3 31 10 8.07 2   .05 .05 8.00 .2 8.02 .2 8.11 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 36   10 84 6.00 8 5 .4 .05 .05
i . 36.1 10 84 6.02 . . .5 .05 .05
i . 36.2 10 84 6.04 . . .6 .05 .05

; Am
i 1 36 10 5.09 2   .05 .05
i 2 38 10 7.00 1.5 .05 .05
i 3 40 10 8.02 2   .05 .05 8.11 .2 9.00 .2 8.11 .3

; PLUCKED PAD
;               amp   pch
;   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 45   10 84 6.05 8 5 .4 .05 .05
i . 45.1 10 84 6.07 . . .5 .05 .05
i . 45.2 10 84 7.00 . . .6 .05 .05

; F
i 1 45 10 6.05 2   .05 .05
i 2 47 10 7.09 1.5 .05 .05
i 3 49 10 8.04 2   .05 .05 9.00 .2 8.09 .2 8.07 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 54   10 84 6.09 8 5 .4 .05 .05
i . 54.1 10 84 7.02 . . .5 .05 .05
i . 54.2 10 84 7.04 . . .6 .05 .05

; Am
i 1 54 10 6.09 2   .05 .05
i 2 56 10 8.00 1.5 .05 .05
i 3 58 10 8.04 2   .05 .05 9.00 .3 8.11 .2 9.00 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 63   10 84 6.07 8 5 .4 .05 .05
i . 63.1 10 84 6.09 . . .5 .05 .05
i . 63.2 10 84 7.04 . . .6 .05 .05

; G
i 1 63 10 5.07 2   .05 .05
i 2 65 10 7.05 1.5 .05 .05
i 3 67 10 8.04 2   .05 .05 8.09 .3 8.07 .1 8.09 .4

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 72   10 84 6.05 8 5 .4 .05 .05
i . 72.1 10 84 6.07 . . .5 .05 .05
i . 72.2 10 84 6.09 . . .6 .05 .05

; F
i 1 72 10 6.05 2   .05 .05
i 2 74 10 8.09 1.5 .05 .05
i 3 76 10 8.04 2   .05 .05 8.09 .3 8.02 .1 7.05 .3

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

i 5 81   10 84 6.00 8 5 .4 .05 .05
i . 81.1 10 84 6.02 . . .5 .05 .05
i . 81.2 10 84 6.04 . . .6 .05 .05

; C
i 1 81 17 6.00 2   .05 .05
i 2 83 15 8.04 1.5 .05 .05
i 3 85 14 8.04 2   .05 .05 8.09 .2 8.02 .1 9.00 .3
s

; Beginning of fast section++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

; ADVANCE
; a  0  0  110

; TEMPO
t 0 150

; BEAT 1  BAR 1###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
i 20 0 2 40 1000 0 .01 .02 1 60 80 0 .1 20
; BEAT 1
; SHORT-KICK
; HI-HATS
i 22 0 .1 40 8000 0 .03 .5 .5 8500 70 0 .25 10 0 5000 0 .03 .03
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      10      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1  BAR 2  ######################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      26      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1 BAR 3 ###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      42      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; Beat 1  bar 4      ##################################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1 BAR 3 ###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      74      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; Beat 1  bar 4      ##################################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; I 20     89       2   40    1000   0     .01    .02          1     60       80     0     .1      20
; SHORT-KICK
; I 20      90       1   40    1000   0     .01    .02          1     60        80     0      .1      20
; HI-HATS
; I 22      89      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22    90        .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     91      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     92      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      92      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; I 20      93       1   40    1000   0     .01    .02          1     60        80     0      .1      20
; BEAT 1
; LONG-KICK
; I 20      94       2   40    1000   0     .01    .02          1     60       80     0     .1      20
; HI-HATS
; I 22      93      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     94    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22      95      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     96      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      95     .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; REVERB
; instr strt dur  rvbtime  hi-roll off
i 198 0 1 15 0

; DELAY
; instr strt dur itime looptime rvbsnd
i 199   0    1   15    .5       .01

; FOF              inst3 lengths must equal 0.7
;   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
; C
i 1 0 8 6.00 2   .05 .05
i 2 0 8 7.04 1.5 .05 .05
i 3 0 8 9.00 2   .05 .05 9.00 .2 8.07 .3 8.04 .2

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; G
; I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; C

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; Am

; PLUCKED PAD
;               amp   pch
;   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; Am

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; G

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; C

; Part ii of fast section++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++

; Advance
; a 0 0 60
; TEMPO

; RANDOM STRT    DUR

; plucked panning background inst
; INST STRT DUR  AMP  RVBSND  CMBSND

; BEAT 1  BAR 1###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      10      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1  BAR 2  ######################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      26      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1 BAR 3 ###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      42      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; Beat 1  bar 4      ##################################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 1 BAR 3 ###################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; BEAT 1
; SHORT-KICK
; HI-HATS
; SNARE

; BEAT 2
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; BEAT 3
; LONG-KICK
; SHORT-KICK
; HI-HATS
; SNARE
; I 21      74      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; BEAT 1
; LONG-KICK
; HI-HATS
; SNARE

; Beat 1  bar 4      ##################################

; NOISE SIDE TONE SIDE Snare or Cymbal transient
;  instr  strt    dur  amp   frq    ATK   DEC   N-dur       T-dur  T-frq   T-amp  T-atk  T-dec   Oamp   amp     frq   atk  dur   dec

; LONG-KICK
; I 20      48       2   40    1000   0     .01    .02          1     60       80     0     .1      20
; BEAT 1
; SHORT-KICK
; I 20      49      1   40    1000   0     .01    .02          1     60        80     0      .1      20
; HI-HATS
; I 22      48     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     49      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     50     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     51      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      50      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 2
; SHORT-KICK
; I 20      52       1   40    1000   0     .01    .02          1     60        80     0      .1      20
; BEAT 1
; LONG-KICK
; I 20      53      2   40    1000   0     .01    .02          1     60       80     0     .1      20
; HI-HATS
; I 22      52     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     53      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22    54    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     55     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      54      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 3
; LONG-KICK
; I 20     56       2   40    1000   0     .01    .02          1     60       80     0     .1      20
; SHORT-KICK
; I 20      57       1   40    1000   0     .01    .02          1     60        80     0      .1      20
; HI-HATS
; I 22      56      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22    57    .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     58      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     59     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      58      .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; BEAT 4
; SHORT-KICK
; I 20      60       1   40    1000   0     .01    .02          1     60        80     0      .1      20
; BEAT 1
; LONG-KICK
; I 20      61       2   40    1000   0     .01    .02          1     60       80     0     .1      20
; HI-HATS
; I 22      60      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     61     .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22      62      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; I 22     63      .1   40    8000   0     .03     .5         .5     8500     70     0     .25     10     0      5000  0     .03    .03
; SNARE
; I 21      63     .5    5    4000   0     .3      .3         .5     200      80     0     .1       8     0      4000  0     .03    .03

; REVERB
; instr strt dur  rvbtime  hi-roll off

; DELAY
; instr strt dur  itime  looptime     rvbsnd

; FOF              inst3 lengths must equal 0.7
;   istart idur  ifq  ivol (1-10)  irvb    icmb      note1  length   note2   length   note3  length  lfo rate(instr4)
; C

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; G
; I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; C

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; Am

; PLUCKED PAD
;               amp   pch
;   st     dur    p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; Am

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; G

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; C

; ENDING+++++++++++++++++

; t 0 60
; C

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; G
; I4 8     8    8.02     1       .05       .05     8.02    .1      8.04     .3     8.02    .3       6

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; F

; PLUCKED PAD
;               amp   pch
;   st     dur   p4    p5    p6   p7  p8     p9   p10  p11  p12  p13

; C
</CsScore>
</CsoundSynthesizer>
