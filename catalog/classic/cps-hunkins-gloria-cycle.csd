<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-gloria-cycle.csd: Gloria Cycle (4b)
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

ifreq     =         600
iport     =         0.05
iport2    =         4 * 1
irandf    =         2.5
irandf2   =         irandf + .15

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
kmult     unirand   1
klen3     random    5 * 1, 8 * 1
knext3    =         knext3 + klen3
          endif
kmult     tlineto   kmult, iport2, ktrig3

iwait4    random    5 * 1, 20 * 1
knext4    init      0 + 10 + iwait4
ktrig4    trigger   ktime, knext4, 0
          if ktrig4 == 1 then
kisaw     unirand   1
klen4     random    5 * 1, 8 * 1
knext4    =         knext4 + klen4
          endif
kisaw     tlineto   kisaw, iport2, ktrig4

iwait5    random    5 * 1, 20 * 1
knext5    init      0 + 10 + iwait5
ktrig5    trigger   ktime, knext5, 0
          if ktrig5 == 1 then
kbuzz     unirand   1
klen5     random    5 * 1, 8 * 1
knext5    =         knext5 + klen5
          endif
kbuzz     tlineto   kbuzz, iport2, ktrig5

iwait6    random    5 * 1, 20 * 1
knext6    init      0 + 10 + iwait6
ktrig6    trigger   ktime, knext6, 0
          if ktrig6 == 1 then
krfamp    unirand   1
klen6     random    5 * 1, 8 * 1
knext6    =         knext6 + klen6
          endif
krfamp    tlineto   krfamp, iport2, ktrig6

iwait7    random    5 * 1, 20 * 1
knext7    init      0 + 10 + iwait7
ktrig7    trigger   ktime, knext7, 0
          if ktrig7 == 1 then
kffac     unirand   1
klen7     random    5 * 1, 8 * 1
knext7    =         knext7 + klen7
          endif
kffac     tlineto   kffac, iport2, ktrig7

iwait8    random    5 * 1, 20 * 1
knext8    init      0 + 10 + iwait4
ktrig8    trigger   ktime, knext8, 0
          if ktrig8 == 1 then
kdist     unirand   1
klen8     random    5 * 1, 8 * 1
knext8    =         knext8 + klen8
          endif
kdist     tlineto   kdist, iport2, ktrig8

; overall amp
kamp      tab       kamp, 3, 1
kamp      =         kamp * 32
kamp      port      kamp, iport

; rand amp per osc
krand     =         krand * (kamp * .2)

; freq expansion factor
kmult     tab       kmult, 2, 1
kmult     =         1.33 + (kmult * .005)
kmult     port      kmult, iport

; spectral amplitude weight
kisaw     =         4 + (kisaw * 9)
kisaw     port      kisaw, iport

; gbuzz shape
kbuzz     =         kbuzz * .98
kbuzz     port      kbuzz, iport
kamp      =         kamp + (kamp * kbuzz * .5)

; amp factor rand HFO
krfamp    tab       krfamp, 4, 1
krfamp    =         krfamp * (ifreq * .035)
krfamp    port      krfamp, iport
krfamp2   =         krfamp * 1.2

; freq contraction factor
kffac     tab       kffac, 2, 1
kffac     =         kffac * (ifreq * .013)
kffac     port      kffac, iport

; distortion
kdist     tab       kdist, 5, 1

; spectral amplitude weight
itsaw     =         6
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

; end of spectral amplitude weight

; calculate random amplitude for each oscillator
kra2      jitter    krand, irandf, irandf2
kra3      jitter    krand, irandf, irandf2
kra4      jitter    krand, irandf, irandf2
kra5      jitter    krand, irandf, irandf2
kra6      jitter    krand, irandf, irandf2
kra7      jitter    krand, irandf, irandf2
kra8      jitter    krand, irandf, irandf2
kra9      jitter    krand, irandf, irandf2
kra10     jitter    krand, irandf, irandf2
kra11     jitter    krand, irandf, irandf2
kra12     jitter    krand, irandf, irandf2
kra13     jitter    krand, irandf, irandf2
kra14     jitter    krand, irandf, irandf2

; tremolo
ktrem     jspline   kamp * .115, .5, 1

