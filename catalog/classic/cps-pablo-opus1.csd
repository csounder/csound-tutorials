<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-pablo-opus1.csd: Opus 1
; Frank Pablo. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Frank Pablo

; sr = 44100
; kr = 4410
; ksmps = 10

garvbsig  init      0                                           ; of instr1
garvbsig0 init      0                                           ; of instr1

garvbsig3 init      0                                           ; instr3
garvbsig03 init      0                                          ; instr3

garvbsig4l init      0                                          ; of instr4
garvbsig4r init      0                                          ; of instr4

garvbsig5d init      0                                          ; of instr5
garvbsig5u init      0                                          ; of instr5
garvbsig5g init      0                                          ; of instr5
garvbsig5d1 init      0                                         ; of instr5
garvbsig5u1 init      0                                         ; of instr5

          instr     1                                           ; sound that "cut itself" to 2 sounds

; pannning

kpanning  linseg    .6, p3*.30, .6, .5, 1, p3*.30, 1, p3*.20, 1, p3*.20, .5

; Noise generator
knoise    expseg    .01, p3*.20, .01, p3*.30, 07400, p3*.20, 07400, p3*.10, .01, p3*.10, .01 ; turned on and off
knoise1   expseg    .01, p3*.25, .01, p3*.30, 30000, p3*.20, 30000, p3*.15, .01, p3*.10, .01 ; turned on and off

anoise    rand      knoise, p8
anoise1   rand      knoise1, p8

; Noise filter

anoisef   butterlp  anoise, 5000
anoisef2  butterlp  anoisef, 5000
anoisef3  butterlp  anoisef2, 5000                              ; treble filter

anoise1f  butterlp  anoise1, 2000
anoise1f2 butterlp  anoise1f, 2000
anoise1f3 butterlp  anoisef2, 2000                              ; bass filter

; Volume
kvolgen   linseg    0, 3, 1, (p3*.3), 2, .3, 2, (p3*.35)-.3, 0, p3*.35, 0 ; treble carrier
kvolgentreb linseg    2, (p3*.3), 2, .3, 2, (p3*.35)-.3, 0, p3*.35, 0 ; and it's modulator

kvolgenbass linseg    0, 3, 4, (p3*.3) -3, 4, .3, 2, (p3*.27)-.3, 0, p3*.43, 0 ; bass carrier
kvolgenbasm linseg    3, (p3*.3), 3, .2, 3, (p3*.30)-.2, 3, p3*.40, 3 ; and it's modulator

; Freq changes

; ;;;;;;;;;;;;;;;;;;;;;;;;Addings
kbegin    linseg    p10, 10, 0                                  ; beggining

; ;;;;;;;;;;;;;;;;;;;;;;;;Side that goes down

kampvib1  expseg    p5/16, p3*.2, p5/16, p3*.15, 1, p3*.65, 1   ; vibrato's amplitude
kfreqvib1 expseg    .2, p3*.1, .2, p3*.1, .2, p3*.1, .2, .2, 2, p3, 2 ; vibrato's frequency
kvib1     randi     kampvib1, kfreqvib1, p8                     ; mod's vibrato

kmod      expseg    p6, p3*.1, p6, p3*.1, p7, p3*.1, p7, .3, .5, p3*.2, .5, p3*.2, .5, p3*.3, .5 ; from inharmonic to harmonic
kcarr     expseg    1, p3*.3, 1, .3, .5, p3*.2, .5, p3*.2, .5, p3*.3, .5 ; from the tonic to tonic/2 (p5 *xxx...)

; ;;;;;;;;;;;;;;;;;;;;;;;;;Side that goes up

; mod's vibrato
kampvib2  expseg    1, p3*.3, 1, .2, 120, p3*.2, 120, p3*.2, 120, p3*.3, 120
kfreqvib2 expseg    1, p3*.3, 1, .2, 40, p3*.2, 40, p3*.2, 40, p3*.3, 40
kvib2     randi     kampvib2, kfreqvib2, p8/2                   ; mod's vibrato

; carrier's vibrato
kampvibcarrier linseg    .5, p3*.3, .5, .2, 10, p3*3, 10, (p3*.3)-2, 10
kvibfreqcarrier linseg    .5, p3*.3, .5, .2, 1, p3*3, .5, (p3*.3)-2, 1
kvibcarrier1 randi     kampvibcarrier, kvibfreqcarrier, p8/4    ; carrier's vibrato

kmod1     expseg    p6, p3*.1, p6, p3*.1, p7, p3*.1, p7, .2, p9, p3*.2, p9*1.1, p3*.2, p9*1.1, p3*.3, p9 ; from inharmonic to harmonic
kcarr1    expseg    1, p3*.3, 1, .2, p9, p3*.2, p9*1.1, p3*.2, p9*1.1, p3*.3, p9 ; from the tonic to tonic*40 (p5 *xxx...)

; gen

