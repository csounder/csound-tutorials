<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3010.csd: blueCube
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB
gasig     init      0                 ; TO THE DELAY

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
a2        =         aosc2*.085/16384  ; THE OUTPUT A2 IS SCALED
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

          instr     2                 ; NOISE BAND
kfreq     =         p5
kramp     linseg    0,p3*.8,p4/16384,p3*.2,0 ; THIS CONTROLS THE AMP OF RANDI
kenv1     linen     p4,0, p3,10       ; THIS CONTROLS THE FRQ OF RANDI
anoise    randi     kramp,kenv1
aosc      oscil     anoise,kfreq,11   ; ANOISE IS FED TO THE A INPUT OF AOSC
kpan      oscil     1,.09,1
aosc2     reson     aosc,kpan+100,100,2 ; KPAN+100 IS OFFSET FOR FILTER SWEEP INPUT
          outch     1, aosc2*kpan, 2, aosc2*(1-kpan)
garvbsig  =         garvbsig+(aosc2*.2)
          endin

          instr     3                 ; A SINE WAVE
kpan      =         p6
i1        =         p5*3
k1        oscil     i1, 1/p3, 10      ; ADSR
a2        oscil     k1, p4, 11        ; SINE
          outch     1, a2*kpan, 2, a2*(1-kpan)
garvbsig  =         garvbsig+(a2*.1)
          endin

          instr     4                 ; SAMPLE AND HOLD
krt       =         p6                ; THIS IS THE FRQ OF THE RANDH OUTPUT & CLK OSC
isd       =         p4                ; P4 HOLDS THE VALUE OF THE SEED OF RANDH UG
krn       randh     1000,krt,isd      ; NOISE INPUT TO S&H
kclk      oscil     100,krt,14        ; KCLK CLOCKS THE S&H -- F14 IS A DUTY CYCLE WAVE
ksh       samphold  krn, kclk
a2        oscil     600/16384, ksh,11 ; SINE OSC CONTROLLED BY S&H
a3        oscil     a2,1/p3,10        ; F10=ADSR -- A3 IS THE OUTPUT
kpan      oscil     1,.04,17
asig1     =         a3*kpan
asig2     =         a3*(1-kpan)
          outch     1, asig1, 2, asig2
garvbsig  =         garvbsig+(a3*.2)
          endin

          instr     5                 ; FM WITH A REVERSE ENVELOPE
kcps      =         p4
kcar      =         p5
kmod      =         p6
kndx      =         p8
kamp      =         p9
krvb      =         p10
afm       foscili   kamp,kcps,kcar,kmod,kndx,11 ; F11 = HIRES SINE WAVE
afm1      oscil     afm,1/p3,18
afm2      =         afm1*400/16384    ; THIS INCREASES THE GAIN OF THE FOSCILI OUTX400
itheta    =         (p7-.5)*1.5708    ; FROM -45 TO 45 DEGREES
krtl      =         sqrt(2)/2*(cos(itheta)+sin(itheta)) ; CONSTANT POWER PANNING
krtr      =         sqrt(2)/2*(cos(itheta)-sin(itheta)) ; FROM C. ROADS, CM TUTORIAL, P. 460
al        =         afm2*krtl
ar        =         afm2*krtr
          outch     1, al, 2, ar
garvbsig  =         garvbsig+(afm2*krvb) ; SEND AMOUNT WAS .2
          endin

          instr     6                 ; CLICKY FILTER SWEEP
aclk      =         p3*4.3            ; THIS IS THE FRQ FOR THE FILTER AND ADSR
apls      oscil     7000/16384,aclk,2 ; THIS GENERATES A SMALL SPIKE SHAPED LIKE A EXP ENV F2
abp       butterbp  apls,2500,200     ; THIS FILTERS THE SPIKE SO ITS MORE CLICKY SOUNDING
abp       =         abp*3             ; THIS BOOSTS THE LEVEL OF THE FILTER OUT
anoise    oscil     abp,aclk,8        ; THIS GIVES THE FILTERED SIGNAL THE SAME ENV AS THE WAVEFORM
kswp      line      1800,p3,180       ; THIS CONTROLS THE RESON FILTER::STRT FRQ=1800, END FRQ=180
afilt     reson     anoise,kswp,20    ; RESON CREATES A FILTER SWEEP
afilt2    oscil     afilt,1/p3,10     ; THIS ENVELOPES THE FILTER OUTPUT
kpan      line      0,p3*.8,1         ; THIS IS USED FOR THE PANNING OF THE OUTPUT
afilt2    =         afilt2*.05        ; THIS SCALES THE OUTPUT OF THE FILTER
          outch     1, afilt2*kpan, 2, afilt2*(1-kpan)
