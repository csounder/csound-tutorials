<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-mit-fm.csd: FM Project
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .2, .01

; ifc           =         p6*cpspch(p5)                           ; CARRIER FREQUENCY
ifc       =         2*cpspch(7.07)
; ifm           =         p7*cpspch(p5)                           ; MODULATION FREQUENCY
ifm       =         5*cpspch(7.07)
; kndx                    envlpx 11, p3/2, p3, p3/2, 2, 1, .01    ; F2 IS STRAIGHT LINE
kndx      envlpx    11, 7/2, 7, 7/2, 2, 1, .01
; kamp          envlpx    6000, .1*p3, p3, .2*p3, 2, .8, .01
kamp      envlpx    6000, .1*7, 7, .2*7, 2, .8, .01
; amod          oscil     kndx*ifm, ifm, 1                        ; F1 IS SIMPLE SINE WAVE
amod      oscil     ifm*iveloc, knote*5, 1
; asig          oscil     kamp, ifc+amod, 1
asig      oscil     .183, (knote*2)+amod, 1
asigo     tone      asig, 9000  ; I DON'T WANT FOLDOVER AS AN ADDED FACTOR.
          outs      asigo*kgate, asigo*kgate
          endin
</CsInstruments>
<CsScore>
; A SINGLE SET OF PITCHES, MANY TIMBRES

f 1 0 256 10 1
f 2 0 257 7 0 256 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
