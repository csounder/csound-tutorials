<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-prkshn.csd: Prkshn
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gksound   init      0                ; Sound menu, 0 to 3
gkenv     init      1                ; Envelope menu, 0 to 6
gknoisefilt_ init      10000         ; Noise filter cutoff, 200 to 17000
gknoisefilt init      10000
gknoisepanfreq_ init      6.5        ; Noise pan frequency, 0.5 to 300
gknoisepanfreq init      6.5
gkchordpitch_ init      140          ; Chord root pitch, 10 to 5000
gkchordpitch init      140
gkchordphs_ init      100            ; Chord phase offset frequency, 0.5 to 1000
gkchordphs init      100
gkcompindex_ init      1             ; Composite FM index, 0.1 to 50
gkcompindex init      1
gkcompcarrier_ init      620         ; Composite FM carrier, 100 to 800
gkcompcarrier init      620
gkrissetfreq_ init      0.02         ; Glissando frequency, 0.001 to 7
gkrissetfreq init      0.02
gkrissetosc_ init      1000          ; Glissando root, 400 to 2000
gkrissetosc init      1000

; Original GUI channel defaults; native owner reapplies current state before prime.

          seed      0

          turnon    10
          instr     1999             ; the end
          event_i   "e", 0, 12
          endin

          instr     10               ; from Max / MSP

giamp     =         1
kActive   =         active(1)

          if(gksound==0)then

gks1      =         1                ; Noise
gks2      =         0                ; Chord
gks3      =         0                ; Composite
gks4      =         0                ; Glissando

          elseif(gksound==1)then

gks1      =         0                ; Noise 2
gks2      =         1                ; Chord 2
gks3      =         0                ; Composite
gks4      =         0                ; Glissando

          elseif(gksound==2)then

gks1      =         0                ; Noise 2
gks2      =         0                ; Chord
gks3      =         1                ; Composite 2
gks4      =         0                ; Glissando

          elseif(gksound==3)then

gks1      =         0                ; Noise 2
gks2      =         0                ; Chord
gks3      =         0                ; Composite
gks4      =         1                ; Glissando 2

          endif

          if(gkenv==0)then

gke1      =         1
gke2      =         0
gke3      =         0
gke4      =         0
gke5      =         0
gke6      =         0
gke7      =         0

          elseif(gkenv==1)then

gke1      =         0
gke2      =         1
gke3      =         0
gke4      =         0
gke5      =         0
gke6      =         0
gke7      =         0

          elseif(gkenv==2)then

gke1      =         0
gke2      =         0
gke3      =         1
gke4      =         0
gke5      =         0
gke6      =         0
gke7      =         0

          elseif(gkenv==3)then

gke1      =         0
gke2      =         0
gke3      =         0
gke4      =         1
gke5      =         0
gke6      =         0
gke7      =         0

          elseif(gkenv==4)then

gke1      =         0
gke2      =         0
gke3      =         0
gke4      =         0
gke5      =         1
gke6      =         0
gke7      =         0

          elseif(gkenv==5)then

gke1      =         0
gke2      =         0
gke3      =         0
gke4      =         0
gke5      =         0
gke6      =         1
gke7      =         0

          elseif(gkenv==6)then

gke1      =         0
gke2      =         0
gke3      =         0
gke4      =         0
gke5      =         0
gke6      =         0
gke7      =         1

          endif

gknoisefilt port      gknoisefilt_, .1

gknoisepanfreq port      gknoisepanfreq_, .1

gkchordpitch port      gkchordpitch_, .1

gkchordphs port      gkchordphs_, .1

gkcompindex port      gkcompindex_, .1

gkcompcarrier port      gkcompcarrier_, .1

gkrissetfreq port      gkrissetfreq_, .1

gkrissetosc port      gkrissetosc_, .1

          endin

          instr     1                ; Mh Perc

; NOISE

knamp     =         .25
knbeta    =         1
annoise   fractalnoise knamp, knbeta

knfreq    =         gknoisefilt      ; 10000
anfilt    butterlp  annoise, knfreq

kncps     =         gknoisepanfreq   ; 6.5
knpan     gaussi    1, 1, kncps

anleft, anright pan2      anfilt, knpan

; outs (afilt+aleft)/2, (afilt+aright)/2

anoiseleft =         (anfilt+anleft)/2
anoiseright =         (anfilt+anright)/2

; CHORD

kcmod     lfo       1, gkchordphs    ; 100

kccps     =         gkchordpitch     ; 140
kcfn      =         1
kcphs     =         kcmod

acosc1    osciliktp kccps, kcfn, kcphs
acosc2    osciliktp kccps*5/4, kcfn, -kcphs

achordleft =         acosc1*.8
achordright =         acosc2*.8

; outs aleft, aright

; FM

