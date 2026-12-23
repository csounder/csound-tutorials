<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; heart-3.csd: Where are you?
; Step 3 of 3: Build a heartbeat. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.393, "bpm"
          chnset    21, "cc_bpm"
          chnset    0.6, "strong"
          chnset    22, "cc_strong"
          chnset    0.7, "second"
          chnset    23, "cc_second"
          chnset    0.15, "uneven"
          chnset    24, "cc_uneven"
          chnset    0, "breath"
          chnset    25, "cc_breath"
          chnset    0.2, "blood"
          chnset    26, "cc_blood"
          chnset    1, "where"
          chnset    27, "cc_where"
          chnset    0, "fear"
          chnset    28, "cc_fear"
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
ibpm      chnget    "bpm"
gkbpm     init      35*5.42857^ibpm
istrong   chnget    "strong"
gkstrong  init      istrong
isecond   chnget    "second"
gksecond  init      isecond
iuneven   chnget    "uneven"
gkuneven  init      iuneven
ibreath   chnget    "breath"
gkbreath  init      ibreath
iblood    chnget    "blood"
gkblood   init      iblood
iwhere    chnget    "where"
gkwhere   init      int(iwhere*2+.5)
ifear     chnget    "fear"
gkfear    init      ifear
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

; ONE VALVE CLOSES. P4 LEVEL, P5 PITCH
          instr     10
kf        expon     p5*1.5, .06, p5
aen       linseg    0, .008, 1, .05, .35, p3-.058, 0
a1        poscil    aen, kf
anoi      rand      1, 2
at        butterlp  anoi*aen, 160
acl       expon     1, .012, .001
at2       butterbp  anoi*acl, 420, 300
aout      =         (tanh(a1*(1.3+gkstrong*3))*.8+at*1.4+at2*(gkwhere == 1 ? 1.2 : .15))*p4
gaL       =         gaL+aout
gaR       =         gaR+aout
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kwt       init      0
kwt       =         kwt-ksmps/sr
kbp       =         gkbpm*(1+gkfear*.9)
          if        kwt <= 0 then
kv        random    .85, 1
          event     "i", 10, 0, .2, iamp*(.5+gkstrong*.5)*kv, 46*kcps/261.626
kgp       =         .3*(60/kbp)^.45   ; THE FIRST PAUSE HARDLY CHANGES. THE SECOND ONE DOES
          event     "i", 10, kgp, .15, iamp*gksecond*.75*kv, 62*kcps/261.626
kr1       random    -1, 1
kwt       =         60/kbp*(1+kr1*gkuneven*.25)
          endif
anoi      rand      1, 2
apk       pinker
kpl       portk     (kwt > 60/kbp*.65 ? 1 : 0), .07
abl       butterbp  apk, 180+140*kpl, 160
abl       =         abl*(.25+kpl)*gkblood*2.4 ; THE BLOOD RUSHES
kbr       =         .24*(1+gkfear*1.8)
kph       phasor    kbr
kin       =         (kph < .4 ? sin(kph/.4*3.14159) : 0)
kou       =         (kph > .46 ? sin((kph-.46)/.54*3.14159)^1.4 : 0)
ab1       butterbp  anoi, 1500, 1100  ; IN
ab2       butterbp  anoi, 750, 800    ; AND OUT
abr       =         (ab1*kin*.7+ab2*kou)*gkbreath*.6
ksh       randomi   .5, 1.2, 9, 3
abr       =         abr*(1-gkfear*.5+gkfear*.5*ksh)
kenv      linsegr   0, .1, 1, 1, 1, .2, 0
gaL       =         gaL+(abl+abr)*kenv*iamp
gaR       =         gaR+(abl+abr)*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kbpm      Control   "bpm", 3
gkbpm     =         35*5.42857^kbpm
kstrong   Control   "strong", 4
gkstrong  =         kstrong
ksecond   Control   "second", 5
gksecond  =         ksecond
kuneven   Control   "uneven", 6
gkuneven  =         kuneven
kbreath   Control   "breath", 7
gkbreath  =         kbreath
kblood    Control   "blood", 8
gkblood   =         kblood
kwhere    Control   "where", 9
gkwhere   =         int(kwhere*2+.5)
kfear     Control   "fear", 10
gkfear    =         kfear
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kcf       =         (gkwhere == 0 ? 190 : (gkwhere == 1 ? 900 : 9000))
aL        butterlp  aL, kcf
aR        butterlp  aR, kcf
kgn       =         (gkwhere == 0 ? 1.7 : (gkwhere == 1 ? 1.2 : 1))
aL, aR    Place     aL*kgn, aR*kgn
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