amod      oscil3    p4*1.5, p5*kmod+anoisef3+kvib1, 1
asig      oscil3    kvolgenbass*p4, kcarr*p5+amod+kbegin+kvib1 +anoise1f3, 1 ; from the tonic to tonic/2 (p5 *xxx...)

amod1     oscil3    kvolgentreb*p4, p5*kmod1+anoise1+kvib2, 1
asig1     oscil3    kvolgen *p4, kcarr1*p5 +amod1+kbegin +anoisef3 +kvibcarrier1, 1 ; from the tonic to tonic*40 (p5 *xxx...)

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;Filter

kllinseg  linseg    0, p3*.3, 0, .3, 250, (p3*.7)-.3, 250
asig1f    butterhp  asig1, kllinseg
asig1f2   butterhp  asig1f, kllinseg
asig1f3   butterhp  asig1f2, kllinseg
asig1f4   butterhp  asig1f3, kllinseg
asig1f3   butterhp  asig1f4, kllinseg
asig1f5   butterhp  asig1f4, kllinseg
asig1f6   butterhp  asig1f5, kllinseg
asig1f7   butterhp  asig1f6, kllinseg
asig1f8   butterhp  asig1f7, kllinseg
asig1f9   butterhp  asig1f8, kllinseg
asig1f10  butterhp  asig1f9, kllinseg
asig1f11  butterhp  asig1f10, kllinseg
asig1f12  butterhp  asig1f11, kllinseg

          outs ((asig*(1-kpanning)+asig1f12*kpanning)/32768)*0.891, ((asig1f12*(1-kpanning)+asig*kpanning)/32768)*0.891

garvbsig  =         garvbsig   + asig*(1-kpanning)+asig1*kpanning
garvbsig0 =         garvbsig0   +asig1*(1-kpanning)+asig*kpanning

          endin

          instr     2                                           ; ------------------Noise generator------------------

knoise1   expseg    .001, p3*.05, 10000, p3*.35, 25000, p3*.30, 2000, p3*.3, .01 ; turned on and off

anoise1   rand      knoise1, p4

; filter

kband     expseg    1000, p3*.3, 100, p3*.2, 10, p3*.1, 10, p3*.4, .01
; band1
anoise1f  butterbp  anoise1, 300, kband
anoise1f2 butterbp  anoise1f, 300, kband
anoise1f3 butterbp  anoise1f2, 300, kband
; band2
anoise1g  butterbp  anoise1, 610, kband
anoise1g2 butterbp  anoise1g, 610, kband
anoise1g3 butterbp  anoise1g2, 610, kband
; band3
anoise1h  butterbp  anoise1, 920, kband
anoise1h2 butterbp  anoise1h, 920, kband
anoise1h3 butterbp  anoise1h2, 920, kband

          outs (((anoise1f3 +anoise1g3+anoise1h3)*2)/32768)*0.891, ((anoise1f3*0)/32768)*0.891

          endin

; ;;;;;;;;;;;;;;;;;;;;;;;;    PART II

          instr     3                                           ; sequences of sounds

; general variables
kar       =         p6

; Volume and frequency

; volume
kamp2     oscil     p4, 1/p3, p11

; frequency variation
kamp      expseg    p8, p3/2, p9, p3/2, p10
kvar0     randi     kamp, 1000, p7
asig0     oscili    kamp2, p5 + kvar0, 1

          if kar < 0 kgoto inarmonic
          if kar > 0 kgoto armonic

inarmonic:
k1        =         1.75
k2        =         3.2
k3        =         4.4

kvar1     randi     kamp, 1000, p7 * 2
asig1     oscili    kamp2 * .8, p5  * k1 + kvar1, 1
kvar2     randi     kamp, 1000, p7 * 3
kvar3     randi     kamp, 1000, p7 * 4
asig2     oscili    kamp2 * .65, p5 * k2 + kvar2, 1
asig3     oscili    kamp2 * .5, p5  * k3 + kvar3, 1

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;panning

kpanning  =         p12

          outs (((asig0 + asig1 + asig2 + asig3 )*kpanning)/32768)*0.891, (((asig0 + asig1 + asig2 + asig3 )*(1-kpanning))/32768)*0.891

garvbsig3 =         garvbsig +  (asig0 + asig1 + asig2 + asig3 )*(1-kpanning)
garvbsig03 =         garvbsig0 +  (asig0 + asig1 + asig2 + asig3 )*kpanning

          kgoto finalout

armonic:
k1        =         2.03
k2        =         3.01
k3        =         4.02

kvar1     randi     kamp, 1000, p7 * 2
kvar2     randi     kamp, 1000, p7 * 3
kvar3     randi     kamp, 1000, p7 * 4
asig1     oscili    kamp2 * .75, p5  * k1 + kvar1, 1
asig2     oscili    kamp2 * .65, p5  * k2 + kvar2, 1
asig3     oscili    kamp2 * .40, p5  * k3 + kvar3, 1

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;panning

