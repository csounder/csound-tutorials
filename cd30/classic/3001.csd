<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3001.csd: Three Branches
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     1                 ; THREE BRANCHES: NOISE, RING MODULATION, LOW SINE
i1        =         p5*.3
i2        =         p4*.98
i3        =         1/p3
i4        =         p5*.6
i5        =         p4
kfreq1    =         p6
kfreq2    =         p7
kamp2     =         p8
; 1 - NOISE BRANCH
a1        randi     i4, p9
a1        oscil     a1, i3, 10
a1        oscil     a1, 3000, 11      ; A1 IS THE NOISE OUTPUT
kamp1     linen     kamp2, p3*.2, p3, p3*.2
asig1     oscil     kamp1, kfreq1, 11 ; AMP IS CONTROLLED BY LINEN, FREQ IS CONTROLLED BY P6
asig2     oscil     kamp2, kfreq2, 3  ; AMP IS CONTROLLED BY P8, FREQ IS CONTROLLED BY P7
aosc2     =         asig1*asig2
a2        =         aosc2*.085/8192  ; THE OUTPUT A2 IS SCALED
k3        oscil     i4, i3, 8         ; F8 = EXP ENV
a3        oscil     k3, i5, 4         ; F4 = SINE WAVE (LO RES)
a3        =         a3*.5             ; A3 PROVIDES THE LOW SINE TONE
iamp      =         p8*.4
aout      =         a1+a2+a3
kcf       linseg    0,p3/2,850,p3/2,0 ; THIS CONTROLS THE FILTER FRQ
kpan      oscil     1,0.1,17          ; TRIANGLE WITH OFFSET (0-1) CONTROLS PANNING
alp       butterlp  aout, kcf         ; THREE BRANCHES ARE MIXED & FED THROUGH BUTTERLP
kenv      linen     iamp,p3*.8,p3,p3*.2 ; THIS IS THE MAIN ENV ON THE OUTPUT
alpout    =         kenv*alp
          outch     1, alpout*kpan, 2, alpout*(1-kpan) ; STEREO OUTS
garvbsig  =         garvbsig+(alpout*.2) ; SEND .2 OF THE SIG TO RVB
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f3   0  512   9 10 1 0 16 1.5 0 22 2 0 23 1.5 0 ; INHARMONIC WAVE
f4   0  512   9 1 1 0                           ; SINE
f8   0  512   5 256 512 1                       ; EXPONENTIAL DECAY
f10  0  512   7 0 50 1 50 .5 300 .5 112 0       ; ADSR
f11  0  2048  10 1                              ; SINE
f17  0  1024  7 .5 256 1 256 .5 256 0 256 .5    ; TRIANGLE WITH OFFSET

; ins  strt  dur  freq  amp     ring1  ring2  rmamp  noise
i 1    0     15   200   0.7324  60     134    50     70
i 1    12    15   100   0.7324  400    210    50     100
i 1    24    15   500   0.6104  500    450    50     1000
; ins  strt  dur  time  hfdiff
i 99   0     43   6     .2
</CsScore>
</CsoundSynthesizer>
