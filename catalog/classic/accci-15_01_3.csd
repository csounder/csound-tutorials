<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-15_01_3.csd: Pluck with linseg
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        15_01_3.ORC
; timbre:       plucked string
; synthesis:    Karplus-Strong algorithm(15)
; PLUCK (01)
; LINSEG envelope,
; varying parameter if1: 10 different sources of random
; numbers, two different buffer sizes (3)
; coded:        jpg 9/92

          instr     1   ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq       =         p5  ; frequency
ibuf      =         p6  ; buffer size
if1       =         p7  ; various random number sources are called
imeth     =         1   ; simple averaging

kamp      linseg    iamp, 8/10*idur, iamp, 2/10*idur, 0
a1        pluck     kamp, ifq, ibuf, if1, imeth
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ACCCI: 15_01_3.SCO
; coded: jpg 8/92

; GEN functions
; "10_02_1.aiff contains random noise with center frequency 'fqr'
; changing each second...

;        size GEN  inputfile             start
f 71 0 1024 1 "10_02_1.aiff" .2 0 0  ; fqr = 10000
f 72 0 1024 1 "10_02_1.aiff" 1.2 0 0  ; fqr = 5000
f 73 0 1024 1 "10_02_1.aiff" 2.2 0 0  ; fqr = 2500
f 74 0 1024 1 "10_02_1.aiff" 3.2 0 0  ; fqr = 2000
f 75 0 1024 1 "10_02_1.aiff" 4.2 0 0  ; fqr = 1000
f 76 0 1024 1 "10_02_1.aiff" 5.2 0 0  ; fqr = 500
f 77 0 1024 1 "10_02_1.aiff" 6.2 0 0  ; fqr = 250
f 78 0 1024 1 "10_02_1.aiff" 7.2 0 0  ; fqr = 125
f 79 0 1024 1 "10_02_1.aiff" 8.2 0 0  ; fqr = 50
f 80 0 1024 1 "10_02_1.aiff" 9.2 0 0  ; fqr = 25

; score

;             iamp    ifq   ibuf  if1
i 1 0 1 .244 220 128 0  ; pluck-made random numbers
i 1 2 2 .    .   .

s

; section 2

;             iamp    ifq   ibuf  if1
i 1 1  1 .244 220 128 71  ; random numbers from audio file
i 1 3  . .    .   .   72
i 1 5  . .    .   .   73
i 1 7  . .    .   .   74
i 1 9  . .    .   .   75
i 1 11 . .    .   .   76
i 1 13 . .    .   .   77
i 1 15 . .    .   .   78
i 1 17 . .    .   .   79
i 1 19 . .    .   .   80

s

; section 3: changed ibuf to 1024

;             iamp    ifq   ibuf  if1
i 1 1  1 .244 220 1024 71
i 1 3  . .    .   .    72
i 1 5  . .    .   .    73
i 1 7  . .    .   .    74
i 1 9  . .    .   .    75
i 1 11 . .    .   .    76
i 1 13 . .    .   .    77
i 1 15 . .    .   .    78
i 1 17 . .    .   .    79
i 1 19 . .    .   .    80

e
</CsScore>
</CsoundSynthesizer>
