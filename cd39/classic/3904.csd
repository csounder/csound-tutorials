<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3904.csd: Thirteen Grains
; Jon Christopher Nelson. From The Csound Book, CD-ROM chapter 39. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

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
f6   0  1024  8 0 299 .5 100 1 226 1 100 .5 299 0 ; GRAIN ENVELOPE 6
f101 0  262144 1 "voice.flac" 0 0 0               ; THE SOUND FILE

; ins  strt    dur    skip     pan   amp    env  trans
i 1    0.0000  0.032  1.25182  0.09  0.164  6    1
i 1    0.0025  0.028  1.26152  0.43  0.124  6    1
i 1    0.0045  0.033  1.25112  0.86  0.156  6    1
i 1    0.0080  0.025  1.25242  0.99  0.26   6    1
i 1    0.0085  0.033  1.25672  0.9   0.204  6    1
i 1    0.0100  0.029  1.25602  0.52  0.372  6    1
i 1    0.0150  0.025  1.26262  0.53  0.376  6    1
i 1    0.0165  0.025  1.25032  0.42  0.164  6    1
i 1    0.0200  0.033  1.26022  0.03  0.232  6    1
i 1    0.0205  0.026  1.24992  0.72  0.168  6    1
i 1    0.0255  0.03   1.24752  0.58  0.244  6    1
i 1    0.0280  0.026  1.25282  0.33  0.188  6    1
i 1    0.0315  0.03   1.25912  0.88  0.352  6    1
i 1    1       0.032  1.25182  0.09  0.164  6    1
i 1    1.25    0.028  1.26152  0.43  0.124  6    1
i 1    1.45    0.033  1.25112  0.86  0.156  6    1
i 1    1.8     0.025  1.25242  0.99  0.26   6    1
i 1    1.85    0.033  1.25672  0.9   0.204  6    1
i 1    2       0.029  1.25602  0.52  0.372  6    1
i 1    2.5     0.025  1.26262  0.53  0.376  6    1
i 1    2.65    0.025  1.25032  0.42  0.164  6    1
i 1    3       0.033  1.26022  0.03  0.232  6    1
i 1    3.05    0.026  1.24992  0.72  0.168  6    1
i 1    3.55    0.03   1.24752  0.58  0.244  6    1
i 1    3.8     0.026  1.25282  0.33  0.188  6    1
i 1    4.15    0.03   1.25912  0.88  0.352  6    1
f0 5
</CsScore>
</CsoundSynthesizer>
