<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-kidsahh.csd: A Small Choir
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VOICES
; synthesis:  FOF(45)
; Summed FOF generators(33)
; coded:   3/27/96 Hans Mikelson

          instr     1
; MALE AAAAAH
idur      =         p3
ifq       =         p4
k1        oscil     2, 4, 1                    ; VIBRATO
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; OCTAVIATION COEFFICIENT

; KOCT                          IOLAPS  IFNB
; XAMP  XFUND  XFORM    KBAND KRIS KDUR  KDEC    IFNA   IDUR
; BASE AMPLITUDE OF 20000

a1        fof       .305, ifq+k1, 1030, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1
a2        fof       .209, ifq+k1, 1370, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a3        fof       .0563, ifq+k1, 3170, k2, 200, .003, .017, .005, 20, 1, 19, idur, 0, 1
a4        fof       .0527, ifq+k1, 3797, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a5        fof       .0381, ifq+k1, 4177, k2, 200, .003, .017, .005, 30, 1, 19, idur, 0, 1
a6        fof       .178, ifq+k1, 428, k2, 200, .003, .017, .005, 10, 1, 19, idur, 0, 1

a7        =         (a1 + a2 + a3 + a4 + a5 + a6) * p5 / 10

a8        tone      a7, 5000
          outall    a7

          endin

          instr     2
; WOLF HOWL
idur      =         p3
ifq       =         p4
k4        oscil     2, 4, 1                    ; VIBRATO
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; OCTAVIATION COEFFICIENT
k3        linseg    -10, idur*.1, 0, idur*.9, -5
k1        =         k3 + k4

kfo1      linseg    684, idur*.3, 684, idur*.5, 494, idur*.2, 500
kfo2      linseg    1178, idur*.2, 1180, idur*.5, 1007, idur*.3, 1000
kfo3      linseg    2471, idur*.5, 2528, idur*.5, 2500
kfo4      linseg    3497, idur*.3, 3500, idur*.4, 3060, idur*.3, 3060
kfo5      linseg    3877, idur*.4, 3535, idur*.6, 3500

; koct      iolaps  ifnb
; XAMP  XFUND  XFORM    KBAND KRIS KDUR  KDEC    IFNA   IDUR

a1        fof       .0702, ifq+k1, kfo1, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1
a2        fof       .0201, ifq+k1, kfo2, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1
a3        fof       .032, ifq+k1, 1501, k2, 400, .003, .007, .005, 2, 1, 19, idur, 0, 1
a4        fof       .0153, ifq+k1, 2033, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1
a5        fof       .018, ifq+k1, kfo3, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1
a6        fof       .00641, ifq+k1, kfo4, k2, 400, .003, .007, .005, 2, 1, 19, idur, 0, 1
a7        fof       .00519, ifq+k1, kfo5, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1
a8        fof       .0058, ifq+k1, 3535, k2, 400, .003, .007, .005, 10, 1, 19, idur, 0, 1

a5        =         (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8) * p5 / 5

a6        tone      a5, 5000

          outall    a6

          endin

          instr     3
; MALE OOOOO
idur      =         p3
ifq       =         p4
k1        oscil     2, 4, 1                    ; VIBRATO
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; OCTAVIATION COEFFICIENT

; koct        iolaps  ifnb
; XAMP  XFUND  XFORM    KBAND KRIS KDUR  KDEC    IFNA   IDUR

a1        fof       .305, ifq+k1, 350, k2, 120, .003, .017, .005, 2, 1, 19, idur, 0, 1
a2        fof       .122, ifq+k1, 640, k2, 120, .003, .017, .005, 10, 1, 19, idur, 0, 1
a3        fof       .061, ifq+k1, 2550, k2, 120, .003, .017, .005, 10, 1, 19, idur, 0, 1

a5        =         a1 + a2 + a3

          outall    a5 * p5 / 10

          endin

          instr     4
; MALE OHHHH
idur      =         p3
ifq       =         p4
k1        oscil     2, 4, 1                    ; VIBRATO
k2        linseg    0, idur*.9, 0, idur*.1, 1  ; OCTAVIATION COEFFICIENT

; koct        iolaps  ifnb
; XAMP  XFUND  XFORM    KBAND KRIS KDUR  KDEC    IFNA   IDUR

a1        fof       .305, ifq+k1, 456, k2, 120, .003, .017, .005, 2, 1, 19, idur, 0, 1
a2        fof       .122, ifq+k1, 2471, k2, 120, .003, .017, .005, 10, 1, 19, idur, 0, 1
a3        fof       .0504, ifq+k1, 2813, k2, 120, .003, .017, .005, 10, 1, 19, idur, 0, 1
a4        fof       .0411, ifq+k1, 3839, k2, 120, .003, .017, .005, 10, 1, 19, idur, 0, 1

a5        =         (a1 + a2 + a3 + a4) * p5/10

          outall    a5

          endin
</CsInstruments>
<CsScore>
; ACCCI: 45_33_1.SC
; coded: jpg 3/94
; GEN functions
t 0 240
f 1 0 4096 10 1
f 19 0 1024 19 .5 .5 270 .5
; score

; istart idur ifq ivol  (1-10)
i 1      0    10  400   5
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
