<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3012.csd: De-Esser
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

          instr     3012
ifqc      =         1/p4                   ; RMS CALCULATION FREQUENCY
ideltm    =         p5                     ; DELAY TIME IS USUALLY 1/fqc/2
itab      =         p6                     ; DE-ESS TABLE
ifco      =         p7                     ; CUT OFF FREQUENCY
ipostgain =         p8                     ; POST GAIN
iinch     =         p9                     ; INPUT CHANNEL
ioutch    =         p10                    ; OUTPUT CHANNEL
kenv      linseg    0, .02, 1, p3-.04, 1, .02, 0 ; DECLICK ENVELOPE
asig      zar       iinch                  ; READ INPUT CHANNEL
afilt     butterhp  asig, ifco             ; HIGH PASS FILTER THE SIGNAL
kamp      rms       afilt, ifqc            ; CALCULATE RMS ON THE HIGH PASS SIGNAL
kampn     =         kamp*1.1               ; NORMALIZE RMS 0-1
kcomp     tablei    kampn, itab, 1, 0      ; LOOK UP DE-ESSER VALUE IN TABLE
adel1     delayr    ideltm                 ; DELAY SIGNAL FOR DELAY TIME
          delayw    asig
acomp     =         kcomp*adel1*ipostgain  ; APPLY DE-ESS AND POST GAIN
          zaw       acomp*kenv, ioutch     ; DECLICK AND WRITE TO OUTPUT CHANNEL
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
f6   0  1025  7 1 128 .5 128 .3 256 .2 256 .1 257 .01 ; gain, from soft to loud input

; PLUCK
; ins   strt  dur  amp    pch   func  meth  outch
i 3002  0     1.6  0.48   7.00  0     1     1
i 3002  0.2   1.4  0.36   7.05  0     1     1
i 3002  0.4   1.2  0.312  8.00  0     1     1
i 3002  0.6   1    0.36   8.05  0     1     1
i 3002  0.8   0.8  0.48   7.00  0     1     1
i 3002  1     0.6  0.36   7.05  0     1     1
i 3002  1.2   0.4  0.312  8.00  0     1     1
i 3002  1.4   0.2  0.36   8.05  0     1     1

; DE-ESSER
; ins   strt  dur  rmstime  deltime  table  fco   postgain  inch  outch
i 3012  0     1.6  .02      .01      6      5000  1         1     2

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    2    1     1    2    1     0    6    0     1    7    0     0

; PLUCK
; ins   strt  dur  amp    pch   func  meth  outch
i 3002  3     1.6  0.48   7.00  0     1     1
i 3002  3.2   1.4  0.36   7.05  0     1     1
i 3002  3.4   1.2  0.312  8.00  0     1     1
i 3002  3.6   1    0.36   8.05  0     1     1
i 3002  3.8   0.8  0.48   7.00  0     1     1
i 3002  4     0.6  0.36   7.05  0     1     1
i 3002  4.2   0.4  0.312  8.00  0     1     1
i 3002  4.4   0.2  0.36   8.05  0     1     1

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  3     2    1    1     1    1    1     0    3    0     1    4    0     0
</CsScore>
</CsoundSynthesizer>
