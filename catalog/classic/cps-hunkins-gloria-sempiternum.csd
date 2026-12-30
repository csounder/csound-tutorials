<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-hunkins-gloria-sempiternum.csd: Gloria Sempiternum
; Arthur B. Hunkins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     10

israte    =         sr * 2.13
iport     =         0.01
iporta    =         .1
ipitch    =         2500

iport2    =         4 * 1

ktime     times
kampa     linsegr   0, .01 + 0, 0, 10, 1, 180, 1, 10, 0
          if (ktime >= 180) && (180 > 0) then
          turnoff2  10, 0, 1
          endif

iwait2    random    5 * 1, 20 * 1
knext2    init      0 + 10 + iwait2
ktrig2    trigger   ktime, knext2, 0
          if ktrig2 == 1 then
ktremd    rnd31     1, .475
klen2     random    5 * 1, 8 * 1
knext2    =         knext2 + klen2
          endif
ktremd    tlineto   abs(ktremd), iport2, ktrig2

iwait3    random    5 * 1, 20 * 1
knext3    init      0 + 10 + iwait3
ktrig3    trigger   ktime, knext3, 0
          if ktrig3 == 1 then
ktremf    rnd31     1, .475
klen3     random    5 * 1, 8 * 1
knext3    =         knext3 + klen3
          endif
ktremf    tlineto   abs(ktremf), iport2, ktrig3

iwait4    random    5 * 1, 20 * 1
knext4    init      0 + 10 + iwait4
ktrig4    trigger   ktime, knext4, 0
          if ktrig4 == 1 then
kfactor   rnd31     1, .475
klen4     random    5 * 1, 8 * 1
knext4    =         knext4 + klen4
          endif
kfactor   tlineto   abs(kfactor), iport2, ktrig4

iwait5    random    5 * 1, 20 * 1
knext5    init      0 + 10 + iwait5
ktrig5    trigger   ktime, knext5, 0
          if ktrig5 == 1 then
krff      rnd31     1, .475
klen5     random    5 * 1, 8 * 1
knext5    =         knext5 + klen5
          endif
krff      tlineto   abs(krff), iport2, ktrig5

iwait6    random    5 * 1, 20 * 1
knext6    init      0 + 10 + iwait6
ktrig6    trigger   ktime, knext6, 0
          if ktrig6 == 1 then
krampd    rnd31     1, .475
klen6     random    5 * 1, 8 * 1
knext6    =         knext6 + klen6
          endif
krampd    tlineto   abs(krampd), iport2, ktrig6

iwait7    random    5 * 1, 20 * 1
knext7    init      0 + 10 + iwait7
ktrig7    trigger   ktime, knext7, 0
          if ktrig7 == 1 then
krampf    rnd31     1, .475
klen7     random    5 * 1, 8 * 1
knext7    =         knext7 + klen7
          endif
krampf    tlineto   abs(krampf), iport2, ktrig7

iwait8    random    5 * 1, 20 * 1
knext8    init      0 + 10 + iwait8
ktrig8    trigger   ktime, knext8, 0
          if ktrig8 == 1 then
kisaw     rnd31     1, .475
klen8     random    5 * 1, 8 * 1
knext8    =         knext8 + klen8
          endif
kisaw     tlineto   abs(kisaw), iport2, ktrig8

iwait9    random    5 * 1, 20 * 1
knext9    init      0 + 10 + iwait9
ktrig9    trigger   ktime, knext9, 0
          if ktrig9 == 1 then
kisaw2    rnd31     1, .475
klen9     random    5 * 1, 8 * 1
knext9    =         knext9 + klen9
          endif
kisaw2    tlineto   abs(kisaw2), iport2, ktrig9

iwait10   random    5 * 1, 20 * 1
knext10   init      0 + 10 + iwait10
ktrig10   trigger   ktime, knext10, 0
          if ktrig10 == 1 then
krevamp   rnd31     1, .42
klen10    random    5 * 1, 8 * 1
knext10   =         knext10 + klen10
          endif
krevamp   tlineto   abs(krevamp), iport2, ktrig10

iwait11   random    5 * 1, 20 * 1
knext11   init      0 + 10 + iwait11
ktrig11   trigger   ktime, knext11, 0
          if ktrig11 == 1 then
