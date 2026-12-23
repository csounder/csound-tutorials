<CsoundSynthesizer>
<CsOptions>
-odac -Ma -m0
</CsOptions>
<CsInstruments>
; submarine-1.csd: Sonar
; Step 1 of 4: Build sonar, torpedoes, depth charges and scuba. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE FIRST VALUES OF THE CONTROLS, AND THEIR CC NUMBERS
          chnset    0.7, "volume"
          chnset    1, "cc_volume"
          chnset    0.465, "ping"
          chnset    22, "cc_ping"
          chnset    0.6, "echo"
          chnset    23, "cc_echo"
          chnset    0.5, "depth"
          chnset    25, "cc_depth"
          chnset    1, "learn"        ; 1 = NOT LEARNING

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
ivolume   chnget    "volume"
gkvolume  init      ivolume
iping     chnget    "ping"
gkping    init      500*6^iping
iecho     chnget    "echo"
gkecho    init      iecho
idepth    chnget    "depth"
gkdepth   init      idepth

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

; A PING. P4 LEVEL, P5 FREQUENCY, P6 PLACE
          instr     10
aen       linseg    0, .004, 1, .09, .8, p3-.094, 0
aen       =         aen*aen
kf        linseg    p5*1.004, p3, p5*.996
a1        poscil    aen, kf
a2        poscil    aen*.25, kf*1.007
aout      =         (a1+a2)*p4*.6
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          event_i   "i", 10, 0, 1.6, iamp, i(gkping)*icps/261.626, .5
          event_i   "i", 10, .9+i(gkdepth)*1.5, 1.4, iamp*i(gkecho)*.35, i(gkping)*icps/261.626*.985, .75
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kping     Control   "ping", 4
gkping    =         500*6^kping
kecho     Control   "echo", 5
gkecho    =         kecho
kdepth    Control   "depth", 7
gkdepth   =         kdepth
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
