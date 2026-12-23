<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2314.csd: The Complete Stereo Reverb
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

          instr     2314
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
aglobin   =         (afeed1+afeed2)*.05
atap1     comb      aglobin, 3.3, gilp1
atap2     comb      aglobin, 3.3, gilp2
atap3     comb      aglobin, 3.3, gilp3
aglobrev  alpass    atap1+atap2+atap3, 2.6, .085
aglobrev  tone      aglobrev, giroll
adel3     randi     .003, 1, .888
adel3     =         adel3+ .05
addl3     delayr    .2
agr1      deltapi   adel3
          delayw    aglobrev
adel4     randi     .003, 1, .999
adel4     =         adel4+ .05
addl4     delayr    .2
agr2      deltapi   adel4
          delayw    aglobrev
arevl     =         agr1+afeed1
arevr     =         agr2+afeed2
          outch     1, arevl, 2, arevr
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  wet
i 2307  0     8    .4
; ins   strt  dur
i 2314  0     12
</CsScore>
</CsoundSynthesizer>
