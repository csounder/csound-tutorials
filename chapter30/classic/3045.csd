<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3045.csd: Reverb, with Delay and Distortion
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

          instr     3040
itim1     =         p4
ifdbk1    =         p5
ixfdbk1   =         p6
itim2     =         p7
ifdbk2    =         p8
ixfdbk2   =         p9
izinl     =         p10
izinr     =         p11
izoutl    =         p12
izoutr    =         p13
aoutl     init      0
aoutr     init      0
asigl     zar       izinl
asigr     zar       izinr
aoutl     delayr    itim1
          delayw    asigl+ifdbk1*aoutl+ixfdbk1*aoutr  ; SUM DELAYED SIGNAL WITH
; WITH ORIGINAL AND ADD
aoutr     delayr    itim2                             ; CROSS-FEEDBACK SIGNAL
          delayw    asigr+ifdbk2*aoutr+ixfdbk2*aoutl
          zaw       aoutl, izoutl
          zaw       aoutr, izoutr
          endin

          instr     3045
irvtime   =         p4
irvfqc    =         p5
izin      =         p6
izout     =         p7
asig      zar       izin
aout      nreverb   asig, irvtime, irvfqc
          zaw       aout/5, izout
          endin

          instr     3050
izin1     =         p4
igain1    =         p5
izin2     =         p6
igain2    =         p7
izout     =         p8
asig1     zar       izin1
asig2     zar       izin2
          zaw       igain1*asig1+igain2*asig2, izout
          endin

          instr     3099  ; MIXER
asig1     zar       p4
igl1      init      p5*p6
igr1      init      p5*(1-p6)
asig2     zar       p7
igl2      init      p8*p9
igr2      init      p8*(1-p9)
asig3     zar       p10
igl3      init      p11*p12
igr3      init      p11*(1-p12)
asig4     zar       p13
igl4      init      p14*p15
igr4      init      p14*(1-p15)
asigl     =         asig1*igl1 + asig2*igl2 + asig3*igl3 + asig4*igl4
asigr     =         asig1*igr1 + asig2*igr2 + asig3*igr3 + asig4*igr4
          outch     1, asigl, 2, asigr
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                 ; sine
f2   0  8192  7 -1 4096 1 4096 -1                                                  ; gain, from soft to loud input
f3   0  8192  7 1 4096 1 0 -1 4096 -1                                              ; square
f4   0  8192  7 0 4096 1 4096 0                                                    ; gain, from soft to loud input
f5   0  8192  7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48 ; heavy distortion

; PLUCK
; ins   strt  dur  amp   pch   func  meth  outch
i 3002  0     .2   0.48  7.00  0     1     1
i 3002  0     .2   0.48  7.07  0     1     1
i 3002  0.6   .2   0.48  7.00  0     1     1
i 3002  0.6   .2   0.48  7.05  0     1     1
i 3002  1.2   .6   0.48  6.10  0     1     1
i 3002  1.2   .6   0.48  7.07  0     1     1

; TUBE DISTORTION
; ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     2    1        1         1     1      1     2      5

; STEREO DELAY
; ins   strt  dur  del1  fdbk1  xfdbk1  del2  fdbk2  xfdbk2  in1  in2  out1  out2
i 3040  0     3    .15   .3     .2      .25   .4     .2      2    2    3     4

; REVERB
; ins   strt  dur  revtime  hifdiff  inch  outch
i 3045  0     4    3        .3       2     5
i 3045  0     4    2.8      .6       2     6

; SUBMIX
; ins   strt  dur  ch1  gain1  ch2  gain2  outch
i 3050  0     4    2    .5     3    .2     7
i 3050  0     4    2    .5     4    .2     8

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     4    7    1     1    8    1     0    5    .8    1    6    .8    0
</CsScore>
</CsoundSynthesizer>