kplus     rnd31     1, .475
klen11    random    5 * 1, 8 * 1
knext11   =         knext11 + klen11
          endif
kplus     tlineto   abs(kplus), iport2, ktrig11

; midi

; amp from midi controller
kamp      =         kampa * 1000
kamp      port      kamp, iporta

; tremolo
ktremd    =         ktremd * 800
ktremf    =         .5 + (ktremf * 1.5)
kamp3     rspline   0, ktremd, ktremf, ktremf
ktrem     =         kamp3 * kampa
kamp4     rspline   0, ktremd, ktremf, ktremf
ktrem2    =         kamp4 * kampa

; freq factor
kfactor   =         kfactor * 60
kfactor   port      kfactor, iport

; random freq factor
krff      =         .2 + (krff * .8)

; random amp
krampf    =         1 + (krampf * 14)

; spectral amplitude weight
kisaw     =         -14 + (kisaw * 47)
kisaw     port      kisaw, iporta
; random weight
kisaw2    =         kisaw2 * 30
krisaw    randomi   0, -kisaw2, 1
krisaw    port      krisaw, iporta

; reverb
krevamp   =         .5 + (krevamp * .47)

; pitch
kplus     =         115 + (kplus * 55)
kplus     port      kplus, .03

; midi

; spectral amplitude weight
; equal /

itsaw     =         13

          if (kisaw > 17) then
kisaw     =         kisaw - 17

kisaw32   =         0
kisaw31   =         kisaw + krisaw
kisaw30   =         2 * (kisaw + krisaw)
kisaw29   =         3 * (kisaw + krisaw)
kisaw28   =         4 * (kisaw + krisaw)
kisaw27   =         5 * (kisaw + krisaw)
kisaw26   =         6 * (kisaw + krisaw)
kisaw25   =         7 * (kisaw + krisaw)
kisaw24   =         8 * (kisaw + krisaw)
kisaw23   =         9 * (kisaw + krisaw)
kisaw22   =         10 * (kisaw + krisaw)
kisaw21   =         11 * (kisaw + krisaw)
kisaw20   =         12 * (kisaw + krisaw)
kisaw19   =         13 * (kisaw + krisaw)
kisaw18   =         14 * (kisaw + krisaw)
kisaw17   =         15 * (kisaw + krisaw)
kisaw16   =         16 * (kisaw + krisaw)
kisaw15   =         17 * (kisaw + krisaw)
kisaw14   =         18 * (kisaw + krisaw)
kisaw13   =         19 * (kisaw + krisaw)
kisaw12   =         20 * (kisaw + krisaw)
kisaw11   =         21 * (kisaw + krisaw)
kisaw10   =         22 * (kisaw + krisaw)
kisaw9    =         23 * (kisaw + krisaw)
kisaw8    =         24 * (kisaw + krisaw)
kisaw7    =         25 * (kisaw + krisaw)
kisaw6    =         26 * (kisaw + krisaw)
kisaw5    =         27 * (kisaw + krisaw)
kisaw4    =         28 * (kisaw + krisaw)
kisaw3    =         29 * (kisaw + krisaw)
kisaw2    =         30 * (kisaw + krisaw)
kisaw1    =         31 * (kisaw + krisaw)

          kgoto later
          endif

kisaw     =         17 - kisaw

