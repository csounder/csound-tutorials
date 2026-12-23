<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; voiceswind.csd: Voices = Wind
; Michael Berry. From The Csound Book, CD-ROM chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; VOICES = WIND
; 1995 MICHAEL BERRY

          instr     1

; SOUND INPUT

iformq    table     p9, 101                       ; formant base fc.
igen      =         p9+110                        ; which formant table
icontr    =         p8+150                        ; which pitch envl.
iampfac   =         p10*.885                      ; amplitude multiplier
idur      =         p3-.1                         ; duration incl. refl.
irange    =         (p6==p7 ? 1 : abs(p6-p7))     ; diff. start + finish
ilowpit   =         (p6>p7 ? p7 : p6)             ; which is lower?
iratio    =         p12
ktabctl   line      0, p3-.1, 1
ktabctl   =         ktabctl*(p7-p6)/irange        ; correct for direction
kpitlin   tablei    ktabctl, icontr, 1, 0, 1      ; lookup pitch modifier
kpit      =         kpitlin*irange+ilowpit        ; make fund. pitch
kband     =         40-kpit*.015                  ; vary bandwidth
imode     =         (idur>.3 ? p11*.03 : p11*idur*.1) ; apply amp envelope modifier
ioff      =         (idur>.3 ? p11*.03*iratio : p11*idur*.1*iratio)
kamp      linen     iampfac, imode, idur, ioff    ; amp envelope
kvib      randi     kpit*.01, 5, .1               ; fundamental vibrato
kvib2     randi     kpit*.01, .5, .2              ; fundamental slow vibrato
kpit      =         kpit+kvib+kvib2
kforlin   line      iformq, idur, p13*iformq      ; formant alterator
iformod   =         iformq*.05
kforvib   randi     iformod, 7, .3                ; formant vibrato
kform     =         kforlin+kforvib-60            ; make formant pitch
asample   fof       kamp, kpit, kform, 0, kband, .005, .02, .007, 60, igen, 102, idur

; INITIAL WAVEFRONT CALCULATION

id        =         p4                            ; start distance
iang      =         p5                            ; start angle (full forward=0)
ix        =         cos((iang-90)/57.2958)*id*-1  ; start x coord
iy        =         sin((iang-90)/57.2958)*id*-1  ; start y coord;
irxr      table     0, 5                          ; right wall dist.
irxl      table     1, 5                          ; left wall dist.
iryf      table     2, 5                          ; front wall dist.
iryb      table     3, 5                          ; rear wall dist.
irefl     table     4, 5                          ; reflectivity (1=max)
idismod   =         1/id                          ; sets 1 foot speaker separation
idismod   =         (idismod>=1 ? .9999 : idismod) ; prevent pos. ampl.
asamp     =         idismod*asample               ; distance amp. calc.
ihzmod    table     idismod, 2, 1
ihzmod    =         (ihzmod*19700)+300
asamp     tone      asamp, ihzmod, 0              ; distance rolloff

; RIGHT PAN AND ITD DELAY CALCULATION

itempr    =         (iang>90 ? iang-270 : iang+90)*.5
ipanr     table     itempr/360, 3, 1, 0, 1        ; amp info right cos table
asampr    =         ipanr*asamp                   ; pan ampl. diff.
amainr    tone      asampr, 800, 0                ; unaffected by ITD
adelr     =         asampr-amainr                 ; affected by ITD
iitdr     table     (iang+90)/360, 3, 1, 0, 1
          if iitdr>-.036&&iitdr<.036 goto left
iitdr     =         abs(iitdr)*.00063
asigr     delay     adelr, iitdr                  ; stationary ITD
asampr    =         amainr+asigr                  ; recombine parts
left:

; LEFT PAN AND ITD CALCULATION

itempl    =         (iang<-90 ? iang+270 : iang-90)*.5
ipanl     table     itempl/360, 3, 1, 0, 1        ; amp info left
asampl    =         ipanl*asamp
amainl    tone      asampl, 800, 0
adell     =         asampl-amainl
iitdl     table     (iang+90)/360, 3, 1, 0, 1
          if iitdl>-.036&&iitdl<.036 goto enda
iitdl     =         abs(iitdl)*.00063
asigl     delay     adell, iitdl
asampl    =         amainl+asigl
enda:

; EARLY REFLECTION CALCULATION RIGHT WALL

ix1       =         2*irxr-ix
id1       =         sqrt(iy*iy+ix1*ix1)
iang1a    tablei    ix1/id1, 50, 1, 0, 0          ; arccos lookup
iang1b    =         (ix1=id1 ? 0 : iang1a*iy/abs(iy))
iang1     =         (iang1b<-90 ? iang1b+270 : iang1b-90)
idelay1   =         (id1-id)*.002066115
          if idelay1>.1||idelay1<.000022675 goto wall2
asamp1    delay     asample, idelay1
idismo1   =         1/id1                         ; sets 1 foot speaker separation
idismo1   =         (idismo1>=1 ? .9999 : idismo1) ; prevent pos. ampl.
asamp1    =         idismo1*asamp1*irefl          ; distance amp. calc.
ihzmod1   table     idismo1, 2, 1
ihzmod1   =         (ihzmod1*19700)+300
asamp1    tone      asamp1, ihzmod1, 0            ; distance rolloff

; RIGHT PAN AND ITD DELAY CALCULATION

itempr1   =         (iang1>90 ? iang1-270 : iang1+90)*.5
ipanr1    table     itempr1*.002777, 3, 1, 0, 1   ; amp info right cos table
asampr1   =         ipanr1*asamp1                 ; pan ampl. diff.
amainr1   tone      asampr1, 800, 0               ; unaffected by ITD
adelr1    =         asampr1-amainr1               ; affected by ITD
iitdr1    table     (iang1+90)/360, 3, 1, 0, 1
          if iitdr1>-.036&&iitdr1<.036 goto left1
iitdr1    =         abs(iitdr1)*.00063
asigr1    delay     adelr1, iitdr1                ; stationary ITD
asampr1   =         amainr1+asigr1                ; recombine parts
left1:

; LEFT PAN AND ITD CALCULATION

itempl1   =         (iang1<-90 ? iang1+270 : iang1-90)*.5
ipanl1    table     itempl1*.0027777, 3, 1, 0, 1  ; amp info left
asampl1   =         ipanl1*asamp1
amainl1   tone      asampl1, 800, 0
adell1    =         asampl1-amainl1
iitdl1    table     (iang1+90)/360, 3, 1, 0, 1
          if iitdl1>-.036&&iitdl1<.036 goto enda1
iitdl1    =         abs(iitdl1)*.00063
asigl1    delay     adell1, iitdl1
asampl1   =         amainl1+asigl1
enda1:
asampr    =         asampr+asampr1
asampl    =         asampl+asampl1
wall2:

; EARLY REFLECTION CALCULATION LEFT WALL

ix2       =         -(2*irxl+ix)
id2       =         sqrt(iy*iy+ix2*ix2)
iang2a    tablei    -ix2/id2, 50, 1, 0, 0         ; arccos lookup
iang2     =         (ix2=id2 ? 90 : 90-(iang2a*iy/abs(iy)))
idelay2   =         (id2-id)*.002066115
          if idelay2>.1||idelay2<.000022675 goto wall3
