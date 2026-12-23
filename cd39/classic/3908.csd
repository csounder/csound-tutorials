<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3908.csd: An Etude
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; CHEBYSHEV BASS
i1        =         cpspch(p4)
; LONG OR SHORT CHEBY VARIANT
          if        p3>.7 goto long
k1        linen     .5,.03,p3,.07     ; DRIVING OSCIL ENV
k2        expon     1,p3,.2
k1        =         k2*k1
k10       expseg    3e-9,.03,p5,p3-.1,p5*.5,.07,3e-9 ; AMP ENV
          goto      final
long:
k1        linen     .5,p3*.4,p3,p3*.2 ; DRIVING OSCIL ENV
k2        line      1,p3,.5
k1        =         k2*k1
k10       expseg    3e-9,p3/20,p5,.85*p3,p5*.8,p3/10,3e-9 ; AMP ENV
final:
a1        oscili    k1,i1,3
a2        tablei    a1,p6,1,.5        ; TABLES A1 TO FN13, OTHERS NORMALIZE
a3        balance   a2,a1
a4        comb      a3,1,1/i1
a5        =         ((a3*.15)+(a4*.25))*k10
ga1       =         a5*p7
ga2       =         a5*(1-p7)
          outch     1, ga1, 2, ga2
          endin

          instr     3                 ; SHORT ATTACK
; P4=PCH P5=AMP P6=CHNL1AMP P7=FUNCTION
i1        =         cpspch(p4)
k1        expseg    .001,.01,1.3,p3-.01,.001
k2        expseg    .001,.03,1.3,p3-.03,.001
k1        =         k1*k2
k3        randi     3,3.7
k4        randi     3,4,.1
k5        line      5,p3,2
k6        line      8,p3,4
k7        line      3,p3,5.5
k8        oscil     6,k5,1
k9        oscil     4,k6,1
k10       oscil     9,k7,1
a1        oscili    1,i1+k8,p7
a2        oscili    1,i1+k3+k9,p7
a3        oscili    1,i1+k4+k10,p7
a1        =         (a1+a2+a3)*(k1*p5)
ga1       =         a1*p6
ga2       =         a1*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     6                 ; SHIMMERING
; VARIABLE #PARTIALS, POWER TO PARTIALS, STARTING PARTIAL, ETC
; P4=PCH P5=AMP P6=POWER P7=CHNL1AMP
i1        =         cpspch(p4-2)
k1        linseg    0,p3/2,p5,p3/2,0  ; ENV
k2        randi     2,25
k3        oscil     .03,4+k2,1        ; RAND TREM
a1        gbuzz     .33+k3,i1,p6,1,50,4
k4        randi     1.2,15
k5        oscil     .03,4+k2,1        ; RAND TREM
a2        gbuzz     .33+k5,i1+(i1*.02),p6,1,50,4
k6        randi     1.5,20
k7        oscil     .03,4+k2,1        ; RAND TREM
a3        gbuzz     .33+k7,i1-(i1*.021),p6,1,50,4
a4        =         (a1+a2+a3)*k1
ga1       =         a4*p7
ga2       =         a4*(1-p7)
          outch     1, ga1, 2, ga2
          endin

          instr     7                 ; FINGER CYMBALS
; P4=PCH P5=AMP P6=CHNL1AMP
i1        =         cpspch(p4)
k1        expseg    3e-9,.05,p5,p3-.05,3e-9 ; ENV
k2        linseg    1.69,.1,1.75,p3-.1,1.69 ; POWER TO PARTIALS
a1        foscil    k1,i1,1,2.01,k2,1
ga1       =         a1*p6
ga2       =         a1*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     8                 ; MELODY
; CHEBY/FM ADDITIVE SYNTHESIS
i1        =         cpspch(p4)
k100      randi     1,10
k101      oscili    i1/65,5+k100,1
k102      linseg    0,.5,1,p3-.5,1
k100      =         i1+(k101*k102)
k1        linen     .5,p3*.4,p3,p3*.2 ; DRIVING OSCIL ENV
k2        line      1,p3,.5
k1        =         k2*k1
          if        p7==2 goto cresc
          if        p7==3 goto dim
          if        p7==4 goto sfz
          if        p7==5 goto slow
