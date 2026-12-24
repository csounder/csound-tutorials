<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-fm-clank.csd: Short Metal
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; massign  1,1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc*10, 0, .2, .1

; k1       expseg    p4*.8,p3*.25,p4,p3*.6,p4*.2,p3*.15,.01
k1        expseg    500*.8, .2*.25, 500, .2*.6, 500*.2, .2*.15, .01
; a1       foscili   k1,1,p5,p6,p7,1,0
a1        foscili   k1, 1, knote, knote*1.4*iveloc, 2, 1, 0
; outs     a1,a1
          outs      (a1*kgate)/12136, (a1*kgate)/12136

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
