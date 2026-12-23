<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3015.csd: Resonant Lowpass Filter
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

          instr     3015
idur      =         p3
itab1     =         p4                                        ; CUT-OFF FREQUENCY
itab2     =         p5                                        ; RESONANCE
ilpmix    =         p6                                        ; LOW-PASS SIGNAL MULTIPLIER
irzmix    =         p7                                        ; RESONANCE SIGNAL MULTIPLIER
izin      =         p8                                        ; INPUT CHANNEL
izout     =         p9                                        ; OUTPUT CHANNEL
kfco      oscil     1, 1/idur, itab1                          ; CUT-OFF FREQUENCY ENVELOPE FROM TABLE
kfcort    =         sqrt(kfco)                                ; NEEDED FOR THE FILTER
krezo     oscil     1, 1/idur, itab2                          ; RESONANCE ENVELOPE FROM TABLE
krez      =         krezo*kfco/500                            ; ADD MORE RESONANCE AT HIGH FCO
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0           ; DECLICK
axn       zar       izin                                      ; READ INPUT CHANNEL
ka1       =         1000/krez/kfco-1                          ; COMPUTE FILTER COEFF. a1
ka2       =         100000/kfco/kfco                          ; COMPUTE FILTER COEFF. a2
kb        =         1+ka1+ka2                                 ; COMPUTE FILTER COEFF. b
ay1       nlfilt    axn/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1  ; USE THE NON-LINEAR FILTER
ay        nlfilt    ay1/kb, (ka1+2*ka2)/kb, -ka2/kb, 0, 0, 1  ; AS AN ORDINARY FILTER
ka1lp     =         1000/kfco-1                               ; RESONANCE OF 1 IS A LOW PASS FILTER
ka2lp     =         100000/kfco/kfco
kblp      =         1+ka1lp+ka2lp
ay1lp     nlfilt    axn/kblp, (ka1lp+2*ka2lp)/kblp, -ka2lp/kblp, 0, 0, 1 ; LOW-PASS FILTER
aylp      nlfilt    ay1lp/kblp, (ka1lp+2*ka2lp)/kblp, -ka2lp/kblp, 0, 0, 1
ayrez     =         ay - aylp                                 ; ExtRACT THE RESONANCE PART
ayrz      =         ayrez/kfco                                ; USE LOWER AMPLITUDES AT HIGHER FCO
ay2       =         aylp*6*ilpmix + ayrz*300*irzmix           ; SCALE THE LOW PASS AND RESONANCE SEPARATELY
          zaw       ay2, izout                                ; WRITE TO THE OUTPUT CHANNEL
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
f5   0  8192  7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48 ; heavy distortion
f20  0  8192  -7 50 1024 300 1024 50 2048 300 4096 40                              ; cutoff frequency
f21  0  8192  -7 12 1024 10 1024 12 2048 10 4096 18                                ; resonance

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

; RESONANT LOWPASS FILTER
; ins   strt  dur  cutoff  rez  lpmix  rezmix  inch  outch
i 3015  0     1.6  20      21   1      1.5     2     3

; MIXER
; ins   strt  dur  ch1  gain  pan  ch2  gain  pan  ch3  gain  pan  ch4  gain  pan
i 3099  0     2    3    1     1    3    1     0    3    0     1    4    0     0
</CsScore>
</CsoundSynthesizer>
