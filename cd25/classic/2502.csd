<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2502.csd: Terrain Lead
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

          instr     12                ; TERRAIN LEAD 1
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifqc      =         cpspch(p5)        ; CONVERT PITCH TO FREQUENCY
imodch    =         p6                ; CONTROL CHANNEL INPUT
ipetal    =         p7                ; NUMBER OF PETALS ON THE ROSE CURVE
ioutch    =         p8                ; OUTPUT AUDIO CHANNEL
kmod1     zkr       imodch            ; READ CONTROL CHANNEL
kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0 ; DE-CLICK ENVELOPE
kpfade    linseg    0, .2, 0, .2, .01, idur-.4, .005 ; VIBRATO FADE
kplfo     oscil     kpfade, 6, 1      ; VIBRATO
kfqc      =         (1+kplfo)*ifqc    ; MODULATE THE PITCH
arose     oscil     kmod1, ipetal*kfqc, 1 ; ROSE CURVE
ax        oscil     arose, kfqc, 1    ; CONVERT FROM POLAR TO
ay        oscil     arose, kfqc, 1, .25 ; RECTANGULAR COORDINATES
az        =         ax-ax*ax*ax/12-ay*ay/4+.5 ; COMPUTE THE SURFACE
adcblk    butterhp  az, 20            ; REMOVE THE DC COMPONENT
          zaw       adcblk*kdclick, ioutch ; OUTPUT TO A ZAK AUDIO CHANNEL
          endin

          instr     95                ; MIXER
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
ifadtab   =         p5                ; FADER TABLE
iinch     =         p6                ; INPUT CHANNEL
ipantab   =         p7                ; PANNER TABLE
ain1      zar       iinch             ; READ AUDIO INPUT CHANNEL
kamp      oscili    iamp, 1/idur, ifadtab ; FADER
kpan      oscili    1, 1/idur, ipantab ; PANNER
kpanl     =         sqrt(kpan)        ; PAN LEFT
kpanr     =         sqrt(1-kpan)      ; PAN RIGHT
          outch     1, ain1*kamp*kpanl, 2, ain1*kamp*kpanr   ; OUTPUT STEREO WITH FADER AND PANNER
          endin

          instr     99                ; CLEAR THE ZAK CHANNELS
          zacl      0, 50             ; CLEAR AUDIO CHANNELS 0 TO 50
          zkcl      0, 50             ; CLEAR CONTROL CHANNELS 0 TO 50
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                           ; SINE
f83  0  1024  -7 0 256 1 256 .5 256 .8 256 0 ; PAN OF THE LEAD
f70  0  1024  -7 .5 128 1 128 1 768 1        ; FADERS

; ins  strt  dur  amp  freq  phase  out
i 3    0     32   1    0.5   0      3
; ins  strt   dur   amp     pch   mod  petals  out
i 12   0      2     0.2747  7.00  3    2.99    20
i 12   2      2     0.2747  7.02  3    2.99    20
i 12   4      2     0.2747  7.03  3    2.99    20
i 12   6      1.75  0.2747  7.02  3    2.99    20
i 12   7.75   0.25  0.2747  6.10  3    2.99    20
i 12   8      2     0.2747  7.00  3    2.99    20
i 12   10     2     0.2747  7.02  3    2.99    20
i 12   12     2     0.2747  7.03  3    2.99    20
i 12   14     1.75  0.2747  7.07  3    2.99    20
i 12   15.75  0.25  0.2747  7.10  3    2.99    20
; ins  strt  dur  amp  fade  in  pan
i 95   0     32   1    70    20  83
; ins  strt  dur
i 99   0     32
</CsScore>
</CsoundSynthesizer>