kpanning  =         p12

          outs (((asig0 + asig1 + asig2 + asig3 )*kpanning)/32768)*0.891, (((asig0 + asig1 + asig2 + asig3 )*(1-kpanning))/32768)*0.891

garvbsig3 =         garvbsig  +  (asig0 + asig1 + asig2 + asig3  )*(1-kpanning)
garvbsig03 =         garvbsig0   +  (asig0 + asig1 + asig2 + asig3 )*kpanning
finalout:

          endin

; sound that rounds and change to pulses
          instr     4

; GBUZZ instrument

; Direction's movement
          if p8 = 1 kgoto left
          if p8 = 0 kgoto right

left:

; Frequency
krandfreq randi     1, 1, p5*.01                                ; rand variaton of the gbuzz frequency
kfreq     expseg    p4, p3*.2, p5, p3*.24, 9, p3*.26, 1, p3*.3, 1 ; from sound to pulse
; Brightness
kbrightness =         1
; Volume
kvol      linseg    .01, 6, p9, p3-.01, p9
; Gbuzz
a1        gbuzz     kvol, kfreq+krandfreq, (sr/kfreq)/2, 1, kbrightness, 1
; Filtering
kfilter   linseg    p7, p3*.1, p7, p3*.2, p7, p3*.7, p7

afilter   butterbp  a1, p6, kfilter
afilter2  butterbp  afilter, p6, kfilter
afilter3  butterbp  afilter2, p6, kfilter
afilter4  butterbp  afilter3, p6, kfilter
afilter5  butterbp  afilter4, p6, kfilter
afilter6  butterbp  afilter5, p6, kfilter
afilter7  butterbp  afilter6, p6, kfilter
afilter8  butterbp  afilter7, p6, kfilter
afilter9  butterbp  afilter8, p6, kfilter
afilter10 butterbp  afilter9, p6, kfilter
afilter11 butterbp  afilter10, p6, kfilter
afilter12 butterbp  afilter11, p6, kfilter

; Volume
kvolume   linseg    4, p3*.25, 4, p3*.25, 20, p3*.2, 60, p3*.3, 60

; First panning (with oscilator)
kvaroscil expseg    .5, p3*.4, .5, p3*.35, .01, p3*.15, .01
koscil    oscil     kvaroscil, .25, 1
koscil2   =         koscil + .5

; Second panning (with random)
klinsegpann expseg    .01, p3*.2, .01, p3*.1, .5, p3*.7, .5
krandpann randi     klinsegpann, .1, p5*.01
kpanning  =         krandpann + .5
; Outs
          outs ((afilter12*kvolume*kpanning *(1-koscil2))/32768)*0.891, ((afilter12*kvolume*(1-kpanning) * koscil2)/32768)*0.891

garvbsig4l =         garvbsig4l +afilter12 * kvolume*kpanning *  (1-koscil2)
garvbsig4r =         garvbsig4r +  .5* afilter12*kvolume*(1-kpanning) * koscil2
          kgoto finalout

right:
; Frequency
krandfreq randi     1, 1, p5*.01                                ; rand variaton of the gbuzz frequency
kfreq     expseg    p4, p3*.2, p5, p3*.25, 10, p3*.25, 1, p3*.3, 1 ; from sound to pulse
; Brightness
kbrightness =         1
; Volume
kvol      linseg    .01, 6, p9, p3-.01, p9
; Gbuzz
a1        gbuzz     kvol, kfreq+krandfreq, (sr/kfreq)/2, 1, kbrightness, 1
; Filtering
kfilter   linseg    p7, p3*.1, p7, p3*.2, p7, p3*.7, p7

afilter   butterbp  a1, p6, kfilter
afilter2  butterbp  afilter, p6, kfilter
afilter3  butterbp  afilter2, p6, kfilter
afilter4  butterbp  afilter3, p6, kfilter
afilter5  butterbp  afilter4, p6, kfilter
afilter6  butterbp  afilter5, p6, kfilter
afilter7  butterbp  afilter6, p6, kfilter
afilter8  butterbp  afilter7, p6, kfilter
afilter9  butterbp  afilter8, p6, kfilter
afilter10 butterbp  afilter9, p6, kfilter
afilter11 butterbp  afilter10, p6, kfilter
afilter12 butterbp  afilter11, p6, kfilter

; Volume
kvolume   linseg    4, p3*.25, 4, p3*.25, 20, p3*.2, 60, p3*.3, 60

; PANNINGS
; First panning (with oscilator)
kvaroscil expseg    .5, p3*.4, .4, p3*.35, .01, p3*.15, .01
koscil    oscil     kvaroscil, .25, 1
koscil2   =         koscil + .5

; Second panning (with random)
klinsegpann expseg    .01, p3*.205, .01, p3*.095, .5, p3*.7, .5
krandpann randi     klinsegpann, .1, p5*.03
kpanning  =         krandpann + .5

