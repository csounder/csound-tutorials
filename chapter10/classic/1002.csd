<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1002.csd: Resonant Lowpass Filter Instruments
; Hans Mikelson. From The Csound Book, chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gistep    init      10                   ; SAMPLES IN ONE STEP OF THE FILTERS (THE CD USED ksmps = 10)

          instr     1005  ; TABLE BASED REZZY SYNTH
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0
; FREQUENCY SWEEP
kfco      linseg    .1*p6, .5*p3, p6, .5*p3, .1*p6
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; OSCILLATOR
axn       oscil     iamp, ifqc, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1006  ; TABLE BASED PWM REZZY SYNTH
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0
; FREQUENCY SWEEP
kfco      linseg    .1*p6, .5*p3, p6, .5*p3, .1*p6
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; PWM OSCILLATOR
ksine     oscil     1.5,        ifqc/440,     1
ksquare   oscil     ifqc*ksine, ifqc,         2
axn       oscil     iamp,       ifqc+ksquare, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1007  ; TABLE BASED REZZY SYNTH WITH DISTORTION
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0
; FREQUENCY SWEEP
kfco      linseg    p6, .5*p3, .2*p6, .5*p3, .1*p6
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; OSCILLATOR
axn       oscil     iamp, ifqc, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
atemp     tone      axn, kfco
aclip1    =         (ayn-atemp)/3
aclip     tablei    aclip1, 7, 1, .5
aout      =         aclip*.6+atemp
; AMP ENVELOPE AND OUTPUT
          outall    kaenv*aout
          endin

          instr     1008  ; NOISE BASED REZZY SYNTH
          setksmps  1
