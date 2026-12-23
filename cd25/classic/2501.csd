<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2501.csd: Terrain Bass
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

          instr     19                ; TERRAIN BASS
idur      =         p3                ; DURATION
iamp      =         p4                ; AMPLITUDE
aamp1     init      iamp              ; USED TO BALANCE THE SIGNAL
ifqc      =         cpspch(p5)        ; CONVERT PITCH TO FREQUENCY
ikch1     =         p6                ; INPUT CONTROL 1
ikch2     =         p7                ; INPUT CONTROL 2
ibndtab   =         p8                ; PITCH BEND TABLE
kamp      linseg    0, .01, 2, .1, 1.5, idur-.21, 1, .1, 0 ; AMP ENVELOPE
krad1     zkr       ikch1             ; READ IN RADIUS 1
krad2     zkr       ikch2             ; READ IN RADIUS 2
kbend     oscil     1, 1/idur, ibndtab ; PITCH BEND
kfqc      =         kbend*ifqc        ; ADJUST FREQUENCY BY PITCH BEND
asin1     oscil     krad1, kfqc, 1    ; Y COMPONENT OF CIRCLE RADIUS 1
acos1     oscil     krad1, kfqc, 1, .25 ; X COMPONENT OF CIRCLE RADIUS 1
asin2     oscil     krad2, kfqc, 1, .5 ; Y COMPONENT OF CIRCLE RADIUS 2
acos2     oscil     krad2, kfqc, 1, .75 ; X COMPONENT OF CIRCLE RADIUS 2
ax1       =         asin1+.35         ; OFFSET THE CIRCLE CENTERS A BIT
ay1       =         acos1-.80         ; SO THE WAVES ARE ASYMMETRICAL.
ax2       =         asin2+.5
ay2       =         acos2-.20
axsq1     =         ax1*ax1           ; COMPUTE X^2 AND Y^2 IN ADVANCE
aysq1     =         ay1*ay1           ; TO SAVE TIME.
axsq2     =         ax2*ax2
aysq2     =         ay2*ay2
; COMPUTE THE SURFACE
az1       =         sqrt(axsq1*axsq1+aysq1*aysq1-axsq1-aysq1-axsq1*aysq1+1)
az2       =         sqrt(axsq2*axsq2+aysq2*aysq2-axsq2-aysq2-axsq2*aysq2+1)
abal1     balance   az1, aamp1        ; BALANCE THE SIGNAL
abal2     balance   az2, aamp1        ; BALANCE THE SIGNAL
aout1     butterhp  abal1, 10         ; DC BLOCKING FILTER
aout2     butterhp  abal2, 10         ; DC BLOCKING FILTER
          outch     1, aout1*kamp, 2, aout2*kamp   ; STEREO OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1        ; SINE
f4   0  1024  -7 1 1024 1 ; CONSTANT 1

; ins  strt  dur  amp  freq  phase  out
i 3    0     16   2.5  0.5   0      1
i 3    0     16   2.5  0.6   0.25   2
; ins  strt   dur   amp     pch   rad1  rad2  bend
i 19   0      0.5   0.2747  5.00  1     2     4
i 19   0.5    0.25  0.2747  6.00  1     2     4
i 19   0.75   0.5   0.2747  5.00  1     2     4
i 19   1.25   0.5   0.2747  5.07  1     2     4
i 19   1.75   0.25  0.2747  5.00  1     2     4
i 19   2      0.5   0.2747  5.00  1     2     4
i 19   2.5    0.25  0.2747  6.00  1     2     4
i 19   2.75   0.5   0.2747  5.00  1     2     4
i 19   3.25   0.5   0.2747  5.07  1     2     4
i 19   3.75   0.25  0.2747  5.00  1     2     4
i 19   4      0.5   0.2747  5.00  1     2     4
i 19   4.5    0.25  0.2747  6.00  1     2     4
i 19   4.75   0.5   0.2747  5.00  1     2     4
i 19   5.25   0.5   0.2747  5.07  1     2     4
i 19   5.75   0.25  0.2747  5.00  1     2     4
i 19   6      0.5   0.2747  5.00  1     2     4
i 19   6.5    0.25  0.2747  6.00  1     2     4
i 19   6.75   0.5   0.2747  5.00  1     2     4
i 19   7.25   0.25  0.2747  5.07  1     2     4
i 19   7.5    0.25  0.2747  5.05  1     2     4
i 19   7.75   0.25  0.2747  5.00  1     2     4
i 19   8      0.5   0.2747  5.00  1     2     4
i 19   8.5    0.25  0.2747  6.00  1     2     4
i 19   8.75   0.5   0.2747  5.00  1     2     4
i 19   9.25   0.5   0.2747  5.07  1     2     4
i 19   9.75   0.25  0.2747  5.00  1     2     4
i 19   10     0.5   0.2747  5.00  1     2     4
i 19   10.5   0.25  0.2747  6.00  1     2     4
i 19   10.75  0.5   0.2747  5.00  1     2     4
i 19   11.25  0.5   0.2747  5.07  1     2     4
i 19   11.75  0.25  0.2747  5.00  1     2     4
i 19   12     0.5   0.2747  5.00  1     2     4
i 19   12.5   0.25  0.2747  6.00  1     2     4
i 19   12.75  0.5   0.2747  5.00  1     2     4
i 19   13.25  0.5   0.2747  5.07  1     2     4
i 19   13.75  0.25  0.2747  5.00  1     2     4
i 19   14     0.5   0.2747  5.00  1     2     4
i 19   14.5   0.25  0.2747  6.00  1     2     4
i 19   14.75  0.5   0.2747  5.00  1     2     4
i 19   15.25  0.25  0.2747  5.07  1     2     4
i 19   15.5   0.25  0.2747  5.05  1     2     4
i 19   15.75  0.25  0.2747  5.00  1     2     4
</CsScore>
</CsoundSynthesizer>
