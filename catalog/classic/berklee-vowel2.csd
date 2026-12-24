<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-vowel2.csd: One Long Vowel That Changes
; Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
iattack   =         .3
irelease  =         .3
idur      =         p3
ire1      =         p15*p3  ; p12 IS VIB RATE p13 IS VIB DEPTH
idel1     =         p14*p3
isus      =         p3*(idel1+ire1)
iamp      =         ampdbfs(p4)
ifreq     =         p5
iform1    =         p6
iform2    =         p7
iform3    =         p8
iform4    =         p9
iform5    =         p10
ibandwidth =         p11
innh      =         sr/2/ifreq
ifun      =         1
icutoff   =         ifreq
k3        linseg    0, idel1, p13, isus, p13, ire1, 0
k2        oscil     k3, p12, 1
kamp      linen     iamp, iattack, idur, irelease
ksweep    linseg    iform1, idur, iform2, idur, iform3, idur, iform4, idur, iform5
asig      buzz      1, ifreq+k2, innh, ifun
afilt     reson     asig, ksweep, ibandwidth
afilt2    tone      afilt, icutoff
asound    balance   afilt2, asig
avoice    =         (kamp * asound)*3.5

          outall    avoice
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; THE CONTINUAL VOWEL SOUND
; ins st dur amp   freq fm1  fm2  fm3  fm4  fm5  bdw vrt vdp vde vre
i 1   0  10  -0.8  220  650  500  330  400  280  60  5.5 7   .6  .4
i 1   0  .   -8.8  .    1100 1750 2000 840  650  55  .   .   .   .
i 1   0  .   -13.8 .    2860 2450 2800 2800 2200 50  .   .   .   .
i 1   0  .   -12.8 .    3300 3350 3650 3250 3450 50  .   .   .   .
i 1   0  .   -19.8 .    4500 5000 5000 4500 4500 50  .   .   .   .
</CsScore>
</CsoundSynthesizer>