asamp2    delay     asample, idelay2
idismo2   =         1/id2                         ; sets 1 foot speaker separation
idismo2   =         (idismo2>=1 ? .9999 : idismo2) ; prevent pos. ampl.
asamp2    =         idismo2*asamp2*irefl          ; distance amp. calc.
ihzmod2   table     idismo2, 2, 1
ihzmod2   =         (ihzmod2*19700)+300
asamp2    tone      asamp2, ihzmod2, 0            ; distance rolloff

; RIGHT PAN AND ITD DELAY CALCULATION

itempr2   =         (iang2>90 ? iang2-270 : iang2+90)*.5
ipanr2    table     itempr2*.002777, 3, 1, 0, 1   ; amp info right cos table
asampr2   =         ipanr2*asamp2                 ; pan ampl. diff.
amainr2   tone      asampr2, 800, 0               ; unaffected by ITD
adelr2    =         asampr2-amainr2               ; affected by ITD
iitdr2    table     (iang2+90)/360, 3, 1, 0, 1
          if iitdr2>-.036&&iitdr2<.036 goto left2
iitdr2    =         abs(iitdr2)*.00063
asigr2    delay     adelr2, iitdr2                ; stationary ITD
asampr2   =         amainr2+asigr2                ; recombine parts
left2:

; LEFT PAN AND ITD CALCULATION

itempl2   =         (iang2<-90 ? iang2+270 : iang2-90)*.5
ipanl2    table     itempl2*.0027777, 3, 1, 0, 1  ; amp info left
asampl2   =         ipanl2*asamp2
amainl2   tone      asampl2, 800, 0
adell2    =         asampl2-amainl2
iitdl2    table     (iang2+90)/360, 3, 1, 0, 1
          if iitdl2>-.036&&iitdl2<.036 goto enda2
iitdl2    =         abs(iitdl2)*.00063
asigl2    delay     adell2, iitdl2
asampl2   =         amainl2+asigl2
enda2:
asampr    =         asampr+asampr2
asampl    =         asampl+asampl2
wall3:

; EARLY REFLECTION CALCULATION FRONT WALL

iy3       =         2*iryf-iy
id3       =         sqrt(iy3*iy3+ix*ix)
iang3a    tablei    iy3/id3, 50, 1, 0, 0          ; arccos lookup
iang3     =         (iy3=id3 ? 0 : -(iang3a*ix/abs(ix)))
idelay3   =         (id3-id)*.002066115
          if idelay3>.1||idelay3<.000022675 goto wall4
asamp3    delay     asample, idelay3
idismo3   =         1/id3                         ; sets 1 foot speaker separation
idismo3   =         (idismo3>=1 ? .9999 : idismo3) ; prevent pos. ampl.
asamp3    =         idismo3*asamp3*irefl          ; distance amp. calc.
ihzmod3   table     idismo3, 2, 1
ihzmod3   =         (ihzmod3*19700)+300
asamp3    tone      asamp3, ihzmod3, 0            ; distance rolloff

; RIGHT PAN AND ITD DELAY CALCULATION

itempr3   =         (iang3>90 ? iang3-270 : iang3+90)*.5
ipanr3    table     itempr3*.002777, 3, 1, 0, 1   ; amp info right cos table
asampr3   =         ipanr3*asamp3                 ; pan ampl. diff.
amainr3   tone      asampr3, 800, 0               ; unaffected by ITD
adelr3    =         asampr3-amainr3               ; affected by ITD
iitdr3    table     (iang3+90)/360, 3, 1, 0, 1
          if iitdr3>-.036&&iitdr3<.036 goto left3
iitdr3    =         abs(iitdr3)*.00063
asigr3    delay     adelr3, iitdr3                ; stationary ITD
asampr3   =         amainr3+asigr3                ; recombine parts
left3:

; LEFT PAN AND ITD CALCULATION

itempl3   =         (iang3<-90 ? iang3+270 : iang3-90)*.5
ipanl3    table     itempl3*.0027777, 3, 1, 0, 1  ; amp info left
asampl3   =         ipanl3*asamp3
amainl3   tone      asampl3, 800, 0
adell3    =         asampl3-amainl3
iitdl3    table     (iang3+90)/360, 3, 1, 0, 1
          if iitdl3>-.036&&iitdl3<.036 goto enda3
iitdl3    =         abs(iitdl3)*.00063
asigl3    delay     adell3, iitdl3
asampl3   =         amainl3+asigl3
enda3:
asampr    =         asampr+asampr3
asampl    =         asampl+asampl3
wall4:

; EARLY REFLECTION CALCULATION REAR WALL

iy4       =         -(2*iryb+iy)
id4       =         sqrt(iy4*iy4+ix*ix)
iang4a    tablei    -iy4/id4, 50, 1, 0, 0         ; arccos lookup
iang4b    =         (iy4=id4 ? 180 : iang4a*ix/abs(ix))
iang4     =         (iang4b>0 ? iang4b-180 : iang4b+180)
idelay4   =         (id4-id)*.002066115
          if idelay4>.1||idelay4<.000022675 goto wall5
asamp4    delay     asample, idelay4
idismo4   =         1/id4                         ; sets 1 foot speaker separation
idismo4   =         (idismo4>=1 ? .9999 : idismo4) ; prevent pos. ampl.
asamp4    =         idismo4*asamp4*irefl          ; distance amp. calc.
ihzmod4   table     idismo4, 2, 1
ihzmod4   =         (ihzmod4*19700)+300
asamp4    tone      asamp4, ihzmod4, 0            ; distance rolloff

; RIGHT PAN AND ITD DELAY CALCULATION

itempr4   =         (iang4>90 ? iang4-270 : iang4+90)*.5
ipanr4    table     itempr4*.002777, 3, 1, 0, 1   ; amp info right cos table
asampr4   =         ipanr4*asamp4                 ; pan ampl. diff.
amainr4   tone      asampr4, 800, 0               ; unaffected by ITD
adelr4    =         asampr4-amainr4               ; affected by ITD
iitdr4    table     (iang4+90)/360, 3, 1, 0, 1
          if iitdr4>-.036&&iitdr4<.036 goto left4
iitdr4    =         abs(iitdr4)*.00063
asigr4    delay     adelr4, iitdr4                ; stationary ITD
asampr4   =         amainr4+asigr4                ; recombine parts
left4:

; LEFT PAN AND ITD CALCULATION

itempl4   =         (iang4<-90 ? iang4+270 : iang4-90)*.5
ipanl4    table     itempl4*.0027777, 3, 1, 0, 1  ; amp info left
asampl4   =         ipanl4*asamp4
amainl4   tone      asampl4, 800, 0
adell4    =         asampl4-amainl4
iitdl4    table     (iang4+90)/360, 3, 1, 0, 1
          if iitdl4>-.036&&iitdl4<.036 goto enda4