kisaw1    =         0
kisaw2    =         kisaw + krisaw
kisaw3    =         2 * (kisaw + krisaw)
kisaw4    =         3 * (kisaw + krisaw)
kisaw5    =         4 * (kisaw + krisaw)
kisaw6    =         5 * (kisaw + krisaw)
kisaw7    =         6 * (kisaw + krisaw)
kisaw8    =         7 * (kisaw + krisaw)
kisaw9    =         8 * (kisaw + krisaw)
kisaw10   =         9 * (kisaw + krisaw)
kisaw11   =         10 * (kisaw + krisaw)
kisaw12   =         11 * (kisaw + krisaw)
kisaw13   =         12 * (kisaw + krisaw)
kisaw14   =         13 * (kisaw + krisaw)
kisaw15   =         14 * (kisaw + krisaw)
kisaw16   =         15 * (kisaw + krisaw)
kisaw17   =         16 * (kisaw + krisaw)
kisaw18   =         17 * (kisaw + krisaw)
kisaw19   =         18 * (kisaw + krisaw)
kisaw20   =         19 * (kisaw + krisaw)
kisaw21   =         20 * (kisaw + krisaw)
kisaw22   =         21 * (kisaw + krisaw)
kisaw23   =         22 * (kisaw + krisaw)
kisaw24   =         23 * (kisaw + krisaw)
kisaw25   =         24 * (kisaw + krisaw)
kisaw26   =         25 * (kisaw + krisaw)
kisaw27   =         26 * (kisaw + krisaw)
kisaw28   =         27 * (kisaw + krisaw)
kisaw29   =         28 * (kisaw + krisaw)
kisaw30   =         29 * (kisaw + krisaw)
kisaw31   =         30 * (kisaw + krisaw)
kisaw32   =         31 * (kisaw + krisaw)

later:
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
ksaw25    tablei    kisaw25, itsaw
ksaw26    tablei    kisaw26, itsaw
ksaw27    tablei    kisaw27, itsaw
ksaw28    tablei    kisaw28, itsaw
ksaw29    tablei    kisaw29, itsaw
ksaw30    tablei    kisaw30, itsaw
ksaw31    tablei    kisaw31, itsaw
ksaw32    tablei    kisaw32, itsaw

; END of spectral amplitude weight

; calculate random amplitude and freq for each oscilator
ira2      random    .2, 1
ira3      random    .2, 1
ira4      random    .2, 1
ira5      random    .2, 1
ira6      random    .2, 1
ira7      random    .2, 1
ira8      random    .2, 1
ira9      random    .2, 1
ira10     random    .2, 1
ira11     random    .2, 1
ira12     random    .2, 1
ira13     random    .2, 1
ira14     random    .2, 1
ira15     random    .2, 1
ira16     random    .2, 1

ira17     random    .2, 1
ira18     random    .2, 1
ira19     random    .2, 1
ira20     random    .2, 1
ira21     random    .2, 1
ira22     random    .2, 1
ira23     random    .2, 1
ira24     random    .2, 1
ira25     random    .2, 1
ira26     random    .2, 1
ira27     random    .2, 1
ira28     random    .2, 1
ira29     random    .2, 1
ira30     random    .2, 1
ira31     random    .2, 1
ira32     random    .2, 1

kra2      rspline   0, kamp * krampd, ira2 * krampf, ira2 * krampf
kra3      rspline   0, kamp * krampd, ira3 * krampf, ira3 * krampf
kra4      rspline   0, kamp * krampd, ira4 * krampf, ira4 * krampf
kra5      rspline   0, kamp * krampd, ira5 * krampf, ira5 * krampf
kra6      rspline   0, kamp * krampd, ira6 * krampf, ira6 * krampf
kra7      rspline   0, kamp * krampd, ira7 * krampf, ira7 * krampf
kra8      rspline   0, kamp * krampd, ira8 * krampf, ira8 * krampf
kra9      rspline   0, kamp * krampd, ira9 * krampf, ira9 * krampf
kra10     rspline   0, kamp * krampd, ira10 * krampf, ira10 * krampf
kra11     rspline   0, kamp * krampd, ira11 * krampf, ira11 * krampf
kra12     rspline   0, kamp * krampd, ira12 * krampf, ira12 * krampf
kra13     rspline   0, kamp * krampd, ira13 * krampf, ira13 * krampf
kra14     rspline   0, kamp * krampd, ira14 * krampf, ira14 * krampf
kra15     rspline   0, kamp * krampd, ira15 * krampf, ira15 * krampf
kra16     rspline   0, kamp * krampd, ira16 * krampf, ira16 * krampf