garvbsig  =         garvbsig+(afilt2*.02)
gasig     =         gasig+(afilt2*.6)
          endin

          instr     8                 ; CASCADE OF HARMONICS
i1        =         p6                ; INIT VALUES CORRESPOND TO FREQ.
i2        =         2*p6              ; OFFSETS FOR OSCILLATORS BASED ON ORIGINAL P6
i3        =         3*p6
i4        =         4*p6
ampenv    linen     p5,30,p3,30       ; ENVELOPE
a1        oscili    ampenv,p4,20
a2        oscili    ampenv,p4+i1,20   ; NINE OSCILLATORS WITH THE SAME AMPENV
a3        oscili    ampenv,p4+i2,20   ; AND WAVEFORM, BUT SLIGHTLY DIFFERENT
a4        oscili    ampenv,p4+i3,20   ; FREQUENCIES TO CREATE THE BEATING EFFECT
a5        oscili    ampenv,p4+i4,20
a6        oscili    ampenv,p4-i1,20   ; P4 = FREQ OF FUNDAMENTAL (HZ)
a7        oscili    ampenv,p4-i2,20   ; P5 = AMP
a8        oscili    ampenv,p4-i3,20   ; P6 = INITIAL OFFSET OF FREQ - .03 HZ
a9        oscili    ampenv,p4-i4,20
asnd      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9)/9
          outch     1, a1+a3+a5+a7+a9, 2, a2+a4+a6+a8
garvbsig  =         garvbsig+(asnd*.85)
          endin

          instr     9                 ; WATER
krt       =         p6                ; THIS IS THE FRQ OF THE RANDH OUTPUT & CLK OSC
isd       =         p4                ; P4 HOLDS THE VALUE OF THE SEED OF RANDH UG
krn       randh     10000,krt,isd     ; NOISE INPUT TO S&H
kclk      oscil     100,krt,14        ; KCLK CLOCKS THE S&H -- F14 IS A DUTY CYCLE WAVE
ksh       samphold  krn, kclk
a2        oscil     2/16384, 100,11   ; SINE OSC (11) CONTROLLED BY S&H
ksh       =         ksh*.50
a4        reson     a2,ksh,50         ; FILTER WITH S&H CONTROLLING THE FC
a3        oscil     a4,1/p3,10        ; F10=ADSR -- A3 IS THE OUTPUT
a3        =         a3*.15
kpan      oscil     1,.14,17
asig1     =         a3*kpan
asig2     =         a3*(1-kpan)
          outch     1, asig1, 2, asig2
garvbsig  =         garvbsig+(a3*.4)  ; 2
          endin

          instr     98                ; GLOBAL DELAY
a1        delay     gasig,p4          ; DELAY=1.25
a2        delay     gasig,p4*2        ; DELAY=2.50
          outch     1, a1, 2, a2
gasig     =         0
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f1   0  512   9 1 1 0                           ; SINE
f2   0  512   5 4096 512 1                      ; EXPONENTIAL DECAY
f3   0  512   9 10 1 0 16 1.5 0 22 2 0 23 1.5 0 ; INHARMONIC WAVE
f4   0  512   9 1 1 0                           ; SINE
f8   0  512   5 256 512 1                       ; EXPONENTIAL DECAY
f10  0  512   7 0 50 1 50 .5 300 .5 112 0       ; ADSR
f11  0  2048  10 1                              ; SINE
f14  0  512   7 1 17 1 0 0 495                  ; PULSE FOR THE S&H CLOCK
f17  0  1024  7 .5 256 1 256 .5 256 0 256 .5    ; TRIANGLE WITH OFFSET
f18  0  512   5 1 512 256                       ; REVERSE ENVELOPE
f20  0  1024  10 1 0 0 0 .7 .7 .7 .7 .7 .7      ; ALMOST SQUARE