; Outs
          outs ((afilter12*kvolume*kpanning  * koscil2)/32768)*0.891, ((afilter12*kvolume*(1-kpanning) *(1-koscil2))/32768)*0.891

garvbsig4r =         garvbsig4r   + .5* afilter12*kvolume*(1-kpanning) *(1-koscil2)
garvbsig4l =         garvbsig4l    + .5* afilter12*kvolume*  kpanning  *     koscil2
finalout:
          endin

          instr     5                                           ; pulses that change to sounds

idir      =         p9

; Gbuzz instrument
; frequency
krandh    linseg    0, p3*.25, 0, p3*.1, 10, p3*.65, 10         ; amplitude of the random variation of the frecuency
krandfreq randh     krandh, 3, p4*.01                           ; random variation of the frequency

kfundenv  linseg    1, p3*.001, 1, p3*.227, 1, p3*.0227, 1, p3* .16, p4*.5, p3*.16, p4, p3*.24, p4 ; frequency envelope

; brightness
ibrightness =         1

; Direction
          if idir < 0 kgoto down
          if idir > 0 kgoto up

down:

; Volumen
kvol      expseg    .01, p3*  .001, p5*.1, p3*.09, p5*.1, p3*.09, p5*20, p3*.34, p5*.4, p3*.47, p5*.1
; Principal
a1        gbuzz     kvol, kfundenv+krandfreq, (sr/kfundenv/2), 1, ibrightness, 1

; Filters
; Bandfilter
kfilter   linseg    p6, p3*.5, p6, 10, p7*.15, p3*.25-3, p7*.15, p3*.25, p7*.15

kcenter   linseg    p8, p3*.4, p8, p3*.2, p8*.8, p3*.4, p8*.8
afilter   butterbp  a1, kcenter, kfilter
afilter2  butterbp  afilter, kcenter, kfilter
afilter3  butterbp  afilter2, kcenter, kfilter
afilter4  butterbp  afilter3, kcenter, kfilter
afilter5  butterbp  afilter4, kcenter, kfilter
afilter6  butterbp  afilter5, kcenter, kfilter
afilter7  butterbp  afilter6, kcenter, kfilter
afilter8  butterbp  afilter7, kcenter, kfilter
afilter9  butterbp  afilter8, kcenter, kfilter
afilter10 butterbp  afilter9, kcenter, kfilter
afilter11 butterbp  afilter10, kcenter, kfilter
afilter12 butterbp  afilter11, kcenter, kfilter

; Lowpassfilter

klow      linseg    1100, p3*.5, 1100, p3*.5, 1100
afilter13 butterlp  afilter12, klow
afilter14 butterlp  afilter13, klow
afilter15 butterlp  afilter14, klow
afilter16 butterlp  afilter15, klow
afilter17 butterlp  afilter16, klow
afilter18 butterlp  afilter17, klow
afilter19 butterlp  afilter18, klow
afilter20 butterlp  afilter19, klow
afilter21 butterlp  afilter20, klow
afilter22 butterlp  afilter21, klow
afilter23 butterlp  afilter22, klow
afilter24 butterlp  afilter23, klow

; panning
kpanning  linseg    0, p3*.3, 0, p3*.3, -.5, p3*.4, -.5         ; from center to the sides
kpanning0 =         .5 + kpanning                               ; centralization

; randpanning
kini      linseg    0, p3*.5, 0, p3*.2, .5, p3*.2, 1            ; initialization of the rand movement
kampr     linseg    0, p3*.5, 0, p3*.2, .5, p3*.2, .5           ; amplitud of the rand mov. left-right
krand     randi     kampr, .5, .01                              ; rand movement
krand0    =         (.5 + krand)*kini                           ; centralization of the rand

kpannfinal =         kpanning0 + krand0

kvolume   linseg    20, p3*.2, 60, p3*.3, 350, p3*.5, 350
          outs ((afilter24*kvolume*kpannfinal)/32768)*0.891, ((afilter24*kvolume*(1-kpannfinal))/32768)*0.891

garvbsig5d =         garvbsig5d  +  afilter24*3

garvbsig5d1 =         garvbsig5d1  +  afilter24*3

          kgoto finalout

up:

; Volumen
kvol      expseg    .01, p3*.001, p5*50, p3*.034, p5*200, p3*.034, p5*600, p3*.068, p5*1200, p3*.113, p5*1000, \
                      p3*.136, p5*500, p3*.068, p5*200, p3*.045, p5*100, p3*.034, p5*10, p3*.034, p5*2, p3*.113, \
                      p5*.4, p3*.227, p5*.3, p3*.068, p5*.3

; Principal
a1        gbuzz     kvol, kfundenv+krandfreq, (sr/kfundenv/2), 1, ibrightness, 1

; Filters
; Bandfilter
kfilter   expseg    p6, p3*.5, p6, 10, p7, p3*.25-3, p7*.3, p3*.25, p7*.3