iitdl4    =         abs(iitdl4)*.00063
asigl4    delay     adell4, iitdl4
asampl4   =         amainl4+asigl4
enda4:
asampr    =         asampr+asampr4
asampl    =         asampl+asampl4
wall5:
          outch     1, asampl, 2, asampr
          endin
</CsInstruments>
<CsScore>
f2   0  2049  6 0 2048 1                                                                 ; how much treble the air lets through
f3   0  4097  9 1 1 90                                                                   ; cosine wave
f5   0  8     -2 20 20 40 20 .7                                                          ; the four walls, and how much they reflect
f50  0  33    -2 90 88.21 86.42 84.62 82.82 81.01 79.19 77.37 75.52 73.67 71.79 69.89 67.98 66.03 64.06 62.05 60 57.91 55.77 53.58 51.32 48.99 46.57 44.05 41.41 38.62 35.66 32.46 28.96 25.01 20.36 14.36 0 ; arccosine
f101 0  8     -2 0 245 106 135 130 365 220 150                                           ; frequencies of the formants
f102 0  2049  9 .25 1 0                                                                  ; rise shape of the bursts
f111 0  16385 9 2 1 0 5 .2 0 7 .251 0 14 .05 0 18 .025 0
f112 0  16385 9 5 1 0 17 .355 0 23 .398 0
f113 0  8193  9 2 1 0 17 .1 0 22 .158 0
f114 0  16385 9 4 1 0 9 .251 0 18 .112 0
f115 0  8193  9 2 1 0 3 .501 0 7 .251 0
f116 0  8193  9 2 1 0 5 .251 0 10 .158 0
f117 0  16385 9 2 1 0 6 .251 0 15 .0355 0
f151 0  2049  5 .000001 2049 1
f152 0  2049  7 0 2049 1
f153 0  2049  8 0 2049 1
f154 0  2049  9 .25 1 0
f155 0  2049  3 0 1 0 4 0 9 0 2
f161 0  2049  9 .5 1 0
f162 0  2049  8 0 1024 1 1025 0
f163 0  2     -2 1 1