; ins  strt  dur  freq  amp     ring1  ring2  rmamp  noise
i 1    5     40   200   0.3662  60     134    50     70
i 1    10    10   300   0.3662  32     83     50     2000
i 1    23    20   400   0.3052  863    638    50     350
i 1    45    15   100   0.3662  400    210    50     100
i 1    50    10   440   0.2136  60     120    50     440
i 1    60    20   500   0.3052  500    450    50     1000
i 1    75    30   220   0.2441  250    700    50     660
i 1    90    10   300   0.1587  385    187    50     345
i 1    100   23   230   0.1404  320    567    50     777
i 1    120   30   440   0.2686  765    974    50     958
i 1    140   30   300   0.2136  250    120    50     458
i 1    160   20   450   0.2747  385    700    30     600
i 1    175   15   220   0.2441  550    320    10     1200
i 1    180   10   240   0.2106  430    340    3      2000
; ins  strt  dur  amp   freq
i 2    0     60   1500  1000
i 2    10    50   1500  1700
i 2    20    40   1500  2100
i 2    30    60   1500  1997
i 2    50    40   1500  1250
i 2    70    30   1500  2300
i 2    90    50   1000  3000
i 2    120   20   700   2400
i 2    160   30   500   1600
i 2    170   20   200   2600
; ins  strt   dur    freq  amp     pan
i 3    0      0.125  100   0.1221  1
i 3    0.5    0.125  200   0.061   0.5
i 3    0.75   0.125  400   0.061   0
i 3    0.85   0.125  800   0.0549  1
i 3    10     0.125  400   0.0488  0
i 3    10.25  0.125  800   0.0488  0.5
i 3    10.5   0.125  400   0.0427  0
i 3    35     0.1    800   0.061   1
i 3    35.25  0.1    880   0.1831  0.5
i 3    35.5   0.1    900   0.1831  1
i 3    35.75  0.1    940   0.1831  0
i 3    35.9   0.1    1250  0.1831  0.5
i 3    45     1      600   0.1831  0
i 3    46.5   0.9    400   0.1831  0.5
i 3    47.5   0.7    200   0.1831  0
i 3    48.5   0.5    100   0.1831  1
i 3    186    0.2    100   0.0916  0
i 3    186.1  0.2    200   0.0916  0.25
i 3    186.2  0.2    400   0.0916  0.5
i 3    186.3  0.2    800   0.0916  0.75
i 3    186.4  0.2    1600  0.0916  1
; ins  strt  dur  seed   x    clock
i 4    30    3    0.3    2.5  7
i 4    65    5    0.456  9    8.5
i 4    79    6    0.334  7    10
i 4    175   10   0.625  2    7
; ins  strt   dur  freq  car   mod   pan  index  amp   rvb
i 5    61     0.8  4500  3.25  1.1   0    9.7    4     0.09
i 5    61.85  0.8  5040  2.3   2.25  1    8.3    4     0.09
i 5    62     1    6340  3.3   1.35  0    8.2    4     0.09
i 5    62.75  1    2600  3.6   1.26  1    3.2    3.5   0.09
i 5    63.25  1    2750  2.74  1.33  0    2.33   3.25  0.09
i 5    76     1    5000  4     2.23  1    7.5    3     0.5
i 5    77     1.5  6000  5.25  2.76  0    8.9    3     0.5
; ins  strt  dur
i 6    100   3.5
i 6    180   5
; ins  strt  dur  freq  amp      offset
i 8    80    80   93    0.02289  0.03
; ins  strt  dur  seed  x    clock
i 9    120   40   0.3   2.5  60
; ins  strt  dur  time
i 98   0     192  .66
; ins  strt  dur  time  hfdiff
i 99   0     194  6     .2
</CsScore>
</CsoundSynthesizer>
