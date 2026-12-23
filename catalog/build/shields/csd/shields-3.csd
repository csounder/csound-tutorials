<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; shields-3.csd: The wall
; Step 3 of 3: Build shields and armor. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0, "kind"
          chnset    21, "cc_kind"
          chnset    0.5, "size"
          chnset    22, "cc_size"
          chnset    0.4, "ring"
          chnset    23, "cc_ring"
          chnset    0.4, "strap"
          chnset    24, "cc_strap"
          chnset    0, "hit"
          chnset    25, "cc_hit"
          chnset    0, "act"
          chnset    26, "cc_act"
          chnset    0.539, "pace"
          chnset    27, "cc_pace"
          chnset    0.15, "dist"
          chnset    28, "cc_dist"
          chnset    0.2, "room"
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
ikind     chnget    "kind"
gkkind    init      int(ikind*3+.5)
isize     chnget    "size"
gksize    init      0.4*6.25^isize
iring     chnget    "ring"
gkring    init      iring
istrap    chnget    "strap"
gkstrap   init      istrap
ihit      chnget    "hit"
gkhit     init      int(ihit*3+.5)
iact      chnget    "act"
gkact     init      int(iact*2+.5)
ipace     chnget    "pace"
gkpace    init      0.4*30^ipace
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; MODES: WOOD, BRONZE, IRON, LEATHER. FIRST THE LOWEST ONE IN HZ, THEN THE RATIOS, THEN THE QUALITY
gishi     ftgen     20, 0, 32, -2, 145, 1.9, 3.1, 4.7, 7.4, 13, 0, 0, 190, 1.52, 2.4, 3.55, 5.1, 230, 0, 0, 260, 1.7, 2.8, 4.4, 6.9, 70, 0, 0, 95, 1.6, 2.3, 3.4, 5, 5, 0, 0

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

; A SHIELD IS HIT. P4 LEVEL, P5 SIZE, P6 PLACE, P7 WEAPON
          instr     10
ib        =         i(gkkind)*8
if0       table     ib, 20
ir1       table     ib+1, 20
ir2       table     ib+2, 20
ir3       table     ib+3, 20
ir4       table     ib+4, 20
iqq       table     ib+5, 20
iqq       =         iqq*(.4+i(gkring)*1.6)
if0       =         if0/p5
iw        =         (p7 == 0 ? .0012 : (p7 == 1 ? .003 : (p7 == 2 ? .0007 : .006)))
acl       linseg    0, iw*.3, 1, iw*.7, 0, 1, 0
anoi      rand      1, 2
aex       =         (acl+acl*anoi*.6)*.0014/iw
a1        mode      aex, if0, iqq
a2        mode      aex, if0*ir1, iqq*1.2
a3        mode      aex, if0*ir2, iqq*1.3
a4        mode      aex, if0*ir3, iqq*1.3
a5        mode      aex, if0*ir4, iqq*1.2
abd       =         (a1*1.2+a2+a3*.9+a4*.8+a5*.7)*if0/sr*9
abl       expon     1, (p7 == 0 ? .5 : .12), .001
ast       poscil    abl*(p7 == 0 ? .1 : (p7 == 1 ? .05 : 0)), 2350 ; THE STEEL OF THE WEAPON
as2       poscil    abl*(p7 == 0 ? .08 : 0), 3910
amh       expon     1, .22, .001
aml       dust2     1, 700          ; RINGS AND STRAPS
aml       =         aml*amh
aml       butterbp  aml, 5200, 4000
aen       linseg    1, p3-.05, 1, .05, 0
aout      =         tanh((abd+acl*anoi*.7+ast+as2+aml*gkstrap*1.6)*1.5)*aen*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; AN ARROW FLIES IN. P4 LEVEL, P5 SPEED, P6 PLACE
          instr     11
kx        line      0, p3, 1
anoi      rand      1, 2
kf        =         2300-900*kx
aw        reson     anoi, kf, 260, 2
af        poscil    .1, 118           ; THE FEATHERS TREMBLE
aout      =         aw*(1+af*4)*kx^3*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE SHAFT SWINGS IN THE WOOD. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     12
aen       expon     1, p3, .001
kf        expon     p5*1.2, p3, p5
a1        vco2      1, kf, 12
aout      =         a1*aen*p4*.35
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
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
          if        i(gkhit) == 2 then
          event_i   "i", 11, 0, .28, iamp, 1, .3
          event_i   "i", 10, .28, 1, iamp*.8, isz*i(gksize), .5, 2
          event_i   "i", 12, .285, .35, iamp, 62, .5
          else
          event_i   "i", 10, 0, 1.6, iamp, isz*i(gksize), .5, i(gkhit)
          endif
kwait     init      .05
kwait     =         kwait-ksmps/sr
          if        gkact > 0 && kwait <= 0 then
          if        gkact == 1 then   ; TOGETHER, BUT NOT QUITE
kj        =         0
          while     kj < 7 do
kt        random    0, .045
kp        random    .05, .95
kz        random    .8, 1.25
kv        random    .3, .8
          event     "i", 10, kt, .8, iamp*kv*.6, gksize*kz, kp, 0
kj        =         kj+1
          od
kwait     =         1/gkpace
          else
kp        random    .02, .98
kz        random    .8, 1.25
kv        random    .3, 1
kfl       random    .2, .4
          event     "i", 11, 0, kfl, iamp*kv*.7, 1, kp
          event     "i", 10, kfl, .8, iamp*kv*.7, gksize*kz, kp, 2
          event     "i", 12, kfl+.005, .3, iamp*kv*.6, 50+30*kz, kp
ku        random    .02, 1
kwait     =         -log(ku)/gkpace
          endif
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kkind     Control   "kind", 3
gkkind    =         int(kkind*3+.5)
ksize     Control   "size", 4
gksize    =         0.4*6.25^ksize
kring     Control   "ring", 5
gkring    =         kring
kstrap    Control   "strap", 6
gkstrap   =         kstrap
khit      Control   "hit", 7
gkhit     =         int(khit*3+.5)
kact      Control   "act", 8
gkact     =         int(kact*2+.5)
kpace     Control   "pace", 9
gkpace    =         0.4*30^kpace
kdist     Control   "dist", 10
gkdist    =         kdist
kroom     Control   "room", 11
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
