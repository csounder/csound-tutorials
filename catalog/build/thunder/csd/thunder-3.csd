<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; thunder-3.csd: The storm
; Step 3 of 3: Build a thunderstorm. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "km"
          chnset    21, "cc_km"
          chnset    0.7, "crack"
          chnset    22, "cc_crack"
          chnset    0.6, "roll"
          chnset    23, "cc_roll"
          chnset    0.648, "length"
          chnset    24, "cc_length"
          chnset    0.6, "deep"
          chnset    25, "cc_deep"
          chnset    0, "storm"
          chnset    26, "cc_storm"
          chnset    0.3, "rain"
          chnset    27, "cc_rain"
          chnset    0.2, "wind"
          chnset    28, "cc_wind"
          chnset    0.35, "room"
          chnset    14, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
ikm       chnget    "km"
gkkm      init      0.1*100^ikm
icrack    chnget    "crack"
gkcrack   init      icrack
iroll     chnget    "roll"
gkroll    init      iroll
ilength   chnget    "length"
gklength  init      1*12^ilength
ideep     chnget    "deep"
gkdeep    init      ideep
istorm    chnget    "storm"
gkstorm   init      istorm
irain     chnget    "rain"
gkrain    init      irain
iwind     chnget    "wind"
gkwind    init      iwind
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

; THE CRACK: A SHOCK, AND SMALLER ONES RIGHT AFTER IT
          instr     10
kn        linseg    900, p3, 60
anoi      rand      1, 2
acl       dust2     1, kn
asnap     expon     1, .05, .001
atear     expon     1, p3, .001
aout      =         (anoi*asnap*2.6+acl*atear*3)*p4
aout      butterlp  aout, p5
gaL       =         gaL+aout*.8
gaR       =         gaR+aout
          endin

; THE ROLL: MANY EXPLOSIONS, ONE AFTER THE OTHER, FROM FARTHER AND FARTHER AWAY
          instr     11
aenv      linseg    0, .04+p5*.05, 1, p3*.25, .7, p3*.7, 0, 1, 0
kbump     randomi   0, 1, 2+4*gkroll, 3
kbum2     randomi   0, 1, 7, 3
kwave     =         1-gkroll+gkroll*kbump*kbump*1.8*(.5+kbum2)
anoi      rand      1, 2
kcf       expseg    900/(1+p5*.5), p3, 70
a1        butterlp  anoi, kcf*(.6+kwave*.6)
a1        butterlp  a1, kcf*1.6
abrown    tone      anoi, 45
aout      =         (a1*2.6+abrown*gkdeep*9)*aenv*kwave*p4
adL       delay     aout, .013
gaL       =         gaL+aout*.8+adL*.3
gaR       =         gaR+aout*.5+adL*.6
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ikm       =         i(gkkm)
          event_i   "i", 10, 0, .7, iamp*i(gkcrack)/(.6+ikm), 16000/(1+ikm*2.5)
          event_i   "i", 11, .05+ikm*.05, i(gklength), iamp*.9/(.7+ikm*.12), ikm
kwait     init      3
kwait     =         kwait-ksmps/sr
          if        gkstorm > 0 && kwait <= 0 then
kk        random    -1, 1.5
kdist     =         gkkm*powoftwo(kk)
kv        random    .5, 1
kln       random    .6, 1.4
          event     "i", 10, 0, .7, iamp*kv*gkcrack/(.6+kdist), 16000/(1+kdist*2.5)
          event     "i", 11, .05+kdist*.05, gklength*kln, iamp*kv*.9/(.7+kdist*.12), kdist
krest     random    2, 16
kwait     =         krest*(1.15-gkstorm)
          endif
arn       rand      1, 2
arn2      rand      1, 2
adr       dust2     1, 1200
arL       butterhp  arn*.12+adr*.5, 2200
arR       butterhp  arn2*.12+adr*.4, 2200
kgust     jspline   .5, .1, .5
awn       pinker
awn       butterbp  awn, 400+250*kgust, 300
kenv      linsegr   0, 1.5, 1, 1, 1, 2, 0
gaL       =         gaL+(arL*gkrain*.6+awn*gkwind*(1+kgust))*kenv*iamp
gaR       =         gaR+(arR*gkrain*.6+awn*gkwind*(1-kgust*.5))*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkm       Control   "km", 3
gkkm      =         0.1*100^kkm
kcrack    Control   "crack", 4
gkcrack   =         kcrack
kroll     Control   "roll", 5
gkroll    =         kroll
klength   Control   "length", 6
gklength  =         1*12^klength
kdeep     Control   "deep", 7
gkdeep    =         kdeep
kstorm    Control   "storm", 8
gkstorm   =         kstorm
krain     Control   "rain", 9
gkrain    =         krain
kwind     Control   "wind", 10
gkwind    =         kwind
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
arL, arR  reverbsc  aL, aR, .9, 2500
aL        =         aL+arL*gkroom
aR        =         aR+arR*gkroom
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