afilter   butterbp  a1, p8, kfilter
afilter2  butterbp  afilter, p8, kfilter
afilter3  butterbp  afilter2, p8, kfilter
afilter4  butterbp  afilter3, p8, kfilter
afilter5  butterbp  afilter4, p8, kfilter
afilter6  butterbp  afilter5, p8, kfilter
afilter7  butterbp  afilter6, p8, kfilter
afilter8  butterbp  afilter7, p8, kfilter
afilter9  butterbp  afilter8, p8, kfilter
afilter10 butterbp  afilter9, p8, kfilter
afilter11 butterbp  afilter10, p8, kfilter
afilter12 butterbp  afilter11, p8, kfilter

; Highpassfilter
khigh     linseg    1100, p3*.5, 1100, p3*.5, 1100
afilter13 butterhp  afilter12, khigh
afilter14 butterhp  afilter13, khigh
afilter15 butterhp  afilter14, khigh
afilter16 butterhp  afilter15, khigh
afilter17 butterhp  afilter16, khigh
afilter18 butterhp  afilter17, khigh
afilter19 butterhp  afilter18, khigh
afilter20 butterhp  afilter19, khigh
afilter21 butterhp  afilter20, khigh
afilter22 butterhp  afilter21, khigh
afilter23 butterhp  afilter22, khigh
afilter24 butterhp  afilter23, khigh

; panning
kpanning  linseg    0, p3*.3, 0, p3*.3, -.5, p3*.4, -.5         ; from center to the sides
kpanning0 =         .5 + kpanning                               ; centralization

; randpanning
kini      linseg    0, p3*.5, 0, p3*.2, .5, p3*.2, 1            ; initialization of the rand movement
kampr     linseg    0, p3*.4, 0, p3*.2, .5, p3*.4, .5           ; amplitud of the rand mov. left-right
krand     randi     kampr, .5, .01                              ; rand movement
krand0    =         (.5 + krand)*kini                           ; centralization of the rand

kpannfinal =         kpanning0 + krand0

garvbsig5u =         garvbsig5u  + afilter24*3

garvbsig5u1 =         garvbsig5u1  + afilter24*3

kvolume   linseg    20, 23, 90, 8, 200, 5, 40, 23.2, 140
          outs ((afilter24*kvolume*(1-kpannfinal))/32768)*0.891, ((afilter24*kvolume*kpannfinal)/32768)*0.891

finalout:
          endin

          instr     97                                          ; reverb that disappears

asigd     reverb    garvbsig5d, 3

asigru    reverb    garvbsig5u, 3

; Panning

kgen      linseg    1, 16, 1, 4, 0, 40, 0
          outs (((asigru+asigd)*kgen)/32768)*0.891, (((asigru+asigd)*kgen)/32768)*0.891

garvbsig5d =         0
garvbsig5u =         0

          endin

          instr     93

asigr0    reverb    garvbsig03 *.3, 3
asigr     reverb    garvbsig3 * .3, 3

          outs      (asigr0/32768)*0.891, (asigr/32768)*0.891

garvbsig3 =         0
garvbsig03 =         0
          endin

          instr     98                                          ; reverb que aparece

asigd     reverb    garvbsig5d1, 5
asigru    reverb    garvbsig5u1, 5

; Panning

ksides    linseg    0, 13, 0, 5, 1, 30, 1

          outs ((asigd*ksides)/32768)*0.891, ((asigru*ksides)/32768)*0.891

garvbsig5d1 =         0
garvbsig5u1 =         0
          endin

          instr     99

klinseg   linseg    4, 30, 4, .3, 6, 90, 6
asigr     reverb    garvbsig * .3, klinseg

klinseg2  expseg    3, 28, 3, .5, 1, 6, 3, 30, 3
asigr0    reverb    garvbsig0 *.3, klinseg2
          outs      (asigr/32768)*0.891, (asigr0/32768)*0.891

garvbsig  =         0
garvbsig0 =         0
          endin

          instr     104                                         ; reverb que aparece

kamp      linseg    0, p3*.25, 0, p3*.1, 1, p3*.65, 1

asigr     reverb    garvbsig4r, .5

klow      linseg    1500, p3, 1500
afilter13 butterlp  asigr, klow
afilter14 butterlp  afilter13, klow
afilter15 butterlp  afilter14, klow
afilter16 butterlp  afilter15, klow
afilter17 butterlp  afilter16, klow
afilter18 butterlp  afilter17, klow
asigl     reverb    garvbsig4l, .5
afilter19 butterlp  asigl, klow
afilter20 butterlp  afilter19, klow
afilter21 butterlp  afilter20, klow
afilter22 butterlp  afilter21, klow
afilter23 butterlp  afilter22, klow
afilter24 butterlp  afilter23, klow

; amplitude

          outs ((afilter24*kamp)/32768)*0.891, ((afilter18*kamp)/32768)*0.891

          endin