k10       expseg    3e-9,.05,p5,p3-.15,p5*.8,.1,3e-9 ; AMP ENV
k20       linseg    1.485,.05,1.5,p3-.05,1.485 ; POWER TO PARTIALS
          goto      next
cresc:
k8        expseg    3e-9,.05,p5*.25,p3-.15,p5,.1,3e-9 ; AMP ENV
k9        linseg    1,p3-.15,1.5,.1,0
k10       =         (k8*k9)/2
k20       line      1.475,p3,1.5      ; POWER TO PARTIALS
          goto      next
dim:
k10       linseg    0,.05,p5,.05,p5*.8,p3*.33,p5*.7,(p3*.66)-.1,0 ; AMP ENV
k20       line      1.5,p3,1.475      ; POWER TO PARTIALS
          goto      next
sfz:
k10       linseg    0,.03,p5,.04,p5,.03,p5*.3,p3-.15,p5*.3,.05,0 ; AMP ENV
k20       linseg    1.4,.03,1.7,.04,1.7,.03,1.4,p3-.1,1.385 ; POWER TO PARTIALS
          goto      next
slow:
k10       linseg    0,.06,p5*.45,.04,p5*.2,(p3/3)-.1,p5,p3/3,p5*.9,p3/3,0 ; AMP ENV
k20       linseg    1.475,p3/3,1.5,p3/3,1.499,p3/3,1.475 ; POWER TO PARTIALS
next:                                 ; A1-3 ARE FOR CHEBY WITH P6=1-4
a1        oscili    k1,k100-.025,3
a2        tablei    a1,p6,1,.5        ; TABLES A1 TO FN13, OTHERS NORMALIZE
a3        balance   a2,a1
a4        foscil    1,k100+.04,1,2.005,k20,1 ; TRY OTHER FN AS WELL
a5        oscili    1,k100,1
a6        =         ((a3*.1)+(a4*.1)+(a5*.8))*k10
a7        comb      a6,.5,1/i1
a6        =         (a6*.9)+(a7*.1)
          outch     1, a6*p8, 2, a6*(1-p8)
          endin

          instr     11                ; SIMPLE MARIMBA
; P4=PCH P5=AMP P6=CHNL1AMP
i1        =         cpspch(p4)
k1        expseg    3e-9,.03,p5,p3-.03,3e-8 ; ENV
k25       linseg    1,.03,1,p3-.03,3
k1        =         k25*k1
k10       linseg    2.25,.03,3,p3-.03,2 ; POWER TO PARTIALS
a1        gbuzz     k1,i1,k10,0,35,4
a2        reson     a1,500,50,1       ; FILT
a3        reson     a2,1500,100,1     ; FILT
a4        reson     a3,2500,150,1     ; FILT
a5        reson     a4,3500,150,1     ; FILT
a6        balance   a5,a1
ga1       =         a6*p6
ga2       =         a6*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     12                ; OCTAVE HARMONICS
i1        =         cpspch(p4-1)
k1        linseg    0,p3/2,p5,p3/2,0
k9        rand      .75,.5
k10       oscil     p5/10,1.5+k9,1    ; TREMELO
a1        gbuzz     k1+k10,i1,2,2,0,4
ga1       =         a1*p6
ga2       =         a1*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     15                ; RING MODULATION
i1        =         cpspch(p4)
k1        linseg    0,p3/4,p5,p3/2,p5*.9,p3/4,0 ; ENV
a1        oscili    1,i1*.9983,3
a2        oscili    1,i1,3
a3        =         a1*a2
a1        =         a3*k1
ga1       =         a1*p6
ga2       =         a1*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     16                ; SHARP ATTACK WITH GLISS
; QUICK GLISS
i1        =         cpspch(p4)
k1        expseg    1,.05,1,p3-.05,1.35 ; GLISS UP
          if        p7==0 goto next
k1        =         2-k1
next:
a1        oscili    1,i1*k1,8
k5        expseg    3e-10,.03,p5,.02,p5,p3-.05,3e-10 ; ENV AMP
k6        linseg    1,.05,1,p3-.05,2.5
k5        =         k5*k6
a1        =         a1*k5
ga1       =         a1*p6
ga2       =         a1*(1-p6)
          outch     1, ga1, 2, ga2
          endin

          instr     18                ; NOISE
