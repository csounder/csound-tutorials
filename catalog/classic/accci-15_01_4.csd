<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-15_01_4.csd: Bottleneck Guitar
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:        15_01_4.ORC
; timbre:       plucked string with bottle neck
; synthesis:    Karplus-Strong algorithm(15)
; PLUCK with imeth=1 (01)
; Pitchbend mechanism, stereo (4)
; coded:        jpg 8/92

          instr     1           ; *****************************************************************
idur      =         p3
iamp      =         p4
ifq       =         cpspch(p5)  ; convert pitch to frequency, init pass
ibuf      =         p6          ; buffer size

if1       =         p7          ; various random number sources are called
if2       =         p8          ; left and right channel use different sources !
imeth     =         1           ; simple averaging
igliss    =         p9/24       ; deviation width of pitch

kamp      linseg    iamp, 8/10*idur, iamp, 2/10*idur, 0

; pitch bend control signal
kfq       expseg    1, 5/10*idur, 1-igliss, 5/10*idur, 1-igliss

a1        pluck     kamp, kfq*ifq, ibuf, if1, imeth
a2        pluck     kamp, kfq*ifq, ibuf, if2, imeth

          outs      a1, a2      ; stereo
          endin
</CsInstruments>
<CsScore>
; ACCCI: 15_01_4.SCO
; coded: jpg 8/92

; GEN functions
; "10_02_1.aiff" contains random noise with center frequency 'fqr'
; changing each second...

;        size GEN  inputfile            start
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

;             iamp    ipch  ibuf   if1    if2    igliss
i 1 0 .5 .244 8.00 1024 73 75 3  ; major second
i 1 1 .5 .    8.02 1024 73 75 4  ; no name

e
</CsScore>
</CsoundSynthesizer>
