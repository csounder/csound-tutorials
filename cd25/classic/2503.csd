<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2503.csd: Terrain Hollow Lead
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

          instr     13                ; TERRAIN HOLLOW LEAD
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifqc      =         cpspch(p5)        ; CONVERT PITCH TO FREQUENCY
imodch    =         p6                ; CONTROL CHANNEL
ipetal    =         p7                ; NUMBER OF PETALS ON THE ROSE CURVE
idetun    =         p8                ; DETUNE AMOUNT
ifqc1     =         ifqc*(1+idetun)   ; ADD SOME CHORUSING
ifqc2     =         ifqc*(1-idetun*.9) ; AND STEREO DETUNING
kmod1     zkr       imodch            ; READ FROM THE MODULATION CONTROL CHANNEL
kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0 ; DE-CLICK ENVELOPE
arose     oscil     kmod1+1, ipetal*ifqc, 1 ; ROSE CURVE
ax        oscil     arose, ifqc, 1    ; CONVERT FROM POLAR TO
ay        oscil     arose, ifqc, 1, .25 ; RECTANGULAR COORDINATES
az        =         -5*ax/(ax*ax+ay*ay+1) ; COMPUTE THE SURFACE FOR OSCILLATOR 1
arose1    oscil     kmod1+1, ipetal*ifqc1, 1 ; ROSE CURVE
ax1       oscil     arose1, ifqc1, 1  ; CONVERT FROM POLAR TO
ay1       oscil     arose1, ifqc1, 1, .25 ; RECTANGULAR COORDINATES
az1       =         -5*ax1/(ax1*ax1+ay1*ay1+1) ; COMPUTE THE SURFACE FOR OSCILLATOR 2
arose2    oscil     kmod1+1, ipetal*ifqc2, 1 ; ROSE CURVE
ax2       oscil     arose2, ifqc2, 1  ; CONVERT FROM POLAR TO
ay2       oscil     arose2, ifqc2, 1, .25 ; RECTANGULAR COORDINATES
az2       =         -5*ax2/(ax2*ax2+ay2*ay2+1) ; COMPUTE THE SURFACE FOR OSCILLATOR 3
adcblkl   butterhp  (az+az1)/2, 20    ; BLOCK DC
adcblkr   butterhp  (az+az2)/2, 20    ; BLOCK DC
          outch     1, adcblkl*kdclick, 2, adcblkr*kdclick   ; OUTPUT STEREO
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; SINE

; ins  strt  dur  amp  freq  phase  out
i 3    0     16   1    0.5   0      4
; ins  strt  dur   amp     pch   mod  petals  detune
i 13   0     0.5   0.1831  7.00  4    2.01    0.005
i 13   0.5   0.75  0.1831  8.00  4    2.01    0.005
i 13   1.25  0.25  0.1831  7.07  4    2.01    0.005
i 13   1.5   0.5   0.1831  8.00  4    2.01    0.005
i 13   2     0.25  0.1831  7.05  4    2.01    0.005
i 13   2.25  0.25  0.1831  7.07  4    2.01    0.005
i 13   2.5   0.5   0.1831  8.00  4    2.01    0.005
i 13   3     0.25  0.1831  8.05  4    2.01    0.005
i 13   3.25  0.25  0.1831  7.05  4    2.01    0.005
i 13   3.5   0.25  0.1831  8.07  4    2.01    0.005
i 13   3.75  0.25  0.1831  7.07  4    2.01    0.005
i 13   4     0.5   0.1923  7.00  4    2.01    0.005
i 13   4.5   0.75  0.1923  8.00  4    2.01    0.005
i 13   5.25  0.25  0.1923  7.07  4    2.01    0.005
i 13   5.5   0.5   0.1923  8.00  4    2.01    0.005
i 13   6     0.25  0.1923  7.05  4    2.01    0.005
i 13   6.25  0.25  0.1923  7.07  4    2.01    0.005
i 13   6.5   0.5   0.1923  8.00  4    2.01    0.005
i 13   7     0.25  0.1923  8.09  4    2.01    0.005
i 13   7.25  0.75  0.1923  7.10  4    2.01    0.005
</CsScore>
</CsoundSynthesizer>