</CsInstruments>
<CsScore>
f 1 0. 4096. 10. 1.
f 2 0. 513. 7. 0. 256. 1. 257. 0.01
f 3 0. 513. 5. 1. 400. 0.2 113. 0.001
f 4 0. 513. 5. 0.01 505. 1. .01 0.01 7.99 .01
f 5 0. 513. 5. 1. 500. 1. 5. 0.05 8. 0.01
f 6 0. 513. 5. 1. 256. 0.1 250. 1. 7. 0.01
f 7 0. 513. 5. 0.01 156. 0.5 100. 0.8 100. 0.5 157. 0.01
f 8 0. 8192. 9. 1. 1. 90.

; sound that "mitpatzel"
; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15
i 1 0. 90.3 700. 150. 1. 1. 0.1 8. 15.
i 1 0. 90.6 700. 150. 1. 1. 0.2 8. 10.
i 1 0. 90.9 700. 150. 1. 1. 0.3 8. 20.
i 1 0. 91.2 700. 150. 1. 1. 0.4 8. -25.
i 1 0. 91.5 700. 150. 1. 1. 0.5 8. -15.
i 1 0. 91.8 700. 150. 1. 1. 0.6 8. 20.
i 1 0. 92.1 700. 150. 1. 1. 0.7 8. 25.
i 1 0. 92.4 700. 150. 1. 1. 0.8 8. 12.

; noise
i 2 40. 36. 0.1 0.

; sequence of sounds
i 3 70  50.  2000. 450.  1.  0.08 76.   100. 1000. 7. 0.
i 3 110 20.  2000. 150.  1.  0.08 1000. 76.  16.   3. 0.5
i 3 120 20.  2000. 150.  -1. 0.08 10.   56.  1000. 3. 0.75
i 3 130 20.  700.  1200. 1.  0.08 1000. 200. 1000. 3. 1.
i 3 140 10.1 1000. 1200. -1. 0.08 16.   76.  1000. 4. 1.

i 3 150 25. 800. 450. -1. 0.08 200. 80. 50. 3. 0.
; I 3 155 10. 600. 500. -1. 0.08 1000. 56. 10. 4. 0.
; I 3 160 10. 2000. 150. 1. 0.08 76. 200. 76. 4. 0.75
i 3 165 10. 1000. 450. 1. 0.08 76. 100. 1000. 4. 0.25

i 3 174.894 5. 300.  900. -1. 0.08 220. 276. 216. 5. 0.
i 3 177.42  5. 500.  500. -1. 0.08 210. 226. 220. 5. 1.
i 3 179.913 5. 1000. 250. -1. 0.08 176. 176. 176. 5. 0.25
i 3 182.457 5. 600.  450. -1. 0.08 176. 176. 176. 5. 0.75

i 3 185.955 2.5 600. 640. -1. 0.08 176.    176.    176.    5. 0.3
i 3 186.884 2.5 500. 440. -1. 0.08 174.211 174.211 174.211 5. 0.7
i 3 187.998 2.5 500. 760. -1. 0.08 172.421 172.421 172.421 5. 0.4
i 3 188.886 2.5 600. 330. -1. 0.08 170.632 170.632 170.632 5. 0.6

i 3 190.378 1. 560. 600. -1. 0.08 168.842 168.842 168.842 5. 0.4
i 3 190.894 1. 900. 200. -1. 0.08 167.053 167.053 167.053 5. 0.6
i 3 191.493 1. 800. 300. -1. 0.08 165.263 165.263 165.263 5. 0.5
i 3 191.938 1. 600. 400. -1. 0.08 163.474 163.474 163.474 5. 0.5

i 3 192.121 0.5 330. 700. -1. 0.08 161.684 161.684 161.684 5. 0.4
i 3 192.381 0.5 700. 250. -1. 0.08 159.895 159.895 159.895 5. 0.6
i 3 192.944 0.5 600. 400. -1. 0.08 158.105 158.105 158.105 5. 0.5
i 3 193.106 0.5 500. 300. -1. 0.08 156.316 156.316 156.316 5. 0.5

i 3 193.369 0.5 200. 400. -1. 0.08 154.526 154.526 154.526 5. 0.2
i 3 193.742 0.5 700. 300. -1. 0.08 152.737 152.737 152.737 5. 0.8
i 3 193.858 0.5 550. 200. -1. 0.08 150.947 150.947 150.947 5. 0.9
i 3 194.195 0.5 440. 300. -1. 0.08 149.158 149.158 149.158 5. 0.1

i 3 194.421 0.5 200. 500. -1. 0.08 147.368 147.368 147.368 5. 0.3
i 3 194.635 0.5 500. 330. -1. 0.08 145.579 145.579 145.579 5. 0.6
i 3 194.992 0.5 350. 270. -1. 0.08 143.789 143.789 143.789 5. 0.8
i 3 195.161 0.5 340. 320. -1. 0.08 142.    142.    142.    5. 0.3

