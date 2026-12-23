<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3710.csd: Collage
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      .38               ; LEVEL OF THE WHOLE PIECE
gaout100  init      0
gaout101  init      0
gaout102  init      0

          instr     1                 ; NOISE GENERATOR
iwhite    =         p4*.56/32768      ; .56: THE ORIGINAL HAD A SAMPLE RATE OF 30000
ivamp     =         p5
ivadel    =         p6
ivarel    =         p7
ivf1      =         p8
ivf2      =         p9
ivf3      =         p10
ivt1      =         p11
ivt2      =         p3 - ivt1
iffsr1    =         p12
iffsr2    =         p13
iffsr3    =         p14
iffts1    =         p15
iffts2    =         p3 - iffts1
ifpasm1   =         p16
ifpasm2   =         p17
ifpasm3   =         p18
ifpt1     =         p19
ifpt2     =         p3 - ifpt1
ibal1     =         p20
ibal2     =         p21
ibdur     =         p22
ifnr      =         p26
kvamp     linen     ivamp, ivadel, p3, ivarel
kvfrq     linseg    ivf1, ivt1, ivf2, ivt2, ivf3
aampv     oscil     kvamp, kvfrq, ifnr
aszum     rand      iwhite
kffsr     linseg    iffsr1, iffts1, iffsr2, iffts2, iffsr3
kfpasm    linseg    ifpasm1, ifpt1, ifpasm2, ifpt2, ifpasm3
afszum    reson     aszum, kffsr, kfpasm
aout      =         (ivf1 == 0 ? afszum * kvamp : afszum * aampv)
kbalance  line      ibal1, ibdur, ibal2
          outch     1, gigain*(aout * kbalance), 2, gigain*(aout * (1 - kbalance))
          if        p23 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p24 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p25 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     2                 ; ONE SOUND, REPEATED FASTER AND FASTER
itime     =         p4
igranica  =         p5
ind       =         0
itczyn1   =         p6
itczyn2   =         p7
ifreq     =         p8
ifczyn1   =         p9
ibalance  =         p10
ibczyn    =         p11
iamp      =         p12
iaczyn1   =         p13
reset:
          timout    0, p3/itime, contin
          reinit    reset
contin:
ind       =         ind + 1
itime     =         (ind <= igranica ? itime * itczyn1 : itime * itczyn2)
ifreq     =         ifreq * ifczyn1
aout      loscil    iamp, ifreq, p14
iamp      =         iamp * iaczyn1
ibalance  =         (ibalance * ibczyn == 1 ? ibalance * ibczyn : frac (ibalance * ibczyn))
          rireturn
          outch     1, gigain*(aout * ibalance), 2, gigain*(aout * (1 - ibalance))
          if        p15 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p16 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p17 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     21                ; READS SOUND FILES
ibalance  =         p9
iamp      =         p4
ifcz1     =         p5
ifcz2     =         p6
ifcz3     =         p7
ift1      =         p3 * p8
ift2      =         p3 - ift1
kfreq     linseg    ifcz1, ift1, ifcz2, ift2, ifcz3
aout      loscil    iamp, kfreq, p10
          outch     1, gigain*(aout * ibalance), 2, gigain*(aout * (1 - ibalance))
          if        p11 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p12 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p13 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     22                ; THE SAME, EXPONENTIAL ENVELOPE
ibalance  =         p9
iamp      =         p4
ifcz1     =         p5
ifcz2     =         p6
ifcz3     =         p7
ift1      =         p3 * p8
ift2      =         p3 - ift1
kamp      expon     .001, p3, iamp
kfreq     linseg    ifcz1, ift1, ifcz2, ift2, ifcz3
aout      loscil    kamp, kfreq, p10
          outch     1, gigain*(aout * ibalance), 2, gigain*(aout * ( 1 - ibalance ))
          if        p11 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p12 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p13 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     3                 ; PLUCKED STRINGS
iamp      =         ampdb(p4-90)
ifreq     =         p5
ifnr      =         p6
imeth     =         p7
iv1       =         p8
iv2       =         p9
it1       =         p10
it2       =         p3 - p10
idur      =         p3
idel      =         p11
irel      =         p12
iparm1    =         p25
iparm2    =         p26
ivfnr     =         p13
ivfreq    =         p14
ivv1      =         p15
ivv2      =         p16
ivt1      =         p17
ivt2      =         p3 - p17
ivamp     =         p18
ivdel     =         p19
ivrel     =         p20
ibalance  =         p21
ivsus     =         p3 - (ivdel + ivrel)
kfreq     linseg    ifreq, it1, iv1, it2, iv2
kamp      linen     iamp, idel, idur, irel
kvfreq    linseg    ivfreq, ivt1, ivv1, ivt2, ivv2
kvampl    linseg    0, ivdel, ivamp, ivsus, ivamp, ivrel, 0
kvibr     oscil     kvampl, kvfreq, ivfnr
          if        imeth > 1 goto parametr1
aout1     pluck     kamp, kfreq+kvibr, ifreq*.9, ifnr, imeth
aout2     pluck     kamp, kfreq+kvibr, ifreq*1.1, ifnr, imeth
          goto      dalej
parametr1:
          if        imeth > 3 goto parametr2
aout1     pluck     kamp, kfreq+kvibr, ifreq*.9, ifnr, imeth, iparm1
aout2     pluck     kamp, kfreq+kvibr, ifreq*1.1, ifnr, imeth, iparm1
          goto      dalej
parametr2:
aout1     pluck     kamp, kfreq+kvibr, ifreq*.9, ifnr, imeth, iparm1, iparm2
aout2     pluck     kamp, kfreq+kvibr, ifreq*1.1, ifnr, imeth, iparm1, iparm2
dalej:
aout      =         aout1 + aout2
          outch     1, gigain*(aout * ibalance), 2, gigain*(aout * ( 1 - ibalance ))
          if        p22 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p23 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p24 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     4                 ; FOF: BALLS
ibalance1 =         p4
iarel     =         p5
iadel     =         p6
iaw1      =         ampdb(p7-90)
iaw2      =         ampdb(p8-90)
iaw3      =         ampdb(p9-90)
ifrel     =         p10
ifdel     =         p11
ifw1      =         p12
ifw2      =         p13
ifw3      =         p14
inr1      =         p15
inr2      =         p16
iff       =         p17
ibalance2 =         p21
a3        expseg    ifw1, ifrel, ifw2, ifdel, ifw3
a2        linseg    iaw1, iarel, iaw2, iadel, iaw3
aout      fof       a2, a3, iff, 0, 40, .003, .02, .007, 5, inr1, inr2, p3
abalance  line      ibalance1, p3, ibalance2
          outch     1, gigain*(aout*abalance), 2, gigain*(aout*(1-abalance))
          if        p18 != 1 goto bezefekt100
