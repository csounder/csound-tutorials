<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-vowelchor.csd: Vowels in Chorus
; Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2  ; VOWEL SOUND PART 2 AND VIBRATO
ifunc     =         p12
ire1      =         p11*p3
idel1     =         p10*p3
isus      =         p3*(idel1+ire1)
iamp      =         ampdb(p4)
ipitch    =         p5
k3        linseg    0, idel1, p9, isus, p9, ire1, 0
k2        oscil     k3, p8, 6
k1        linen     iamp, p6, p3, p7
a1        oscili    k1, ipitch+k2, ifunc
a2        oscili    k1, ipitch+1+k2, ifunc
a3        oscili    k1, ipitch-1+k2, ifunc
avoice    =         a1+a2+a3
          outall    avoice/3641
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 9 1 1 0 2.9545 1 0 5 .86 0 13 .783 0 15 .8 0 20.45 .683 0
f 2 0 1024 9 1 1 0 2.2727 1 0 7.95 .85 0 11.136 .83 0 15.23 .767 0 22.73 .617 0
f 3 0 1024 9 1 1 0 1.5 1 0 9.09 .767 0 12.73 .817 0 14.77 .83 0 22.73 .683 0
f 4 0 1024 9 1 1 0 1.818 1 0 3.818 .8 0 12.73 .567 0 14.77 .6 0 20.45 .483 0
f 5 0 1024 9 1 1 0 1.273 1 0 2.955 .7 0 10 .2 0 15.6818 .167 0 20.45 .133 0
f 6 0 1024 10 1

; ins strt dur p4 p5  atk rel vibrt vibdp vibdl vibrl wf
i 2   0    3.5 60 220 .09 .2  5.5   7     .60   .40   1
i 2   4    3.5 60 220 .1  .2  5.5   7     .60   .40   2
i 2   8    3.5 60 220 .1  .2  5.5   7     .60   .40   3
i 2   12   3.5 60 220 .1  .2  5.5   7     .60   .40   4
i 2   16   3.5 60 220 .1  .2  5.5   7     .60   .40   5
</CsScore>
</CsoundSynthesizer>
