<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3020.csd: Vibrato
; Hans Mikelson. From The Csound Book, chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   30, 30

          instr     3002
iamp      =         p4                                     ; AMPLITUDE
ifqc      =         cpspch(p5)                             ; CONVERT TO FREQUENCY
itab1     =         p6                                     ; INITIAL TABLE
imeth     =         p7                                     ; DECAY METHOD
ioutch    =         p8                                     ; OUTPUT CHANNEL
kamp      linseg    0, .002, iamp, p3-.004, iamp, .002, 0  ; DECLICK
aplk      pluck     kamp, ifqc, ifqc, itab1, imeth         ; PLUCK WAVEGUIDE MODEL
          zawm      aplk, ioutch                           ; WRITE TO OUTPUT
          endin

          instr     3013
igaini    =         p4                               ; PRE GAIN
igainf    =         p5                               ; POST GAIN
iduty     =         p6                               ; DUTY CYCLE OFFSET
islope    =         p7                               ; SLOPE OFFSET
izin      =         p8                               ; INPUT CHANNEL
izout     =         p9                               ; OUTPUT CHANNEL
itab      =         p10                              ; WAVESHAPING TABLE
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0  ; DECLICK
asig      zar       izin                             ; READ INPUT CHANNEL
asign     =         igaini*asig*.55                  ; NORMALIZE THE SIGNAL
aold      delay     asign, 10/sr                     ; THE SIGNAL 10 SAMPLES AGO
aclip     tablei    asign, itab, 1, .5               ; READ THE WAVESHAPING TABLE
aclip     =         igainf*aclip*.45                 ; RE-AMPLIFY THE SIGNAL
atemp     delayr    .1                               ; AMPLITUDE AND SLOPE BASED DELAY
aout      deltapi   (2-iduty*asign)/1500 + islope*(asign-aold)/300+2*ksmps/sr ; TWO BLOCKS MORE, FOR SAFETY
          delayw    aclip
          zaw       aout, izout                      ; WRITE TO OUTPUT CHANNEL
          endin

          instr     3020
iamp      =         p4/1000                  ; VIBRATO AMPLITUDE
ifqc      =         p5                       ; VIBRATO FREQUENCY
itab1     =         p6                       ; WAVE SHAPE
iphase    =         p7                       ; PHASE SHIFT
idelay    =         p8                       ; DELAY TIME BEFORE VIBRATO BEGINS
irmptim   =         p9                       ; RAMP TIME FOR VIBRATO
izin      =         p10                      ; INPUT CHANNEL
izout     =         p11                      ; OUTPUT CHANNEL
asig      zar       izin                     ; READ INPUT CHANNEL
kramp     linseg    0, idelay, 0, irmptim, 1, p3-idelay-irmptim, 1 ; DELAY AND RAMP VIBRATO
aosc      oscil     kramp*iamp, ifqc, itab1  ; LOW FREQUENCY OSCILLATOR
atmp      delayr    3*iamp+ksmps/sr          ; DELAY THE SIGNAL
aout      deltapi   aosc+1.5*iamp+ksmps/sr   ; VARIABLE DELAY TAP
          delayw    asig
          zaw       aout, izout              ; WRITE TO THE OUTPUT CHANNEL
          endin

          instr     3099
asig1     zar       p4           ; p4 = ch1 IN
igl1      init      p5*p6        ; p5 = ch1 GAIN
igr1      init      p5*(1-p6)    ; p6 = ch1 PAN
asig2     zar       p7           ; p7 = ch2 IN
igl2      init      p8*p9        ; p8 = ch2 GAIN
igr2      init      p8*(1-p9)    ; p9 = ch2 PAN
asig3     zar       p10          ; p10 = ch3 IN
igl3      init      p11*p12      ; p11 = ch3 GAIN
igr3      init      p11*(1-p12)  ; p12 = ch3 PAN
asig4     zar       p13          ; p13 = ch4 IN
igl4      init      p14*p15      ; p14 = ch4 GAIN
igr4      init      p14*(1-p15)  ; p15 = ch4 PAN
asigl     =         asig1*igl1+asig2*igl2+asig3*igl3+asig4*igl4
asigr     =         asig1*igr1+asig2*igr2+asig3*igr3+asig4*igr4
          outch     1, asigl, 2, asigr
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                          ; sine
f5   0  8192  8 -.8 336 -.78 800 -.7 5920 .7 800 .78 336 .8 ; light distortion

; PLUCK
; ins   strt  dur  amp   pch   func  meth  outch
i 3002  0     1.6  0.48  7.00  0     1     1
i 3002  0.01  1.6  0.48  7.07  0     1     1
i 3002  0.02  1.6  0.48  8.07  0     1     1

; TUBE DISTORTION
; ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     1.7  1        1         .1    .1     1     2      5

; VIBRATO
; ins   strt  dur  depth  freq  wave  phase  delay  ramp  inch  outch
i 3020  0     1.7  1      5     1     0      .5     .5    2     3

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    3    1     1    3    1     0    6    0     1    7    0     0
</CsScore>
</CsoundSynthesizer>
