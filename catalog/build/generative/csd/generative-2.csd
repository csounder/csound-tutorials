<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; generative-2.csd: Seven loops and some chance
; Step 2 of 3: Build generative music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.667, "loops"
          chnset    21, "cc_loops"
          chnset    0.559, "slow"
          chnset    22, "cc_slow"
          chnset    0.75, "chance"
          chnset    23, "cc_chance"
          chnset    0, "mode"
          chnset    24, "cc_mode"
          chnset    0.7, "soft"
          chnset    26, "cc_soft"
          chnset    0.3, "bright"
          chnset    27, "cc_bright"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iloops    chnget    "loops"
gkloops   init      1+iloops*6
islow     chnget    "slow"
gkslow    init      0.3*20^islow
ichance   chnget    "chance"
gkchance  init      ichance
imode     chnget    "mode"
gkmode    init      int(imode*3+.5)
isoft     chnget    "soft"
gksoft    init      isoft
ibright   chnget    "bright"
gkbright  init      ibright

; THE FUNCTION TABLES
; LOOP LENGTHS IN SECONDS: THEY HAVE NO COMMON MEASURE. THEN FOUR SETS OF NOTES
giloop    ftgen     20, 0, 8, -2, 4.7, 5.9, 7.3, 8.9, 10.7, 13.1, 16.3, 20.1
ginote    ftgen     21, 0, 32, -2, 12, 7, 16, 19, 4, 24, 14, 26, 12, 7, 18, 19, 11, 23, 4, 26, 12, 7, 15, 19, 3, 21, 14, 26, 12, 7, 19, 24, 0, 31, 7, 36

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

; ONE NOTE OF THE GARDEN. P4 LEVEL, P5 KEY, P6 PLACE
          instr     10
ifr       =         cpsmidinn(p5)
iatt      =         .005+i(gksoft)^2*1.2
aenv      linseg    0, iatt, 1, p3*.3, .5, p3*.7-iatt, 0
amd       poscil    ifr*2*(.1+gkbright*2.2)*aenv, ifr*2
a1        poscil    aenv, ifr+amd
a2        poscil    aenv*.5, ifr*1.003
aout      =         (a1+a2)*.5*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE LOOP, WHICH STARTS THE NEXT ONE
          opcode    Loop, 0, iii
iroot, ilev, inum xin
iper      table     inum, 20
ktick     metro     1/(iper*gkslow), frac(inum*.382)
kon       limit     gkloops-inum, 0, 1
kdice     random    0, 1
kfirst    init      1
          if        ktick == 1 && kon > .5 && (kdice < gkchance || kfirst == 1) then
kfirst    =         0
kn        table     gkmode*8+inum, 21
kadd      =         0
kv        random    .5, 1
          event     "i", 10, 0, 3+iper*.5, ilev*kv*kon, iroot+kn+kadd, frac(inum*.382+.3)
          endif
          if        inum < 6 then
          Loop      iroot, ilev, inum+1
          endif
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .4
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iroot     =         int(12*(octcps(icps)-8)+60.5)
          Loop      iroot, iamp, 0
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kloops    Control   "loops", 3
gkloops   =         1+kloops*6
kslow     Control   "slow", 4
gkslow    =         0.3*20^kslow
kchance   Control   "chance", 5
gkchance  =         kchance
kmode     Control   "mode", 6
gkmode    =         int(kmode*3+.5)
ksoft     Control   "soft", 8
gksoft    =         ksoft
kbright   Control   "bright", 9
gkbright  =         kbright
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