i1        =         cpspch(p4)
k1        randi     i1/3.5,500
k2        linseg    0,p3/3,p5,p3/3,p5,p3/3,0
a1        oscili    k2,i1+k1,1
          outch     1, a1*p6, 2, a1*(1-p6)
          endin

          instr     20                ; REVERB
a1        reverb    ga1,p4
a2        reverb    ga2,p4
          outch     1, (a1*.1), 2, (a2*.1)
          endin
</CsInstruments>
<CsScore>
f1   0  513   10 1                              ; SINE
f3   0  513   10 3 1 0 .25 .3 .76               ; SIX PARTIALS
f4   0  513   9 1 1 90                          ; COSINE
f5   0  513   10 1 .2 0 .06 0 .4                ; ALTERED SINE
f8   0  256   7 0 0 1 128 1 0 -1 128 -1         ; SQUARE
f31  0  513   13 1 1 .9 .8 .7 .6 .5 .4 .3 .2 .1 ; GEN13 FOR WAVESHAPING
f32  0  513   13 1 1 .9 .8 .7 .6 .7 .8 .9 1     ; GEN13 FOR WAVESHAPING

; ins  strt   dur  pch    amp       p6    p7  p8
i 6    0      15   11.03  0.087193  2.5   .5
i 6    1      15   11.04  0.087193  2.4   .5
; ins  strt  dur  pch   amp       p6   p7  p8
i 18   3.9   9.1  5.08  0.061035  .25
i 18   8.65  2.1  5.08  0.061035  .25
; ins  strt  dur  pch   amp      func  pan
i 1    10    8.3  5.08  0.13079  32    .25
i 1    10    8.3  5.08  0.13079  31    .25
; ins  strt   dur  pch   amp      p6  p7  p8
i 7    11.25  .75  8.07  0.17439  1
i 7    11.98  .5   8.07  0.21798  .9
i 7    12.35  2.5  8.07  0.26158  .8
; ins  strt   dur   time
i 20   12.35  5.95  1
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   12.35  5    8.07   0.043597  .8
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13     .2   8.10   0.12207  0   3
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13     6.3  8.10   0.043597  0
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.11  .2   9.06   0.13951  .2  3
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.11  6.3  9.06   0.043597  .2
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.22  .2   9.11   0.15695  .4  5
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.22  6.3  9.11   0.043597  .4
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.33  .2   9.03   0.17439  .6  1
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.33  6.3  9.03   0.043597  .6
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.44  .2   10.04  0.19182  .8  3
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.44  6.3  10.04  0.043597  .8
; ins  strt   dur  pch    amp      p6  p7  p8
i 3    13.55  .2   11.02  0.23542  1   5
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   13.55  6.3  11.02  0.040109  1
; ins  strt  dur  pch   amp      p6   p7  p8
i 16   18.3  .75  5.08  0.24414  .25  0
; ins  strt   dur  pch    amp       p6   p7  p8
i 12   18.3   6    5.08   0.052316  .25
; ins  strt   dur   pch    amp       p6  p7  p8
i 8    18.8   .18   8.01   0.10986   31  1   .75
; ins  strt   dur  pch   amp       p6   p7  p8
i 15   18.8   4    8.01  0.026158  .75
; ins  strt   dur  pch   amp       p6   p7  p8
i 11   18.8   .1   8.01  0.069754  .75
; ins  strt   dur   pch    amp       p6  p7  p8
i 8    18.95  .18   8.09   0.092425  31  1   .85
; ins  strt   dur  pch   amp       p6   p7  p8
i 15   18.95  4    8.09  0.02267   .85
; ins  strt   dur  pch   amp       p6   p7  p8
i 11   18.95  .1   8.09  0.057547  .85
; ins  strt   dur   pch    amp       p6  p7  p8
i 8    19.15  6.33  9.05   0.12207   31  3   .9
i 8    19.15  6.2   10.00  0.12207   32  3   1
; ins  strt   dur  pch    amp       p6    p7  p8
i 6    19.15  9    12.04  0.017439  1.76  1
</CsScore>
</CsoundSynthesizer>