; ins  strt    dur   dist  angle  pch1   pch2  envl  form  amp   attk  ratio   fmove
i 1    0       60    25    60     200    202   12    5     .8    300   1       1
i 1    0       60    25    75     200    205   3     5     .8    300   1       1.2
i 1    0       60    25    45     200    196   3     5     .8    300   1       .85
i 1    20      50    25    60     100    100   13    5     .5    200   1       .5
i 1    45      60    15    -40    200    204   12    5     .8    300   1       1
i 1    45      60    15    -25    200    210   3     5     .8    300   1       1.2
i 1    45      60    15    -55    200    192   3     5     .8    300   1       .85
i 1    65      50    15    -40    100    100   13    5     .6    200   1       1.6
i 1    65      50    15    -5     100    100   13    5     .5    200   1       .5
i 1    90      75    5     0      200    203   11    5     .8    300   1       1
i 1    93      77    5     5      200    210   2     5     .8    300   1       .9
i 1    95      72    5     -5     200    190   2     5     .8    200   1       1.1
i 1    98      77    5     15     200    230   2     5     .8    200   1       1.2
i 1    101     74    5     -15    200    180   2     5     .8    200   1       .8
i 1    150     60    10    80     50     50    13    7     1     200   1       2
i 1    160     50    10    -80    50     50    13    7     1     200   1       .8
i 1    115     125   20    -45    3.125  3.3   13    3     1     100   1       2
i 1    115     125   20    45     6.25   8     11    3     1     100   1       .5
i 1    120     90    20    30     100    120   1     1     1     200   .001    1
i 1    120     90    20    15     100    120   2     1     1     200   .001    1.05
i 1    120     90    20    0      100    120   3     1     1     200   .001    .95
i 1    120     90    20    -15    100    120   4     1     1     200   .001    1.02
i 1    120     90    20    -30    100    120   5     1     1     200   .001    .98
i 1    150     90    5     -60    200    198   12    5     .6    300   1       1
i 1    153     87    5     -50    200    230   4     7     .6    300   1       1.3
i 1    155     85    5     -70    200    180   4     6     .6    300   1       .7
i 1    158     82    5     -40    200    240   4     1     .6    300   1       1.6
i 1    161     79    5     -80    200    175   4     2     .6    300   1       .8
i 1    180     60    10    60     75     77    1     7     1     300   1       .75
i 1    190     50    10    60     75     73.5  1     6     1     300   1       1.2
i 1    208     3     20    80     400    400   13    2     1.5   .1    100     2
i 1    210     3     20    80     400    400   13    2     1.5   .1    100     2
i 1    212     3     19    77     400    400   13    2     1.5   .1    100     2
i 1    214     3     18    74     400    400   13    2     1.5   .1    100     2
i 1    216     3     17    71     400    400   13    2     1.5   .1    100     2
i 1    218     3     16    68     400    400   13    2     1.5   .1    100     2
i 1    220     3     15    65     400    400   13    2     1.5   .1    100     2
i 1    222     3     14    62     400    400   13    2     1.5   .1    100     2
i 1    224     3     13    59     400    400   13    2     1.5   .1    100     2
i 1    226     3     12    56     400    400   13    2     1.5   .1    100     2
i 1    208     .5    20    80     800    400   1     7     1.5   1     1       1
i 1    210     .5    20    80     800    400   1     7     1.5   1     1       1
i 1    212     .5    19    77     800    400   1     7     1.5   1     1       1
i 1    214     .5    18    74     800    400   1     7     1.5   1     1       1
i 1    216     .5    17    71     800    400   1     7     1.5   1     1       1
i 1    218     .5    16    68     800    400   1     7     1.5   1     1       1
i 1    220     .5    15    65     800    400   1     7     1.5   1     1       1
i 1    222     .5    14    62     800    400   1     7     1.5   1     1       1
i 1    224     .5    13    59     800    400   1     7     1.5   1     1       1
i 1    226     .5    12    56     800    400   1     7     1.5   1     1       1
i 1    230     60    5     0      85     90    5     1     1     300   0       1.1
i 1    230     60    5     3      85     91    5     1     1     300   0       1.15
i 1    230     60    5     6      85     92    5     1     1     300   0       1.2
i 1    230     60    5     9      85     93    5     1     1     300   0       1.25
i 1    240     80    .5    90     2.656  2.7   11    6     .05   1     1       .75
i 1    240     80    .5    -90    2.656  2.8   11    6     .05   1     1       .75
i 1    250     40    5     -30    42.5   44    1     1     1     200   1       .9
i 1    255     35    5     -35    42.5   44    1     1     1     200   1       .9
i 1    260     30    5     -40    42.5   44    1     1     1     200   1       .9
i 1    280     60    20    -45    85     80    2     7     1     100   1       .8
i 1    280     1     30    20     800    400   1     3     1     0     1       2
i 1    283     1     30    -20    800    400   1     3     1     0     1       2
i 1    285     1     30    20     800    400   1     3     1     0     1       2
i 1    288     1     30    -20    800    400   1     3     1     0     1       2
i 1    291     1     30    20     800    400   1     3     1     0     1       2
i 1    295     1     30    -20    800    400   1     3     1     0     1       2
i 1    290     2     30    20     800    200   1     3     .7    0     1       2.2
i 1    297     4     30    -20    800    100   1     3     .5    0     1       2.5
i 1    305     30    30    20     800    40    1     3     .3    .001  100000  3
i 1    335     155   30    45     40     39    12    3     1     100   10      1
i 1    335     155   30    -45    40     41    12    3     1     100   10      1
i 1    355     100   30    0      38     37.5  12    3     1     100   0       1.1
i 1    360     96    30    -20    38     38.5  12    3     1     100   0       .9
i 1    365     92    30    20     38     37    2     3     1     100   0       1.1
i 1    370     88    30    -40    38     39    2     3     1     100   0       .9
i 1    375     84    30    40     38     36.5  2     3     1     100   0       .9
i 1    380     80    25    -45    38     39.5  2     3     1     100   0       1.1
i 1    385     76    25    45     38     36    2     3     1     100   0       .9
i 1    390     72    20    -45    38     39    2     3     1     100   0.05    1.1
i 1    395     68    20    45     38     39.5  2     3     1     100   0.05    .9
i 1    400     64    15    45     38     37    2     3     1     100   0.05    1.1
i 1    405     62    15    -45    38     38.5  2     3     1     100   0.05    .9
i 1    410     60    10    45     38     36.5  2     3     1     200   0.5     .9
i 1    415     58    5     -20    38     37    2     3     1     200   1       1.1
i 1    420     56    5     20     38     36    2     3     1     200   2       1.1
i 1    425     54    5     0      38     38    2     3     1     200   3       1
i 1    467     12    20    85     200    200   13    5     1     50    1       1.2
i 1    472     12    20    85     210    210   13    5     1     50    1       1.2
i 1    477     10    20    85     220    220   13    5     1     50    1       1.2
i 1    482     5     20    85     230    230   13    5     1     20    1       1.2
i 1    484     5     20    85     240    240   13    5     1     20    1       1.2
i 1    486     5     20    85     250    250   13    5     1     20    1       1.2
i 1    487     3     20    85     260    260   13    5     1     10    1       1.2
i 1    488     3     20    85     270    270   13    5     1     10    1       1.2
i 1    489     3     20    85     280    280   13    5     1     10    1       1.2
i 1    489.5   3     20    85     290    290   13    5     1     10    1       1.2
i 1    490     7     20    85     300    300   13    5     1     10    1       1.2
i 1    487     12    20    65     200    200   13    5     1     50    1       1.2
i 1    492     12    20    65     210    210   13    5     1     50    1       1.2
i 1    497     10    20    65     220    220   13    5     1     50    1       1.2
i 1    502     5     20    65     230    230   13    5     1     20    1       1.2
i 1    504     5     20    65     240    240   13    5     1     20    1       1.2
i 1    506     5     20    65     250    250   13    5     1     20    1       1.2
i 1    507     3     20    65     260    260   13    5     1     10    1       1.2
i 1    508     3     20    65     270    270   13    5     1     10    1       1.2
i 1    509     3     20    65     280    280   13    5     1     10    1       1.2
i 1    509.5   3     20    65     290    290   13    5     1     10    1       1.2
i 1    510     7     20    65     300    300   13    5     1     10    1       1.2
i 1    502     12    23    45     200    200   13    5     .9    50    1       1.2
i 1    507     12    23    45     210    210   13    5     .9    50    1       1.2
i 1    512     10    23    45     220    220   13    5     .9    50    1       1.2
i 1    517     5     23    45     230    230   13    5     .9    20    1       1.2
i 1    519     5     23    45     240    240   13    5     .9    20    1       1.2
i 1    521     5     23    45     250    250   13    5     .9    20    1       1.2
i 1    522     3     23    45     260    260   13    5     .9    10    1       1.2
i 1    523     3     23    45     270    270   13    5     .9    10    1       1.2
i 1    524     3     23    45     280    280   13    5     .9    10    1       1.2
i 1    524.5   3     23    45     290    290   13    5     .9    10    1       1.2
i 1    525     7     23    45     300    300   13    5     .9    10    1       1.2
i 1    512     10    26    25     200    200   13    5     .8    50    1       1.2
i 1    517     10    26    25     210    210   13    5     .8    50    1       1.2
i 1    522     10    26    25     220    220   13    5     .8    50    1       1.2
i 1    527     5     26    25     230    230   13    5     .8    20    1       1.2
i 1    529     5     26    25     240    240   13    5     .8    20    1       1.2
i 1    531     5     26    25     250    250   13    5     .8    20    1       1.2
i 1    532     3     26    25     260    260   13    5     .8    10    1       1.2
i 1    533     3     26    25     270    270   13    5     .8    10    1       1.2
i 1    534     3     26    25     280    280   13    5     .8    10    1       1.2
i 1    534.5   3     26    25     290    290   13    5     .8    10    1       1.2
i 1    535     7     26    25     300    300   13    5     .8    10    1       1.2
i 1    517     10    29    5      200    200   13    5     .7    50    1       1.2
i 1    522     10    29    5      210    210   13    5     .7    50    1       1.2
i 1    527     10    29    5      220    220   13    5     .7    50    1       1.2
i 1    532     5     29    5      230    230   13    5     .7    20    1       1.2
i 1    534     5     29    5      240    240   13    5     .7    20    1       1.2
i 1    536     5     29    5      250    250   13    5     .7    20    1       1.2
i 1    537     3     29    5      260    260   13    5     .7    10    1       1.2
i 1    538     3     29    5      270    270   13    5     .7    10    1       1.2
i 1    539     3     29    5      280    280   13    5     .7    10    1       1.2
i 1    539.5   3     29    5      290    290   13    5     .7    10    1       1.2
i 1    540     7     29    5      300    300   13    5     .7    10    1       1.2
i 1    527     10    32    -5     200    200   13    5     .6    50    1       1.2
i 1    532     10    32    -5     210    210   13    5     .6    50    1       1.2
i 1    537     10    32    -5     220    220   13    5     .6    50    1       1.2
i 1    542     5     32    -5     230    230   13    5     .6    20    1       1.2
i 1    544     5     32    -5     240    240   13    5     .6    20    1       1.2
i 1    546     5     32    -5     250    250   13    5     .6    20    1       1.2
i 1    547     3     32    -5     260    260   13    5     .6    10    1       1.2
i 1    548     3     32    -5     270    270   13    5     .6    10    1       1.2
i 1    549     3     32    -5     280    280   13    5     .6    10    1       1.2
i 1    549.5   3     32    -5     290    290   13    5     .6    10    1       1.2
i 1    550     7     32    -5     300    300   13    5     .6    10    1       1.2
i 1    537     10    35    -25    200    200   13    5     .5    50    1       1.2
i 1    542     10    35    -25    210    210   13    5     .5    50    1       1.2
i 1    547     10    35    -25    220    220   13    5     .5    50    1       1.2
i 1    552     5     35    -25    230    230   13    5     .5    20    1       1.2
i 1    554     5     35    -25    240    240   13    5     .5    20    1       1.2
i 1    556     5     35    -25    250    250   13    5     .5    20    1       1.2
i 1    557     3     35    -25    260    260   13    5     .5    10    1       1.2
i 1    558     3     35    -25    270    270   13    5     .5    10    1       1.2
i 1    559     3     35    -25    280    280   13    5     .5    10    1       1.2
i 1    559.5   3     35    -25    290    290   13    5     .5    10    1       1.2
i 1    560     7     35    -25    300    300   13    5     .5    10    1       1.2
i 1    547     10    38    -45    200    200   13    5     .3    50    1       1.2
i 1    552     10    38    -45    210    210   13    5     .3    50    1       1.2
i 1    557     10    38    -45    220    220   13    5     .3    50    1       1.2
i 1    562     5     38    -45    230    230   13    5     .3    20    1       1.2
i 1    564     5     38    -45    240    240   13    5     .3    20    1       1.2
i 1    566     5     38    -45    250    250   13    5     .3    20    1       1.2
i 1    567     3     38    -45    260    260   13    5     .3    10    1       1.2
i 1    568     3     38    -45    270    270   13    5     .3    10    1       1.2
i 1    569     3     38    -45    280    280   13    5     .3    10    1       1.2
i 1    569.5   3     38    -45    290    290   13    5     .3    10    1       1.2
i 1    570     7     38    -45    300    300   13    5     .3    10    1       1.2
i 1    557     10    40    -65    200    200   13    5     .2    50    1       1.2
i 1    562     10    40    -65    210    210   13    5     .2    50    1       1.2
i 1    567     10    40    -65    220    220   13    5     .2    50    1       1.2
i 1    572     5     40    -65    230    230   13    5     .2    20    1       1.2
i 1    574     5     40    -65    240    240   13    5     .2    20    1       1.2
i 1    576     5     40    -65    250    250   13    5     .2    20    1       1.2
i 1    577     3     40    -65    260    260   13    5     .2    10    1       1.2
i 1    578     3     40    -65    270    270   13    5     .2    10    1       1.2
i 1    579     3     40    -65    280    280   13    5     .2    10    1       1.2
i 1    579.5   3     40    -65    290    290   13    5     .2    10    1       1.2
i 1    580     10    40    -65    300    300   13    5     .1    10    1       1.2
i 1    567     10    40    -85    200    200   13    5     .1    50    1       1.2
i 1    572     10    40    -85    210    210   13    5     .1    50    1       1.2
i 1    577     10    40    -85    220    220   13    5     .1    50    1       1.2
i 1    582     5     40    -85    230    230   13    5     .1    20    1       1.2
i 1    584     5     40    -85    240    240   13    5     .1    20    1       1.2
i 1    586     5     40    -85    250    250   13    5     .1    20    1       1.2
i 1    587     3     40    -85    260    260   13    5     .1    10    1       1.2
i 1    588     3     40    -85    270    270   13    5     .1    10    1       1.2
i 1    589     3     40    -85    280    280   13    5     .1    10    1       1.2
i 1    589.5   3     40    -85    290    290   13    5     .1    10    1       1.2
i 1    590     10    40    -85    300    300   13    5     .05   10    1       1.2
i 1    577     10    40    -85    200    200   13    5     .04   50    1       1.2
i 1    582     10    40    -85    210    210   13    5     .04   50    1       1.2
i 1    587     10    40    -85    220    220   13    5     .04   50    1       1.2
i 1    592     5     40    -85    230    230   13    5     .04   20    1       1.2
i 1    594     5     40    -85    240    240   13    5     .04   20    1       1.2
i 1    596     5     40    -85    250    250   13    5     .04   20    1       1.2
i 1    597     3     40    -85    260    260   13    5     .04   10    1       1.2
i 1    598     3     40    -85    270    270   13    5     .04   10    1       1.2
i 1    599     3     40    -85    280    280   13    5     .04   10    1       1.2
i 1    599.5   3     40    -85    290    290   13    5     .04   10    1       1.2
i 1    600     10    40    -85    300    300   13    5     .04   10    1       1.2
i 1    587     10    40    -85    200    200   13    5     .025  50    1       1.2
i 1    592     10    40    -85    210    210   13    5     .025  50    1       1.2
i 1    597     10    40    -85    220    220   13    5     .025  50    1       1.2
i 1    602     5     40    -85    230    230   13    5     .025  20    1       1.2
i 1    604     5     40    -85    240    240   13    5     .025  20    1       1.2
i 1    606     5     40    -85    250    250   13    5     .025  20    1       1.2
i 1    607     3     40    -85    260    260   13    5     .025  10    1       1.2
i 1    608     3     40    -85    270    270   13    5     .025  10    1       1.2
i 1    609     3     40    -85    280    280   13    5     .025  10    1       1.2
i 1    609.5   3     40    -85    290    290   13    5     .025  10    1       1.2
i 1    610     10    40    -85    300    300   13    5     .025  10    1       1.2
i 1    457     5     30    45     40     39    12    3     1     0     0       1
i 1    457     5     30    -45    40     41    12    3     1     0     0       1
i 1    457.01  4.99  30    0      38     37.5  12    3     1     0     0       1.1
i 1    457.01  4.99  30    -20    38     38.5  12    3     1     0     0       .9
i 1    457.02  4.98  30    20     38     37    2     3     1     0     0       1.1
i 1    457.02  4.98  30    -40    38     39    2     3     1     0     0       .9
i 1    457.03  4.97  30    40     38     36.5  2     3     1     0     0       .9
i 1    457.03  4.97  25    -45    38     39.5  2     3     1     0     0       1.1
i 1    457.04  4.96  25    45     38     36    2     3     1     0     0       .9
i 1    457.04  4.96  20    -45    38     39    2     3     1     0     0       1.1
i 1    457.05  4.95  20    45     38     39.5  2     3     1     0     0       .9
i 1    457.05  4.95  15    45     38     37    2     3     1     0     0       1.1
i 1    457.06  4.94  15    -45    38     38.5  2     3     1     0     0       .9
i 1    457.06  4.94  10    45     38     36.5  2     3     1     0     0       .9
i 1    457.07  4.93  5     -20    38     37    2     3     1     0     0       1.1
i 1    457.07  4.93  5     20     38     36    2     3     1     0     0       1.1
i 1    457.08  4.92  5     0      38     38    2     3     1     0     0       1
i 1    464     1     30    45     40     39    12    3     .9    0     0       1
i 1    464     1     30    -45    40     41    12    3     .9    0     0       1
i 1    464.01  .99   30    0      38     37.5  12    3     .9    0     0       1.1
i 1    464.01  .99   30    -20    38     38.5  12    3     .9    0     0       .9
i 1    464.02  .98   30    20     38     37    2     3     .9    0     0       1.1
i 1    464.02  .98   30    -40    38     39    2     3     .9    0     0       .9
i 1    464.03  .97   30    40     38     36.5  2     3     .9    0     0       .9
i 1    464.03  .97   25    -45    38     39.5  2     3     .9    0     0       1.1
i 1    464.04  .96   25    45     38     36    2     3     .9    0     0       .9
i 1    464.04  .96   20    -45    38     39    2     3     .9    0     0       1.1
i 1    464.05  .95   20    45     38     39.5  2     3     .9    0     0       .9
i 1    464.05  .95   15    45     38     37    2     3     .9    0     0       1.1
i 1    464.06  .94   15    -45    38     38.5  2     3     .9    0     0       .9
i 1    464.06  .94   10    45     38     36.5  2     3     .9    0     0       .9
i 1    464.07  .93   5     -20    38     37    2     3     .9    0     0       1.1
i 1    464.07  .93   5     20     38     36    2     3     .9    0     0       1.1
i 1    464.08  .92   5     0      38     38    2     3     .9    0     0       1
i 1    466     1     30    45     40     39    12    3     .8    0     0       1
i 1    466     1     30    -45    40     41    12    3     .8    0     0       1
i 1    466.01  .99   30    0      38     37.5  12    3     .8    0     0       1.1
i 1    466.01  .99   30    -20    38     38.5  12    3     .8    0     0       .9
i 1    466.02  .98   30    20     38     37    2     3     .8    0     0       1.1
i 1    466.02  .98   30    -40    38     39    2     3     .8    0     0       .9
i 1    466.03  .97   30    40     38     36.5  2     3     .8    0     0       .9
i 1    466.03  .97   25    -45    38     39.5  2     3     .8    0     0       1.1
i 1    466.04  .96   25    45     38     36    2     3     .8    0     0       .9
i 1    466.04  .96   20    -45    38     39    2     3     .8    0     0       1.1
i 1    466.05  .95   20    45     38     39.5  2     3     .8    0     0       .9
i 1    466.05  .95   15    45     38     37    2     3     .8    0     0       1.1
i 1    466.06  .94   15    -45    38     38.5  2     3     .8    0     0       .9
i 1    466.06  .94   10    45     38     36.5  2     3     .8    0     0       .9
i 1    466.07  .93   5     -20    38     37    2     3     .8    0     0       1.1
i 1    466.07  .93   5     20     38     36    2     3     .8    0     0       1.1
i 1    466.08  .92   5     0      38     38    2     3     .8    0     0       1
i 1    467.5   .5    30    45     40     39    12    3     .7    0     0       1
i 1    467.5   .5    30    -45    40     41    12    3     .7    0     0       1
i 1    467.51  .49   30    0      38     37.5  12    3     .7    0     0       1.1
i 1    467.51  .49   30    -20    38     38.5  12    3     .7    0     0       .9
i 1    467.52  .48   30    20     38     37    2     3     .7    0     0       1.1
i 1    467.52  .48   30    -40    38     39    2     3     .7    0     0       .9
i 1    467.53  .47   30    40     38     36.5  2     3     .7    0     0       .9
i 1    467.53  .47   25    -45    38     39.5  2     3     .7    0     0       1.1
i 1    467.54  .46   25    45     38     36    2     3     .7    0     0       .9
i 1    467.54  .46   20    -45    38     39    2     3     .7    0     0       1.1
i 1    467.55  .45   20    45     38     39.5  2     3     .7    0     0       .9
i 1    467.55  .45   15    45     38     37    2     3     .7    0     0       1.1
i 1    467.56  .44   15    -45    38     38.5  2     3     .7    0     0       .9
i 1    467.56  .44   10    45     38     36.5  2     3     .7    0     0       .9
i 1    467.57  .43   5     -20    38     37    2     3     .7    0     0       1.1
i 1    467.57  .43   5     20     38     36    2     3     .7    0     0       1.1
i 1    467.58  .42   5     0      38     38    2     3     .7    0     0       1
i 1    468.5   1     30    45     40     39    12    3     .6    0     0       1
i 1    468.5   1     30    -45    40     41    12    3     .6    0     0       1
i 1    468.51  .99   30    0      38     37.5  12    3     .6    0     0       1.1
i 1    468.51  .99   30    -20    38     38.5  12    3     .6    0     0       .9
i 1    468.52  .98   30    20     38     37    2     3     .6    0     0       1.1
i 1    468.52  .98   30    -40    38     39    2     3     .6    0     0       .9
i 1    468.53  .97   30    40     38     36.5  2     3     .6    0     0       .9
i 1    468.53  .97   25    -45    38     39.5  2     3     .6    0     0       1.1
i 1    468.54  .96   25    45     38     36    2     3     .6    0     0       .9
i 1    468.54  .96   20    -45    38     39    2     3     .6    0     0       1.1
i 1    468.55  .95   20    45     38     39.5  2     3     .6    0     0       .9
i 1    468.55  .95   15    45     38     37    2     3     .6    0     0       1.1
i 1    468.56  .94   15    -45    38     38.5  2     3     .6    0     0       .9
i 1    468.56  .94   10    45     38     36.5  2     3     .6    0     0       .9
i 1    468.57  .93   5     -20    38     37    2     3     .6    0     0       1.1
i 1    468.57  .93   5     20     38     36    2     3     .6    0     0       1.1
i 1    468.58  .92   5     0      38     38    2     3     .6    0     0       1
i 1    470     .3    30    45     40     39    12    3     .5    0     0       1
i 1    470     .3    30    -45    40     41    12    3     .5    0     0       1
i 1    470.01  .29   30    0      38     37.5  12    3     .5    0     0       1.1
i 1    470.01  .29   30    -20    38     38.5  12    3     .5    0     0       .9
i 1    470.02  .28   30    20     38     37    2     3     .5    0     0       1.1
i 1    470.02  .28   30    -40    38     39    2     3     .5    0     0       .9
i 1    470.03  .27   30    40     38     36.5  2     3     .5    0     0       .9
i 1    470.03  .27   25    -45    38     39.5  2     3     .5    0     0       1.1
i 1    470.04  .26   25    45     38     36    2     3     .5    0     0       .9
i 1    470.04  .26   20    -45    38     39    2     3     .5    0     0       1.1
i 1    470.05  .25   20    45     38     39.5  2     3     .5    0     0       .9
i 1    470.05  .25   15    45     38     37    2     3     .5    0     0       1.1
i 1    470.06  .24   15    -45    38     38.5  2     3     .5    0     0       .9
i 1    470.06  .24   10    45     38     36.5  2     3     .5    0     0       .9
i 1    470.07  .23   5     -20    38     37    2     3     .5    0     0       1.1
i 1    470.07  .23   5     20     38     36    2     3     .5    0     0       1.1
i 1    470.08  .22   5     0      38     38    2     3     .5    0     0       1
i 1    470.3   .3    30    45     40     39    12    3     .4    0     0       1
i 1    470.3   .3    30    -45    40     41    12    3     .4    0     0       1
i 1    470.31  .29   30    0      38     37.5  12    3     .4    0     0       1.1
i 1    470.31  .29   30    -20    38     38.5  12    3     .4    0     0       .9
i 1    470.32  .28   30    20     38     37    2     3     .4    0     0       1.1
i 1    470.32  .28   30    -40    38     39    2     3     .4    0     0       .9
i 1    470.33  .27   30    40     38     36.5  2     3     .4    0     0       .9
i 1    470.33  .27   25    -45    38     39.5  2     3     .4    0     0       1.1
i 1    470.34  .26   25    45     38     36    2     3     .4    0     0       .9
i 1    470.34  .26   20    -45    38     39    2     3     .4    0     0       1.1
i 1    470.35  .25   20    45     38     39.5  2     3     .4    0     0       .9
i 1    470.35  .25   15    45     38     37    2     3     .4    0     0       1.1
i 1    470.36  .24   15    -45    38     38.5  2     3     .4    0     0       .9
i 1    470.36  .24   10    45     38     36.5  2     3     .4    0     0       .9
i 1    470.37  .23   5     -20    38     37    2     3     .4    0     0       1.1
i 1    470.37  .23   5     20     38     36    2     3     .4    0     0       1.1
i 1    470.38  .22   5     0      38     38    2     3     .4    0     0       1
i 1    470.6   .3    30    45     40     39    12    3     .3    0     0       1
i 1    470.6   .3    30    -45    40     41    12    3     .3    0     0       1
i 1    470.61  .29   30    0      38     37.5  12    3     .3    0     0       1.1
i 1    470.61  .29   30    -20    38     38.5  12    3     .3    0     0       .9
i 1    470.62  .28   30    20     38     37    2     3     .3    0     0       1.1
i 1    470.62  .28   30    -40    38     39    2     3     .3    0     0       .9
i 1    470.63  .27   30    40     38     36.5  2     3     .3    0     0       .9
i 1    470.63  .27   25    -45    38     39.5  2     3     .3    0     0       1.1
i 1    470.64  .26   25    45     38     36    2     3     .3    0     0       .9
i 1    470.64  .26   20    -45    38     39    2     3     .3    0     0       1.1
i 1    470.65  .25   20    45     38     39.5  2     3     .3    0     0       .9
i 1    470.65  .25   15    45     38     37    2     3     .3    0     0       1.1
i 1    470.66  .24   15    -45    38     38.5  2     3     .3    0     0       .9
i 1    470.66  .24   10    45     38     36.5  2     3     .3    0     0       .9
i 1    470.67  .23   5     -20    38     37    2     3     .3    0     0       1.1
i 1    470.67  .23   5     20     38     36    2     3     .3    0     0       1.1
i 1    470.68  .22   5     0      38     38    2     3     .3    0     0       1
i 1    471.1   .3    30    45     40     39    12    3     .25   0     0       1
i 1    471.1   .3    30    -45    40     41    12    3     .25   0     0       1
i 1    471.11  .29   30    0      38     37.5  12    3     .25   0     0       1.1
i 1    471.11  .29   30    -20    38     38.5  12    3     .25   0     0       .9
i 1    471.12  .28   30    20     38     37    2     3     .25   0     0       1.1
i 1    471.12  .28   30    -40    38     39    2     3     .25   0     0       .9
i 1    471.13  .27   30    40     38     36.5  2     3     .25   0     0       .9
i 1    471.13  .27   25    -45    38     39.5  2     3     .25   0     0       1.1
i 1    471.14  .26   25    45     38     36    2     3     .25   0     0       .9
i 1    471.14  .26   20    -45    38     39    2     3     .25   0     0       1.1
i 1    471.15  .25   20    45     38     39.5  2     3     .25   0     0       .9
i 1    471.15  .25   15    45     38     37    2     3     .25   0     0       1.1
i 1    471.16  .24   15    -45    38     38.5  2     3     .25   0     0       .9
i 1    471.16  .24   10    45     38     36.5  2     3     .25   0     0       .9
i 1    471.17  .23   5     -20    38     37    2     3     .25   0     0       1.1
i 1    471.17  .23   5     20     38     36    2     3     .25   0     0       1.1
i 1    471.18  .22   5     0      38     38    2     3     .25   0     0       1
i 1    471.6   .3    30    45     40     39    12    3     .23   0     0       1
i 1    471.6   .3    30    -45    40     41    12    3     .23   0     0       1
i 1    471.61  .29   30    0      38     37.5  12    3     .23   0     0       1.1
i 1    471.61  .29   30    -20    38     38.5  12    3     .23   0     0       .9
i 1    471.62  .28   30    20     38     37    2     3     .23   0     0       1.1
i 1    471.62  .28   30    -40    38     39    2     3     .23   0     0       .9
i 1    471.63  .27   30    40     38     36.5  2     3     .23   0     0       .9
i 1    471.63  .27   25    -45    38     39.5  2     3     .23   0     0       1.1
i 1    471.64  .26   25    45     38     36    2     3     .23   0     0       .9
i 1    471.64  .26   20    -45    38     39    2     3     .23   0     0       1.1
i 1    471.65  .25   20    45     38     39.5  2     3     .23   0     0       .9
i 1    471.65  .25   15    45     38     37    2     3     .23   0     0       1.1
i 1    471.66  .24   15    -45    38     38.5  2     3     .23   0     0       .9
i 1    471.66  .24   10    45     38     36.5  2     3     .23   0     0       .9
i 1    471.67  .23   5     -20    38     37    2     3     .23   0     0       1.1
i 1    471.67  .23   5     20     38     36    2     3     .23   0     0       1.1
i 1    471.68  .22   5     0      38     38    2     3     .23   0     0       1
i 1    472.1   .3    30    45     40     39    12    3     .2    0     0       1
i 1    472.1   .3    30    -45    40     41    12    3     .2    0     0       1
i 1    472.11  .29   30    0      38     37.5  12    3     .2    0     0       1.1
i 1    472.11  .29   30    -20    38     38.5  12    3     .2    0     0       .9
i 1    472.12  .28   30    20     38     37    2     3     .2    0     0       1.1
i 1    472.12  .28   30    -40    38     39    2     3     .2    0     0       .9
i 1    472.13  .27   30    40     38     36.5  2     3     .2    0     0       .9
i 1    472.13  .27   25    -45    38     39.5  2     3     .2    0     0       1.1
i 1    472.14  .26   25    45     38     36    2     3     .2    0     0       .9
i 1    472.14  .26   20    -45    38     39    2     3     .2    0     0       1.1
i 1    472.15  .25   20    45     38     39.5  2     3     .2    0     0       .9
i 1    472.15  .25   15    45     38     37    2     3     .2    0     0       1.1
i 1    472.16  .24   15    -45    38     38.5  2     3     .2    0     0       .9
i 1    472.16  .24   10    45     38     36.5  2     3     .2    0     0       .9
i 1    472.17  .23   5     -20    38     37    2     3     .2    0     0       1.1
i 1    472.17  .23   5     20     38     36    2     3     .2    0     0       1.1
i 1    472.18  .22   5     0      38     38    2     3     .2    0     0       1
i 1    472.6   .3    30    45     40     39    12    3     .17   0     0       1
i 1    472.6   .3    30    -45    40     41    12    3     .17   0     0       1
i 1    472.61  .29   30    0      38     37.5  12    3     .17   0     0       1.1
i 1    472.61  .29   30    -20    38     38.5  12    3     .17   0     0       .9
i 1    472.62  .28   30    20     38     37    2     3     .17   0     0       1.1
i 1    472.62  .28   30    -40    38     39    2     3     .17   0     0       .9
i 1    472.63  .27   30    40     38     36.5  2     3     .17   0     0       .9
i 1    472.63  .27   25    -45    38     39.5  2     3     .17   0     0       1.1
i 1    472.64  .26   25    45     38     36    2     3     .17   0     0       .9
i 1    472.64  .26   20    -45    38     39    2     3     .17   0     0       1.1
i 1    472.65  .25   20    45     38     39.5  2     3     .17   0     0       .9
i 1    472.65  .25   15    45     38     37    2     3     .17   0     0       1.1
i 1    472.66  .24   15    -45    38     38.5  2     3     .17   0     0       .9
i 1    472.66  .24   10    45     38     36.5  2     3     .17   0     0       .9
i 1    472.67  .23   5     -20    38     37    2     3     .17   0     0       1.1
i 1    472.67  .23   5     20     38     36    2     3     .17   0     0       1.1
i 1    472.68  .22   5     0      38     38    2     3     .17   0     0       1
i 1    473.1   .3    30    45     40     39    12    3     .14   0     0       1
i 1    473.1   .3    30    -45    40     41    12    3     .14   0     0       1
i 1    473.11  .29   30    0      38     37.5  12    3     .14   0     0       1.1
i 1    473.11  .29   30    -20    38     38.5  12    3     .14   0     0       .9
i 1    473.12  .28   30    20     38     37    2     3     .14   0     0       1.1
i 1    473.12  .28   30    -40    38     39    2     3     .14   0     0       .9
i 1    473.13  .27   30    40     38     36.5  2     3     .14   0     0       .9
i 1    473.13  .27   25    -45    38     39.5  2     3     .14   0     0       1.1
i 1    473.14  .26   25    45     38     36    2     3     .14   0     0       .9
i 1    473.14  .26   20    -45    38     39    2     3     .14   0     0       1.1
i 1    473.15  .25   20    45     38     39.5  2     3     .14   0     0       .9
i 1    473.15  .25   15    45     38     37    2     3     .14   0     0       1.1
i 1    473.16  .24   15    -45    38     38.5  2     3     .14   0     0       .9
i 1    473.16  .24   10    45     38     36.5  2     3     .14   0     0       .9
i 1    473.17  .23   5     -20    38     37    2     3     .14   0     0       1.1
i 1    473.17  .23   5     20     38     36    2     3     .14   0     0       1.1
i 1    473.18  .22   5     0      38     38    2     3     .14   0     0       1
i 1    473.6   .3    30    45     40     39    12    3     .11   0     0       1
i 1    473.6   .3    30    -45    40     41    12    3     .11   0     0       1
i 1    473.61  .29   30    0      38     37.5  12    3     .11   0     0       1.1
i 1    473.61  .29   30    -20    38     38.5  12    3     .11   0     0       .9
i 1    473.62  .28   30    20     38     37    2     3     .11   0     0       1.1
i 1    473.62  .28   30    -40    38     39    2     3     .11   0     0       .9
i 1    473.63  .27   30    40     38     36.5  2     3     .11   0     0       .9
i 1    473.63  .27   25    -45    38     39.5  2     3     .11   0     0       1.1
i 1    473.64  .26   25    45     38     36    2     3     .11   0     0       .9
i 1    473.64  .26   20    -45    38     39    2     3     .11   0     0       1.1
i 1    473.65  .25   20    45     38     39.5  2     3     .11   0     0       .9
i 1    473.65  .25   15    45     38     37    2     3     .11   0     0       1.1
i 1    473.66  .24   15    -45    38     38.5  2     3     .11   0     0       .9
i 1    473.66  .24   10    45     38     36.5  2     3     .11   0     0       .9
i 1    473.67  .23   5     -20    38     37    2     3     .11   0     0       1.1
i 1    473.67  .23   5     20     38     36    2     3     .11   0     0       1.1
i 1    473.68  .22   5     0      38     38    2     3     .11   0     0       1
i 1    474.1   .3    30    45     40     39    12    3     .08   0     0       1
i 1    474.1   .3    30    -45    40     41    12    3     .08   0     0       1
i 1    474.11  .29   30    0      38     37.5  12    3     .08   0     0       1.1
i 1    474.11  .29   30    -20    38     38.5  12    3     .08   0     0       .9
i 1    474.12  .28   30    20     38     37    2     3     .08   0     0       1.1
i 1    474.12  .28   30    -40    38     39    2     3     .08   0     0       .9
i 1    474.13  .27   30    40     38     36.5  2     3     .08   0     0       .9
i 1    474.13  .27   25    -45    38     39.5  2     3     .08   0     0       1.1
i 1    474.14  .26   25    45     38     36    2     3     .08   0     0       .9
i 1    474.14  .26   20    -45    38     39    2     3     .08   0     0       1.1
i 1    474.15  .25   20    45     38     39.5  2     3     .08   0     0       .9
i 1    474.15  .25   15    45     38     37    2     3     .08   0     0       1.1
i 1    474.16  .24   15    -45    38     38.5  2     3     .08   0     0       .9
i 1    474.16  .24   10    45     38     36.5  2     3     .08   0     0       .9
i 1    474.17  .23   5     -20    38     37    2     3     .08   0     0       1.1
i 1    474.17  .23   5     20     38     36    2     3     .08   0     0       1.1
i 1    474.18  .22   5     0      38     38    2     3     .08   0     0       1
i 1    474.6   .3    30    45     40     39    12    3     .05   0     0       1
i 1    474.6   .3    30    -45    40     41    12    3     .05   0     0       1
i 1    474.61  .29   30    0      38     37.5  12    3     .05   0     0       1.1
i 1    474.61  .29   30    -20    38     38.5  12    3     .05   0     0       .9
i 1    474.62  .28   30    20     38     37    2     3     .05   0     0       1.1
i 1    474.62  .28   30    -40    38     39    2     3     .05   0     0       .9
i 1    474.63  .27   30    40     38     36.5  2     3     .05   0     0       .9
i 1    474.63  .27   25    -45    38     39.5  2     3     .05   0     0       1.1
i 1    474.64  .26   25    45     38     36    2     3     .05   0     0       .9
i 1    474.64  .26   20    -45    38     39    2     3     .05   0     0       1.1
i 1    474.65  .25   20    45     38     39.5  2     3     .05   0     0       .9
i 1    474.65  .25   15    45     38     37    2     3     .05   0     0       1.1
i 1    474.66  .24   15    -45    38     38.5  2     3     .05   0     0       .9
i 1    474.66  .24   10    45     38     36.5  2     3     .05   0     0       .9
i 1    474.67  .23   5     -20    38     37    2     3     .05   0     0       1.1
i 1    474.67  .23   5     20     38     36    2     3     .05   0     0       1.1
i 1    474.68  .22   5     0      38     38    2     3     .05   0     0       1
</CsScore>
</CsoundSynthesizer>
