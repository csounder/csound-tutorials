<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-gloria-magnum.csd: Gloria Magnum
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

giport    =         0.1
          seed      0

          instr     1

iport2    =         4 * 1

ktime     times
kamp      linsegr   0, .01 + 0, 0, 10, 1, 360, 1, 10, 0
          if (ktime >= 360) && (360 > 0) then
          turnoff2  1, 0, 1
          endif

iwait2    random    5 * 1, 20 * 1
knext2    init      0 + 10 + iwait2
ktrig2    trigger   ktime, knext2, 0
          if ktrig2 == 1 then
krand     unirand   1
klen2     random    5 * 1, 8 * 1
knext2    =         knext2 + klen2
          endif
krand     tlineto   krand, iport2, ktrig2

iwait3    random    5 * 1, 20 * 1
knext3    init      0 + 10 + iwait3
ktrig3    trigger   ktime, knext3, 0
          if ktrig3 == 1 then
kfactor   unirand   1
klen3     random    5 * 1, 8 * 1
knext3    =         knext3 + klen3
          endif
kfactor   tlineto   kfactor, iport2, ktrig3

iwait4    random    5 * 1, 20 * 1
knext4    init      0 + 10 + iwait4
ktrig4    trigger   ktime, knext4, 0
          if ktrig4 == 1 then
kbuzz     unirand   1
klen4     random    5 * 1, 8 * 1
knext4    =         knext4 + klen4
          endif
kbuzz     tlineto   kbuzz, iport2, ktrig4

iwait5    random    5 * 1, 20 * 1
knext5    init      0 + 10 + iwait5
ktrig5    trigger   ktime, knext5, 0
          if ktrig5 == 1 then
krbuzz1a  unirand   1
klen5     random    5 * 1, 8 * 1
knext5    =         knext5 + klen5
          endif
krbuzz1a  tlineto   krbuzz1a, iport2, ktrig5

iwait6    random    5 * 1, 20 * 1
knext6    init      0 + 10 + iwait6
ktrig6    trigger   ktime, knext6, 0
          if ktrig6 == 1 then
ksaw      unirand   1
klen6     random    5 * 1, 8 * 1
knext6    =         knext6 + klen6
          endif
ksaw      tlineto   ksaw, iport2, ktrig6

iwait7    random    5 * 1, 20 * 1
knext7    init      0 + 10 + iwait7
ktrig7    trigger   ktime, knext7, 0
          if ktrig7 == 1 then
kfilt     unirand   1
klen7     random    5 * 1, 8 * 1
knext7    =         knext7 + klen7
          endif
kfilt     tlineto   kfilt, iport2, ktrig7

iwait8    random    5 * 1, 20 * 1
knext8    init      0 + 10 + iwait4
ktrig8    trigger   ktime, knext8, 0
          if ktrig8 == 1 then
gkpan     unirand   1
klen8     random    5 * 1, 8 * 1
knext8    =         knext8 + klen8
          endif
gkpan     tlineto   gkpan, iport2, ktrig8

; overall amp
kampA     =         kamp
kamp      tab       kamp, 3, 1
kamp      =         kamp * 33
kamp      port      kamp, giport

; random amp
krand     =         krand * kamp * .25

; freq factor var HFO
kfactor   tab       kfactor, 4, 1
kfactor   =         kfactor * .015
kfactor   port      kfactor, giport

; buzz spectrum
kbuzz     tab       kbuzz, 3, 1
kbuzz     =         kbuzz * .5
kbuzz     portk     kbuzz, giport
kampA     =         kampA * 33
kampA     portk     kampA, giport
kamp1     =         kamp + (kampA * kbuzz * .27)
krbuzz1   rspline   .5 - kbuzz, 1.2 - kbuzz, .35, .7
krbuzz1a  =         krbuzz1a * krbuzz1

; spectral amplitude
kpart     =         ksaw
ksaw      tab       ksaw, 3, 1
ksaw      =         1 + (ksaw * 16)

kpart     =         1 - (kpart * .4)

kisaw     =         ksaw

; filtering of fundamental
kfilt     tab       kfilt, 3, 1
kfilt     =         (200 * 4) + (200 * 11* kfilt)
kfilt     port      kfilt, giport

; spectral amplitude weight
; equal /

itsaw     =         5

