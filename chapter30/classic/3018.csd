<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3018.csd: 3-Band Equalizer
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

          instr     3018
ilogain   =         p4                        ; LOW GAIN
imidgain  =         p5*1.2                    ; MIDRANGE GAIN
ihigain   =         p6                        ; HIGH GAIN
ilofco    =         p7                        ; LOW FREQUENCY CUT-OFF
ihifco    =         p8                        ; HIGH FREQUENCY CUT-OFF
izin      =         p9                        ; INPUT CHANNEL
izout     =         p10                       ; OUTPUT CHANNEL
asig      zar       izin                      ; READ FROM INPUT CHANNEL
alosig    butterlp  asig, ilofco              ; LOW PASS FILTER
atmpsig   butterhp  asig, ilofco-ilofco/4     ; HIGH PASS AT LOW FREQUENCY CUT-OFF
amidsig   butterlp  atmpsig, ihifco+ihifco/4  ; THEN LOW PASS AT HIGH FREQUENCY CUT-OFF
ahisig    butterhp  asig, ihifco              ; HI PASS FILTER
aout      =         ilogain*alosig+imidgain*amidsig+ihigain*ahisig ; APPLY GAIN AND RECONSTRUCT SIGNAL
          zaw       aout, izout               ; WRITE TO OUTPUT CHANNEL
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
; ins   strt  dur  amp    pch   func  meth  outch
i 3002  0     1.6  0.48   7.00  0     1     1
i 3002  0.2   1.4  0.36   7.05  0     1     1
i 3002  0.4   1.2  0.312  8.00  0     1     1
i 3002  0.6   1    0.36   8.05  0     1     1
i 3002  0.8   0.8  0.48   7.00  0     1     1
i 3002  1     0.6  0.36   7.05  0     1     1
i 3002  1.2   0.4  0.312  8.00  0     1     1
i 3002  1.4   0.2  0.36   8.05  0     1     1

; EQUALIZER
; ins   strt  dur  lo  mid  hi  lofco  hifco  inch  outch
i 3018  0     1.6  2   .5   1   500    5000   1     2

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    2    1     1    2    1     0    3    0     1    4    0     0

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
