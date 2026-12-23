<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3016.csd: Wah-Wah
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

          instr     3016
irate     =         p4                          ; AUTO WAH RATE
idepth    =         p5                          ; LOW PASS DEPTH
ilow      =         p6                          ; MINIMUM FREQUENCY
ifmix     =         p7/1000                     ; FORMANT MIX
itab1     =         p8                          ; WAVE FORM TABLE
izin      =         p9                          ; INPUT CHANNEL
izout     =         p10                         ; OUTPUT CHANNEL
kosc1     oscil     .5, irate, itab1, .25       ; OSCILATOR
kosc2     =         kosc1 + .5                  ; RESCALE FOR 0-1
kosc3     =         kosc2                       ; FORMANT DEPTH 0-1
klopass   =         idepth*kosc2+ilow           ; LOW PASS FILTER RANGE
kform1    =         430*kosc2 + 300             ; FORMANT 1 RANGE
kamp1     =         ampdb(-2*kosc3 + 59)*ifmix  ; FORMANT 1 LEVEL
kform2    =         220*kosc2 + 870             ; FORMANT 2 RANGE
kamp2     =         ampdb(-14*kosc3 + 55)*ifmix ; FORMANT 2 LEVEL
kform3    =         200*kosc2 + 2240            ; FORMANT 3 RANGE
kamp3     =         ampdb(-15*kosc3 + 32)*ifmix ; FORMANT 3 LEVEL
asig      zar       izin                        ; READ INPUT CHANNEL
afilt     butterlp  asig, klopass               ; LOW PASS FILTER
ares1     reson     afilt, kform1, kform1/8     ; COMPUTE SOME FORMANTS
ares2     reson     afilt, kform2, kform1/8     ; TO ADD CHARACTER TO THE
ares3     reson     afilt, kform3, kform1/8     ; SOUND
aresbal1  balance   ares1, afilt                ; ADJUST FORMANT LEVELS
aresbal2  balance   ares2, afilt
aresbal3  balance   ares3, afilt
          zaw       afilt+kamp1*aresbal1+kamp2*aresbal2+kamp3*aresbal3, izout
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
f1   0  8192  10 1                                                                 ; sine
f5   0  8192  7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48 ; heavy distortion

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

; TUBE DISTORTION
; ins   strt  dur  pregain  postgain  duty  slope  inch  outch  table
i 3013  0     1.6  .5       1         1     1      1     2      5

; WAH-WAH
; ins   strt  dur  rate  depth  low  formant  wave  inch  outch
i 3016  0     1.6  2.5   10000  250  1        1     2     3

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    3    1     1    3    1     0    3    0     1    4    0     0
</CsScore>
</CsoundSynthesizer>
