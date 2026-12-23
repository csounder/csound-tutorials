<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3905.csd: Grain Maker inside Csound
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10                ; GRAIN MAKER: EVERY FADER OF FIGURE 4 IS A P-FIELD
; P4 GRAINS PER SECOND, P5 RANDOM DEVIATION OF THE START
; P6 GRAIN DURATION, P7 DEVIATION
; P8 PROGRESSION THROUGH THE SOUND FILE: 1 = ORIGINAL SPEED, 0 = STATIC, -1 = BACKWARD
; P9 FIRST SKIP TIME, P10 DEVIATION
; P11 PLACE, P12 DEVIATION
; P13 AMPLITUDE, P14 DEVIATION (ADDED)
; P15 ENVELOPE, P16 DEVIATION (ADDED)
; P17 TRANSPOSITION IN SEMITONES, P18 DEVIATION
ktime     timeinsts
knext     init      0
while knext <= ktime do
kdur      random    p6, p6+p7
krnd      random    -p10, p10
kskip     =         p9+p8*knext+krnd
kskip     =         (kskip < 0 ? 0 : kskip)
kpan      random    p11-p12, p11+p12
kpan      =         (kpan < 0 ? 0 : (kpan > 1 ? 1 : kpan))
kamp      random    p13, p13+p14
kenv      random    p15, p15+p16+.999
ktran     random    p17-p18, p17+p18
kdev      random    0, p5
          event     "i", 1, kdev, kdur, kskip, kpan, kamp, int(kenv), semitone(ktran)
knext     =         knext+1/p4
od
          endin

          instr     1                 ; ONE GRAIN OF A SOUND FILE
ileft     =         p5
iright    =         1-p5
iskip     =         int(p4*ftsr(101)) ; FIRST SAMPLE
iamp      =         p6*.9
ilast     =         int(p3*ftsr(101)*p8)+iskip ; LAST SAMPLE
kenv      oscil1i   0, iamp, p3, p7
aread     line      iskip, p3, ilast  ; INDEX TO THE TABLE
asnd      tablei    aread, 101
afinal    =         asnd*kenv
          outch     1, afinal*ileft, 2, afinal*iright
          endin
</CsInstruments>
<CsScore>
f1   0  1024  8 0 299 .5 100 1 226 1 100 .5 299 0   ; GRAIN ENVELOPES 1 TO 10
f2   0  1024  8 0 350 0.5 162 1 164 0.5 350 0
f3   0  1024  8 0 300 0.5 212 1 214 0.5 300 0
f4   0  1024  8 0 250 0.5 262 1 264 0.5 250 0
f5   0  1024  8 0 200 0.5 312 1 314 0.5 200 0
f6   0  1024  8 0 300 0.5 100 1 226 1 100 0.5 300 0
f7   0  1024  8 0 250 0.5 100 1 326 1 100 0.5 250 0
f8   0  1024  8 0 200 0.5 100 1 426 1 100 0.5 200 0
f9   0  1024  8 0 150 0.5 100 1 526 1 100 0.5 150 0
f10  0  1024  8 0 100 1 826 1 100 0
f101 0  262144 1 "voice.flac" 0 0 0                 ; THE SOUND FILE

; NORMAL SPEED
; ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   0     5.8  200   .01   .03   .02   1     0     0     .5   .5    .1   .1    6    3     0      0

; FOUR TIMES SLOWER, SAME PITCH
; ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   6.5   12   200   .01   .05   .03   .25   0     .02   .5   .5    .08  .1    6    3     0      0

; STATIC
; ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   19    6    300   .01   .05   .03   0     1.26  .01   .5   .5    .06  .08   6    3     0      .1

; BACKWARD
; ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   25.5  5    200   .01   .04   .02   -1    5     0     .5   .5    .1   .1    6    3     0      0

; FEW GRAINS, WITH RANDOM PITCH AND ORDER
; ins  strt  dur  rate  rdev  gdur  ddev  prog  skip  sdev  pan  pdev  amp  adev  env  edev  trans  tdev
i 10   31    8    60    .05   .02   .15   .7    0     .3    .5   .5    .15  .2    1    9     0      12
</CsScore>
</CsoundSynthesizer>
