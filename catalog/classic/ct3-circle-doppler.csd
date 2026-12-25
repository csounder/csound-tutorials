<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-circle-doppler.csd: Sounds in a Circle
; Peter Esch. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ROTATION OF SOUNDS IN CIRCLES WITH DOPPLER SHIFT
; WAV-FILES LOOPS USING LOSCIL
; PETER ESCH, JULY 1998

gal       init      0
gar       init      0

          instr     1

idur      =         p3          ; DURATION
inote     =         p4          ; NOTE IN PCH NOTATION
isloop    =         p5          ; START LOOP (IN SAMPLES) OF WAVFILE
ieloop    =         p6          ; END LOOP (IN SAMPLES) OF WAVFILE
inrot     =         p7          ; NUMBER OF ROTATIONS DURING idur
idrot     =         p8          ; DIRECTION OF ROTATION, ANTI-CLOCKWISE (idrot=1), CLOCKWISE (idrot=2)
isrot     =         p9          ; STARTPOSITION OF THE ROTATION (0-1)
; CLOCKWISE      FRONT(0), LEFT(0.25), BACK(0.5), RIGHT(0.75)
; ANTI-CLOCKWISE FRONT(0), LEFT(0.75), BACK(0.5), RIGHT(0.25)
iwavf     =         p10         ; WAVFILE
idiam     =         p11         ; DIAMETER OF THE "CIRCLE" (5-15)

icfreq    =         inrot/idur  ; "CIRCLE" FREQUENCY

k1        phasor    icfreq
k2        tablei    k1, idrot, 1, isrot, 1
k3        tablei    k1, 3, 1, isrot, 1
k4        tablei    k1, 4, 1, isrot, 1

kdegree   =         k2*90       ; PAN
kdistance =         1+idiam*k3  ; DISTANCE
kfreq     =         (340/(340+3.14*idiam*k4*icfreq))*cpspch(inote) ; DOPPLER SHIFT

kenv      linseg    0, .005*idur, 1, .99*idur, 1, .005*idur, 0
awav      loscil    kenv*.916, kfreq, iwavf, cpspch(8.09), 1, isloop, ieloop

al, ar    locsig    awav, kdegree, kdistance, .1
arl, arr  locsend

gal       =         gal+arl+.1*arr
gar       =         gar+arr+.1*arl

          outs      al, ar
          endin

          instr     99

krvbt     =         p4          ; REVERB TIME

al        reverb2   gal, krvbt, .5
ar        reverb2   gar, krvbt, .5

          outs      al, ar
gal       =         0
gar       =         0

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 19 1 1 0 1  ; FUNCTION TABLE FOR CLOCKWISE ROTATION

f 2 0 1024 19 1 1 180 1  ; FUNCTION TABLE FOR ANTI-CLOCKWISE ROTATION

f 3 0 1024 9 .5 1 0  ; FUNCTION TABLE FOR DISTANCE

f 4 0 1024 9 .5 1 90  ; FUNCTION TABLE FOR DOPPLER SHIFT

f 5 0 0 1 "b603a.wav" 0 4 0  ; INPUT WAV.FILE ISLOOP 4041 IELOOP 19848

f 6 0 0 1 "b603o.wav" 0 4 0  ; INPUT WAV.FILE ISLOOP 4385 IELOOP 19765

;     idur  inote isloop   ieloop  inrot idrot  isrot iwavf idiam
i 1 0  8 8.09 4041 19848 1   1 .5  5 13
i 1 4  8 9.00 4385 19765 1.5 2 .25 6 13
i 1 8  5 8.09 4041 19848 1   2 .75 5 13
i 1 14 8 8.09 4041 19848 1   1 .5  5 13
i 1 14 8 9.00 4385 19765 1   2 .5  6 13

; idur krvbt
i 99 0 25 2.5

e
</CsScore>
</CsoundSynthesizer>