kisaw     =         17 - kisaw

kisaw1    =         0
kisaw2    =         kisaw
kisaw3    =         2 * kisaw
kisaw4    =         3 * kisaw
kisaw5    =         4 * kisaw
kisaw6    =         5 * kisaw
kisaw7    =         6 * kisaw
kisaw8    =         7 * kisaw
kisaw9    =         8 * kisaw
kisaw10   =         9 * kisaw
kisaw11   =         10 * kisaw
kisaw12   =         11 * kisaw
kisaw13   =         12 * kisaw
kisaw14   =         13 * kisaw
kisaw15   =         14 * kisaw
kisaw16   =         15 * kisaw
kisaw17   =         16 * kisaw
kisaw18   =         17 * kisaw
kisaw19   =         18 * kisaw
kisaw20   =         19 * kisaw
kisaw21   =         20 * kisaw
kisaw22   =         21 * kisaw
kisaw23   =         22 * kisaw
kisaw24   =         23 * kisaw

ksaw1     tablei    kisaw1, itsaw
ksaw2     tablei    kisaw2, itsaw
ksaw3     tablei    kisaw3, itsaw
ksaw4     tablei    kisaw4, itsaw
ksaw5     tablei    kisaw5, itsaw
ksaw6     tablei    kisaw6, itsaw
ksaw7     tablei    kisaw7, itsaw
ksaw8     tablei    kisaw8, itsaw
ksaw9     tablei    kisaw9, itsaw
ksaw10    tablei    kisaw10, itsaw
ksaw11    tablei    kisaw11, itsaw
ksaw12    tablei    kisaw12, itsaw
ksaw13    tablei    kisaw13, itsaw
ksaw14    tablei    kisaw14, itsaw
ksaw15    tablei    kisaw15, itsaw
ksaw16    tablei    kisaw16, itsaw
ksaw17    tablei    kisaw17, itsaw
ksaw18    tablei    kisaw18, itsaw
ksaw19    tablei    kisaw19, itsaw
ksaw20    tablei    kisaw20, itsaw
ksaw21    tablei    kisaw21, itsaw
ksaw22    tablei    kisaw22, itsaw
ksaw23    tablei    kisaw23, itsaw
ksaw24    tablei    kisaw24, itsaw

; END of spectral amplitude weight

; freq continued
kmult1    =         200 * 4
kmult2    =         200 * 1.1
kmult3    =         kmult2 * 1.1
kmult4    =         kmult3 * 1.1
kmult5    =         kmult4 * 1.1
kmult6    =         kmult5 * 1.1
kmult7    =         kmult6 * 1.1
kmult8    =         kmult7 * 1.1
kmult9    =         kmult8 * 1.1
kmult10   =         kmult9 * 1.1
kmult11   =         kmult10 * 1.1
kmult12   =         kmult11 * 1.1
kmult13   =         kmult12 * 1.1
kmult14   =         kmult13 * 1.1
kmult15   =         kmult14 * 1.1
kmult16   =         kmult15 * 1.1
kmult17   =         kmult16 * 1.1
kmult18   =         kmult17 * 1.1
kmult19   =         kmult18 * 1.1
kmult20   =         kmult19 * 1.1
kmult21   =         kmult20 * 1.1
kmult22   =         kmult21 * 1.1
kmult23   =         kmult22 * 1.1
kmult24   =         kmult23 * 1.1

