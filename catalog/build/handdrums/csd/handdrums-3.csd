<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; handdrums-3.csd: The master drum
; Step 3 of 3: Build a hand drum ensemble. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    1, "play"
          chnset    21, "cc_play"
          chnset    0.433, "bpm"
          chnset    22, "cc_bpm"
          chnset    0, "pat"
          chnset    23, "cc_pat"
          chnset    0.5, "bell"
          chnset    24, "cc_bell"
          chnset    0.6, "high"
          chnset    25, "cc_high"
          chnset    0.7, "low"
          chnset    26, "cc_low"
          chnset    0.6, "lead"
          chnset    27, "cc_lead"
          chnset    0.5, "tune"
          chnset    28, "cc_tune"
          chnset    0.504, "ringd"
          chnset    14, "cc_ringd"
          chnset    0.5, "hand"
          chnset    15, "cc_hand"
          chnset    0.5, "human"
          chnset    16, "cc_human"
          chnset    0.25, "room"
          chnset    17, "cc_room"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iplay     chnget    "play"
gkplay    init      int(iplay*1+.5)
ibpm      chnget    "bpm"
gkbpm     init      60+ibpm*120
ipat      chnget    "pat"
gkpat     init      int(ipat*3+.5)
ibell     chnget    "bell"
gkbell    init      ibell
ihigh     chnget    "high"
gkhigh    init      ihigh
ilow      chnget    "low"
gklow     init      ilow
ilead     chnget    "lead"
gklead    init      ilead
itune     chnget    "tune"
gktune    init      -7+itune*14
iringd    chnget    "ringd"
gkringd   init      0.08*18.75^iringd
ihand     chnget    "hand"
gkhand    init      ihand
ihuman    chnget    "human"
gkhuman   init      ihuman
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
; FOUR RHYTHMS. IN EACH: BELL, HIGH DRUM, LOW DRUM, LEAD. 0 REST, 1 BASS, 2 TONE, 3 SLAP. FOR THE BELL 1 LOW, 2 HIGH
girhy     ftgen     20, 0, 256, -2, \
          1, 0, 2, 0, 2, 2, 0, 2, 0, 2, 0, 2, 0, 0, 0, 0, \
          0, 2, 2, 0, 2, 2, 0, 2, 2, 0, 2, 2, 0, 0, 0, 0, \
          1, 0, 0, 2, 2, 0, 1, 0, 0, 2, 2, 0, 0, 0, 0, 0, \
          1, 0, 3, 0, 2, 2, 0, 3, 0, 2, 0, 3, 0, 0, 0, 0, \
          2, 0, 0, 2, 0, 0, 2, 0, 0, 0, 2, 0, 2, 0, 0, 0, \
          3, 0, 2, 2, 0, 0, 3, 0, 3, 0, 2, 2, 0, 0, 3, 0, \
          1, 0, 0, 0, 0, 0, 2, 2, 1, 0, 0, 0, 0, 0, 2, 0, \
          1, 0, 3, 0, 2, 2, 0, 3, 0, 0, 2, 0, 2, 2, 3, 0, \
          1, 0, 2, 0, 1, 0, 2, 0, 1, 0, 2, 0, 0, 0, 0, 0, \
          2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 0, 0, 0, 0, \
          1, 0, 0, 1, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 0, \
          1, 2, 0, 2, 1, 0, 2, 2, 0, 3, 0, 3, 0, 0, 0, 0, \
          1, 0, 1, 0, 2, 0, 1, 0, 1, 0, 1, 0, 2, 0, 2, 0, \
          0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 3, 2, 0, 2, 3, 0, \
          1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 2, 0, 0, 1, 0, \
          3, 0, 3, 2, 0, 2, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0
gilen     ftgen     21, 0, 4, -2, 12, 16, 12, 16 ; HOW MANY STEPS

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

; ONE STROKE. P4 LEVEL, P5 PITCH, P6 STROKE (0 BASS, 1 TONE, 2 SLAP), P7 PLACE
          instr     10
ifr       =         p5*semitone(i(gktune))
ihd       =         i(gkhand)
icon      =         (p6 == 0 ? .007 : (p6 == 1 ? .0035 : .0008))*(1.4-ihd)
ahit      linseg    0, icon*.5, 1, icon*.5, 0, 1, 0
anoi      rand      1, 2
aex       =         ahit*.0012/icon+ahit*anoi*(p6 == 2 ? .5 : .06)
idec      =         i(gkringd)*(p6 == 0 ? 1.3 : (p6 == 1 ? 1 : .35))
kbend     expon     1.12, .05, 1      ; A HARD STROKE STRETCHES THE SKIN
kbend     =         (kbend < 1.001 ? 1 : kbend)
kf0       =         ifr*(p6 == 0 ? .5 : 1)*kbend
a0        mode      aex, kf0, ifr*idec*.8 ; THE AIR IN THE BODY AND THE LOWEST MODE
a1        mode      aex, kf0*1.594, ifr*idec*1.1
a2        mode      aex, kf0*2.136, ifr*idec*1.1
a3        mode      aex, kf0*2.653, ifr*idec
a4        mode      aex, kf0*3.6, ifr*idec*1.4
ig1       =         (p6 == 0 ? 7 : (p6 == 1 ? 1 : .25))
ig2       =         (p6 == 0 ? .1 : (p6 == 1 ? .55 : .9))
aout      =         (a0*ig1+(a1+a2+a3*.8+a4*.6)*ig2)*ifr/sr*14
aslap     butterbp  ahit*anoi, 3200, 2600
aout      =         aout+aslap*(p6 == 2 ? .7 : .05)
aout      dcblock2  aout
aend      linseg    1, p3-.03, 1, .03, 0
aout      =         aout*p4*aend
gaL       =         gaL+aout*sqrt(1-p7)
gaR       =         gaR+aout*sqrt(p7)
          endin

