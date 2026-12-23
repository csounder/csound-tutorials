<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2302.csd: Three Microphone Responses
; Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; A SOUND CIRCLES AROUND ONE MICROPHONE
ia        =         p4                ; R = A * COS(ANGLE) + B
ib        =         p5
kangle    line      0, p3, 6.2832     ; COUNTERCLOCKWISE FROM THE FRONT
kresp     =         ia*cos(kangle)+ib
kpulse    phasor    8
asig      vco2      .4*(1-kpulse)^2, 330
          outall    asig*kresp
          endin
</CsInstruments>
<CsScore>
; OMNIDIRECTIONAL
; ins  strt  dur  a   b
i 1    0     4    0   1

; CARDIOID: SILENT BEHIND
; ins  strt  dur  a   b
i 1    4.5   4    .5  .5

; FIGURE OF EIGHT: SILENT AT BOTH SIDES
; ins  strt  dur  a   b
i 1    9     4    1   0
</CsScore>
</CsoundSynthesizer>
