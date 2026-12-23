<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; footsteps-3.csd: Somebody walks
; Step 3 of 3: Build footsteps. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "floor"
          chnset    21, "cc_floor"
          chnset    0.6, "shoe"
          chnset    22, "cc_shoe"
          chnset    0.5, "weight"
          chnset    23, "cc_weight"
          chnset    0.597, "toe"
          chnset    24, "cc_toe"
          chnset    0, "walk"
          chnset    25, "cc_walk"
          chnset    0.566, "pace"
          chnset    26, "cc_pace"
          chnset    0, "limp"
          chnset    27, "cc_limp"
          chnset    0.4, "human"
          chnset    28, "cc_human"
          chnset    0.15, "dist"
          chnset    14, "cc_dist"
          chnset    0.2, "room"
          chnset    15, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ifloor    chnget    "floor"
gkfloor   init      int(ifloor*5+.5)
ishoe     chnget    "shoe"
gkshoe    init      ishoe
iweight   chnget    "weight"
gkweight  init      iweight
itoe      chnget    "toe"
gktoe     init      30*11.6667^itoe
iwalk     chnget    "walk"
gkwalk    init      int(iwalk*1+.5)
ipace     chnget    "pace"
gkpace    init      40*5.5^ipace
ilimp     chnget    "limp"
gklimp    init      ilimp
ihuman    chnget    "human"
gkhuman   init      ihuman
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

; HEEL OR TOE. P4 LEVEL, P5 1 = HEEL, 0 = TOE, P6 PLACE
          instr     10
ifl       =         i(gkfloor)
ihard     =         i(gkshoe)
aclk      linseg    0, .0004+.004*(1-ihard), 1, .0006+.006*(1-ihard), 0, 1, 0
anoi      rand      1, 2
athud     expon     1, .09, .001
abody     poscil    athud, (p5 == 1 ? 75 : 105)*(1.3-.5*i(gkweight))
          if        ifl == 0 then     ; WOOD: A BOX THAT ANSWERS
a1        mode      aclk, 180, 14
a2        mode      aclk, 415, 18
a3        mode      aclk, 1120, 16
asurf     =         (a1*.0035+a2*.005+a3*.004)*(.6+ihard)+aclk*anoi*.4*ihard
          elseif    ifl == 1 then     ; STONE: ONLY THE SHOE
a2        mode      aclk, 1450, 12
asurf     =         aclk*anoi*1.2*ihard+a2*.006*ihard
          else                        ; LOOSE GROUND: MANY SMALL GRAINS THAT COLLIDE
idens     =         (ifl == 2 ? 900 : (ifl == 3 ? 2500 : (ifl == 4 ? 420 : 160)))
ifrq      =         (ifl == 2 ? 2600 : (ifl == 3 ? 1900 : (ifl == 4 ? 4200 : 480)))
iwid      =         (ifl == 2 ? 1800 : (ifl == 3 ? 1500 : (ifl == 4 ? 3500 : 260)))
kpress    linseg    0, p3*.18, 1, p3*.25, .5, p3*.57, 0 ; THE FOOT PRESSES THEM TOGETHER
agrn      dust2     kpress, idens*kpress+1
aflt      butterbp  agrn, ifrq, iwid
aflt      =         aflt*(ifl == 3 ? 2 : (ifl == 5 ? 7 : 3))
          if        ifl == 3 then     ; SNOW CREAKS
acreak    mpulse    kpress, 1/(90+120*kpress)
acreak    butterbp  acreak, 1300, 500
aflt      =         aflt+acreak*3
          endif
asurf     =         aflt
          endif
aout      =         (abody*(.25+i(gkweight)*.6)*(ifl > 1 ? .5 : 1)+asurf)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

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
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
idur      =         (i(gkfloor) > 1 ? .28 : .2)
ipan      random    .42, .58
          event_i   "i", 10, 0, idur, iamp, 1, ipan
          event_i   "i", 10, i(gktoe)/1000, idur*.8, iamp*.5, 0, ipan
kwait     init      60/i(gkpace)
kfoot     init      1
kwait     =         kwait-ksmps/sr
          if        gkwalk == 1 && kwait <= 0 then
kfoot     =         -kfoot
kv        random    1-gkhuman*.5, 1
kt        random    -gkhuman*.05, gkhuman*.05
kw        =         (kfoot > 0 ? 1 : 1-gklimp*.5)
          event     "i", 10, 0, idur, iamp*kv*kw, 1, .5+kfoot*.1
          event     "i", 10, gktoe/1000*(1+kt*3), idur*.8, iamp*kv*.5, 0, .5+kfoot*.1
kwait     =         60/gkpace*(1+kt+kfoot*gklimp*.35)
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kfloor    Control   "floor", 3
gkfloor   =         int(kfloor*5+.5)
kshoe     Control   "shoe", 4
gkshoe    =         kshoe
kweight   Control   "weight", 5
gkweight  =         kweight
ktoe      Control   "toe", 6
gktoe     =         30*11.6667^ktoe
kwalk     Control   "walk", 7
gkwalk    =         int(kwalk*1+.5)
kpace     Control   "pace", 8
gkpace    =         40*5.5^kpace
klimp     Control   "limp", 9
gklimp    =         klimp
khuman    Control   "human", 10
gkhuman   =         khuman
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