; THE BELL: TWO CONES OF IRON. P4 LEVEL, P5 HIGH OR LOW
          instr     11
ifb       =         (p5 == 1 ? 870 : 585)
ast       mpulse    1, 0
a1        mode      ast, ifb, 160
a2        mode      ast, ifb*2.63, 220
a3        mode      ast, ifb*4.21, 240
aout      =         (a1+a2*.8+a3*.5)*ifb/sr*5*p4
gaL       =         gaL+aout*.45
gaR       =         gaR+aout*.75
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
inote     =         int(12*(octcps(icps)-8)+60.5)
ikey      =         inote%12
istr      =         (ikey < 4 ? 0 : (ikey < 8 ? 1 : 2)) ; C TO D# BASS, E TO G TONE, G# TO B SLAP
          event_i   "i", 10, 0, .9, iamp, 195*powoftwo(int(inote/12)-5), istr, .5
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kplay     Control   "play", 3
gkplay    =         int(kplay*1+.5)
kbpm      Control   "bpm", 4
gkbpm     =         60+kbpm*120
kpat      Control   "pat", 5
gkpat     =         int(kpat*3+.5)
kbell     Control   "bell", 6
gkbell    =         kbell
khigh     Control   "high", 7
gkhigh    =         khigh
klow      Control   "low", 8
gklow     =         klow
klead     Control   "lead", 9
gklead    =         klead
ktune     Control   "tune", 10
gktune    =         -7+ktune*14
kringd    Control   "ringd", 11
gkringd   =         0.08*18.75^kringd
khand     Control   "hand", 12
gkhand    =         khand
khuman    Control   "human", 13
gkhuman   =         khuman
kroom     Control   "room", 14
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
kpos      init      0
kold      init      -1
kbar      init      0
kslt      table     gkpat, 21
kdur      =         (kslt == 12 ? 20/gkbpm : 15/gkbpm) ; THREE OR FOUR STEPS FOR ONE BEAT
          if        gkplay == 1 then
kstep     =         int(kpos)
          if        kstep != kold then
kbas      =         gkpat*64+kstep
kb        table     kbas, 20
kh        table     kbas+16, 20
kl        table     kbas+32, 20
km        table     kbas+48, 20
kt1       random    0, gkhuman*.014
kt2       random    0, gkhuman*.02
kt3       random    0, gkhuman*.02
kv1       random    1-gkhuman*.45, 1
kv2       random    1-gkhuman*.45, 1
          if        kb > 0 then
          event     "i", 11, 0, .5, gkbell*.8, kb-1
          endif
          if        kh > 0 then
          event     "i", 10, kt1, .7, gkhigh*kv1, 330, kh-1, .2
          endif
          if        kl > 0 then
          event     "i", 10, kt2, 1.1, gklow*kv2*1.2, 150, kl-1, .8
          endif
kcall     =         kbar%4            ; THE MASTER DRUM SPEAKS IN PHRASES OF FOUR ROUNDS
kdo       random    0, 1
          if        kcall == 0 || kcall == 2 then ; HE SAYS SOMETHING THAT EVERYBODY KNOWS
kst       =         km
          elseif    kcall == 1 then   ; HE CHANGES IT
kst       =         (kdo < .3 ? 0 : (kdo < .55 ? 3 : km))
          else                        ; AND THEN HE IS FREE
kfree     random    0, 3.99
kst       =         (kdo < .62 ? int(kfree) : 0)
          endif
          if        kst > 0 then
kv3       random    .7, 1
          event     "i", 10, kt3, 1, gklead*kv3*(kstep == 0 ? 1.2 : 1), 215, kst-1, .5
          if        kst == 2 && kdo > .85 then ; A FLAM: TWO HANDS, NOT QUITE TOGETHER
          event     "i", 10, kt3+.032, 1, gklead*.7, 215, 1, .5
          endif
          endif
          endif
kold      =         kstep
kpos      =         kpos+ksmps/sr/kdur
          if        kpos >= kslt then
kpos      =         kpos-kslt
kbar      =         kbar+1
          endif
          else
kpos      =         0
kold      =         -1
          endif
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
arL, arR  reverbsc  aL, aR, .78, 5500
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