kfindex   =         gkcompindex
kflfo2    lfo       10, 35, 1
kffreq    =         50*kflfo2
kfmod     oscili    kfindex, kffreq, 1
afcar     oscili    .7, gkcompcarrier*kfmod, 1 ; 620

kflfo     lfo       1, .35, 0
affilt    butterbp  afcar, 1000+(kflfo*1000), 1000

kfpan     lfo       1, 9.5
kfpan     =         kfpan*kflfo
afmright, afmleft pan2      affilt, kfpan

; outs aleft, aright

; GLISSANDO

kgcps     =         gkrissetfreq     ; .02

kgph1     phasor    kgcps, 0
kgph2     phasor    kgcps, .125
kgph3     phasor    kgcps, .25
kgph4     phasor    kgcps, .375
kgph5     phasor    kgcps, .5
kgph6     phasor    kgcps, .625
kgph7     phasor    kgcps, .75
kgph8     phasor    kgcps, .875

kgamp1    tablei    kgph1*4096, 2
kgamp2    tablei    kgph2*4096, 2
kgamp3    tablei    kgph3*4096, 2
kgamp4    tablei    kgph4*4096, 2
kgamp5    tablei    kgph5*4096, 2
kgamp6    tablei    kgph6*4096, 2
kgamp7    tablei    kgph7*4096, 2
kgamp8    tablei    kgph8*4096, 2

kgoscpitch =         gkrissetosc     ; 1000

agosc1    oscil     kgamp1, kgoscpitch*(1-kgph1), 1
agosc2    oscil     kgamp2, kgoscpitch*(1-kgph2), 1
agosc3    oscil     kgamp3, kgoscpitch*(1-kgph3), 1
agosc4    oscil     kgamp4, kgoscpitch*(1-kgph4), 1
agosc5    oscil     kgamp5, kgoscpitch*(1-kgph5), 1
agosc6    oscil     kgamp6, kgoscpitch*(1-kgph6), 1
agosc7    oscil     kgamp7, kgoscpitch*(1-kgph7), 1
agosc8    oscil     kgamp8, kgoscpitch*(1-kgph8), 1

; outs (aosc1+aosc3+aosc5+aosc7)/2, (aosc2+aosc4+aosc6+aosc8)/2

aglissleft =         (agosc1+agosc3+agosc5+agosc7)/2
aglissright =         (agosc2+agosc4+agosc6+agosc8)/2

; ENVELOPES

a1        =         anoiseleft
a2        =         anoiseright
a3        =         achordleft
a4        =         achordright
a5        =         afmleft
a6        =         afmright
a7        =         aglissleft
a8        =         aglissright

amixL     =         (a1*gks1)+(a3*gks2)+(a5*gks3)+(a7*gks4)
amixR     =         (a2*gks1)+(a4*gks2)+(a6*gks3)+(a8*gks4)

kenv1     madsr     .0001, .1, 1, .001 ; sustainer
kenv2     madsr     .0001, .06, 0, .0001 ; quick
kenv3     madsr     .001, .1, 0, .1  ; short
kenv4     madsr     .001, .2, 0, .2  ; med
kenv5     madsr     .001, .5, 0, .3  ; decay
kenv6     madsr     .2, 1.2, 0, 1.5  ; longer
kenv7     madsr     .4, .0001, 0, .001 ; no-attack

kmenv     =         (kenv1*(gke1))+(kenv2*(gke2))+(kenv3*(gke3))+(kenv4*(gke4))+(kenv5*(gke5))+(kenv6*(gke6))+(kenv7*(gke7))

amixLeft  =         amixL*kmenv      ; *kmenv
amixRight =         amixR*kmenv      ; *kmenv

amixLeft_ clip      amixLeft, 2, .6
amixRight_ clip      amixRight, 2, .6

          outs      amixLeft_, amixRight_

          endin

; Host Off/overflow resets sound voices, not the original control poller.
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
f 1 0 2048 10 1
f 2 0 4096 7 0 2048 .5 2048 0
i 1 0    0.24
i 1 0.25 0.2
i 1 0.5  0.2
i 1 0.75 0.2
i 1 1    0.24
i 1 1.25 0.2
i 1 1.5  0.2
i 1 1.75 0.2
i 1 2    0.24
i 1 2.25 0.2
i 1 2.5  0.2
i 1 2.75 0.2
i 1 3    0.24
i 1 3.25 0.2
i 1 3.5  0.2
i 1 3.75 0.2
i 1 4    0.24
i 1 4.25 0.2
i 1 4.5  0.2
i 1 4.75 0.2
i 1 5    0.24
i 1 5.25 0.2
i 1 5.5  0.2
i 1 5.75 0.2
i 1 6    0.24
i 1 6.25 0.2
i 1 6.5  0.2
i 1 6.75 0.2
i 1 7    0.24
i 1 7.25 0.2
i 1 7.5  0.2
i 1 7.75 0.2
</CsScore>
</CsoundSynthesizer>