; total amp
ka1       =         (kamp + ktrem) * ksaw1
ka2       =         (kamp + kra2 + ktrem) * ksaw2
ka3       =         (kamp + kra3 + ktrem) * ksaw3
ka4       =         (kamp + kra4 + ktrem) * ksaw4
ka5       =         (kamp + kra5 + ktrem) * ksaw5
ka6       =         (kamp + kra6 + ktrem) * ksaw6
ka7       =         (kamp + kra7 + ktrem) * ksaw7
ka8       =         (kamp + kra8 + ktrem) * ksaw8
ka9       =         (kamp + kra9 + ktrem) * ksaw9
ka10      =         (kamp + kra10 + ktrem) * ksaw10
ka11      =         (kamp + kra11 + ktrem) * ksaw11
ka12      =         (kamp + kra12 + ktrem) * ksaw12
ka13      =         (kamp + kra13 + ktrem) * ksaw13
ka14      =         (kamp + kra14 + ktrem) * ksaw14

; freq continued
kmult1    =         ifreq + kffac
kmult2    =         (kmult1 * kmult) + krfamp
kmult3    =         kmult2 * kmult * 0.98
kmult4    =         kmult3 * kmult * 0.96
kmult5    =         kmult4 * kmult * 0.94
kmult6    =         kmult5 * kmult * 0.92
kmult7    =         kmult6 * kmult * 0.9
kmult8    =         kmult7 * kmult * 0.88
kmult9    =         kmult8 * kmult * 0.86
kmult10   =         kmult9 * kmult * 0.84
kmult11   =         kmult10 * kmult * 0.82
kmult12   =         kmult11 * kmult * 0.8
kmult13   =         kmult12 * kmult * 0.78
kmult14   =         kmult13 * kmult * 0.76

; freq variation with HFO
krf2      rnd31     krfamp, -10
krf3      rnd31     krfamp * 1.25, -10
krf4      rnd31     krfamp * 1.5, -10
krf5      rnd31     krfamp * 1.75, -10
krf6      rnd31     krfamp * 2, -10
krf7      rnd31     krfamp * 2.25, -10
krf8      rnd31     krfamp * 2.5, -10
krf9      rnd31     krfamp * 2.75, -10
krf10     rnd31     krfamp * 3, -10
krf11     rnd31     krfamp * 3.25, -10
krf12     rnd31     krfamp * 3.5, -10
krf13     rnd31     krfamp * 3.75, -10
krf14     rnd31     krfamp * 4, -10

asig1     gbuzz     ka1, kmult1, 3, 1, kbuzz, 1
asig2     gbuzz     ka2, kmult2 + krf2 - krfamp2, 3, 1, kbuzz, 1
asig3     gbuzz     ka3, kmult3 + krf3 - krfamp2, 3, 1, kbuzz, 1
asig4     gbuzz     ka4, kmult4 + krf4 - krfamp2, 3, 1, kbuzz, 1
asig5     gbuzz     ka5, kmult5 + krf5 - krfamp2, 3, 1, kbuzz, 1
asig6     gbuzz     ka6, kmult6 + krf6 - krfamp2, 3, 1, kbuzz, 1
asig7     gbuzz     ka7, kmult7 + krf7 - krfamp2, 3, 1, kbuzz, 1
asig8     gbuzz     ka8, kmult8 + krf8 - krfamp2, 3, 1, kbuzz, 1
asig9     gbuzz     ka9, kmult9 + krf9 - krfamp2, 3, 1, kbuzz, 1
asig10    gbuzz     ka10, kmult10 + krf10 - krfamp2, 3, 1, kbuzz, 1
asig11    gbuzz     ka11, kmult11 + krf11 - krfamp2, 3, 1, kbuzz, 1
asig12    gbuzz     ka12, kmult12 + krf12 - krfamp2, 3, 1, kbuzz, 1
asig13    gbuzz     ka13, kmult13 + krf13 - krfamp2, 3, 1, kbuzz, 1
asig14    gbuzz     ka14, kmult14 + krf14 - krfamp2, 3, 1, kbuzz, 1

asum      sum       asig1 * .25, asig2 * .15, asig3 * .6, asig4 * .7, asig5 * .7, asig6, asig7, asig8, asig9, asig10, asig11, asig12, asig13, asig14

asum2     sum       asig8, asig9, asig10, asig11, asig12, asig13, asig14

aout      distort1  asum2, 3, .18, 1.3, 0
aout      =         aout * kdist

          outs (((asum + aout) * kamp * 1.75)/13107)*0.75, (((asum + aout) * kamp * 1.75)/13107)*0.75

          endin  ; --------------------------------------------------------------------------------------------------------------------------------------------
</CsInstruments>
<CsScore>
f 1 0 16384 11 1
f 2 0 1025 16 0 1024 3 1
f 3 0 1025 16 0 1024 -1 1
f 4 0 1025 16 0 1024 2 1
f 5 0 1025 16 0 1024 1 1
f 6 0 512 -16 .5 128 0 0

i 1 0 36
</CsScore>
</CsoundSynthesizer>
