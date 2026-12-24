<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-flyby.csd: Fly By
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; space0'3.orc

          instr     80
          setksmps  1

idur      =         p3

idelT     =         1/2205                     ; seconds.
imaxHP    =         22050

kX        oscil1    0, 1, idur, 20             ; x signal
kY        oscil1    0, 1, idur, 30             ; y signal
; kY=kY*(1-iminD)+iminD; make iminD<=kY<=1
krealD    =         sqrt( (kX^2) + (kY^2) )    ; calculate distance object_listener (pitagoras)

kXb       oscil1    idelT, 1, idur, 20         ; x signal
kYb       oscil1    idelT, 1, idur, 30         ; y signal
; kYb=kYb*(1-iminD)+iminD; make iminD<=kY<=imaxD
krealDb   =         sqrt( (kXb^2) + (kYb^2) )  ; calculate distance object_listener (pitagoras)

; this double calling of the control signals i find necesary because of a limitation in types
; available for certain opcodes. i had initially wanted to use a delay line, but that forces me to
; use a-rate signal for the doppler ecuation. since opcodes like _loscil_ and _diskin_ only
; accept frequency change at k-rate, there is no way of using the output of the delay as parameters
; for those opcodes.

kvel      =         (krealDb-krealD)/idelT     ; calculate velocity object_listener

kdoppF    =         1*( 30/(30-kvel) )         ; calculate doppler

; ain rand 30000
ain       oscil     .174, 500*kdoppF, 1

ain       =         ain/(krealD +0.1)          ; adjust amp to distance. +0.1 to avoid division by 0

apanL     =         ain*((1+kX)/2)
apanR     =         ain*((1-kX)/2)

          outs      apanL, apanR

          endin
</CsInstruments>
<CsScore>
; space0'3.sco

; sonido

f 1 0 65536 11 30 1

; pan

; f20 0 65536 1 "c:/sounds/control/cont_caos.aif" 0 4 2

f 20 0 65536 10 0 1

; dist

; f30 0 65536 1 "c:/sounds/control/cont_caos.aif" 0 4 1

f 30 0 128 7 0 64 .02 64 0.01

; score

i 80 0 5

; i97 0 10

e
</CsScore>
</CsoundSynthesizer>