kra17     rspline   0, kamp * krampd, ira17 * krampf, ira17 * krampf
kra18     rspline   0, kamp * krampd, ira18 * krampf, ira18 * krampf
kra19     rspline   0, kamp * krampd, ira19 * krampf, ira19 * krampf
kra20     rspline   0, kamp * krampd, ira20 * krampf, ira20 * krampf
kra21     rspline   0, kamp * krampd, ira21 * krampf, ira21 * krampf
kra22     rspline   0, kamp * krampd, ira22 * krampf, ira22 * krampf
kra23     rspline   0, kamp * krampd, ira23 * krampf, ira23 * krampf
kra24     rspline   0, kamp * krampd, ira24 * krampf, ira24 * krampf
kra25     rspline   0, kamp * krampd, ira25 * krampf, ira25 * krampf
kra26     rspline   0, kamp * krampd, ira26 * krampf, ira26 * krampf
kra27     rspline   0, kamp * krampd, ira27 * krampf, ira27 * krampf
kra28     rspline   0, kamp * krampd, ira28 * krampf, ira28 * krampf
kra29     rspline   0, kamp * krampd, ira29 * krampf, ira29 * krampf
kra30     rspline   0, kamp * krampd, ira30 * krampf, ira30 * krampf
kra31     rspline   0, kamp * krampd, ira31 * krampf, ira31 * krampf
kra32     rspline   0, kamp * krampd, ira32 * krampf, ira32 * krampf

; tremolo
ka1       =         (ktrem + kamp) * ksaw1
ka1a      =         (ktrem2 + kamp) * ksaw1
ka2       =         (kra2 + ktrem2 + kamp) * ksaw2
ka3       =         (kra3 + ktrem + kamp) * ksaw3
ka4       =         (kra4 + ktrem2 + kamp) * ksaw4
ka5       =         (kra5 + ktrem + kamp) * ksaw5
ka6       =         (kra6 + ktrem2 + kamp) * ksaw6
ka7       =         (kra7 + ktrem + kamp) * ksaw7
ka8       =         (kra8 + ktrem2 + kamp) * ksaw8
ka9       =         (kra9 + ktrem + kamp) * ksaw9
ka10      =         (kra10 + ktrem2 + kamp) * ksaw10
ka11      =         (kra11 + ktrem + kamp) * ksaw11
ka12      =         (kra12 + ktrem2 + kamp) * ksaw12
ka13      =         (kra13 + ktrem + kamp) * ksaw13
ka14      =         (kra14 + ktrem2 + kamp) * ksaw14
ka15      =         (kra15 + ktrem + kamp) * ksaw15
ka16      =         (kra16 + ktrem2 + kamp) * ksaw16

ka17      =         (kra17 + ktrem + kamp) * ksaw17
ka18      =         (kra18 + ktrem2 + kamp) * ksaw18
ka19      =         (kra19 + ktrem + kamp) * ksaw19
ka20      =         (kra20 + ktrem2 + kamp) * ksaw20
ka21      =         (kra21 + ktrem + kamp) * ksaw21
ka22      =         (kra22 + ktrem2 + kamp) * ksaw22
ka23      =         (kra23 + ktrem + kamp) * ksaw23
ka24      =         (kra24 + ktrem2 + kamp) * ksaw24
ka25      =         (kra25 + ktrem + kamp) * ksaw25
ka26      =         (kra26 + ktrem2 + kamp) * ksaw26
ka27      =         (kra27 + ktrem + kamp) * ksaw27
ka28      =         (kra28 + ktrem2 + kamp) * ksaw28
ka29      =         (kra29 + ktrem + kamp) * ksaw29
ka30      =         (kra30 + ktrem2 + kamp) * ksaw30
ka31      =         (kra31 + ktrem + kamp) * ksaw31
ka32      =         (kra32 + ktrem2 + kamp) * ksaw32

; pitch factor
kpitch2   =         ipitch + kplus
kpitch3   =         kpitch2 + kplus
kpitch4   =         kpitch3 + kplus
kpitch5   =         kpitch4 + kplus
kpitch6   =         kpitch5 + kplus
kpitch7   =         kpitch6 + kplus
kpitch8   =         kpitch7 + kplus
kpitch9   =         kpitch8 + kplus
kpitch10  =         kpitch9 + kplus
kpitch11  =         kpitch10 + kplus
kpitch12  =         kpitch11 + kplus
kpitch13  =         kpitch12 + kplus
kpitch14  =         kpitch13 + kplus
kpitch15  =         kpitch14 + kplus
kpitch16  =         kpitch15 + kplus

