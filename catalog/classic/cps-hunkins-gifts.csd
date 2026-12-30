<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-gifts.csd: Gifts
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GIFTS ARTHUR B. HUNKINS 1991
; PROGRAMMED IN CSOUND

; "In the beginning God created the heavens and the earth.
; God said, "Let there be light," and there was light."
; Genesis 1: 1,3

; "In the beginning was the Word, and the Word was God.
; All things were made through him.
; In him was life, and the life was the light of men."
; John 1: 1,3,4

; "By the word of the Lord his works came into being.
; As the shining sun looks on all things,
; so the work of the Lord is full of his glory."
; Sirach 42: 15,16

; ORCHESTRA

; sr        =         44100
; kr        =         4410
; ksmps     =         10

gifreq    =         p6
gifreq1   =         0
gifreq2   =         0
gifreq3   =         0
gifreq4   =         0
gifreq5   =         0
gifreq6   =         0
giamp     =         0
gicloud   =         0
gicloud2  =         0
gicloud3  =         0

          instr     1

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
gifreq1   =         (p4=-1? gifreq1: gifreq*p4)
gifreq1   =         (p4>40? p4: gifreq1)
a1        oscili    k1+k2, gifreq1, 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     2

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
ifreq     =         (p4=-1? gifreq2: gifreq*p4)
ifreq     =         (p4>40? p4: ifreq)
ifreq2    =         gifreq*p4
          if p8=0 goto there
kfreq     line      gifreq2, p3, ifreq2
there:
gifreq2   =         (p8=1? ifreq2: ifreq)
a1        oscili    k1+k2, (p8=1? kfreq: ifreq), 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     3

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
ifreq     =         (p4=-1? gifreq3: gifreq*p4)
ifreq     =         (p4>40? p4: ifreq)
ifreq2    =         gifreq*p4
          if p8=0 goto there
kfreq     line      gifreq3, p3, ifreq2
there:
gifreq3   =         (p8=1? ifreq2: ifreq)
a1        oscili    k1+k2, (p8=1? kfreq: ifreq), 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     4

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
ifreq     =         (p4=-1? gifreq4: gifreq*p4)
ifreq     =         (p4>40? p4: ifreq)
ifreq2    =         gifreq*p4
          if p8=0 goto there
kfreq     line      gifreq4, p3, ifreq2
there:
gifreq4   =         (p8=1? ifreq2: ifreq)
a1        oscili    k1+k2, (p8=1? kfreq: ifreq), 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     5

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
ifreq     =         (p4=-1? gifreq5: gifreq*p4)
ifreq     =         (p4>40? p4: ifreq)
ifreq2    =         gifreq*p4
          if p8=0 goto there
kfreq     line      gifreq5, p3, ifreq2
there:
gifreq5   =         (p8=1? ifreq2: ifreq)
a1        oscili    k1+k2, (p8=1? kfreq: ifreq), 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     6

k1        linen     1, p6, p3, p7
k1        tablei    k1*512, 2
k2        randi     k1*.06, 50
ifreq     =         (p4=-1? gifreq6: gifreq*p4)
ifreq     =         (p4>40? p4: ifreq)
ifreq2    =         gifreq*p4
          if p8=0 goto there
kfreq     line      gifreq6, p3, ifreq2
there:
gifreq6   =         (p8=1? ifreq2: ifreq)
a1        oscili    k1+k2, (p8=1? kfreq: ifreq), 1, -1
          if p3<99 goto fin
          ihold
fin:
          outall    a1*.071*p5
          endin

          instr     7

giamp     =         (p5>0? p5: giamp)
gicloud   =         (p4>3? p4: gicloud)
gicloud2  =         (p4=2? p6*gicloud: gicloud2)
gicloud3  =         (p4=3? p6*gicloud: gicloud3)

ifreq     =         gicloud
ifreq     =         (abs(p4)=2? gicloud2: ifreq)
ifreq     =         (abs(p4)=3? gicloud3: ifreq)

k1        linen     1, .016, .16, .144
k1        tablei    k1*512, 2
a1        oscili    k1, ifreq, 3
iampfac   =         .681*(p4<0? giamp*.22: giamp)
          if p4<0 goto there
gaout     =         a1*iampfac
          goto fin
there:
gaout1    =         a1*iampfac
fin:
          endin

          instr     8

a1        reverb    gaout, 5
a2        reverb    gaout1, 5
          outall    gaout+a1*.025+gaout1+a2*.06
          endin
</CsInstruments>
<CsScore>
; GIFTS ARTHUR B. HUNKINS 1991
; PROGRAMMED IN CSOUND
; REPRESENTATIVE SCORE PREPROCESSED WITH Score11
; (output of gifts.s11)

; SCORE

f 1 0 512 10 1
f 2 0 1024 -8 0 256 .3 256 1 256 3.33 256 11
f 3 0 512 10 1 0 -.111 0 .04

