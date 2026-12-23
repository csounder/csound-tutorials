<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3209.csd: Eight Tracks and a Crescendo
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gal       init      0
gar       init      0

          instr     1                 ; ONE TRACK: THE CYMBAL OF 3207
k1        expseg    p6, p3*.1, p6*.9, p3*.2, p6, p3*.1, p6*.95, p3*.1, p6, p3*.2, p6*.9, p3*.1, p6, p3*.1, p6*.95, p3*.1, p6
a1        loscil    p4, k1, 1, 120, 2, 15000, 50000
; EVERY TRACK FADES IN
kfade     linseg    0, 2, 1, p3-2, 1
gal       =         gal+a1*kfade*(1-p5)
gar       =         gar+a1*kfade*p5
          endin

          instr     2                 ; THE VOLUME GRAPH OF THE MIX
kvol      expseg    .05, p3*.7, 1, p3*.13, .5, p3*.17, .001
aleft     reverb    gal, 3
aright    reverb    gar, 3
          outch     1, p4*kvol*(gal+aleft*.15), 2, p4*kvol*(gar+aright*.15)
gal       =         0
gar       =         0
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur   amp  pan   freq
i 1    0     20    .16  0.5   100
i 1    1.3   18.7  .16  0.15  100
i 1    2.6   17.4  .16  0.85  75
i 1    3.9   16.1  .16  0.3   125
i 1    5.2   14.8  .16  0.7   50
i 1    6.5   13.5  .16  0     100
i 1    7.8   12.2  .16  1     75
i 1    9.1   10.9  .16  0.5   50
; ins  strt  dur  amp
i 2    0     24   2.6
</CsScore>
</CsoundSynthesizer>
