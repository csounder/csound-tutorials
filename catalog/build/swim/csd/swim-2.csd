<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; swim-2.csd: The dive
; Step 2 of 3: Build swimming and a dive into the pool. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.5, "act"
          chnset    21, "cc_act"
          chnset    0.537, "size"
          chnset    22, "cc_size"
          chnset    0.3, "clean"
          chnset    23, "cc_clean"
          chnset    0.6, "under"
          chnset    24, "cc_under"
          chnset    0.5, "bub"
          chnset    28, "cc_bub"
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
iact      chnget    "act"
gkact     init      int(iact*2+.5)
isize     chnget    "size"
gksize    init      0.2*20^isize
iclean    chnget    "clean"
gkclean   init      iclean
iunder    chnget    "under"
gkunder   init      iunder
ibub      chnget    "bub"
gkbub     init      ibub
idist     chnget    "dist"
gkdist    init      idist
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gkhead    init      0
gaU       init      0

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

; WATER FLIES. P4 LEVEL, P5 SIZE, P6 PLACE
          instr     10
anoi      rand      1, 2
aen       linseg    0, .006, 1, p3*.12, .5, p3*.88-.006, 0
aen       =         aen*aen
kcf       expseg    5200/p5^.4, p3, 1400/p5^.3
a1        butterlp  anoi, kcf
a1        butterhp  a1, 250/p5^.4
adr       dust2     1, 300
adr       =         adr*aen
adr       reson     adr, 2600, 1100, 1
aout      =         (a1*aen*1.3+adr*2.5)*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE BUBBLE. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     11
aen       expon     1, p3, .001
aat       linseg    0, .002, 1, 1, 1
kf        linseg    p5, p3, p5*1.45
aout      poscil    aen*aat*p4, kf
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; THE HOLE CLOSES. P4 LEVEL, P5 SIZE
          instr     12
kf        expseg    170/p5^.5, .05, 75/p5^.5, p3, 130/p5^.5
aen       linseg    0, .015, 1, p3*.3, .4, p3*.7-.015, 0
a1        poscil    aen, kf
a2        poscil    aen*aen*.4, kf*2.1
aout      =         tanh((a1+a2)*1.6)*p4
gaL       =         gaL+aout*.9
gaR       =         gaR+aout
gaU       =         gaU+aout*.3
          endin

; THE HEAD IS UNDER WATER FOR A WHILE
          instr     13
khd       linseg    0, .05, 1, p3-.35, 1, .3, 0
gkhead    =         khd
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
isz       =         isz*i(gksize)
          if        i(gkact) == 0 then
          event_i   "i", 10, 0, .7*isz^.4, iamp, isz, .5
inb       =         int(i(gkbub)*40)
ik        =         0
          while     ik < inb do       ; DROPS AND BUBBLES
i1        random    0, 1
ifb       random    300, 2200
ilv       random    .05, .3
ipl       random    .15, .85
          event_i   "i", 11, 0+.05+i1*i1*1.3, 22/ifb+.02, iamp*ilv, ifb/isz^.3, ipl
ik        =         ik+1
          od
          elseif    i(gkact) == 1 then
          event_i   "i", 10, 0, .6*isz^.4, iamp*(1.1-i(gkclean)), isz, .5
          event_i   "i", 12, .07, .55*isz^.3, iamp*(1.2-i(gkclean)*.8), isz
          event_i   "i", 13, .1, 2.2, 1
inb       =         int(i(gkbub)*40)
ik        =         0
          while     ik < inb do       ; DROPS AND BUBBLES
i1        random    0, 1
ifb       random    300, 2200
ilv       random    .05, .3
ipl       random    .15, .85
          event_i   "i", 11, .2+.05+i1*i1*1.3, 22/ifb+.02, iamp*ilv, ifb/isz^.3, ipl
ik        =         ik+1
          od
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kact      Control   "act", 3
gkact     =         int(kact*2+.5)
ksize     Control   "size", 4
gksize    =         0.2*20^ksize
kclean    Control   "clean", 5
gkclean   =         kclean
kunder    Control   "under", 6
gkunder   =         kunder
kbub      Control   "bub", 10
gkbub     =         kbub
kdist     Control   "dist", 11
gkdist    =         kdist
kroom     Control   "room", 12
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
kun       portk     gkhead*gkunder, .07 ; YOUR HEAD IS UNDER WATER
aL        butterlp  aL, 18000*(.025^kun)
aR        butterlp  aR, 18000*(.025^kun)
aL, aR    Place     aL, aR
          outs      tanh(aL*(1+kun)), tanh(aR*(1+kun))
gaL       =         0
gaR       =         0
gaU       =         0
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE OUTPUT ARE ALWAYS ON
i 90 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