i 3 194.43  0.5 200. 340. -1. 0.08 140.211 140. 140. 5. 0.3
i 3 194.705 0.5 300. 400. -1. 0.08 138.421 138. 138. 5. 0.7
i 3 194.907 0.5 300. 200. -1. 0.08 136.632 136. 136. 5. 0.9
i 3 195.153 0.5 280. 330. -1. 0.08 134.842 134. 134. 5. 0.2

i 3 195.33 0.5 200. 300. -1. 0.08 133.053 133. 133. 5. 0.3
i 3 195.6  0.5 500. 300. -1. 0.08 131.263 131. 131. 5. 0.6
i 3 195.7  0.5 350. 200. -1. 0.08 129.474 129. 129. 5. 0.8
i 3 195.9  0.5 340. 300. -1. 0.08 127.684 127. 127. 5. 0.1

i 3 196.38 0.5 200. 400. -1. 0.08 125.895 125. 125. 5. 0.2
i 3 196.65 0.5 400. 300. -1. 0.08 124.105 124. 124. 5. 0.7
i 3 196.75 0.5 300. 200. -1. 0.08 122.316 122. 122. 5. 0.5
i 3 196.92 0.5 300. 350. -1. 0.08 120.526 120. 120. 5. 0.2

i 3 197.3 0.5 200. 300. -1. 0.08 118.737 118. 118. 5. 0.3
i 3 197.6 0.5 300. 300. -1. 0.08 116.947 116. 116. 5. 0.9
i 3 197.7 0.5 400. 200. -1. 0.08 115.158 115. 115. 5. 0.3
i 3 197.9 0.5 300. 200. -1. 0.08 113.368 113. 113. 5. 0.2

i 3 198.1  0.5 200. 250. -1. 0.08 111.579 111. 111. 5. 0.3
i 3 198.2  0.5 300. 280. -1. 0.08 109.789 109. 109. 5. 0.9
i 3 198.35 0.5 400. 300. -1. 0.08 108.    108. 108. 5. 0.3
i 3 198.6  0.5 300. 220. -1. 0.08 106.211 106. 106. 5. 0.2

i 3 198.1  0.5 200. 200. -1. 0.08 104.421 104. 104. 5. 0.3
i 3 198.2  0.5 200. 280. -1. 0.08 102.632 102. 102. 5. 0.9
i 3 198.35 0.5 300. 320. -1. 0.08 100.842 100. 100. 5. 0.3
i 3 198.6  0.5 400. 240. -1. 0.08 99.053  99.  99.  5. 0.2

i 3 198.85 0.5 200. 280. -1. 0.08 97.263 97. 97. 5. 0.3
i 3 199    0.5 200. 250. -1. 0.08 95.474 95. 95. 5. 0.9
i 3 199.2  0.5 400. 220. -1. 0.08 93.684 93. 93. 5. 0.3
i 3 199.35 0.5 300. 300. -1. 0.08 91.895 91. 91. 5. 0.2

i 3 199.5  0.5 200. 270. -1. 0.08 90.105 90. 90. 5. 0.3
i 3 199.7  0.5 400. 250. -1. 0.08 88.316 88. 88. 5. 0.9
i 3 199.95 0.5 200. 320. -1. 0.08 86.526 86. 86. 5. 0.3
i 3 200.1  0.5 300. 200. -1. 0.08 84.737 84. 84. 5. 0.2

i 3 200.188 0.5 200. 230. -1. 0.08 82.947 82. 82. 5. 0.3
i 3 200.277 0.5 250. 200. -1. 0.08 81.158 81. 81. 5. 0.9
i 3 200.427 0.5 200. 250. -1. 0.08 79.368 79. 79. 5. 0.3
i 3 200.478 0.5 250. 200. -1. 0.08 77.579 77. 77. 5. 0.2

