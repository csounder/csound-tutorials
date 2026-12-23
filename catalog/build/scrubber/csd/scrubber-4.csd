<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; scrubber-4.csd: The machine around it
; Step 4 of 4: Build a scrubber. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "rec"
          chnset    21, "cc_rec"
          chnset    0.1, "pos"
          chnset    22, "cc_pos"
          chnset    0.523, "hand"
          chnset    23, "cc_hand"
          chnset    0, "kind"
          chnset    24, "cc_kind"
          chnset    0, "move"
          chnset    25, "cc_move"
          chnset    0.384, "mrate"
          chnset    26, "cc_mrate"
          chnset    0.2, "mamt"
          chnset    27, "cc_mamt"
          chnset    0.1, "grit"
          chnset    28, "cc_grit"
          chnset    0.1, "room"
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
irec      chnget    "rec"
gkrec     init      int(irec*3+.5)
ipos      chnget    "pos"
gkpos     init      ipos
ihand     chnget    "hand"
gkhand    init      5*200^ihand
ikind     chnget    "kind"
gkkind    init      int(ikind*1+.5)
imove     chnget    "move"
gkmove    init      int(imove*4+.5)
imrate    chnget    "mrate"
gkmrate   init      0.02*400^imrate
imamt     chnget    "mamt"
gkmamt    init      imamt
igrit     chnget    "grit"
gkgrit    init      igrit
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gipic     ftgen     1, 0, 4, -2, 2, 3, 4, 5 ; THE NUMBERS OF THE RECORDINGS
gispe     ftgen     2, 0, 0, 1, "speech1.aiff", 0, 0, 0
giper     ftgen     3, 0, 0, 1, "perotin.aif", 0, 0, 0
gidru     ftgen     4, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     5, 0, 0, 1, "guitar.aif", 0, 0, 0
gilev     ftgen     6, 0, 4, -2, 2.4, 1.8, 1, 1.3 ; THEIR LEVELS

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
ifn       table     i(gkrec), 1
ilev      table     i(gkrec), 6
ilen      =         ftlen(ifn)
ilsec     =         ilen/ftsr(ifn)
          if        gkmove == 1 then
kadd      poscil    gkmamt*.5, gkmrate
          elseif    gkmove == 2 then
kadd      jspline   gkmamt*.5, gkmrate*.5, gkmrate*2
          elseif    gkmove == 3 then
kadd      randh     gkmamt*.5, gkmrate, 2
          elseif    gkmove == 4 then
kadd      phasor    gkmrate*5/ilsec
          else
kadd      =         0
          endif
kplace    portk     gkpos+(gkmove == 4 ? 0 : kadd), gkhand/1000
kplace    =         kplace+(gkmove == 4 ? kadd : 0)
kplace    wrap      kplace, 0, .999
aplace    interp    kplace
atape     table3    aplace*ilen, ifn
atape     dcblock2  atape
kold      init      0
kfast     portk     abs(kplace-kold)*sr/ksmps*ilsec, .02 ; HOW FAST IS THE TAPE?
kold      =         kplace
atape     butterlp  atape, limit(kfast*9000, 200, 16000)
aspec     mincer    aplace*ilen/ftsr(ifn), 1, kcps/261.626, ifn, 0, 2048, 8
ahiss     pinker
aout      =         (gkkind == 0 ? atape : aspec)*ilev+ahiss*gkgrit*.03
kenv      madsr     .01, .1, 1, .1
gaL       =         gaL+aout*kenv*iamp
gaR       =         gaR+aout*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
krec      Control   "rec", 3
gkrec     =         int(krec*3+.5)
kpos      Control   "pos", 4
gkpos     =         kpos
khand     Control   "hand", 5
gkhand    =         5*200^khand
kkind     Control   "kind", 6
gkkind    =         int(kkind*1+.5)
kmove     Control   "move", 7
gkmove    =         int(kmove*4+.5)
kmrate    Control   "mrate", 8
gkmrate   =         0.02*400^kmrate
kmamt     Control   "mamt", 9
gkmamt    =         kmamt
kgrit     Control   "grit", 10
gkgrit    =         kgrit
kroom     Control   "room", 11
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
arL, arR  reverbsc  aL, aR, .88, 7000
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