kpitch17  =         kpitch16 + kplus
kpitch18  =         kpitch17 + kplus
kpitch19  =         kpitch18 + kplus
kpitch20  =         kpitch19 + kplus
kpitch21  =         kpitch20 + kplus
kpitch22  =         kpitch21 + kplus
kpitch23  =         kpitch22 + kplus
kpitch24  =         kpitch23 + kplus
kpitch25  =         kpitch24 + kplus
kpitch26  =         kpitch25 + kplus
kpitch27  =         kpitch26 + kplus
kpitch28  =         kpitch27 + kplus
kpitch29  =         kpitch28 + kplus
kpitch30  =         kpitch29 + kplus
kpitch31  =         kpitch30 + kplus
kpitch32  =         kpitch31 + kplus

itable    =         10
; table content is an exponential segment from 0 to 1
kfactor1  tablei    kfactor, itable
kfactor2  tablei    kfactor + 1, itable
kfactor3  tablei    kfactor + 2, itable
kfactor4  tablei    kfactor + 3, itable
kfactor5  tablei    kfactor + 4, itable
kfactor6  tablei    kfactor + 5, itable
kfactor7  tablei    kfactor + 6, itable
kfactor8  tablei    kfactor + 7, itable
kfactor9  tablei    kfactor + 8, itable
kfactor10 tablei    kfactor + 9, itable
kfactor11 tablei    kfactor + 10, itable
kfactor12 tablei    kfactor + 11, itable
kfactor13 tablei    kfactor + 12, itable
kfactor14 tablei    kfactor + 13, itable
kfactor15 tablei    kfactor + 14, itable
kfactor16 tablei    kfactor + 15, itable

kfactor17 tablei    kfactor + 16, itable
kfactor18 tablei    kfactor + 17, itable
kfactor19 tablei    kfactor + 18, itable
kfactor20 tablei    kfactor + 19, itable
kfactor21 tablei    kfactor + 20, itable
kfactor22 tablei    kfactor + 21, itable
kfactor23 tablei    kfactor + 22, itable
kfactor24 tablei    kfactor + 23, itable
kfactor25 tablei    kfactor + 24, itable
kfactor26 tablei    kfactor + 25, itable
kfactor27 tablei    kfactor + 26, itable
kfactor28 tablei    kfactor + 27, itable
kfactor29 tablei    kfactor + 28, itable
kfactor30 tablei    kfactor + 29, itable
kfactor31 tablei    kfactor + 30, itable
kfactor32 tablei    kfactor + 31, itable

; freq variation
krf2      randi     kpitch2 * kfactor2, krff, 0
krf3      randi     kpitch3 * kfactor3, krff, 0
krf4      randi     kpitch4 * kfactor4, krff, 0
krf5      randi     kpitch5 * kfactor5, krff, 0
krf6      randi     kpitch6 * kfactor6, krff, 0
krf7      randi     kpitch7 * kfactor7, krff, 0
krf8      randi     kpitch8 * kfactor8, krff, 0
krf9      randi     kpitch9 * kfactor9, krff, 0
krf10     randi     kpitch10 * kfactor10, krff, 0
krf11     randi     kpitch11 * kfactor11, krff, 0
krf12     randi     kpitch12 * kfactor12, krff, 0
krf13     randi     kpitch13 * kfactor13, krff, 0
krf14     randi     kpitch14 * kfactor14, krff, 0
krf15     randi     kpitch15 * kfactor15, krff, 0
krf16     randi     kpitch16 * kfactor16, krff, 0

krf17     randi     kpitch17 * kfactor17, krff, 0
krf18     randi     kpitch18 * kfactor18, krff, 0
krf19     randi     kpitch19 * kfactor19, krff, 0
krf20     randi     kpitch20 * kfactor20, krff, 0
krf21     randi     kpitch21 * kfactor21, krff, 0
krf22     randi     kpitch22 * kfactor22, krff, 0
krf23     randi     kpitch23 * kfactor23, krff, 0
krf24     randi     kpitch24 * kfactor24, krff, 0
krf25     randi     kpitch25 * kfactor25, krff, 0
krf26     randi     kpitch26 * kfactor26, krff, 0
krf27     randi     kpitch27 * kfactor27, krff, 0
krf28     randi     kpitch28 * kfactor28, krff, 0
krf29     randi     kpitch29 * kfactor29, krff, 0
krf30     randi     kpitch30 * kfactor30, krff, 0
krf31     randi     kpitch31 * kfactor31, krff, 0
krf32     randi     kpitch32 * kfactor32, krff, 0