gaout100  =         aout
bezefekt100:
          if        p19 != 1 goto bezefekt101
gaout101  =         aout
bezefekt101:
          if        p20 != 1 goto bezefekt102
gaout102  =         aout
bezefekt102:
          endin

          instr     100               ; REVERB
irvczas   =         p4
iamp      =         p5
idur      =         p3
idel      =         p6
irel      =         p7
kramp     linen     iamp, idel, idur, irel
arout     =         gaout100 * kramp
aout      reverb    arout, irvczas
          outch     1, gigain*(aout * .5), 2, gigain*(aout * .5)
gaout100  =         0
          endin

          instr     101               ; COMB
icmbczas  =         p4
iamp      =         p5
idur      =         p3
idel      =         p6
irel      =         p7
igest     =         p8
kcamp     linen     iamp, idel, idur, irel
acout     =         gaout101 * kcamp
aout      comb      acout, icmbczas, igest
          outch     1, gigain*(aout*.5), 2, gigain*(aout*.5)
gaout101  =         0
          endin

          instr     102               ; DELAY
idczas    =         p4
iamp      =         p5
idur      =         p3
idel      =         p6
irel      =         p7
kdamp     linen     iamp, idel, idur, irel
adout     =         gaout102 * kdamp
aout      delay     adout, idczas
          outch     1, gigain*(aout*.5), 2, gigain*(aout*.5)
gaout102  =         0
          endin
</CsInstruments>
<CsScore>
f21  0  1024  10 5 4 3 2 1          ; FIVE HARMONICS
f22  0  1024  10 1                  ; SINE
f23  0  1024  10 1 0 0 2 0 1        ; HARMONICS 1, 4 AND 6
f24  0  1024  19 .5 .5 270 .5       ; RISE OF THE FOF GRAINS
f1   0  0     1 "sound1.aif" 0 4 0  ; SOUND 1
f2   0  0     1 "sound2.aif" 0 4 0  ; SOUND 2
f3   0  0     1 "sound3.aif" 0 4 0  ; SOUND 3
f4   0  0     1 "sound4.aif" 0 4 0  ; SOUND 4
f5   0  0     1 "sound5.aif" 0 4 0  ; SOUND 5
f6   0  0     1 "sound6.aif" 0 4 0  ; SOUND 6
f7   0  0     1 "sound7.aif" 0 4 0  ; SOUND 7
f8   0  0     1 "sound8.aif" 0 4 0  ; SOUND 8
f10  0  0     1 "sound10.aif" 0 4 0 ; SOUND 10
f12  0  0     1 "sound12.aif" 0 4 0 ; SOUND 12
f14  0  0     1 "sound14.aif" 0 4 0 ; SOUND 14
f15  0  0     1 "sound15.aif" 0 4 0 ; SOUND 15

; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    1       2.8   82  320.319  0   1       320.319  320.319  1.5  0     1     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    3.5     1.1   80  277.248  0   1       277.248  277.248  1    0     0.85  21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    3.6     1.5   78  261.687  0   1       261.687  261.687  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    3.7     1.1   82  370.082  0   1       370.082  370.082  1.1  0     0.85  21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    3.8     1     72  349.31   0   1       349.31   349.31   1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    3.9     1     71  339.357  0   1       339.357  339.357  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    4       1     70  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    4.1     1     69  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    4.2     0.3   70  302.341  0   1       302.341  302.341  1    0     0.4   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    4.3     1.1   67  320.319  0   1       320.319  320.319  3    0     0.85  21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    4.4     6     85  320.319  0   1       320.319  160.159  3.5  0     0.2   21     0     0     0     0   0      0      0      0.5  1    1     0      0      0
; ins  strt    dur   time  amp  rise  fall  loop
i 101  7.3     5     3.2   2    1     0.1   0.5
; ins  strt   dur   time  amp   rise  fall
i 100  8.3    5     2     0.8   1     0.1
; ins  strt  dur  time  amp  rise  fall
i 102  13.5  4    0.1   0.4  0     0.1
; ins  strt   dur   time  amp   rise  fall
i 100  13.5   4     0.7   0.2   0     0.2
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    13.6   2.5   41    7      1.04   0.94  290   1.1   0.5  1     1     0.9    7      1    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   13.61   0.3   0.8    285    185    200    0.02  0.5  7      1    0     1
i 21   13.69   0.3   0.8    350    250    200    0.08  0.5  7      1    0     1
i 21   13.7    0.3   0.8    277    177    10     0.05  0.5  7      1    0     1
i 21   13.75   0.3   0.8    220    120    300    0.02  0.5  7      1    0     1
i 21   13.8    0.3   0.8    280    180    100    0.05  0.5  7      1    0     1
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    13.8   0.8   20    20     1      1     311   1     0.5  1     0.08  1.07   4      0    0     0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   13.82   0.3   0.8    400    220    200    0.11  0.5  7      1    0     1
i 21   13.95   0.3   0.8    288    188    60     0.03  0.5  7      1    0     1
i 21   14.01   0.3   0.8    299    199    100    0.05  0.5  7      1    0     1
i 21   14.11   0.3   0.8    170    170    150    0.01  0.5  7      1    0     1
i 21   14.15   0.3   0.8    324    424    424    0.04  0.5  7      1    0     1
i 21   14.21   0.3   0.8    310    210    310    0.02  0.5  7      1    0     1
i 21   14.3    0.3   0.8    200    100    100    0.1   0.5  7      1    0     1
i 21   14.3    0.3   0.8    301    411    400    0.03  0.5  7      1    0     1
i 21   14.38   0.3   0.3    391    247    100    0.07  0.5  7      1    0     1
i 21   14.42   0.3   0.8    275    175    200    0.01  0.5  7      1    0     1
i 21   14.55   0.3   0.8    290    290    290    0.03  0.5  7      1    0     1
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    14.6    0.25  91  320.319  0   5       320.319  320.319  0.2  0     0.2   21     0     0     0     0   0      0      0      0.5  0    0     0      0.01   0.95
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   18.5    1.5   0.4    150    80     50     1     0.5  12     0    1     0
; ins  strt    dur   time  amp  rise  fall  loop
i 101  18.5    6     2     0.7  0.1   0.1   0.3
; ins  strt  dur  time  amp  rise  fall
i 102  18.5  5.8  0.2   0.7  0     0.1
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    19.8   4     28    17     1.02   1.04  200   1.14  0    1     0.5   0.99   5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   20.2    1.5   0.4    700    700    700    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    20.2   3.6   20    20     1.025  1     127   1.18  0.7  1     0.55  0.982  5      0    0     1
i 2    20.55  3.1   20    18     1.03   1.06  100   1.11  0.1  1     0.6   0.986  5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   20.7    1.5   0.4    200    200    200    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    21.1   2.7   22    22     1.04   1     122   1.16  0.9  1     0.65  0.984  5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   21.3    1.5   0.4    100    200    200    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    21.4   2.5   25    25     1.04   1     158   1.12  0.1  1     0.65  0.98   5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   21.8    1.3   0.5    150    450    450    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    21.8   2     14    14     1.05   1     92    1.19  1    1     0.65  0.98   5      0    0     1
i 2    22     1.8   18    18     1.05   1     80    1.1   0.3  1     0.7   0.97   5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   22.2    1     0.6    350    650    650    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    22.2   1.6   14    12     1.06   1.07  78    1.17  0.8  1     0.85  0.97   5      0    0     1
i 2    22.35  1.45  8     8      1.04   1     60    1.21  0.2  1     0.93  0.97   5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   22.5    0.8   0.7    550    850    850    1     0.5  12     0    1     0
i 21   22.7    0.5   0.8    800    1050   1050   1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    22.7   1.1   10    10     1.07   1     66    1.15  0.9  1     0.9   0.97   5      0    0     1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   22.9    1.5   1      950    950    950    1     0.5  12     0    1     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    23.25  0.55  7     7      1.1    1     50    1.17  0.1  1     1     0.97   5      0    0     1
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    23.8    0.5   85  320.319  0   1       320.319  320.319  0.2  0     0.2   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    24      0.25  91  320.319  0   5       320.319  320.319  0.2  0     0.2   21     0     0     0     0   0      0      0      0.5  0    0     0      0.01   0.95
i 3    26.5    1.1   69  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    26.7    1     69  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    26.9    1.2   70  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.1    1.1   70  302.341  0   1       302.341  302.341  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.25   1     71  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.4    1.2   71  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.55   1     72  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.7    1.1   73  339.367  0   1       339.367  339.367  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    27.85   1.2   74  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28      1     75  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.1    1     76  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.2    1     77  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.3    1     78  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.3    1     79  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.4    1.1   75  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.5    1     69  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.6    1.2   70  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.7    1.1   71  302.341  0   1       302.341  302.341  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.8    1     72  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    28.9    1.2   73  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29      1     74  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.1    1.1   75  339.367  0   1       339.367  339.367  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.2    1.2   76  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.3    1     77  311.2    0   1       311.2    311.2    1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.45   1     78  329.706  0   1       329.706  329.706  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.6    1     80  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.65   1     82  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    29.9    1     84  320.319  0   1       320.319  320.319  1    0     0.8   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    30.1    7.5   88  320.319  0   1       320.319  320.319  1    0     4     23     4     5     4     3   22     3      2      0.5  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    33.5    37    1000   0.03    20     7     0     0.1   0.1   0.1  150    265    210    10    220    20     15     23   1     0.05  30    0    0     0      21
i 1    41      27.5  1000   0.012   0.1    20    0     0.1   0.1   0.1  150    170    170    8     100    5      3      5    1     0.95  24.5  0    0     0      21
; ins  strt    dur   time  amp  rise  fall  loop
i 101  44      14    3     0.3  0.2   0.2   0.08
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    45      0.7   1000   0.1     0.2    0.2   0     0.1   0.1   0.1  500    3000   3500   0.7   10     10     10     0.7  0.5   0.5   0.7   0    1     0      21
i 1    46.5    0.4   1000   0.5     0.4    0.01  0     0.1   0.1   0.1  2000   10000  10000  0.4   15     10     9      0.3  0.9   0.9   0.4   0    1     0      21
i 1    47.8    0.8   1000   0.3     0.6    0.01  0     0.1   0.1   0.1  7000   7800   13000  0.65  13     10     7      0.3  0.2   0.2   0.6   0    1     0      21
i 1    51      1     1000   0.4     0.2    0.6   0     0.1   0.1   0.1  5000   9500   900    0.25  14     9      3      0.3  0.7   0.7   1     0    1     0      21
i 1    57.3    0.15  1000   0.2     0.1    0.01  0     0.1   0.1   0.1  4000   12000  12000  0.1   10     10     10     0.1  0.5   0.5   0.1   0    1     0      21
i 1    57.5    0.15  1000   0.3     0.1    0.01  0     0.1   0.1   0.1  7000   18000  18000  0.1   10     10     10     0.1  0.5   0.5   0.1   0    1     0      21
i 1    57.7    0.15  1000   0.2     0.1    0.01  0     0.1   0.1   0.1  10000  4500   4500   0.1   10     40     10     0.1  0.5   0.5   0.1   0    1     0      21
i 1    62      8.5   1000   0.06    0.1    8     0     0.1   0.1   0.1  150    150    150    5     100    9      9      5    1     1     5.5   0    0     0      21
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   66      2     0.1    100    100    100    1     0.5  6      1    0     0
; ins  strt   dur   time  amp   rise  fall
i 100  66     4.5   2.3   0.5   0.5   1
; ins  strt    dur   time  amp  rise  fall  loop
i 101  66      4.5   0.8   0.2  1     0.2   0.1
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   67.8    2     0.1    104    104    104    1     0.5  6      1    0     0
i 21   68      2     0.1    92     92     92     1     0.5  6      1    0     0
i 21   68.2    2     0.1    100    100    100    1     0.5  6      1    0     0
i 21   68.9    0.5   0.1    104    104    104    1     0.5  6      1    0     0
i 21   69.05   0.5   0.1    92     92     92     1     0.5  6      1    0     0
i 21   69.2    0.5   0.1    102    102    102    1     0.5  6      1    0     0
i 21   69.45   0.5   0.1    97     97     97     1     0.5  6      1    0     0
i 21   69.6    0.5   0.1    100    100    100    1     0.5  6      1    0     0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    70      23    1000   0.042   15     7     0     0.1   0.1   0.1  180    210    170    5     2      3      350    15   0.5   0.5   20    0    0     0      21
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   70.1    0.5   0.1    106    106    106    1     0.5  6      1    0     0
i 21   70.25   0.5   0.1    99     99     99     1     0.5  6      1    0     0
i 21   70.4    0.5   0.1    93     93     93     1     0.5  6      1    0     0
i 21   70.55   0.5   0.1    97     97     97     1     0.5  6      1    0     0
i 21   70.7    0.5   0.1    101    101    101    1     0.5  6      1    0     0
i 21   70.85   0.5   0.1    95     95     95     1     0.5  6      1    0     0
i 21   71      0.5   0.1    98     98     98     1     0.5  6      1    0     0
i 21   71.15   0.5   0.1    102    102    102    1     0.5  6      1    0     0
i 21   71.3    0.5   0.1    96     96     96     1     0.5  6      1    0     0
i 21   71.45   0.5   0.1    99     99     99     1     0.5  6      1    0     0
i 21   71.6    0.5   0.1    104    104    104    1     0.5  6      1    0     0
i 21   71.75   0.5   0.1    100    100    100    1     0.5  6      1    0     0
i 21   71.9    0.5   0.1    98     98     98     1     0.5  6      1    0     0
i 21   72.05   0.5   0.1    94     94     94     1     0.5  6      1    0     0
i 21   72.2    0.5   0.1    96     96     96     1     0.5  6      1    0     0
i 21   72.35   0.5   0.1    101    101    101    1     0.5  6      1    0     0
i 21   72.5    0.5   0.1    104    104    104    1     0.5  6      1    0     0
i 21   72.65   0.5   0.1    99     99     99     1     0.5  6      1    0     0
i 21   72.8    0.5   0.1    95     95     95     1     0.5  6      1    0     0
i 21   72.95   0.5   0.1    93     93     93     1     0.5  6      1    0     0
i 21   73.1    0.5   0.1    97     97     97     1     0.5  6      1    0     0
i 21   73.25   0.5   0.1    100    100    100    1     0.5  6      1    0     0
i 21   73.4    0.5   0.1    98     98     98     1     0.5  6      1    0     0
i 21   73.55   0.5   0.1    103    103    103    1     0.5  6      1    0     0
i 21   73.7    0.5   0.1    99     99     99     1     0.5  6      1    0     0
i 21   73.85   0.5   0.1    95     95     95     1     0.5  6      1    0     0
i 21   74      0.5   0.1    100    100    100    1     0.5  6      1    0     0
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    86.5   8     13    16     0.87   0.87  320   1     1    1     0.5   0.9    3      1    1     0
; ins  strt    dur   time  amp  rise  fall  loop
i 101  86.5    13    3     1.4  0.2   1     0.4
; ins  strt   dur   rate  count  fac1   fac2  freq  ffac  pan  pfac  amp   afac   sound  rev  comb  delay
i 2    87.5   7     12    13     0.89   0.88  330   1     0    1     0.5   0.9    3      1    1     0
i 2    88     7.5   12    14     0.86   0.86  340   1     1    1     0.35  0.9    3      1    1     0
i 2    89.2   6     12    10     0.84   0.85  300   1     0    1     0.35  0.9    3      1    1     0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    92      6     1000   0.1     0.1    4     0     0.1   0.1   0.1  200    200    200    5     100    100    3      4    0.5   0.5   7     0    0     0      21
; ins  strt    dur  pan1  rise  fall  db1  db2  db3  t1    t2    freq1  freq2  freq3  fn1  fn2  formant  rev  comb  delay  pan2
i 4    98      0.2  0.4   0.1   0.1   95   95   95   0.1   0.1   5      5      5      22   24   200      0    0     0      0.5
i 4    100     0.2  1     0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   400      0    0     0      1
i 4    100.5   0.2  0.5   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   447      0    0     0      0.5
i 4    100.85  0.2  0.8   0.1   0.1   90   90   90   0.1   0.1   5      5      5      22   24   320      0    0     0      0.8
i 4    101     0.2  0.2   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   500      0    0     0      0.2
i 4    101.05  0.2  0.6   0.1   0.1   92   92   92   0.1   0.1   5      5      5      22   24   250      0    0     0      0.6
i 4    101.2   0.2  0.9   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   700      0    0     0      0.9
i 4    101.25  0.2  0.3   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   650      0    0     0      0.3
i 4    101.35  0.2  0     0.1   0.1   93   93   93   0.1   0.1   5      5      5      22   24   800      0    0     0      0
i 4    101.5   0.2  0.7   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   450      0    0     0      0.7
i 4    101.65  0.2  0.1   0.1   0.1   91   91   91   0.1   0.1   5      5      5      22   24   900      0    0     0      0.1
i 4    101.75  0.2  0.4   0.1   0.1   89   89   89   0.1   0.1   5      5      5      22   24   600      0    0     0      0.4
i 4    101.85  0.2  0.8   0.1   0.1   87   87   87   0.1   0.1   5      5      5      22   24   1100     0    0     0      0.8
i 4    102     0.2  0.3   0.1   0.1   91   91   91   0.1   0.1   5      5      5      22   24   900      0    0     0      0.3
i 4    102.15  0.2  1     0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   800      0    0     0      0.1
i 4    102.35  0.2  0.5   0.1   0.1   88   88   88   0.1   0.1   5      5      5      22   24   1450     0    0     0      0.5
i 4    102.55  0.2  0.1   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   1600     0    0     0      0.1
i 4    102.7   0.2  0.7   0.1   0.1   89   89   89   0.1   0.1   5      5      5      22   24   1000     0    0     0      0.7
i 4    102.8   0.2  0     0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   1200     0    0     0      0
i 4    102.95  0.2  0.4   0.1   0.1   94   94   94   0.1   0.1   5      5      5      22   24   800      0    0     0      0.4
i 4    103.15  0.2  0.8   0.1   0.1   93   93   93   0.1   0.1   5      5      5      22   24   1000     0    0     0      0.8
i 4    103.25  0.2  0.5   0.1   0.1   89   89   89   0.1   0.1   5      5      5      22   24   650      0    0     0      0.5
i 4    103.4   0.2  0.2   0.1   0.1   92   92   92   0.1   0.1   5      5      5      22   24   520      0    0     0      0.2
i 4    103.5   0.2  0.7   0.1   0.1   87   87   87   0.1   0.1   5      5      5      22   24   1100     0    0     0      0.7
i 4    103.7   0.2  0.5   0.1   0.3   92   92   67   0.1   0.1   10     10     10     22   24   200      0    0     0      0.5
i 4    104.4   0.2  0.5   0.1   0.3   89   89   64   0.1   0.1   10     10     10     22   24   400      0    0     0      0.5
i 4    104.9   0.2  0.5   0.1   0.3   94   94   71   0.1   0.1   10     10     10     22   24   350      0    0     0      0.5
i 4    105.3   0.2  0.5   0.1   0.3   91   91   66   0.1   0.1   10     10     10     22   24   500      0    0     0      0.5
i 4    105.7   0.2  0.5   0.1   0.3   94   94   70   0.1   0.1   10     10     10     22   24   250      0    0     0      0.5
i 4    106     0.2  0.5   0.1   0.3   90   90   90   0.1   0.1   10     10     10     22   24   550      0    0     0      0.5
i 4    106.35  0.2  0.5   0.1   0.3   89   89   89   0.1   0.1   5      5      5      22   24   200      0    0     0      0.5
i 4    106.55  0.2  0.5   0.1   0.3   89   89   89   0.1   0.1   5      5      5      22   24   250      0    0     0      0.5
i 4    106.7   0.2  0.5   0.1   0.3   90   90   90   0.1   0.1   5      5      5      22   24   350      0    0     0      0.5
i 4    106.85  0.2  0.5   0.1   0.3   90   90   90   0.1   0.1   5      5      5      22   24   400      0    0     0      0.5
i 4    106.95  0.2  0.5   0.1   0.3   91   91   91   0.1   0.1   5      5      5      22   24   500      0    0     0      0.5
i 4    107.05  0.2  0.5   0.1   0.3   91   91   91   0.1   0.1   5      5      5      22   24   550      0    0     0      0.5
i 4    107.15  0.2  0.5   0.1   0.3   92   92   92   0.1   0.1   5      5      5      22   24   600      0    0     0      0.5
i 4    107.25  0.2  0.5   0.1   0.3   92   92   92   0.1   0.1   5      5      5      22   24   650      0    0     0      0.5
i 4    107.35  0.2  0.5   0.1   0.3   93   93   93   0.1   0.1   5      5      5      22   24   690      0    0     0      0.5
i 4    107.4   0.2  0.5   0.1   0.3   93   93   93   0.1   0.1   5      5      5      22   24   730      0    0     0      0.5
i 4    107.45  0.2  0.5   0.1   0.3   94   94   94   0.1   0.1   5      5      5      22   24   760      0    0     0      0.5
i 4    107.5   0.2  0.5   0.1   0.3   94   94   94   0.1   0.1   5      5      5      22   24   800      0    0     0      0.5
i 4    107.5   4    0.1   0.01  4     92   92   40   2     2     1      10     1      22   24   860      1    0     0      0.9
; ins  strt   dur   time  amp   rise  fall
i 100  107.5  20    0.6   0.3   0     3
; ins  strt    dur  pan1  rise  fall  db1  db2  db3  t1    t2    freq1  freq2  freq3  fn1  fn2  formant  rev  comb  delay  pan2
i 4    107.55  0.2  0.5   0.1   0.3   93   93   93   0.1   0.1   5      5      5      22   24   830      0    0     0      0.5
i 4    107.6   0.2  0.5   0.1   0.3   94   94   94   0.1   0.1   5      5      5      22   24   860      0    0     0      0.5
i 4    110.5   6    0.9   0.01  6     93   93   40   3     3     1      10     1      22   24   830      1    0     0      0.2
i 4    113     5    0     0.01  5     92   92   40   2.5   2.5   1      10     1      22   24   840      1    0     0      1
i 4    115.5   7    0.7   0.01  7     93   93   40   3.5   3.5   1      10     1      22   24   820      1    0     0      0.4
i 4    119.5   3.5  0.4   0.01  3.5   90   90   40   1.75  1.75  1      9      1      22   24   880      1    0     0      1
i 4    120.9   5    0.7   0.01  5     91   91   40   2.5   2.5   1      10     1      22   24   840      1    0     0      0.4
i 4    122.9   6    0.2   0.01  6     93   93   40   3     3     1      10     1      22   24   830      1    0     0      0.8
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    127     0.3   56  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.1   0.2   58  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.2   0.4   60  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.3   0.3   62  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.4   0.3   64  302.341  0   1       302.341  302.341  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.5   0.2   66  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.6   0.3   68  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.7   0.2   70  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.8   0.3   72  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    127.9   0.4   74  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128     0.2   73  339.367  0   1       339.367  339.367  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.1   0.2   72  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.15  0.2   71  339.367  0   1       339.367  339.367  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.2   0.2   70  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.25  0.2   69  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.3   0.2   68  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.35  0.2   67  302.341  0   1       302.341  302.341  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.4   0.2   66  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.45  0.2   65  329.706  0   1       329.709  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.5   0.2   64  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.5   0.3   64  261.687  0   1       261.681  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.6   0.2   63  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.6   0.2   63  254.238  0   1       254.238  254.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.7   0.4   62  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.7   0.4   62  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.8   0.3   61  302.341  0   1       302.341  302.341  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.8   0.3   61  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.9   0.2   60  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    128.9   0.3   60  247      0   1       347      347      1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129     0.4   59  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129     0.2   59  254.238  0   1       354.238  354.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.1   0.2   58  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.1   0.3   58  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.2   0.3   57  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.2   0.2   57  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.3   0.4   56  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.3   0.3   56  254.238  0   1       254.238  254.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.4   0.2   55  339.367  0   1       339.367  339.367  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.4   0.4   55  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.5   0.2   54  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.5   0.2   54  277.248  0   1       277.248  277.248  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.6   0.2   53  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.6   0.2   53  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.7   0.2   52  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.7   0.2   52  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.8   0.2   51  302.341  0   1       302.341  302.341  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.8   0.2   51  254.238  0   1       254.238  354.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.9   0.3   50  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    129.9   0.2   50  247      0   1       247      247      1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130     0.2   50  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130     0.2   50  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.1   0.4   49  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.1   0.2   49  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.2   0.2   49  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.2   0.4   49  354.238  0   1       354.238  354.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.3   0.2   48  339.367  0   1       339.367  339.367  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.3   0.3   48  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.4   0.2   48  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.4   0.2   48  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.5   0.2   47  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.5   0.4   47  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.6   0.2   47  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.6   0.2   47  254.238  0   1       254.238  254.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.7   0.2   46  302.341  0   1       302.341  302.341  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.7   0.3   46  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.8   0.2   46  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.8   0.4   46  277.248  0   1       277.248  277.248  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.9   0.2   45  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    130.9   0.2   45  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131     0.2   45  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131     0.2   45  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.1   0.2   44  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.1   0.2   44  254.238  0   1       254.238  254.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.2   0.2   44  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.2   0.2   44  247      0   1       247      247      1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.3   0.2   43  329.706  0   1       329.706  329.706  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.3   0.2   43  261.687  0   1       261.687  261.687  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.4   0.2   43  311.2    0   1       311.2    311.2    1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.4   0.2   43  269.355  0   1       269.355  269.355  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.5   0.2   42  320.319  0   1       320.319  320.319  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
i 3    131.5   0.2   42  254.238  0   1       254.238  254.238  1    0     0.2   21     0     0     0     0   0      0      0      0.5  1    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   131.7   2     1      70     70     70     2     0.5  1      1    1     0
; ins  strt   dur   time  amp   rise  fall
i 100  131.7  10    10    3     7     3
; ins  strt    dur   time  amp  rise  fall  loop
i 101  131.7   10    10    4    7     3     0.6
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    131.7   69.2  1000   0.145   45     0.1   0     0.1   0.1   15   70     70     70     15    100    100    100    15   0.5   0.5   30    0    0     0      21
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    145.7   3     73  60       22  1       60       60       1    0     2     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   147.5   0.5   0.75   200    200    200    0.5   0.4  10     0    0     0
i 21   148.8   0.5   0.75   171    171    171    0.5   0.4  10     0    0     0
i 21   149     0.5   0.75   171    171    171    0.5   0.4  10     0    0     0
i 21   149.1   0.5   0.75   243    243    243    0.5   0.4  10     0    0     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    149.7   3     74  60       22  1       60       60       1    0     2     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   150.1   0.5   0.9    293    293    293    0.5   0.4  10     1    1     0
; ins  strt   dur   time  amp   rise  fall
i 100  150.1  4     3     1     0.1   0.1
; ins  strt    dur   time  amp  rise  fall  loop
i 101  150.1   4     3     2    0.1   0.1   0.4
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    153.7   3     73  60       22  1       60       60       1    0     2     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    157.7   3     71  60       22  1       60       60       1    0     2     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    161.7   3     69  60       22  1       60       60       1    0     2     21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt   dur  amp  freq1  freq2  freq3  t1  pan  sound  rev  comb  delay
i 22   164.7  1    102  180    180    180    2   0.5  4      1    0     0
; ins  strt   dur   time  amp   rise  fall
i 100  164.7  3     2     1     0.2   0.2
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    164.8   36.1  1000   0.12    0.2    0.1   0     0.1   0.1   20   8000   8000   8000   20    800    800    800    10   0.5   0.5   20    0    0     0      21
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   171.7   1     0.6    300    300    300    1     0.5  1      0    0     0
i 21   172.7   1     0.6    650    650    650    1     0.5  1      0    0     0
i 21   173.5   1     0.6    1500   1500   1500   1     0.5  1      0    0     0
i 21   173.7   1     0.6    1500   1500   1500   1     0.5  1      0    0     0
i 21   174.7   1     0.6    400    400    400    1     0.5  1      0    0     0
i 21   176.2   1     0.6    250    250    250    1     0.5  1      0    0     0
i 21   176.6   1     0.6    700    700    700    1     0.5  1      0    0     0
i 21   176.9   1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   177.2   1     0.7    1500   1500   1500   1     0.5  1      0    0     0
i 21   177.5   1     0.8    2000   2000   2000   1     0.5  1      0    0     0
i 21   177.75  1     0.8    2100   2100   2100   1     0.5  1      0    0     0
i 21   177.9   1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   178.1   1     0.8    2500   2500   2500   1     0.5  1      0    0     0
; ins  strt   dur   time  amp   rise  fall
i 100  178.7  4     3.5   0.7   0.2   0.2
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   179.05  0.4   0.09   180    180    180    2     0.5  2      0    0     0
; ins  strt   dur  amp  freq1  freq2  freq3  t1  pan  sound  rev  comb  delay
i 22   179.2  0.6  5.7  180    180    180    2   0.5  2      1    0     0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   179.7   1     0.6    420    420    420    1     0.5  1      0    0     0
i 21   180.3   1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   180.5   1     0.7    1400   1400   1400   1     0.5  1      0    0     0
i 21   180.7   1     0.7    1600   1600   1600   1     0.5  1      0    0     0
i 21   181.7   1     0.8    2000   2000   2000   1     0.5  1      0    0     0
i 21   181.8   1     0.8    2300   2300   2300   1     0.5  1      0    0     0
i 21   182     1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   182.2   1     0.7    1400   1400   1400   1     0.5  1      0    0     0
i 21   182.7   1     0.6    700    700    700    1     0.5  1      0    0     0
i 21   182.9   1     0.7    1600   1600   1600   1     0.5  1      0    0     0
i 21   183.1   1     0.7    1300   1300   1300   1     0.5  1      0    0     0
i 21   183.25  1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   183.4   1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   184.7   1     0.6    500    500    500    1     0.5  1      0    0     0
i 21   185     1     0.6    700    700    700    1     0.5  1      0    0     0
i 21   185.3   1     0.6    350    350    350    1     0.5  1      0    0     0
i 21   185.5   1     0.7    600    600    600    1     0.5  1      0    0     0
i 21   186.7   1     0.8    2400   2400   2400   1     0.5  1      0    0     0
i 21   186.9   1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   187.2   1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   187.45  1     0.6    500    500    500    1     0.5  1      0    0     0
i 21   187.6   1     0.7    1200   1200   1200   1     0.5  1      0    0     0
i 21   187.8   1     0.7    1400   1400   1400   1     0.5  1      0    0     0
i 21   188.8   1     0.6    900    900    900    1     0.5  1      0    0     0
i 21   189.05  1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   189.2   1     0.7    1400   1400   1400   1     0.5  1      0    0     0
i 21   189.3   1     0.8    2300   2300   2300   1     0.5  1      0    0     0
i 21   189.4   1     0.8    2600   2600   2600   1     0.5  1      0    0     0
i 21   189.5   1     0.8    2000   2000   2000   1     0.5  1      0    0     0
i 21   190.7   0.65  0.075  163    163    163    2     0.5  2      0    0     0
; ins  strt   dur   time  amp   rise  fall
i 100  190.7  4     3.5   0.6   0.2   0.2
; ins  strt   dur  amp  freq1  freq2  freq3  t1  pan  sound  rev  comb  delay
i 22   190.9  0.7  5.1  163    163    163    2   0.5  2      1    0     0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   191.5   1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   191.7   1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   193.7   1     0.6    400    400    400    1     0.5  1      0    0     0
i 21   194     1     0.7    1600   1600   1600   1     0.5  1      0    0     0
i 21   194.2   1     0.8    2600   2600   2600   1     0.5  1      0    0     0
i 21   194.3   1     0.6    800    800    800    1     0.5  1      0    0     0
i 21   194.6   1     0.6    1000   1000   1000   1     0.5  1      0    0     0
i 21   194.9   1     0.6    500    500    500    1     0.5  1      0    0     0
i 21   195.7   1     0.8    2000   2000   2000   1     0.5  1      0    0     0
i 21   195.9   1     0.8    2600   2600   2600   1     0.5  1      0    0     0
i 21   196.05  1     0.8    2400   2400   2400   1     0.5  1      0    0     0
i 21   196.2   1     0.8    2100   2100   2100   1     0.5  1      0    0     0
i 21   196.4   1     0.7    1500   1500   1500   1     0.5  1      0    0     0
i 21   196.6   1     0.7    1800   1800   1800   1     0.5  1      0    0     0
i 21   196.7   1     0.6    900    900    900    1     0.5  1      0    0     0
i 21   198.2   1     0.6    300    300    300    1     0.5  1      0    0     0
i 21   199.2   1     0.6    800    800    800    1     0.5  1      0    0     0
i 21   199.4   1     0.8    2000   2000   2000   1     0.5  1      0    0     0
i 21   199.5   1     0.7    1400   1400   1400   1     0.5  1      0    0     0
i 21   199.9   1     0.8    2400   2400   2400   1     0.5  1      0    0     0
i 21   200.2   1     0.7    40     40     40     2     0.5  14     0    0     0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    201.2   115   1000   0.08    0.001  1     9     9     9     5    1500   1500   1500   5     600    600    600    5    0.5   0.5   5     0    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    204.7   1     70  2000     0   1       2500     1800     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    205.3   1.2   75  2400     0   1       2200     3000     0.7  0.85  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    205.9   1     73  1000     0   1       2000     1100     0.8  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    206.35  1.3   74  1300     0   1       2900     1000     0.8  0.82  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    206.9   1.1   71  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    207.2   1     75  900      0   1       1500     1100     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    207.75  1     73  1500     0   1       2400     1400     0.6  0.81  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    208.15  1.2   72  1300     0   1       1200     2400     0.3  0.8   0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    208.5   1.3   75  1800     0   1       1300     2200     0.4  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    209     1.1   78  1200     0   1       2600     1700     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    209.4   1.4   72  1900     0   1       1200     2300     0.7  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    209.95  1     77  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    210.3   1.1   74  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    210.7   1.4   76  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    210.95  1     82  2100     0   1       2500     1000     0.5  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    211.2   17.5  1000   0.1     2      10.5  8     8     8     5    1300   1300   1300   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt   dur   time  amp   rise  fall
i 100  211.2  19.5  4     0.35  12    3.5
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    211.35  1.2   80  1800     0   1       1100     2300     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    211.8   1.1   79  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    212.15  1.3   76  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    212.4   1     77  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    212.8   1     80  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    213.35  1.4   79  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    213.7   1.1   78  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    214.05  1.2   82  2000     0   1       2400     1900     0.7  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    214.2   14.5  1000   0.1     2      7.5   9     9     9     5    1380   1380   1380   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    214.3   1.2   80  2400     0   1       2200     3000     0.7  0.85  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    214.85  1     85  1000     0   1       2000     1100     0.8  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    215.35  1.3   83  1300     0   1       2900     1000     0.8  0.82  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    215.7   13    1000   0.1     2      6     8     8     8     5    1200   1200   1200   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    215.8   1.1   81  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    216.25  1     82  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    216.5   1.1   85  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    216.95  1.1   83  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    217.2   11.5  1000   0.1     2      4.5   9     9     9     5    1160   1160   1160   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    217.3   1.3   81  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    217.75  1     80  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    218.2   1.4   85  1900     0   1       1200     2300     0.7  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    218.5   1     83  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    218.7   10    1000   0.1     2      3     10    10    10    5    1400   1400   1400   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    218.95  1.1   82  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    219.35  1.4   86  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    219.7   1.1   84  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    220.05  1     88  900      0   1       1500     1100     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    220.55  1     89  1500     0   1       2400     1400     0.6  0.81  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    221.15  1.2   87  1300     0   1       1200     2400     0.3  0.8   0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    221.6   1.3   85  1800     0   1       1300     2200     0.4  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    221.85  1.1   88  1200     0   1       2600     1700     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    222.15  1     89  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    222.6   1.4   86  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    222.9   1     88  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    223.35  1.4   89  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    223.7   1.1   87  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    224.15  1.1   90  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    224.4   1.1   91  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    224.7   1.4   91  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    225.05  1     92  2100     0   1       2500     1000     0.5  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    225.35  1.2   90  1800     0   1       1100     2300     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    225.8   1.1   94  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    226.15  1.3   93  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    226.4   1     91  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    226.7   1     80  2000     0   1       2500     1800     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    227.3   1.2   82  2400     0   1       2200     3000     0.7  0.85  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   227.7   1     0.6    500    500    500    1     0.5  8      0    0     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    227.9   1     87  1000     0   1       2000     1100     0.8  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    227.9   3     1000   0.55    0.01   2     10    8     4     1.2  1000   1000   1000   3     100    100    100    3    0.5   0.5   3     1    0     0      22
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   227.9   2     0.5    200    200    200    1     0.5  2      1    1     0
; ins  strt   dur   time  amp   rise  fall
i 100  227.9  8.8   2.6   0.21  0.1   0.01
; ins  strt    dur   time  amp  rise  fall  loop
i 101  227.9   13.8  13.7  0.9  0.1   1     0.2
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    228.35  1.3   84  1300     0   1       2900     1000     0.8  0.82  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    228.9   1.1   91  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   228.9   1.5   0.25   500    500    500    1     0.5  6      1    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    229.2   1     85  900      0   1       1500     1100     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    229.75  1     93  1500     0   1       2400     1400     0.6  0.81  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    230.15  1.2   92  1300     0   1       1200     2400     0.3  0.8   0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    230.5   1.3   85  1800     0   1       1300     2200     0.4  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    231     1.1   88  1200     0   1       2600     1700     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    231.4   1.4   92  1900     0   1       1200     2300     0.7  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    231.95  1     87  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    232.3   1.1   84  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    232.7   1.4   86  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    232.95  1     92  2100     0   1       2500     1000     0.5  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    233.35  1.2   90  1800     0   1       1100     2300     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    233.8   1.1   89  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    234.15  1.3   86  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    234.4   1     87  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    234.8   1     90  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    235.35  1.4   89  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    235.7   1.1   88  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    236.05  1.2   92  2000     0   1       2400     1900     0.7  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    236.3   1.2   90  2400     0   1       2200     3000     0.7  0.85  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    236.85  1     85  1000     0   1       2000     1100     0.8  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    236.9   22.5  1000   0.158   2      0.5   8     8     8     5    1300   1300   1300   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt   dur   time  amp   rise  fall
i 100  237.2  26.5  5     0.35  12    3.5
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    237.35  1.3   83  1300     0   1       2900     1000     0.8  0.82  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    237.8   1.1   81  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    238.25  1     82  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    238.5   1.1   85  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    238.95  1.1   83  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    239.3   1.3   81  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    239.75  1     80  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    240.2   1.4   85  1900     0   1       1200     2300     0.7  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    240.4   19    1000   0.158   2      0.5   9     9     9     5    1380   1380   1380   5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    240.5   1     83  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    240.95  1.1   82  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    241.35  1.4   86  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    241.7   1.1   84  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    242.05  1     88  900      0   1       1500     1100     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    242.55  1     89  1500     0   1       2400     1400     0.6  0.81  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   242.9   8     0.3    650    650    650    0.2   0.5  8      0    1     0
; ins  strt    dur   time  amp  rise  fall  loop
i 101  242.9   12    1     0.9  0.1   0.1   0.07
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    243.15  1.2   87  1300     0   1       1200     2400     0.3  0.8   0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    243.6   1.3   85  1800     0   1       1300     2200     0.4  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    243.85  1.1   88  1200     0   1       2600     1700     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    243.9   16    1000   0.159   2      0.5   8     8     8     5    650    650    650    5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    244.15  1     89  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    244.6   1.4   86  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    244.9   1     88  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    245.35  1.4   89  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    245.4   15    1000   0.159   2      0.5   9     9     9     5    600    600    600    5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    245.7   1.1   87  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    246.15  1.1   90  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    246.4   1.1   91  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    246.7   1.4   91  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    246.9   13    1000   0.158   2      0.5   10    10    10    5    840    840    840    5     13     13     13     5    0.5   0.5   5     1    0     0      22
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   246.9   5     0.3    690    690    690    0.2   0.5  8      0    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    247.05  1     92  2100     0   1       2500     1000     0.5  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    247.35  1.2   90  1800     0   1       1100     2300     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    247.8   1.1   94  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    248.15  1.3   93  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    248.5   1.1   85  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   248.6   3.5   0.3    600    600    600    0.2   0.5  8      0    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    248.95  1.1   83  1400     0   1       1900     1000     0.5  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   249.2   2     0.3    580    580    580    0.2   0.5  8      0    1     0
i 21   250.4   0.5   0.3    700    700    700    0.2   0.5  8      0    1     0
i 21   250.9   0.5   0.3    620    620    620    0.2   0.5  8      0    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    251.3   1.3   81  2200     0   1       1300     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    251.75  1     80  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   252     0.5   0.3    780    780    780    0.2   0.5  8      0    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    252.2   1.4   85  1900     0   1       1200     2300     0.7  0.82  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    252.5   1     83  1100     0   1       2200     1500     0.4  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    252.95  1.1   82  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    253.35  1.4   86  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    253.7   1.1   84  2100     0   1       1100     2500     0.6  0.83  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    254.05  1     88  900      0   1       1500     1100     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    254.35  1.4   89  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    254.7   1.1   87  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    255.15  1.1   90  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    255.4   1.1   91  2300     0   1       2900     1600     0.5  0.83  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    255.7   1.4   91  1000     0   1       2100     1300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    256.05  1     92  2100     0   1       2500     1000     0.5  0.84  0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    256.4   1     77  1800     0   1       1500     2000     0.5  0.8   0.1   21     0     0     0     0   0      0      0      0.6  0    0     0      0      0
i 3    256.8   1     80  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    257.35  1.4   79  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    257.7   1.1   78  1100     0   1       2700     1400     0.6  0.82  0.1   21     0     0     0     0   0      0      0      0.3  0    0     0      0      0
i 3    258.05  1.2   82  2000     0   1       2400     1900     0.7  0.8   0.1   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
i 3    258.3   1.2   80  2400     0   1       2200     3000     0.7  0.85  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    258.85  1.1   88  1200     0   1       2600     1700     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
i 3    259.15  1     89  1600     0   1       1200     2300     0.5  0.81  0.1   21     0     0     0     0   0      0      0      0.4  0    0     0      0      0
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   259.4   0.5   0.4    145    145    145    0.2   0.5  8      0    1     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    259.6   1.4   86  1700     0   1       2500     2100     0.8  0.84  0.1   21     0     0     0     0   0      0      0      0.7  0    0     0      0      0
i 3    259.8   4.8   95  1200     0   1       1500     320.319  0.5  0.8   1.5   21     0     0     0     0   0      0      0      0.5  0    0     0      0      0
; ins  strt    dur   time  amp  rise  fall  loop
i 101  262.4   3     2.7   0.7  0.1   0.1   0.07
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    266.4   0.2   1000   0.065   0.01   0.01  0     0     0     0.2  6000   150    150    0.2   900    25     25     0.2  1     1     0.2   0    0     0      22
i 1    266.4   0.2   1000   0.065   0.01   0.01  0     0     0     0.2  6000   150    150    0.2   900    25     25     0.2  0     0     0.2   0    0     0      22
i 1    272     4.4   1000   0.19    4.3    0.01  8     8     8     5    400    400    400    5     200    200    200    5    0.5   0.5   5     1    1     0      22
; ins  strt   dur   time  amp   rise  fall
i 100  275.7  10    9.8   0.75  1.5   1
; ins  strt    dur   time  amp  rise  fall  loop
i 101  275.95  10    9.8   1.1  0.3   1     0.6
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    277.3   14    1000   0.0095  0.3    7     8     8     15    2    800    800    1500   6     70     40     250    5    0.5   1     6     0    0     0      22
i 1    277.3   14    1000   0.0065  0.3    7     8     8     15    2    800    800    250    6     70     40     25     5    0.5   0     6     0    0     0      22
i 1    288.5   26    1000   0.29    12     9     3     3     2     15   600    600    550    16.5  40     40     40     7    0.5   0.5   7     0    0     0      23
; ins  strt    dur   amp    freq1  freq2  freq3  t1    pan  sound  rev  comb  delay
i 21   295     0.4   0.3    1600   1600   1600   0.4   0.8  15     0    0     0
i 21   295.1   0.4   0.3    1600   1600   1600   0.4   0.8  15     0    0     0
; ins  strt    dur   db  freq     fn  method  freq2    freq3    t1   rise  fall  vibfn  vib1  vib2  vib3  t2  depth  vrise  vfall  pan  rev  comb  delay  parm1  parm2
i 3    311.2   5.8   79  193      0   2       193      193      1    1     5.8   21     0     0     0     0   0      0      0      0.5  0    0     0      10     0
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    314.7   0.15  1000   0.2     0.12   0.01  0     0     0     0    2500   2500   2500   1     300    300    300    1    0.9   0.9   1     0    0     0      21
i 1    314.85  0.2   1000   10      0.17   0.1   0     0     0     0    2500   2500   2500   1     300    300    300    1    0.9   0.9   1     0    0     0      21
i 1    315.2   0.15  1000   0.04    0.12   0.01  0     0     0     0    1600   1600   1600   1     100    100    100    1    0.1   0.1   1     0    0     0      21
i 1    315.35  0.2   1000   5       0.17   0.1   0     0     0     0    1600   1600   1600   1     100    100    100    1    0.1   0.1   1     0    0     0      21
i 1    315.9   0.15  1000   0.4     0.12   0.01  0     0     0     0    4000   4000   4000   1     500    500    500    1    0.5   0.5   1     0    0     0      21
i 1    316.05  0.2   1000   12      0.17   0.1   0     0     0     0    4000   4000   4000   1     500    500    500    1    0.5   0.5   1     0    0     0      21
; ins  strt   dur   time  amp   rise  fall
i 100  316.4  8     5.2   0.4   0.1   4
; ins  strt    dur   time  amp  rise  fall  loop
i 101  316.4   8     5.2   1.2  0.1   4     0.2
; ins  strt    dur   noise  amp     rise   fall  vib1  vib2  vib3  t1   freq1  freq2  freq3  t2    band1  band2  band3  t3   pan1  pan2  t4    rev  comb  delay  fn
i 1    317     0.1   1000   0.5     0.015  0.01  0     0     0     0    1600   1600   1600   1     100    100    100    1    0.5   0.5   1     1    1     0      21
</CsScore>
</CsoundSynthesizer>
