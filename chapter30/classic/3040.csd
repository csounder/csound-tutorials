<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3040.csd: Stereo Delay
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
          delayw    asigl+ifdbk1*aoutl+ixfdbk1*aoutr  ; SUM DELAYED SIGNAL WITH ORIGINAL
aoutr     delayr    itim2                             ; AND ADD CROSS-FEEDBACK SIGNAL.
          delayw    asigr+ifdbk2*aoutr+ixfdbk2*aoutl
          zaw       aoutl, izoutl
          zaw       aoutr, izoutr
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
; PLUCK
; ins   strt  dur  amp   pch   func  meth  outch
i 3002  0     1.6  0.48  7.00  0     1     1
i 3002  0     1.6  0.48  8.07  0     1     2

; STEREO DELAY
; ins   strt  dur  del1  fdbk1  xfdbk1  del2  fdbk2  xfdbk2  in1  in2  out1  out2
i 3040  0     2    .15   .1     .6      .25   .1     .6      1    2    3     4

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    1    1     1    2    1     0    3    .8    1    4    .8    0
</CsScore>
</CsoundSynthesizer>