i 0 1.000   1.000  0      0     90
i 1 10.008  99.000 724    1     6     0
i 2 39.352  99.000 541    1     6     0  0
i 3 6.699   99.000 430    1     6     0  0
i 4 37.119  99.000 338    1     6     0  0
i 5 0.000   80.000 262    1     6     0  0
i 6 42.325  99.000 102    1     6     0  0
i 1 80.000  30.281 -1     1     0     4
i 1 110.281 99.000 282    1     6
i 2 80.000  32.402 -1     1     0     4  0
i 2 112.402 99.000 254    1     6     0  0
i 3 80.000  27.464 -1     1     0     4  0
i 3 107.464 99.000 377    1     6     0  0
i 4 80.000  10.186 -1     1     0     4  0
i 4 90.186  99.000 204    1     6     0  0
i 5 80.000  16.364 -1     1     0     4  0
i 5 96.364  99.000 361    1     6     0  0
i 6 80.000  29.856 -1     1     0     4  0
i 6 109.856 99.000 327    1     6     0  0
i 1 160.000 21.979 -1     1     0     4
i 1 181.979 99.000 375    1     6     0
i 2 160.000 52.365 -1     1     0     4  0
i 2 212.365 99.000 562    1     6     0  0
i 3 160.000 43.218 -1     1     0     4  0
i 3 203.218 99.000 452    1     6     0  0
i 4 160.000 51.416 -1     1     0     4  0
i 4 211.416 99.000 317    1     6     0  0
i 5 160.000 32.631 -1     1     0     4  0
i 5 192.631 99.000 169    1     6     0  0
i 6 160.000 13.461 -1     1     0     4  0
i 6 173.461 99.000 262    1     6     0  0
i 1 240.000 7.655  -1     1     0     4
i 1 247.655 99.000 1      1     6     0
i 2 240.000 40.704 -1     1     0     4  0
i 2 280.704 99.000 2.036  1     6     0  0
i 3 240.000 13.212 -1     1     0     4  0
i 3 253.212 99.000 3.948  1     6     0  0
i 4 240.000 19.193 -1     1     0     4  0
i 4 259.193 99.000 7.934  1     6     0  0
i 5 240.000 33.022 -1     1     0     4  0
i 5 273.022 99.000 16.138 1     6     0  0
i 6 240.000 60.892 -1     1     0     4  0
i 6 300.892 99.000 32.396 0.200 6     0  0
i 1 320.000 70.000 -1     1     0     0
i 2 320.000 20.672 -1     1     0     0  0
i 2 340.672 20.000 2      1     0     0  1
i 2 360.672 99.000 -1     1     0     0  0
i 3 320.000 12.478 -1     1     0     0  0
i 3 332.478 20.000 4      1     0     0  1
i 3 352.478 99.000 -1     1     0     0  0
i 4 320.000 15.039 -1     1     0     0  0
i 4 335.039 20.000 8      1     0     0  1
i 4 355.039 99.000 -1     1     0     0  0
i 5 320.000 10.141 -1     1     0     0  0
i 5 330.141 20.000 16     1     0     0  1
i 5 350.141 99.000 -1     1     0     0  0
i 6 320.000 11.721 -1     0.200 0     0  0
i 6 331.721 20.000 32     0.200 0     0  1
i 6 351.721 99.000 -1     0.200 0     0  0
i 7 66.184  0.160  652    0.900 0
i 7 66.449  0.160  2      0     1.325
i 7 66.697  0.160  3      0     1.737
i 7 68.831  0.160  -1     0     0
i 7 69.108  0.160  -2     0     0
i 7 69.351  0.160  -3     0     0
i 7 142.595 0.160  634    0.767 0
i 7 142.809 0.160  2      0     1.106
i 7 143.110 0.160  3      0     1.850
i 7 146.142 0.160  -1     0     0
i 7 146.381 0.160  -2     0     0
i 7 201.863 0.160  688    0.868 0
i 7 202.083 0.160  2      0     1.463
i 7 202.283 0.160  3      0     1.813
i 7 205.915 0.160  -1     0     0
i 7 206.215 0.160  -2     0     0
i 7 206.421 0.160  -3     0     0
i 7 229.451 0.160  792    0.693 0
i 7 229.676 0.160  2      0     1.359
i 7 229.998 0.160  3      0     1.857
i 7 232.674 0.160  -1     0     0
i 7 232.875 0.160  -2     0     0
i 7 233.099 0.160  -3     0     0
i 7 254.402 0.160  683    0.705 0
i 7 254.595 0.160  2      0     1.511
i 7 254.925 0.160  3      0     1.637
i 7 287.639 0.160  838    0.757 0
i 7 287.849 0.160  2      0     1.150
i 7 288.079 0.160  3      0     1.880
i 7 290.523 0.160  -1     0     0
i 7 290.734 0.160  -2     0     0
i 7 290.987 0.160  -3     0     0
i 7 315.561 0.160  987    0.789 0
i 7 315.753 0.160  2      0     1.265
i 7 315.961 0.160  3      0     1.746
i 7 320.988 0.160  -1     0     0
i 7 321.215 0.160  -2     0     0
i 7 337.482 0.160  922    0.828 0
i 7 337.762 0.160  2      0     1.357
i 7 338.106 0.160  3      0     1.797
i 7 340.879 0.160  -1     0     0
i 7 341.165 0.160  -2     0     0
i 7 341.357 0.160  -3     0     0
i 7 354.071 0.160  645    0.989 0
i 7 354.305 0.160  2      0     1.063
i 7 354.607 0.160  3      0     1.686
i 7 357.199 0.160  -2     0     0
i 7 366.347 0.160  515    0.650 0
i 7 366.601 0.160  2      0     1.048
i 7 366.848 0.160  3      0     1.656
i 7 371.441 0.160  -1     0     0
i 7 371.923 0.160  -3     0     0
i 8 65.100  320.44
i 1 390     15     -1     1     0     15
i 2 390     15     -1     1     0     15 0
i 3 390     15     -1     1     0     15 0
i 4 390     15     -1     1     0     15 0
i 5 390     15     -1     1     0     15 0
i 6 390     15     -1     .2    0     15 0
</CsScore>
</CsoundSynthesizer>
