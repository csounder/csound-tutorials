<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-vowelvib1.csd: Drawn Vowels
; Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; VOWELS USING GEN 10
ire1      =         p21
idel1     =         p20*p3
isus      =         p3*(idel1+ire1)
iamp      =         ampdb(p4)
ifundamp  =         ampdb(p4)
ifundpitch =         (p5)

iform1amp =         ampdb(p6)
iform1pitch =         (p7)

iform2amp =         ampdb(p4)-ampdb(p8)
iform2pitch =         (p9)

iform3amp =         ampdb(p4)-ampdb(p10)
iform3pitch =         (p11)

iform4amp =         ampdb(p4)-ampdb(p12)
iform4pitch =         (p13)

iform5amp =         ampdb(p4)-ampdb(p14)
iform5pitch =         (p15)

k3        linseg    0, idel1, p19, isus, p18, ire1, 0
k2        oscil     k3, p18, 1
kamp      =         iamp*.2
k1        linen     1, p16, p3, p17

afund     oscili    ifundamp, ifundpitch, 1
aform1    oscili    iform1amp, iform1pitch+k2, 1
aform2    oscili    iform2amp, iform2pitch+k2, 1
aform3    oscili    iform3amp, iform3pitch+k2, 1
aform4    oscili    iform4amp, iform4pitch+k2, 1
aform5    oscili    iform5amp, iform5pitch+k2, 1

avoice    =         (afund+aform1+aform2+aform3+aform4+aform5)*.2
asig      =         avoice*k1
          outall    asig/2521
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE WAVE

; ins st dur  amp  frq   p6  p7    p8  p9    p10  p11  p12 p13   p14 p15  atk rel vibrt vibdp vdel vrl
i 1 0  3.5 65 220 65 650 8  1100 13 2860 12 3300 19 4500 .09 .7 5 14 .7 .3
i 1 4  3.5 65 220 65 500 9  1750 10 2450 14 3350 23 5000 .09 .7 5 14 .7 .3
i 1 8  3.5 65 220 65 330 14 2000 11 2800 10 3650 19 5000 .09 .7 5 14 .7 .3 i1 12 3.5 65 220 65 400
    12 840 26 2800 24 3250 31 4500 .09 .7 5 14 .7 .3
i 1 16 3.5 65 220 65 280 18 650  48 2200 50 3450 52 4500 .09 .7 5 14 .7 .3
</CsScore>
</CsoundSynthesizer>
