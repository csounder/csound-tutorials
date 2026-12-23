<Cabbage>
form caption("Build a sound effect generator 3") size(742, 410), colour(20, 22, 42), pluginId("A112")
label bounds(14, 12, 460, 20) text("Talk, bits and afterthoughts") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Category", "Sound Seed", "Sound Wild", "Shape Length", "Shape Pitch", "Shape Old machine", "Shape Never the same", "Shape Afterthought", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("cat") range(0, 1, 0, 1, 0.001) text("Category") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_cat") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("seed") range(0, 1, 0.008, 1, 0.001) text("Seed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_seed") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("wild") range(0, 1, 0.4, 1, 0.001) text("Wild") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_wild") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("long") range(0, 1, 0.5, 1, 0.001) text("Length") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_long") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("high") range(0, 1, 0.5, 1, 0.001) text("Pitch") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_high") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("bits") range(0, 1, 0.2, 1, 0.001) text("Old machine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_bits") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("again") range(0, 1, 0, 1, 0.001) text("Never the same") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_again") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("morph") range(0, 1, 0.2, 1, 0.001) text("Afterthought") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_morph") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("dist") range(0, 1, 0.15, 1, 0.001) text("Distance") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_dist") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("room") range(0, 1, 0.2, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_room") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; procedural-3.csd: Talk, bits and afterthoughts
; Step 3 of 3: Build a sound effect generator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1


gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
icat      chnget    "cat"
gkcat     init      int(icat*8+.5)
iseed     chnget    "seed"
gkseed    init      iseed*127
iwild     chnget    "wild"
gkwild    init      iwild
ilong     chnget    "long"
gklong    init      0.2*25^ilong
ihigh     chnget    "high"
gkhigh    init      -24+ihigh*48
ibits     chnget    "bits"
gkbits    init      ibits
iagain    chnget    "again"
gkagain   init      iagain
imorph    chnget    "morph"
gkmorph   init      imorph
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; ONE CONTROLLER: A KNOB ON THE SCREEN AND A MIDI CC SHARE ONE CHANNEL
          opcode    Control, k, Si
Sname, inum xin
Scc       sprintf   "cc_%s", Sname
kcc       chnget    Scc               ; THE CC NUMBER OF THIS CONTROL
klearn    chnget    "learn"
          if        gknewcc == 1 then
          if        klearn == inum then ; MIDI LEARN: THIS CONTROL IS WAITING
kcc       =         gkcc
          chnset    kcc, Scc
          chnset    k(1), "learn"
          endif
          if        gkcc == kcc then
          chnset    gkccval/127, Sname
          endif
          endif
kval      chnget    Sname
isv       chnget    Sname
kval      portk     kval, .03, isv    ; NO STEPS WHEN YOU TURN IT
          xout      kval
          endop

; A NUMBER BETWEEN 0 AND 1 THAT DEPENDS ONLY ON THE SEED AND ON ITS PLACE IN THE LIST
          opcode    Dice, i, ii
iseed, iwhich xin
ix        =         frac(sin(iseed*12.9898+iwhich*78.233)*43758.5453)
ix        =         abs(ix)
          xout      ix
          endop

; THE SYNTHESIZER THAT CAN DO EVERYTHING
          opcode    Anything, a, iiiiiiiii
ifr, iend, ilen, iwav, ivib, ivra, inoi, ijmp, isus xin
kfr       expseg    ifr, ilen, iend, 1, iend
kvb       poscil    ivib, ivra
kjp       linseg    1, ilen*.33, 1, .001, ijmp, ilen, ijmp ; A JUMP AFTER ONE THIRD
kfr       limit     kfr*(1+kvb)*kjp, 20, 14000
          if        iwav == 0 then
aosc      vco2      1, kfr, 10
          elseif    iwav == 1 then
aosc      vco2      1, kfr
          elseif    iwav == 2 then
aosc      poscil    1, kfr
          else
aosc      vco2      1, kfr, 2, .2
          endif
anoi      randh     1, limit(kfr*12, 200, 22000), 2
aenv      linseg    0, .002, 1, ilen*isus, .8, ilen*(1-isus), 0, 1, 0
aout      =         (aosc*(1-inoi)+anoi*inoi*1.2)*aenv
          xout      aout
          endop

; FAR AWAY MEANS SOFTER, DARKER, AND MORE ECHO THAN SOUND
          opcode    Place, aa, aa
aL, aR    xin
kcf       =         18000*(.06^gkdist)
adL       butterlp  aL, kcf
adR       butterlp  aR, kcf
klev      =         1-gkdist*.75
arL, arR  reverbsc  aL, aR, .7+gkroom*.24, 9000-gkdist*5000
aoL       =         adL*klev+arL*gkroom*(.4+gkdist*.6)
aoR       =         adR*klev+arR*gkroom*(.4+gkdist*.6)
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
ichg      random    0, 1000
iseed     =         inote+int(i(gkseed))*128+int(ichg*i(gkagain))
id1       Dice      iseed, 1
id2       Dice      iseed, 2
id3       Dice      iseed, 3
id4       Dice      iseed, 4
id5       Dice      iseed, 5
id6       Dice      iseed, 6
id7       Dice      iseed, 7
id8       Dice      iseed, 8
icat      =         i(gkcat)
iw        =         i(gkwild)
ifr       =         80*powoftwo(id1*5.5) ; ANYTHING
iend      =         ifr*powoftwo((id2-.5)*6)
ilen      =         .06+id3*id3*.9
iwav      =         int(id4*3.99)
ivib      =         id5*id5*.8*iw
ivra      =         3+id6*35
inoi      =         (id7 > .6 ? id7-.3 : 0)
ijmp      =         (id8 > .65 ? 1.5 : 1)
isus      =         .3
          if        icat == 1 then    ; COIN: TWO NOTES, THE SECOND ONE HIGHER
ifr       =         700+id1*700
iend      =         ifr
ilen      =         .25+id3*.25
iwav      =         (id4 < .6 ? 0 : 2)
ivib      =         0
inoi      =         0
ijmp      =         (id8 < .5 ? 1.335 : 1.498)
          elseif    icat == 2 then    ; LASER: IT FALLS
ifr       =         1200+id1*3000
iend      =         ifr*(.05+id2*.2)
ilen      =         .12+id3*.25
inoi      =         id7*.25*iw
ijmp      =         1
          elseif    icat == 3 then    ; JUMP: IT RISES
ifr       =         150+id1*250
iend      =         ifr*(2+id2*2.5)
ilen      =         .12+id3*.2
iwav      =         0
ivib      =         0
inoi      =         0
ijmp      =         1
          elseif    icat == 4 then    ; HIT: SHORT NOISE THAT FALLS
ifr       =         300+id1*500
iend      =         40+id2*60
ilen      =         .06+id3*.14
inoi      =         .4+id7*.6
ijmp      =         1
isus      =         .05
          elseif    icat == 5 then    ; EXPLOSION
ifr       =         200+id1*300
iend      =         20+id2*15
ilen      =         .6+id3*1.2
inoi      =         .9+id7*.1
ijmp      =         1
isus      =         .1
          elseif    icat == 6 then    ; POWER UP: IT CLIMBS AND TREMBLES
ifr       =         200+id1*300
iend      =         ifr*(3+id2*3)
ilen      =         .5+id3*.7
ivib      =         .15+id5*.3
ivra      =         8+id6*14
inoi      =         0
isus      =         .7
          elseif    icat == 8 then    ; CREATURE: A SMALL THROAT
ifr       =         200+id1*900
iend      =         ifr*(.5+id2*1.4)
ilen      =         .15+id3*.5
iwav      =         1
ivib      =         .05+id5*.25
ivra      =         18+id6*40
inoi      =         id7*.2
ijmp      =         .7+id8*.7
isus      =         .4
          endif
ilen      =         ilen*i(gklong)
ifr       =         ifr*semitone(i(gkhigh))
iend      =         iend*semitone(i(gkhigh))
aout      Anything  ifr, iend, ilen, iwav, ivib, ivra, inoi, ijmp, isus
; A ROBOT TALKS: SYLLABLES THAT DEPEND ON THE SEED
          if        icat == 7 then
ksy       =         int(timeinsts:k()*9)
kra       =         abs(frac(sin(iseed*3.17+ksy*41.7)*4375.85))
krb       =         abs(frac(sin(iseed*7.13+ksy*17.3)*2758.31))
kfq       portk     (250+kra*900)*semitone(i(gkhigh)), .008, 400
asy       vco2      .6, kfq, 10
asy       reson     asy, 600+krb*2200, 300, 1
kga       portk     (krb > .22 && timeinsts:k() < ilen*2+.8 ? 1 : 0), .006
aout      =         asy*kga*1.6
          endif
kstp      =         2^(1-(16-gkbits*13)) ; FEWER BITS
aout      =         int(aout/kstp+.5)*kstp
iln2      =         (icat == 7 ? ilen*2+1 : ilen)
          xtratim   iln2+.6
adl       delay     aout, .09*i(gklong)
adl       butterhp  adl, 900
gaL       =         gaL+(aout+adl*gkmorph)*.6*iamp
gaR       =         gaR+(aout+adl*gkmorph*.7)*.6*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kcat      Control   "cat", 3
gkcat     =         int(kcat*8+.5)
kseed     Control   "seed", 4
gkseed    =         kseed*127
kwild     Control   "wild", 5
gkwild    =         kwild
klong     Control   "long", 6
gklong    =         0.2*25^klong
khigh     Control   "high", 7
gkhigh    =         -24+khigh*48
kbits     Control   "bits", 8
gkbits    =         kbits
kagain    Control   "again", 9
gkagain   =         kagain
kmorph    Control   "morph", 10
gkmorph   =         kmorph
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Place     aL, aR
          outs      tanh(aL), tanh(aR)
gaL       =         0
gaR       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