iamp      =         p4
irez      =         p6
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0
; FREQUENCY SWEEP
kfco      linseg    .1*p5, .5*p3, p5, .5*p3, .1*p5
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; NOISE SOURCE
axn       rand      iamp
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1009  ; BUZZ BASED REZZY SYNTH
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
; Amplitude envelope
kaenv     linseg    0, .01, 1, p3-.02, 1, .01, 0
; Frequency Sweep
kfco      linseg    .1*p6, .5*p3, p6, .5*p3, .1*p6
; This relationship attempts to separate Freq from Res.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; BUZZ SOURCE
;               PITCH,  AMP, #PARTIALS, FUNCTION
axn       buzz      iamp, ifqc,  itabl1,      1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1010  ; FM BASED REZZY SYNTH
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez      =         p7
itabl1    =         p8
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
kfmenv    linseg    .2, .2*p3, 2, .6*p3, .5, .2*p3, .2
; FREQUENCY SWEEP
kfco      linseg    .1*p6, .5*p3, p6, .5*p3, .1*p6
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez/sqrt(kfco)-1
ka2       =         1000/kfco
; OSCILLATOR
axn       foscil    iamp, ifqc, p9, p10, kfmenv, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
aynm2     delayr    2*gistep/sr            ; YN-2
aynm1     deltapn   gistep                 ; YN-1
ayn       =         ((ka1+2*ka2)*aynm1-ka2*aynm2+axn)/(1+ka1+ka2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1011  ; 4 POLE FILTER
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez1     =         p7
irez2     =         p9
itabl1    =         p10
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
; FREQUENCY SWEEP
kfco1     linseg    .1*p6, .3*p3, p6, .7*p3, .1*p6
kfco2     linseg    .1*p8, .3*p3, p8, .7*p3, .1*p8
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez1/sqrt(kfco1)-1
ka2       =         1000/kfco1
kb1       =         100/irez2/sqrt(kfco2)-1
kb2       =         1000/kfco2
; OSCILLATOR
axn       oscil     iamp, ifqc, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
ayn1m2    delayr    2*gistep/sr            ; YN-2
ayn1m1    deltapn   gistep                 ; YN-1
ayn1      =         ((ka1+2*ka2)*ayn1m1-ka2*ayn1m2+axn)/(1+ka1+ka2)
          delayw    ayn1
ayn2m2    delayr    2*gistep/sr            ; YN-2
ayn2m1    deltapn   gistep                 ; YN-1
ayn       =         ((kb1+2*kb2)*ayn2m1-kb2*ayn2m2+ayn1)/(1+kb1+kb2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1012  ; 6 POLE FORMANT FILTER
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez1     =         p7
irez2     =         p9
irez3     =         p11
itabl1    =         p12
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
; FREQUENCY SWEEP
kfco1     linseg    .1*p6,  .5*p3, p6,  .5*p3, .1*p6
kfco2     linseg    .1*p8,  .2*p3, p8,  .8*p3, .1*p8
kfco3     linseg    .1*p10, .8*p3, p10, .2*p3, .1*p10
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez1/sqrt(kfco1)-1
ka2       =         1000/kfco1
kb1       =         100/irez2/sqrt(kfco2)-1
kb2       =         1000/kfco2
kc1       =         100/irez3/sqrt(kfco3)-1
kc2       =         1000/kfco3
; OSCILLATOR
axn       oscil     iamp, ifqc, itabl1
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
ayn1m2    delayr    2*gistep/sr            ; YN-2
ayn1m1    deltapn   gistep                 ; YN-1
ayn1      =         ((ka1+2*ka2)*ayn1m1-ka2*ayn1m2+axn)/(1+ka1+ka2)
          delayw    ayn1
ayn2m2    delayr    2*gistep/sr            ; YN-2
ayn2m1    deltapn   gistep                 ; YN-1
ayn2      =         ((kb1+2*kb2)*ayn2m1-kb2*ayn2m2+ayn1)/(1+kb1+kb2)
          delayw    ayn2
ayn3m2    delayr    2*gistep/sr            ; YN-2
ayn3m1    deltapn   gistep                 ; YN-1
ayn       =         ((kc1+2*kc2)*ayn3m1-kc2*ayn3m2+ayn2)/(1+kc1+kc2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1013  ; MANDELBROT'S SNOWFLAKE 4 POLE FILTER
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez1     =         p7
irez2     =         p7
iamp2     =         p8
iamp3     =         p9
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
; FREQUENCY SWEEP
kfcoe     expseg    .1*p6, .1*p3, p6, .9*p3, .01*p6
kfcoo     oscil     1,6,1
kfco1     =         kfcoe+(kfcoo+1)*kfcoe*.6
kfco2     =         kfco1
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez1/sqrt(kfco1)-1
ka2       =         1000/kfco1
kb1       =         100/irez2/sqrt(kfco2)-1
kb2       =         1000/kfco2
; OSCILLATOR
ax1       oscil     iamp,  ifqc, 6
ax2       oscil     iamp2, ifqc*4, 6
ax3       oscil     iamp3, ifqc/4, 6
axn       =         ax1 + ax2 + ax3
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
ayn1m2    delayr    2*gistep/sr            ; YN-2
ayn1m1    deltapn   gistep                 ; YN-1
ayn1      =         ((ka1+2*ka2)*ayn1m1-ka2*ayn1m2+axn)/(1+ka1+ka2)
          delayw    ayn1
ayn2m2    delayr    2*gistep/sr            ; YN-2
ayn2m1    deltapn   gistep                 ; YN-1
ayn       =         ((kb1+2*kb2)*ayn2m1-kb2*ayn2m2+ayn1)/(1+kb1+kb2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin

          instr     1014  ; FLOWSNAKE 4 POLE FILTER
          setksmps  1
iamp      =         p4
ifqc      =         cpspch(p5)
irez1     =         p7
irez2     =         p7
iamp2     =         p8
iamp3     =         p9
; AMPLITUDE ENVELOPE
kaenv     linseg    0, .01, 1, p3-.03, 1, .01, 0, .01, 0
; FREQUENCY SWEEP
kfco1     linseg    .1*p6, .1*p3, p6, .9*p3, .1*p6
kfco2     linseg    .1*p6, .1*p3, p6, .9*p3, .1*p6
; THIS RELATIONSHIP ATTEMPTS TO SEPARATE FREQ FROM RES.
ka1       =         100/irez1/sqrt(kfco1)-1
ka2       =         1000/kfco1
kb1       =         100/irez2/sqrt(kfco2)-1
kb2       =         1000/kfco2
; OSCILLATOR
ax1       oscil     iamp,  ifqc, 4
ax2       oscil     iamp2, ifqc*2, 4
ax3       oscil     iamp3, ifqc/2, 4
axn       =         ax1 + ax2 + ax3
; REPLACE THE DIFFERENTIAL EQ. WITH A DIFFERENCE EQ.
ayn1m2    delayr    2*gistep/sr            ; YN-2
ayn1m1    deltapn   gistep                 ; YN-1
ayn1      =         ((ka1+2*ka2)*ayn1m1-ka2*ayn1m2+axn)/(1+ka1+ka2)
          delayw    ayn1
ayn2m2    delayr    2*gistep/sr            ; YN-2
ayn2m1    deltapn   gistep                 ; YN-1
ayn       =         ((kb1+2*kb2)*ayn2m1-kb2*ayn2m2+ayn1)/(1+kb1+kb2)
          delayw    ayn
; AMP ENVELOPE AND OUTPUT
aout      =         ayn * kaenv
          outall    aout
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1                                          ; sine
f2   0  256   7 -1 128 -1 0 1 128 1                         ; square
f3   0  256   7 1 256 -1                                    ; sawtooth
f4   0  256   7 -1 128 1 128 -1                             ; triangle
f5   0  256   7 1 64 1 0 -1 192 -1                          ; pulse
f6   0  8192  7 0 2048 0 0 -1 2048 -1 0 1 2048 1 0 0 2048 0 ; a wave with steps and flats
f7   0  1024  8 -.8 42 -.78 400 -.7 140 .7 400 .78 42 .8    ; distortion curve

t 0 200
; ins   strt  dur  amp   pch   fco  rez  wave
i 1006  0     8    0.15  8.05  100  20   2
; ins   strt  dur  amp   pch   fco  rez  wave
i 1005  8     1    0.15  8.02  90   30   3
i 1005  +     .    .     8.03  80   35   3
i 1005  .     .    .     8.00  70   40   3
i 1005  .     .    .     7.10  60   45   3
; ins   strt  dur  amp   pch   fco  rez  wave
i 1007  12    1    0.15  6.05  5    50   3
i 1007  +     .    <     6.02  <    .    3
i 1007  .     .    <     7.03  <    .    3
i 1007  .     .    <     6.05  <    .    3
i 1007  .     .    <     6.03  <    .    3
i 1007  .     .    <     6.03  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    0.24  6.00  100  20   3
; ins   strt  dur  amp   fco  rez
i 1008  20    8    0.15  100  100
; ins   strt  dur  amp  pch   fco  rez  partials
i 1009  28    4    0.3  8.03  100  20   10
; ins   strt  dur  amp    pch   fco  rez  amp2    amp3
i 1014  32    2    0.09   8.00  70   20   0.0015  0.0003
i 1014  +     4    0.054  8.03  60   22   0.0018  0.0004
; ins   strt  dur  amp   pch   fco  rez  wave  car  mod
i 1010  38    1    0.15  8.02  90   30   3     1    2
i 1010  +     .    .     8.03  80   35   3     2    1
i 1010  .     .    .     8.00  70   40   3     1    3
i 1010  .     .    .     7.10  60   45   3     3    1
s

r 8 NN                 ; eight times
t 0 400
; ins   strt  dur  amp   pch   fco  rez  wave
i 1007  0     1    0.15  6.07  5    50   3
i 1007  +     .    <     6.07  <    .    3
i 1007  .     .    <     6.05  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.07  <    .    3
i 1007  .     .    <     6.02  <    .    3
i 1007  .     .    <     6.10  <    .    3
i 1007  .     .    0.24  6.06  100  20   3
</CsScore>
</CsoundSynthesizer>
