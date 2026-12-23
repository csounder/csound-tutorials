<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; swim-1.csd: A splash
; Step 1 of 3: Build swimming and a dive into the pool. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.537, "size"
          chnset    22, "cc_size"
          chnset    0.5, "bub"
          chnset    28, "cc_bub"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
isize     chnget    "size"
gksize    init      0.2*20^isize
ibub      chnget    "bub"
gkbub     init      ibub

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
isz       =         261.626/icps
isz       =         isz*i(gksize)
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
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 4
gksize    =         0.2*20^ksize
kbub      Control   "bub", 10
gkbub     =         kbub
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
