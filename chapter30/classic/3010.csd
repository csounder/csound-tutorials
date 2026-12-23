<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3010.csd: Noise Gate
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

          instr     3010
ifqc      =         1/p4                  ; RMS CALCULATION FREQUENCY
ideltm    =         p5                    ; DELAY TIME TO OPEN GATE JUST BEFORE SIGNAL START
itab      =         p6                    ; NOISE GATE TABLE
ipostgain =         p7                    ; POST GAIN
iinch     =         p8                    ; INPUT CHANNEL
ioutch    =         p9                    ; OUTPUT CHANNEL
kenv      linseg    0, .02, 1, p3-.04, 1, .02, 0 ; DECLICK ENVELOPE
asig      zar       iinch                 ; READ FROM INPUT CHANNEL
adel1     delayr    ideltm                ; DELAY THE SIGNAL
          delayw    asig
kamp      rms       adel1, ifqc           ; CALCULATE RMS ON THE DELAYED SIGNAL
kampn     =         kamp*1.1              ; NORMALIZE TO 0-1
kcomp     tablei    kampn, itab, 1, 0     ; REFERENCE THE NOISE GATE TABLE
acomp     =         kcomp*asig*ipostgain  ; APPLY NOISE GATE TO ORIGINAL SIGNAL
          zaw       acomp*kenv, ioutch    ; DECLICK AND WRITE TO THE OUTPUT CHANNEL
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
f6   0  1025  7 0 64 0 64 1 897 1 ; gain, from soft to loud input

; PLUCK
; ins   strt  dur  amp   pch   func  meth  outch
i 3002  0     10   0.45  6.00  0     1     1

; NOISE GATE
; ins   strt  dur  rmstime  deltime  table  postgain  inch  outch
i 3010  0     10   .02      .01      6      1         1     2

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     10   2    1     0    2    1     1    2    0     0    2    0     0

; PLUCK
; ins   strt  dur  amp   pch   func  meth  outch
i 3002  11    10   0.45  6.00  0     1     1

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  11    10   1    1     0    1    1     1    2    0     0    2    0     0
</CsScore>
</CsoundSynthesizer>