i 3 200.588 0.5 200. 230. -1. 0.08 75. 75. 75. 5. 0.3
i 3 200.677 0.5 250. 200. -1. 0.08 74. 74. 74. 5. 0.9
i 3 200.827 0.5 200. 250. -1. 0.08 72. 72. 72. 5. 0.3
i 3 200.878 0.5 250. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.023 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.109 0.5 200. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.242 0.5 200. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.316 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.423 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.479 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.665 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.693 0.5 220. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 201.723 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 201.809 0.5 200. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 201.942 0.5 200. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.016 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.123 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.179 0.5 230. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 202.365 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.393 0.5 220. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.488 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.577 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 202.727 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.778 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 202.888 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 202.977 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.127 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.178 0.5 237.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 203.323 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.409 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.542 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.616 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 203.723 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.779 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 203.965 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 203.993 0.5 209.  200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 204.023 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.109 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 204.242 0.5 190.  200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.316 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 204.423 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.479 0.5 218.5 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 204.665 0.5 190.  230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 204.693 0.5 209.  200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.023 0.5 200. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.109 0.5 199. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.242 0.5 198. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.316 0.5 197. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.423 0.5 196. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.479 0.5 195. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.665 0.5 194. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.693 0.5 193. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 205.723 0.5 192. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 205.809 0.5 191. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 205.942 0.5 190. 250. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.016 0.5 189. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.123 0.5 188. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.179 0.5 187. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 206.365 0.5 186. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.393 0.5 185. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.488 0.5 184. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.577 0.5 183. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 206.727 0.5 182. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.778 0.5 181. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 206.888 0.5 180. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 206.977 0.5 179. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.127 0.5 178. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.178 0.5 177. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 207.323 0.5 176. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.409 0.5 175. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.542 0.5 174. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.616 0.5 173. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 207.723 0.5 172. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.779 0.5 171. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 207.965 0.5 170. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 207.993 0.5 169. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.023 0.5 168. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.109 0.5 167. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 208.242 0.5 166. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.316 0.5 165. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.423 0.5 164. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.479 0.5 163. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 208.665 0.5 162. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.693 0.5 161. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 208.823 0.5 176. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 208.909 0.5 175. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.042 0.5 174. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.116 0.5 173. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.223 0.5 172. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.279 0.5 171. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.465 0.5 170. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.493 0.5 169. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.523 0.5 168. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.609 0.5 167. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 209.742 0.5 166. 200. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.816 0.5 165. 200. -1. 0.08 70. 70. 70. 5. 0.2

i 3 209.923 0.5 164. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 209.979 0.5 163. 200. -1. 0.08 70. 70. 70. 5. 0.9
i 3 210.165 0.5 162. 230. -1. 0.08 70. 70. 70. 5. 0.3
i 3 210.193 0.5 161. 200. -1. 0.08 70. 70. 70. 5. 0.2

; sound that rounds and change to pulses
; kfundenv
; ;p0   p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 15
i 4 200.01 40. 50.    54.  1000. 200. 0. 4000. 0.
i 4 200.02 40. 50.133 53.8 1000. 200. 0. 4000. 0.
i 4 200.01 42  50.267 53.6 1000. 200. 0. 4000. 0.
i 4 200.03 42  50.4   53.4 1000. 200. 0. 4000. 0
i 4 200.02 44  50.533 53.2 1000. 200. 0. 4000. 0.
i 4 200.04 44  50.667 53.  1000. 200. 0. 4000. 0.
i 4 200.03 46  50.8   52.8 1000. 200. 0. 4000. 0.
i 4 200.01 46  50.933 52.6 1000. 200. 0. 4000. 0.
i 4 200.02 48  51.067 52.4 1000. 200. 0. 4000. 0.
i 4 200.02 48  51.2   52.2 1000. 200. 0. 4000. 0.
i 4 200.02 52  51.333 52.  1000. 200. 0. 4000. 0.
i 4 200.02 52  51.467 51.8 1000. 200. 0. 4000. 0

; P0p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14 p15
i 4 200.01 40. 50.    54.  600. 200. 1. 4000. 0.
i 4 200.02 40. 50.133 53.8 600. 200. 1. 4000. 0.
i 4 200.01 42  50.267 53.6 600. 200. 1. 4000. 0.
i 4 200.03 42  50.4   53.4 600. 200. 1. 4000. 0
i 4 200.02 44  50.533 53.2 600. 200. 1. 4000. 0.
i 4 200.04 44  50.667 53.  600. 200. 1. 4000. 0.
i 4 200.03 46  50.8   52.8 600. 200. 1. 4000. 0.
i 4 200.01 46  50.933 52.6 600. 200. 1. 4000. 0.
i 4 200.02 48  51.067 52.4 600. 200. 1. 4000. 0.
i 4 200.02 48  51.2   52.2 600. 200. 1. 4000. 0.
i 4 200.02 52  51.333 52.  600. 200. 1. 4000. 0.
i 4 200.02 52  51.467 51.8 600. 200. 1. 4000. 0

; sound that begins like pulse and finish like sound
i 5     245  58     50   300   200 5000   1000 1
i 5     .    .      51.5 300   200 5000   1000 .
i 5     .    .      53   300   200 5000   1000 .
i 5     .    .      54.5 300   200 5000   1000 .
i 5     .    .      55.5 300   200 5000   1000 .
i 5     .    .      56   300   200 5000   1000 .

i 5 245 58. 50.5 500 200 5000 1000 -1
i 5 .   .   52   500 200 5000 1000 .
i 5 .   .   53.5 500 200 5000 1000 .
i 5 .   .   54   500 200 5000 1000 .
i 5 .   .   55   500 200 5000 1000 .
i 5 .   .   55.5 500 200 5000 1000 .

i 98  262 50
i 100 262 50
i 99  0.  350
</CsScore>
</CsoundSynthesizer>
