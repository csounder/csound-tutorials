<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; etude5.csd - Noise, Filters, Delay Lines, and Flangers
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     128                  ; BANDPASS-FILTERED NOISE
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icf1      =         p8
icf2      =         p9
ibw1      =         p10
ibw2      =         p11
kenv      expseg    .001, iatk, iamp, idur/6, iamp*.4, idur-(iatk+irel+idur/6), iamp*.6, irel,.01
anoise    rand      inoise
kcf       expon     icf1, idur, icf2
kbw       line      ibw1, idur, ibw2
afilt     reson     anoise, kcf, kbw, 2
          outall    afilt*kenv
;         display   kenv, idur
          endin

          instr     129                  ; ONE-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt     tone      anoise, kcut
          outall    afilt*kenv
;         dispfft   afilt, idur, 4096
          endin

          instr     130                  ; TWO-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt2    tone      anoise, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
;         dispfft   afilt1, idur, 4096
          endin

          instr     131                  ; THREE-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt3    tone      anoise, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
;         dispfft   afilt1, idur, 4096
          endin

          instr     132                  ; FOUR-POLE LOWPASS
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
icut1     =         p8
icut2     =         p9
kenv      linen     iamp, iatk, idur, irel
kcut      expon     icut1, idur, icut2
anoise    rand      inoise
afilt4    tone      anoise, kcut
afilt3    tone      afilt4, kcut
afilt2    tone      afilt3, kcut
afilt1    tone      afilt2, kcut
          outall    afilt1*kenv
;         dispfft   afilt1, idur, 4096
          endin

          instr     133                  ; LOWPASS WITH RESONANCE
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         p5
icut1     =         p6
icut2     =         p7
iresgn    =         p8
kcut      expon     icut1, idur, icut2
aplk      pluck     iamp, ifrq, ifrq, 0, 1
abpf      butterbp  aplk, kcut, kcut*.2
alpf      butterlp  aplk, kcut
amix      =         alpf+(abpf*iresgn)
          outall    amix
;         dispfft   amix, idur, 1024
          endin

          instr     134                  ; LOWPASS WITH RESONANCE, BY PITCH
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
icut1     =         p6
icut2     =         p7
iresgn    =         p8
kcut      expon     icut1, idur, icut2
aplk      pluck     iamp, ifrq, ifrq, 0, 1
abpf      butterbp  aplk, kcut, kcut*.2
alpf      butterlp  aplk, kcut
amix      =         alpf+(abpf*iresgn)
          outall    amix
;         dispfft   amix, idur, 1024
          endin

          instr     135                  ; DISKIN ECHO-RESONATOR
idur      =         p3
iamp      =         p4
irvt     =         p5
iloopt    =         p6
kenv      linen     iamp, .01, idur, .01
ain       diskin    "hellorcb.aif", 1
acomb     comb      ain*kenv, irvt, iloopt, 0
          outall    ain*.75 + acomb
          endin

          instr     136                  ; VDELAY FLANGER
idur      =         p3
iamp      =         p4
inoise      =         p5
iatk      =         p6
irel      =         p7
irat1     =         p8
irat2     =         p9
imsdel    =         p10
kenv      expseg    .001, iatk, iamp, idur/8, iamp*.3, idur-(iatk+irel+idur/8), iamp*.7, irel,.01
krate     line      irat1, idur, irat2
alfo      oscil     imsdel, krate/idur, 19
anoise    rand      inoise
adel4     vdelay    anoise, alfo, imsdel
adel3     vdelay    adel4, alfo, imsdel
adel2     vdelay    adel3, alfo, imsdel
adel1     vdelay    adel2, alfo, imsdel
adel0     vdelay    adel1, alfo, imsdel
amix      =         adel0+adel1+adel2+adel3+adel4
          outall    kenv*amix
;         dispfft   amix, idur, 1024
          endin

          instr     236                  ; PLUCKED FLANGER
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)
ilfodep   =         p6
ilfofrq   =         p7
ilfofun   =         p8
irat1     =         p9
irat2     =         p10
imsdel    =         p11
kgate     linen     1, .01, idur, .1
klfo      oscil     ilfodep, ilfofrq, ilfofun
krate     line      irat1, idur, irat2
alfo      oscil     imsdel, krate/idur, 19
aplk      pluck     iamp, ifrq+klfo, ifrq, 0, 1
adel4     vdelay    aplk, alfo, imsdel
adel3     vdelay    adel4, alfo, imsdel
adel2     vdelay    adel3, alfo, imsdel
adel1     vdelay    adel2, alfo, imsdel
adel0     vdelay    adel1, alfo, imsdel
amix      =         adel0+adel1+adel2+adel3+adel4
          outall    amix*kgate
;         dispfft   amix, idur, 1024
          endin

</CsInstruments>
<CsScore>
f1   0  4096  10 1                                                             ; sine wave
f17  0  513   7 0 10 1 246 1 10 0 246 0                                        ; square, for AM
f19  0  1024  -8 .1 512 .9 512 .1                                              ; spline curve for the flanger

