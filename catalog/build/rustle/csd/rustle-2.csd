<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; rustle-2.csd: Cloth, paper, plastic, leaves
; Step 2 of 3: Build rustling and crackling. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.25, "mat"
          chnset    21, "cc_mat"
          chnset    0.6, "move"
          chnset    22, "cc_move"
          chnset    0.578, "speed"
          chnset    23, "cc_speed"
          chnset    0.6, "crisp"
          chnset    24, "cc_crisp"
          chnset    0.5, "stiff"
          chnset    25, "cc_stiff"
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
imat      chnget    "mat"
gkmat     init      int(imat*4+.5)
imove     chnget    "move"
gkmove    init      imove
ispeed    chnget    "speed"
gkspeed   init      0.3*26.6667^ispeed
icrisp    chnget    "crisp"
gkcrisp   init      icrisp
istiff    chnget    "stiff"
gkstiff   init      istiff
ikind     chnget    "kind"
gkkind    init      int(ikind*2+.5)
irel      chnget    "rel"
gkrel     init      0.02*100^irel

; THE FUNCTION TABLES
; FIVE MATERIALS: FRICTION, CRACKLES IN A SECOND, THEIR PITCH, AND THEIR WIDTH
gimat     ftgen     20, 0, 64, -2, \
          1, 8, 1200, 1500, 0, 0, 0, 0, .35, 90, 2600, 3000, 0, 0, 0, 0, \
          .12, 170, 5200, 5000, 0, 0, 0, 0, .25, 60, 4300, 3800, 0, 0, 0, 0, \
          .4, 14, 420, 380, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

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
kfr       table     gkmat*8, 20
kcr       table     gkmat*8+1, 20
kcf       table     gkmat*8+2, 20
kwd       table     gkmat*8+3, 20
kcf       =         kcf*kcps/261.626
anoi      rand      1, 2
arub      butterbp  anoi, 900+3500*kv, 2500
asnp      dust2     1, kcr*kv*(.2+gkcrisp*1.6)+.001
abig      dust2     1, kcr*.06*kv*gkstiff+.001 ; NOW AND THEN A LARGE FOLD SNAPS
a1        butterbp  asnp, kcf, kwd
a2        reson     abig, kcf*.35, kcf*.12, 1
aout      =         arub*kv*kfr*.9+a1*2.2*(.3+gkcrisp)+a2*4*gkstiff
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
kmat      Control   "mat", 3
gkmat     =         int(kmat*4+.5)
kmove     Control   "move", 4
gkmove    =         kmove
kspeed    Control   "speed", 5
gkspeed   =         0.3*26.6667^kspeed
kcrisp    Control   "crisp", 6
gkcrisp   =         kcrisp
kstiff    Control   "stiff", 7
gkstiff   =         kstiff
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
