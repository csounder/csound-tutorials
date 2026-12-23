<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2505.csd: Pulsar
; Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   50, 50                      ; CHANNELS THAT CONNECT THE INSTRUMENTS

          instr     3                 ; A SLOW SINE WAVE FOR MODULATION
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifqc      =         p5                ; FREQUENCY
iphase    =         p6                ; PHASE OFFSET
ioutch    =         p7                ; OUTPUT CHANNEL
krad1     oscili    iamp, ifqc, 1, iphase ; SINE WAVE OSCILLATOR
kout      =         krad1+2*iamp      ; MAKE IT POSITIVE
          zkw       kout, ioutch      ; SEND IT OUT ON THE K-CHANNEL
          endin

          instr     8                 ; PULSAR
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifqc      =         p5                ; FREQUENCY
imodch    =         p6                ; MODULATION CHANNEL
ipantab   =         p7                ; PANNER TABLE
iamptab   =         p8                ; FADER TABLE
kmod      zkr       imodch            ; READ THE MODULATION
kpan      oscili    1, 1/idur, ipantab ; PANNER
kpanl     =         sqrt(kpan)        ; PAN LEFT
kpanr     =         sqrt(1-kpan)      ; PAN RIGHT
kamp      oscili    iamp, 1/idur, iamptab ; AMPLITUDE FADER
ka        =         .01+kmod          ; CARDIOID A
kb        =         .1+kmod*.2        ; CARDIOID B
acardi    oscil     kb, ifqc, 1       ; CARDIOID CURVE
ax1       oscil     ka+acardi, ifqc, 1 ; CONVERT FROM POLAR TO
ax        =         ax1
ay        oscil     ka+acardi, ifqc, 1, .25 ; RECTANGULAR COORDINATES
az        =         sqrt((1-ax*ax)*((1-ay)+ay*cos(1/(ax*ax+.01))))-1 ; COMPUTE THE SURFACE
aout      butterhp  az, 20            ; REMOVE DC
          outch     1, aout*kamp*kpanl, 2, aout*kamp*kpanr   ; OUTPUT STEREO WITH PANNING AND FADING
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                   ; SINE
f85  0  1024  -7 1 1024 0            ; 1 TO 0
f86  0  1024  -7 0 1024 1            ; 0 TO 1
f75  0  1024  -7 0 256 1 512 1 256 0 ; FADE IN AND OUT

; ins  strt  dur  amp   freq  phase  out
i 3    0     12   0.15  0.25  0      5
i 3    10    18   0.15  0.5   0      6
i 3    14    24   0.15  0.25  0      7
; ins  strt  dur  amp     freq  mod  pan  fade
i 8    0     12   0.5493  4     5    85   75
i 8    10    18   0.3967  8     6    86   75
i 8    14    24   0.3662  32    7    85   75
</CsScore>
</CsoundSynthesizer>
