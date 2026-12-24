<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-fm-bass-miller.csd: FM with Vibrato
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc*4, 0, .2, .1

; k1       expseg    p4*.001,p3*.2,p4,p3*.7,p4,p3*.1,p4*.001
k1        expseg    .0763*.001, .5*.2, .0763, .5*.7, .0763, .5*.1, .0763*.001

; k2       expseg    p7,p3*.02,p7*.5
k2        expseg    4.2, .5*.02, 4.2*.5

; k3       oscil     10,p8,1
k3        oscil     10, .5, 1

; k4       oscil     1,1/p3,2
k4        oscil     1, 1/.5, 2

; a1       foscili   k1,1,p5+k3,p6,k2,1,0
a1        foscili   k1, 1, knote+k3, knote*.66*iveloc, k2, 1, 0

; outs     a1,a1
          outs      a1*kgate, a1*kgate

          endin
</CsInstruments>
<CsScore>
f 1 0 2048 9 1 1 0
f 2 0 513 7 0 512 1
f 3 0 513 7 1 256 0 256 1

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
