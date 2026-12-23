<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; rustle-1.csd: Friction
; Step 1 of 3: Build rustling and crackling. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.6, "move"
          chnset    22, "cc_move"
          chnset    0.578, "speed"
          chnset    23, "cc_speed"
          chnset    0, "kind"
          chnset    26, "cc_kind"
          chnset    0.438, "rel"
          chnset    27, "cc_rel"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
imove     chnget    "move"
gkmove    init      imove
ispeed    chnget    "speed"
gkspeed   init      0.3*26.6667^ispeed
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
irel      chnget    "rel"
gkrel     init      0.02*100^irel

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

; THE HAND: HOW FAST DOES IT MOVE NOW?
          opcode    Hand, k, 0
          if        gkkind == 0 then  ; NERVOUS: SHORT MOVEMENTS WITH STOPS
k1        randomi   -1, 1, gkspeed*2, 3
k2        randomi   0, 1, gkspeed*.7, 3
kv        =         abs(k1)*(k2 > .35 ? 1 : .05)
          elseif    gkkind == 1 then  ; A SLOW RUB, FORWARD AND BACK
kv        poscil    1, gkspeed*.5
kv        =         abs(kv)
          else                        ; CRUMPLE: MANY SHORT ATTACKS
kv        randomh   0, 1, gkspeed*4, 3
kv        =         kv*kv
          endif
kout      portk     kv*gkmove*1.4, .02
          xout      kout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kv        Hand
anoi      rand      1, 2
arub      butterbp  anoi, 900+3500*kv, 2500
aout      =         arub*kv*.8
kenv      madsr     .02, .1, 1, i(gkrel)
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
kmove     Control   "move", 4
gkmove    =         kmove
kspeed    Control   "speed", 5
gkspeed   =         0.3*26.6667^kspeed
kkind     Control   "kind", 8
gkkind    =         int(kkind*2+.5)
krel      Control   "rel", 9
gkrel     =         0.02*100^krel
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
          outs      tanh(gaL*gkvolume*gkvolume*2), tanh(gaR*gkvolume*gkvolume*2) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
