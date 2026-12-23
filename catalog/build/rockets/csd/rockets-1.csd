<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; rockets-1.csd: Ignition
; Step 1 of 3: Build a rocket launch. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.465, "size"
          chnset    22, "cc_size"
          chnset    0.8, "thrust"
          chnset    23, "cc_thrust"
          chnset    0.6, "crackle"
          chnset    24, "cc_crackle"
          chnset    0.771, "build"
          chnset    25, "cc_build"
          chnset    0.683, "burn"
          chnset    26, "cc_burn"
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
gksize    init      0.3*13.3333^isize
ithrust   chnget    "thrust"
gkthrust  init      ithrust
icrackle  chnget    "crackle"
gkcrackle init      icrackle
ibuild    chnget    "build"
gkbuild   init      0.05*120^ibuild
iburn     chnget    "burn"
gkburn    init      1*25^iburn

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

; FIRE. P4 LEVEL, P5 SIZE, P6 IGNITION, P7 CLIMB
          instr     10
kup       transeg   0, p6, 2, 1, p7, 0, 1
kaw       linseg    0, p6, 0, p7, 1   ; HOW FAR AWAY IT IS
anoi      rand      1, 2
ano2      pinker
kcf       =         (120+2200*kup*kup)/(1+kaw*7)/p5^.4
alow      butterlp  anoi, kcf
arum      tone      ano2, 60/p5^.5
ksh       randomi   .5, 1.3, 11/p5^.3, 3
abod      =         (alow*2.6+arum*7*ksh)*kup*gkthrust
acr       dust2     1, (260*kup+1)/(1+kaw*3) ; THE WAVE BREAKS
acr       butterlp  acr, 5200/(1+kaw*5)
abod      =         abod+acr*gkcrackle*kup*2.2
abod      =         tanh(abod*1.7)*(1-kaw)^1.4
aend      linseg    1, p3-.3, 1, .3, 0
aout      =         abod*aend*p4
gaL       =         gaL+aout
ars       delay     aout, .007
gaR       =         gaR+ars
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, i(gkbuild)+i(gkburn), iamp, i(gksize)*261.626/icps, i(gkbuild), i(gkburn)
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 4
gksize    =         0.3*13.3333^ksize
kthrust   Control   "thrust", 5
gkthrust  =         kthrust
kcrackle  Control   "crackle", 6
gkcrackle =         kcrackle
kbuild    Control   "build", 7
gkbuild   =         0.05*120^kbuild
kburn     Control   "burn", 8
gkburn    =         1*25^kburn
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