; freq variation with HFO
arf1      randh     kmult1 * kfactor * .1, 150, 2
arf2      randomh   -kmult2 * kfactor * .5, kmult2 * kfactor, 150, 3
arf3      randomh   -kmult3 * kfactor * .5, kmult3 * kfactor, 150, 3
arf4      randomh   -kmult4 * kfactor * .5, kmult4 * kfactor, 150, 3
arf5      randomh   -kmult5 * kfactor * .5, kmult5 * kfactor, 150, 3
arf6      randomh   -kmult6 * kfactor * .5, kmult6 * kfactor, 150, 3
arf7      randomh   -kmult7 * kfactor * .5, kmult7 * kfactor, 150, 3
arf8      randomh   -kmult8 * kfactor * .5, kmult8 * kfactor, 150, 3
arf9      randomh   -kmult9 * kfactor * .5, kmult9 * kfactor, 150, 3
arf10     randomh   -kmult10 * kfactor * .5, kmult10 * kfactor, 150, 3
arf11     randomh   -kmult11 * kfactor * .5, kmult11 * kfactor, 150, 3
arf12     randomh   -kmult12 * kfactor * .5, kmult12 * kfactor, 150, 3
arf13     randomh   -kmult13 * kfactor * .5, kmult13 * kfactor, 150, 3
arf14     randomh   -kmult14 * kfactor * .5, kmult14 * kfactor, 150, 3
arf15     randomh   -kmult15 * kfactor * .5, kmult15 * kfactor, 150, 3
arf16     randomh   -kmult16 * kfactor * .5, kmult16 * kfactor, 150, 3
arf17     randomh   -kmult17 * kfactor * .5, kmult17 * kfactor, 150, 3
arf18     randomh   -kmult18 * kfactor * .5, kmult18 * kfactor, 150, 3
arf19     randomh   -kmult19 * kfactor * .5, kmult19 * kfactor, 150, 3
arf20     randomh   -kmult20 * kfactor * .5, kmult20 * kfactor, 150, 3
arf21     randomh   -kmult21 * kfactor * .5, kmult21 * kfactor, 150, 3
arf22     randomh   -kmult22 * kfactor * .5, kmult22 * kfactor, 150, 3
arf23     randomh   -kmult23 * kfactor * .5, kmult23 * kfactor, 150, 3
arf24     randomh   -kmult24 * kfactor * .5, kmult24 * kfactor, 150, 3

; calculate random amplitude for each oscillator
kra1      jitter    krand * .6, 4, 4.15
kra2      jitter    krand, 4, 4.15
kra3      jitter    krand, 4, 4.15
kra4      jitter    krand, 4, 4.15
kra5      jitter    krand, 4, 4.15
kra6      jitter    krand, 4, 4.15
kra7      jitter    krand, 4, 4.15
kra8      jitter    krand, 4, 4.15
kra9      jitter    krand, 4, 4.15
kra10     jitter    krand, 4, 4.15
kra11     jitter    krand, 4, 4.15
kra12     jitter    krand, 4, 4.15
kra13     jitter    krand, 4, 4.15
kra14     jitter    krand, 4, 4.15
kra15     jitter    krand, 4, 4.15
kra16     jitter    krand, 4, 4.15
kra17     jitter    krand, 4, 4.15
kra18     jitter    krand, 4, 4.15
kra19     jitter    krand, 4, 4.15
kra20     jitter    krand, 4, 4.15
kra21     jitter    krand, 4, 4.15
kra22     jitter    krand, 4, 4.15
kra23     jitter    krand, 4, 4.15
kra24     jitter    krand, 4, 4.15

; total amp
ka1       =         (kamp + kra1)
ka2       =         (kamp1 + kra2) * ksaw2 * kpart
ka3       =         (kamp1 + kra3) * ksaw3 * kpart
ka4       =         (kamp1 + kra4) * ksaw4 * kpart
ka5       =         (kamp1 + kra5) * ksaw5 * kpart
ka6       =         (kamp1 + kra6) * ksaw6 * kpart
ka7       =         (kamp1 + kra7) * ksaw7 * kpart
ka8       =         (kamp1 + kra8) * ksaw8 * kpart
ka9       =         (kamp1 + kra9) * ksaw9 * kpart
ka10      =         (kamp1 + kra10) * ksaw10 * kpart
ka11      =         (kamp1 + kra11) * ksaw11 * kpart
ka12      =         (kamp1 + kra12) * ksaw12 * kpart
ka13      =         (kamp1 + kra13) * ksaw13 * kpart
ka14      =         (kamp1 + kra14) * ksaw14 * kpart
ka15      =         (kamp1 + kra15) * ksaw15 * kpart
ka16      =         (kamp1 + kra16) * ksaw16 * kpart
ka17      =         (kamp1 + kra17) * ksaw17 * kpart
ka18      =         (kamp1 + kra18) * ksaw18 * kpart
ka19      =         (kamp1 + kra19) * ksaw19 * kpart
ka20      =         (kamp1 + kra20) * ksaw20 * kpart
ka21      =         (kamp1 + kra21) * ksaw21 * kpart
ka22      =         (kamp1 + kra22) * ksaw22 * kpart
ka23      =         (kamp1 + kra23) * ksaw23 * kpart
ka24      =         (kamp1 + kra24) * ksaw24 * kpart

