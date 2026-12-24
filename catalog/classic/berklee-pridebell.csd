<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-pridebell.csd: Bell That Pans Itself
; Pride. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; AM TONE AUTO PAN WITH REVERB

; P8 IS BALANCE VOLUME L OR R
ireverb   =         p9
ac1       oscil     p4, p5, 2
ac2       oscil     p4*1.5, p5*2, 2
ac3       oscil     p4*3, p5*3, 2

a1        oscil     ac1, p5*.5, 4
a2        oscil     ac2, p5*1.5, 5
a3        oscil     ac3, p5*1, 6
apitch    =         a1+a2+a3

ksound    linen     p4, p6, p3, p7
asound    oscil     ksound, apitch, 1
; AUTO PAN SECTION
knap      oscil     p8, p10, 1  ; p10 is rate of pan l>r r<l
          outs      (asound*knap)/86232, (asound*(1-knap))/86232
garvbsig  =         asound*p9
          endin

; REVERB
          instr     99
garvbsig  init      0
idur      =         p3
ireverb   =         p4
asig      reverb    garvbsig, ireverb
          outs      asig/86232, asig/86232
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
; instr strt dur amp freq (p6) (p7) (p8) (p9)
; i1

f 2 0 1024 10 1 1 1 1 .7 .5 .3 .1
; instr strt dur amp freq (p6) (p7)(p8)(p9)(p10)
i 1 0 5 5000 10000 01 .4 .8 1.3 .3

f 3 0 1024 10 1 1 .9 .7 .5 .3 .1
; instr strt dur amp  freq (p6) (p7) (p8) (p9) (p10)
i 1     0    5   5000 5000 01   .7   1    .3   .15

f 4 0 1024 10 1 .9 .9 .7 .7 .5 .5 .3 .3 .1 .1
; instr strt dur amp  freq (p6) (p7) (p8) (p9) (p10)
i 1     8.5  5   2000 7000 1    1.3  1    4    .9

f 5 0 1024 10 1 .1 .3 .5 .7 .9
;   instr strt dur  amp  freq (p6) (p7) (p8) (p9)
i 1 8.5   5    2000 3500 1    1.3  1    1    .5

f 6 0 1024 10 1 1 1 1 .5 .5 .5
;    instr strt dur  amp   freq (p6) (p7) (p8) (p9)
i 1  2     3    1000 10000 1.3  1.3  0    1.4  2
i 1  2     3    1000 12000 1.3  1.3  .3   1.2  1
i 1  5     3    4000 16000 1.3  1.3  .7   1.2  .5
i 1  5     3    4000 18000 1.3  1.3  1    1.4  .1
i 1  13    6    4000 16000 1.3  1.3  .7   1.2  .5
i 1  13    6    4000 18000 1.3  1.3  1    1.4  .1
i 99 0     20   2.6
e
</CsScore>
</CsoundSynthesizer>
