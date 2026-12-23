<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2206.csd: Panning and Doppler Shift
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     6                 ; FILTERS A SOUNDFILE AND MOVES IT IN SPACE
; INITIALIZATION BLOCK
idur      =         p3                ; DURATION
iampf     =         p4                ; SCALING AMPLITUDE FACTOR
iatt      =         p5                ; OVERALL ATTACK
idec      =         p6                ; OVERALL DECAY
Sfile   =         p7                ; SOUNDFILE CODE
isfskip   =         p8                ; SOUNDFILE SKIP
ipeamp    =         1.0               ; PULSATION FREQUENCY AMPLITUDE
ipfmin    =         p9                ; MINIMUM PULSATION FREQUENCY
ipffluc   =         p10-p9            ; PULSATION FREQUENCY FLUCTUATION
ipffunc   =         p11               ; PULSATION FREQUENCY FLUCTUATION FUNCTION
ipefunc   =         p12               ; PULSATION ENVELOPE FUNCTION
icfmin    =         p13               ; FILTER MINIMUM CENTER FREQUENCY
icffluc   =         p14-p13           ; FILTER CENTER FREQUENCY FLUCTUATION
icffunc   =         p15               ; FILTER CENTER FREQUENCY FUNCTION
ibwmin    =         p16               ; FILTER MINIMUM BANDWIDTH
ibwfluc   =         p17-p16           ; FILTER BANDWIDTH FLUCTUATION
ibwfunc   =         p18               ; FILTER BANDWIDTH FUNCTION
iampbal   =         1                 ; FILTER POWER BALANCING
; PULSATION
kpfreq    oscil1    0,ipffluc,idur,ipffunc ; FREQUENCY VARIATION
kpfreq    =         ipfmin+kpfreq
kpenv     oscil     ipeamp,kpfreq,ipefunc ; ENVELOPE
; OVERALL ENVELOPE
kenv      linen     iampf,iatt,idur,idec
kenv      =         kenv*kpenv        ; MULTIPLY BY PULSATION ENVELOPE
; FILTER PARAMETERS
kcf       oscil1    0,icffluc,idur,icffunc ; CENTER FREQUENCY
kcf       =         icfmin+kcf
kbw       oscil1    0,ibwfluc,idur,ibwfunc ; BANDWIDTH
kbw       =         (ibwmin+kbw)*kcf/100.0
; PROCESS
ain       diskin2   Sfile, 1, isfskip   ; INPUT SOUNDFILE
afilt     reson     ain,kcf,kbw,iampbal ; FILTER
; PANNING
imaxpan   =         p19               ; MAXIMUM PAN
ipfreq    =         p20               ; PAN FREQUENCY
ipanfunc  =         p21               ; PAN FUNCTION TABLE
isr2      =         sqrt(2.0)         ; SQUARE ROOT OF 2 (FOR PANNING)
isr2b2    =         isr2/2.0          ; HALF OF SQUARE ROOT OF 2 (FOR PANNING)
kpan      oscili    imaxpan,ipfreq,ipanfunc ; PANNING TRAJECTORY
          if        kpan<-1 kgoto beyondl ; CHECK FOR PAN BEYOND LEFT SPEAKER
          if        kpan>1 kgoto beyondr ; CHECK FOR PAN BEYOND RIGHT SPEAKER
; PAN BETWEEN SPEAKERS
ktemp     =         sqrt(1+kpan*kpan)
kpleft    =         isr2b2*(1-kpan)/ktemp
kpright   =         isr2b2*(1+kpan)/ktemp
          kgoto     donepan
beyondl:                              ; PAN BEYOND LEFT SPEAKER
kpleft    =         2.0/(1+kpan*kpan)
kpright   =         0
          kgoto     donepan
beyondr:                              ; PAN BEYOND RIGHT SPEAKER
kpleft    =         0
kpright   =         2.0/(1+kpan*kpan)
donepan:
; DOPPLER SHIFT (FROM CSOUND MANUAL)
ihspeakd  =         5.0               ; HALF OF THE DISTANCE BETWEEN SPEAKERS (M)
isndsp    =         331.45            ; SOUND SPEED IN AIR (M/SEC)
impandel  =         imaxpan*ihspeakd/isndsp ; MAXIMUM PAN DELAY
kpdel     =         kpan*ihspeakd/isndsp ; FIND PAN DELAY
adump     delayr    impandel          ; SET MAXIMUM
aout      deltapi   abs(kpdel)        ; TAP DELAY ACCORDING TO PAN
          delayw    afilt             ; DELAY SIGNAL
          outch     1, kenv*kpleft*aout, 2, kenv*kpright*aout
          endin
</CsInstruments>
<CsScore>
f5   0  4096  7 1 4096 0                                      ; fluctuation of the pulsation frequency
f6   0  4096  19 1 1 270 1                                    ; pulsation envelope
f7   0  4096  7 0 1024 1 1024 0.3 1024 0.8 1024 0.4           ; fluctuation of the center frequency
f8   0  4096  7 1 1024 0 1024 0.3 1024 0.4 1024 0             ; fluctuation of the bandwidth
f9   0  4096  9 3.1 0.9 0 5.43 0.7 24 7.57 0.2 106 9.9 0.1 90 ; panning

; ins  strt  dur    amp  att   dec   file        skip  pmin  pmax  pffn  pefn  cmin  cmax  cfn  bmin  bmax  bfn  pan   panfrq  panfn
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.11  0.12  5     6     2000  2020  7    .1    .3    8    1.3   .12     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.22  0.24  5     6     2500  2510  7    .1    .3    8    1.4   .24     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.33  0.36  5     6     1900  1920  7    .1    .3    8    1.5   .36     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.44  0.48  5     6     750   754   7    .1    .3    8    1.6   .48     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.55  0.60  5     6     350   353   7    .1    .3    8    1.55  .60     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.66  0.72  5     6     900   906   7    .1    .3    8    1.45  .70     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.77  0.84  5     6     450   455   7    .1    .3    8    1.35  .84     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.88  0.96  5     6     144   146   7    .1    .3    8    1.25  .96     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     0.99  1.08  5     6     305   307   7    .1    .3    8    1.15  .05     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     1.10  1.2   5     6     310   312   7    .1    .3    8    1.05  .11     9
i 6    0     8.547  22   .001  .005  "mono.aif"  0     1.21  1.32  5     6     190   192   7    .1    .3    8    1     .86     9
</CsScore>
</CsoundSynthesizer>
