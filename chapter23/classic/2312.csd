<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2312.csd: Parallel Allpass Filters
; Eric Lyon. From The Csound Book, chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifeed    =         .5
gilp1     =         1/10
gilp2     =         1/23
gilp3     =         1/41
giroll    =         3000
gadrysig  init      0

          instr     2307
idryamt   =         1-p4
iwetamt   =         p4
asndfile  soundin   "speech1.aiff", 0
gadrysig  =         gadrysig+asndfile*iwetamt
          outall    asndfile*idryamt
          endin

          instr     2312
atmp      alpass    gadrysig, 1.7, .1
aleft     alpass    atmp, 1.01, .07
atmp      alpass    gadrysig, 1.5, .2
aright    alpass    atmp, 1.33, .05
adel1     randi     .01, 1, .666
adel1     =         adel1+.1
addl1     delayr    .3
afeed1    deltapi   adel1
afeed1    =         afeed1+gifeed*aleft
          delayw    aleft
adel2     randi     .01, .95, .777
adel2     =         adel2+.1
addl2     delayr    .3
afeed2    deltapi   adel2
afeed2    =         afeed2+gifeed*aright
          delayw    aright
          outch     1, aleft, 2, aright
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  wet
i 2307  0     8    .4
; ins   strt  dur
i 2312  0     12
</CsScore>
</CsoundSynthesizer>