; 128: the advance statement skips the first 10 seconds
a 0 0 10
; ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1   bw2
i 128  1     5    .5   0.6    .5   2    8000  200    800   30
i 128  6     5    .5   0.6    .25  1    200   12000  10    200
i 128  10    5    .5   0.6    .5   2    8000  200    800   30
i 128  14    5    .5   0.6    .25  1    200   12000  10    200
i 128  18    3    .5   0.6    .15  .1   800   300    300   40
i 128  20    11   .5   0.6    1    1    40    90     10    40
i 128  23    7    .4   0.6    .05  2    8000  150    100   50
i 128  25    5    .3   0.6    2    1    800   2000   200   500
i 128  26    4    .2   0.6    .03  .1   5000  200    1000  70
i 128  27    3    .1   0.6    1    .1   30    6000   10    400
s
; 129 to 132: one, two, three and four poles
; ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  11    1.2  1    0.6    .01  .01  5000  40
i 131  12    1.2  1    0.6    .01  .01  5000  40
i 132  13    1.2  1    0.6    .01  .01  5000  40
s
; the same section, pasted again
; ins  strt  dur  amp  noise  atk  rel  cut1  cut2
i 129  0     1.5  3    0.6    .1   .1   500   500
i 130  2     1.5  3    0.6    .1   .1   500   500
i 131  4     1.5  3    0.6    .1   .1   500   500
i 132  6     1.5  3    0.6    .1   .1   500   500
i 129  8     1.2  1    0.6    .01  .01  5000  40
i 130  11    1.2  1    0.6    .01  .01  5000  40
i 131  12    1.2  1    0.6    .01  .01  5000  40
i 132  13    1.2  1    0.6    .01  .01  5000  40
s
; two seconds of silence
f0 2
s
; 128: again, from time 0
; ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1  bw2
i 128  0     5    .5   0.6    .5   2    8000  200    800  30
i 128  4     5    .5   0.6    .25  1    200   12000  10   200
i 128  8     3    .5   0.6    .15  .1   800   300    300  40
i 128  10    11   .5   0.6    1    1    40    90     10   40
s
; 132: ramps
; ins  strt  dur  amp  noise  atk  rel  cut1   cut2
i 132  0     .2   1    0.6    .01  .01  10000  40
i 132  +     .    <    .      .    .    <
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .5   .      .    .    100
i 132  .     .    <    .      .    .    <
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     .    .    .      .    .    .
i 132  .     3    1    .      .    .    10000
s
f0 1
s
; 133
; ins  strt  dur  dBFS  frq  fc1   fc2  resgn
i 133  0     .1   -5    440  1000  20   1
i .    +     .    <     <    <     .    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    -35   55   60    20   30
i .    .     .    <     <    <     <    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     5    -15   880  2000  200  5
s
f0 1
s
; 134
; ins  strt  dur  dBFS  frq   fc1   fc2  resgn
i 134  0     .1   -6    8.09  1000  20   1
i .    +     .    <     <     <     .    <
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    -36   4.09  60    20   30
i .    .     .    <     <     <     <    <
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     .    .     .     .     .    .
i .    .     5    -16   9.09  2000  200  5
s
f0 1
s
; 134: in quarter tones
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
i 134  0     .1   -17   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    .     9.02   .     .    .
i .    .     .    .     9.025  .     .    .
i .    .     .    .     9.03   .     .    .
i .    .     .    .     9.035  .     .    .
i .    .     .    .     9.04   .     .    .
i .    .     .    .     9.045  .     .    .
i .    .     .    .     9.05   .     .    .
i .    .     .    .     9.055  .     .    .
i .    .     .    .     9.06   .     .    .
i .    .     .    .     9.065  .     .    .
i .    .     .    .     9.07   .     .    .
i .    .     .    .     9.075  .     .    .
i .    .     .    .     9.08   .     .    .
i .    .     .    .     9.085  .     .    .
i .    .     6    -30   9.09   500   50   30
s
f0 1
s
; 135: from echo to resonator
; ins  strt  dur  amp    ring  loop     frequency
i 135  0     5    0.3    10    .5       ; 1/.5 = 2 Hz
i 135  5     5    0.225  5     .25      ; 1/.25 = 4 Hz
i 135  10    5    0.225  5     .125     ; 1/.125 = 8 Hz
i 135  15    5    0.15   2     .0625    ; 1/.0625 = 16 Hz
i 135  20    5    0.15   2     .03125   ; 1/.03125 = 32 Hz
i 135  25    5    0.15   2     .015625  ; 1/.015625 = 64 Hz
i 135  30    5    0.03   2     .001     ; 1/.001 = 1000 Hz
s
; 136: flanged noise
; ins  strt  dur  amp  noise  atk  rel  rat1  rat2  msdel
i 136  0     6    .5   0.3    .1   1    .3    10    6
i 136  6.5   6    .5   0.3    .1   2    .01   1     5

; 236: flanged strings
; ins  strt  dur  dBFS  frq   lfodep  lfofrq  lfofn  rat1  rat2  msdel
i 236  13    6    -10   4.09  1       20      1      .3    .6    8
i 236  19.5  6    -10   4.11  15      5       1      2     .1    7
i 236  26    20   -10   5.09  20      8       17     .03   1     5
i 236  31    15   -10   6.01  30      5       17     .08   2     6
i 236  36    10   -10   4.04  40      3       17     .3    .09   7
s
f0 2
s
; 134: tempo 60
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 60
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
; 134: twice as fast
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
; 134: half as fast
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 30
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
; 134: twice as fast to half as fast
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120 1 30
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50
s
; 134: twice as fast to a quarter as fast
; ins  strt  dur  dBFS  frq    fc1   fc2  resgn
t  0 120 1 15
i 134  0     .1   -20   8.09   8000  80   1
i .    +     .    <     8.095  <     <    <
i .    .     .    .     8.10   .     .    .
i .    .     .    .     8.105  .     .    .
i .    .     .    .     8.11   .     .    .
i .    .     .    .     8.115  .     .    .
i .    .     .    .     9.00   .     .    .
i .    .     .    .     9.005  .     .    .
i .    .     .    .     9.01   .     .    .
i .    .     .    .     9.015  .     .    .
i .    .     .    -30   9.02   9000  60   50

</CsScore>
</CsoundSynthesizer>
