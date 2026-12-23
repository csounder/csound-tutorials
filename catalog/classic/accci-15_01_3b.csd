<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-15_01_3b.csd: Pluck: Length and Frequency
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        15_01_3B.ORC
; timbre:       plucked string
; synthesis:    Karplus-Strong algorithm(15)
; PLUCK (01)
; varying duration and frequency on a single buffer (3B)
; coded:        jpg 8/92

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
; ACCCI: 15_01_3B.SCO
; coded: jpg 8/92

; GEN functions
; "10_02_1.aiff" contains random noise with center frequency 'fqr'
; changing each second...

;        size GEN  inputfile            start
f 73 0 1024 1 "10_02_1.aiff" 2.2 0 0  ; fqr = 2500

; score

;             iamp    ifq   ibuf  if1
i 1 0   1  .244 220  1024 73
i 1 1   .1 .    2490 .    .
i 1 1.1 .1 .    2200 .    .
i 1 1.2 .1 .    235  .    .
i 1 2   .5 .    7800 .    .

e
</CsScore>
</CsoundSynthesizer>