freqcont:
af2       =         kpitch2 + krf2
af3       =         kpitch3 + krf3
af4       =         kpitch4 + krf4
af5       =         kpitch5 + krf5
af6       =         kpitch6 + krf6
af7       =         kpitch7 + krf7
af8       =         kpitch8 + krf8
af9       =         kpitch9 + krf9
af10      =         kpitch10 + krf10
af11      =         kpitch11 + krf11
af12      =         kpitch12 + krf12
af13      =         kpitch13 + krf13
af14      =         kpitch14 + krf14
af15      =         kpitch15 + krf15
af16      =         kpitch16 + krf16

af17      =         kpitch17 + krf17
af18      =         kpitch18 + krf18
af19      =         kpitch19 + krf19
af20      =         kpitch20 + krf20
af21      =         kpitch21 + krf21
af22      =         kpitch22 + krf22
af23      =         kpitch23 + krf23
af24      =         kpitch24 + krf24
af25      =         kpitch25 + krf25
af26      =         kpitch26 + krf26
af27      =         kpitch27 + krf27
af28      =         kpitch28 + krf28
af29      =         kpitch29 + krf29
af30      =         kpitch30 + krf30
af31      =         kpitch31 + krf31
af32      =         kpitch32 + krf32

asig1     oscili    ka1, ipitch, 1
asig1a    oscili    ka1a, ipitch, 1
asig2     oscili    ka2, af2, 2
asig3     oscili    ka3, af3, 2
asig4     oscili    ka4, af4, 2
asig5     oscili    ka5, af5, 2
asig6     oscili    ka6, af6, 2
asig7     oscili    ka7, af7, 2
asig8     oscili    ka8, af8, 2
asig9     oscili    ka9, af9, 2
asig10    oscili    ka10, af10, 2
asig11    oscili    ka11, af11, 2
asig12    oscili    ka12, af12, 2
asig13    oscili    ka13, af13, 2
asig14    oscili    ka14, af14, 2
asig15    oscili    ka15, af15, 2
asig16    oscili    ka16, af16, 2

asig17    oscili    ka17, af17, 2
asig18    oscili    ka18, af18, 2
asig19    oscili    ka19, af19, 2
asig20    oscili    ka20, af20, 2
asig21    oscili    ka21, af21, 2
asig22    oscili    ka22, af22, 2
asig23    oscili    ka23, af23, 2
asig24    oscili    ka24, af24, 2
asig25    oscili    ka25, af25, 2
asig26    oscili    ka26, af26, 2
asig27    oscili    ka27, af27, 2
asig28    oscili    ka28, af28, 2
asig29    oscili    ka29, af29, 2
asig30    oscili    ka30, af30, 2
asig31    oscili    ka31, af31, 2
asig32    oscili    ka32, af32, 2

asum1     sum       asig1 * .25, asig3, asig5, asig7, asig9, asig11, asig13, asig15, asig17, asig19, asig21, asig23, asig25, asig27, asig29, asig31
asum2     sum       -asig1a * .25, asig2, asig4, asig6, asig8, asig10, asig12, asig14, asig16, asig18, asig20, asig22, \
                      asig24, asig26, asig28, asig30, asig32

; reverb
ar1, ar2  reverbsc  asum1 * .32, asum2 * .32, krevamp, israte * .5, israte, .7

; output
          outs ((asum1 + ar2)/32768)*0.603, ((asum2 + ar1)/32768)*0.603

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1
f 2 0 8193 10 1 0 0 .002 0 .006 .0003

f 10 0 512 8 0 512 1
f 11 0 512 8 0 512 100
f 12 0 512 8 1 512 .5
f 13 0 513 8 1 513 0

i 10 0 120
</CsScore>
</CsoundSynthesizer>