asig1     oscili    ka1, kmult1 + arf1, 2
ahp, alp, gasig1, abr statevar  asig1, kfilt, kfilt * .0009, 4

asig2     gbuzz     ka2, kmult2 + arf2, 5, 4, kbuzz + krbuzz1a, 1
asig3     gbuzz     ka3, kmult3 + arf3, 5, 4, kbuzz + krbuzz1a, 1
asig4     gbuzz     ka4, kmult4 + arf4, 5, 4, kbuzz + krbuzz1a, 1
asig5     gbuzz     ka5, kmult5 + arf5, 5, 4, kbuzz + krbuzz1a, 1
asig6     gbuzz     ka6, kmult6 + arf6, 5, 4, kbuzz + krbuzz1a, 1
asig7     gbuzz     ka7, kmult7 + arf7, 5, 4, kbuzz + krbuzz1a, 1
asig8     gbuzz     ka8, kmult8 + arf8, 5, 4, kbuzz + krbuzz1a, 1
asig9     gbuzz     ka9, kmult9 + arf9, 5, 4, kbuzz + krbuzz1a, 1
asig10    gbuzz     ka10, kmult10 + arf10, 5, 4, kbuzz + krbuzz1a, 1
asig11    gbuzz     ka11, kmult11 + arf11, 5, 4, kbuzz + krbuzz1a, 1
asig12    gbuzz     ka12, kmult12 + arf12, 5, 4, kbuzz + krbuzz1a, 1
asig13    gbuzz     ka13, kmult13 + arf13, 5, 4, kbuzz + krbuzz1a, 1
asig14    gbuzz     ka14, kmult14 + arf14, 5, 4, kbuzz + krbuzz1a, 1
asig15    gbuzz     ka15, kmult15 + arf15, 5, 4, kbuzz + krbuzz1a, 1
asig16    gbuzz     ka16, kmult16 + arf16, 5, 4, kbuzz + krbuzz1a, 1
asig17    gbuzz     ka17, kmult17 + arf17, 5, 4, kbuzz + krbuzz1a, 1
asig18    gbuzz     ka18, kmult18 + arf18, 5, 4, kbuzz + krbuzz1a, 1
asig19    gbuzz     ka19, kmult19 + arf19, 5, 4, kbuzz + krbuzz1a, 1
asig20    gbuzz     ka20, kmult20 + arf20, 5, 4, kbuzz + krbuzz1a, 1
asig21    gbuzz     ka21, kmult21 + arf21, 5, 4, kbuzz + krbuzz1a, 1
asig22    gbuzz     ka22, kmult22 + arf22, 5, 4, kbuzz + krbuzz1a, 1
asig23    gbuzz     ka23, kmult23 + arf23, 5, 4, kbuzz + krbuzz1a, 1
asig24    gbuzz     ka24, kmult24 + arf24, 5, 4, kbuzz + krbuzz1a, 1

asum1     sum       asig3, asig5, asig7, asig9, asig11, asig13, asig15, asig17, asig19, asig21, asig23
asum2     sum       asig2, asig4, asig6, asig8, asig10, asig12, asig14, asig16, asig18, asig20, asig22, asig24

gasig1    =         gasig1 * 20
gaL       =         asum1 * 30
gaR       =         asum2 * 30

          endin

          instr     2

          if 1 == 0 then
; no pan
          outs      ((gasig1 + gaL) * 3)/32768, ((gasig1 + gaR) * 3)/32768

          else
; random pan
kpan      portk     gkpan, giport
kL        rspline   0, kpan * .8, .35, .5
kR        rspline   0, kpan * .8, .35, .5

aL, aR    pan2      gaL, kL
aL2, aR2  pan2      gaR, 1 - kR

          outs      ((gasig1 + aL + aL2) * 3)/32768, ((gasig1 + aR + aR2) * 3)/32768
          endif

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 11 1
f 2 0 8193 10 1 .2 .1 .05 .02 .01 .005
f 3 0 1025 16 0 1024 1 1
f 4 0 1025 16 0 1024 2 1
f 5 0 512 16 1 320 0 0
i 1 0 120
i 2 0 120
</CsScore>
</CsoundSynthesizer>
