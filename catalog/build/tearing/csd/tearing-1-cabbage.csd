<Cabbage>
form caption("Build tearing paper, cardboard and cloth 1") size(742, 292), colour(20, 22, 42), pluginId("Hog4")
label bounds(14, 12, 460, 20) text("Fibers") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Material Material", "Hand Time", "Hand Jerks", "Material Size", "Material Rises", "Material Rough", "Hand Hand", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("mat") range(0, 1, 0, 1, 0.001) text("Material") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_mat") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("time") range(0, 1, 0.602, 1, 0.001) text("Time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_time") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("rise") range(0, 1, 0.567, 1, 0.001) text("Rises") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_rise") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("rough") range(0, 1, 0.5, 1, 0.001) text("Rough") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_rough") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; tearing-1.csd: Fibers
; Step 1 of 3: Build tearing paper, cardboard and cloth. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1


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
itime     chnget    "time"
gktime    init      0.05*80^itime
irise     chnget    "rise"
gkrise    init      -1+irise*3
irough    chnget    "rough"
gkrough   init      irough

; THE FUNCTION TABLES
; EACH MATERIAL: FIBERS IN A SECOND, PITCH, WIDTH, BODY IN HZ, LEVEL OF THE BODY
gitear    ftgen     20, 0, 64, -2, 2600, 3300, 4200, 900, .25, 0, 0, 0, 700, 1300, 1800, 210, 1, 0, 0, 0, 1300, 1700, 2000, 420, .35, 0, 0, 0, 3600, 4600, 4500, 1900, .5, 0, 0, 0, 420, 3000, 4800, 600, .5, 0, 0, 0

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

; FIBERS BREAK
          opcode    Tear, a, kkk
kv, krise, ksz xin
kden      table     gkmat*8, 20
kfr       table     gkmat*8+1, 20
kwd       table     gkmat*8+2, 20
kbf       table     gkmat*8+3, 20
kbl       table     gkmat*8+4, 20
kup       =         powoftwo(krise)
adu       dust2     1, kden*kv+1
anoi      rand      1, 2
aev       follow2   abs(adu), .0001, .0008+.002*gkrough
abt       =         adu*1.5+anoi*aev*.9
a1        butterbp  abt, limit(kfr*kup/ksz^.4, 80, 15000), kwd
a2        reson     abt, limit(kbf*kup/ksz^.6, 40, 9000), kbf*.5, 1
aout      =         (a1*1.8+a2*kbl*2.4)*(.3+kv*.7)
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kx        linseg    0, i(gktime), 1, 1, 1
kv        =         (kx < 1 ? sin(kx*3.14159)^.4 : 0)
atr       Tear      kv, kx*gkrise, 261.626/kcps
aen       linseg    0, .004, 1, i(gktime)-.02, 1, .016, 0, 1, 0
gaL       =         gaL+atr*aen*iamp
gaR       =         gaR+atr*aen*iamp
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
ktime     Control   "time", 4
gktime    =         0.05*80^ktime
krise     Control   "rise", 7
gkrise    =         -1+krise*3
krough    Control   "rough", 8
gkrough   =         krough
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
