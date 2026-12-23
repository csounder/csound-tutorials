<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2301.csd: Distance Cues, One by One
; Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gissnd    =         332               ; SPEED OF SOUND

          instr     1                 ; A PULSE MOVES PAST THE LISTENER
icues     =         p4                ; HOW MANY DISTANCE CUES
kx        linseg    p5, p3, p6        ; X IS AHEAD, Y IS TO THE LEFT
ky        linseg    p7, p3, p8
kd        =         sqrt(kx*kx+ky*ky)
kpulse    phasor    6
ain       vco2      .6, 220
ain       =         ain*(1-kpulse)^2
; CUE 1: THE INVERSE SQUARE LAW
kamp      =         1/(kd+.3)
aout      =         ain
; CUE 2: DELAY AND DOPPLER SHIFT
          if        icues<2 kgoto done
adummy    delayr    1
aout      deltapi   kd/gissnd+.0008
          delayw    ain
; CUE 3: AIR FILTERING
          if        icues<3 kgoto done
aout      tone      aout, 22000/(1+kd)
done:
; TWO CARDIOID MICROPHONES AT 45 DEGREES
iangle    =         .7854
krespl    =         .5*(cos(iangle)*kx+sin(iangle)*ky)/(kd+.001)+.5
krespr    =         .5*(cos(iangle)*kx-sin(iangle)*ky)/(kd+.001)+.5
          outch     1, aout*kamp*krespl, 2, aout*kamp*krespr
          endin
</CsInstruments>
<CsScore>
; ONLY THE LEVEL, FROM 30 METERS LEFT TO 30 METERS RIGHT
; ins  strt  dur  cues  x1  x2   y1  y2
i 1    0     4.5  1     1   1    30  -30

; WITH DOPPLER SHIFT
; ins  strt  dur  cues  x1  x2   y1  y2
i 1    5     4.5  2     1   1    30  -30

; AND WITH AIR FILTERING
; ins  strt  dur  cues  x1  x2   y1  y2
i 1    10    4.5  3     1   1    30  -30

; FROM 40 METERS AHEAD TO THE LISTENER
; ins  strt  dur  cues  x1  x2   y1  y2
i 1    15    4.5  3     40  1.2  0   0
</CsScore>
</CsoundSynthesizer>
