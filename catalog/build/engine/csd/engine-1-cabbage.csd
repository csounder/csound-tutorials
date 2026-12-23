<Cabbage>
form caption("Build an engine 1") size(742, 292), colour(20, 22, 42), pluginId("Vg9f")
label bounds(14, 12, 460, 20) text("Explosions in a row") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Engine Engine", "Engine Gas", "Engine Load", "Engine Uneven", "Exhaust Pipe", "Exhaust Muffler", "Exhaust Air and fan", "Road Drives past", "Road Time to pass", "Road How close")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("kind") range(0, 1, 0.5, 1, 0.001) text("Engine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_kind") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("gas") range(0, 1, 0.25, 1, 0.001) text("Gas") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_gas") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("idle") range(0, 1, 0.4, 1, 0.001) text("Uneven") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_idle") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; engine-1.csd: Explosions in a row
; Step 1 of 3: Build an engine. Classic style.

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
ikind     chnget    "kind"
gkkind    init      int(ikind*4+.5)
igas      chnget    "gas"
gkgas     init      igas
iidle     chnget    "idle"
gkidle    init      iidle

; THE FUNCTION TABLES
; CYLINDERS, IDLE TURNS PER MINUTE, HIGHEST TURNS, LENGTH OF THE PIPE IN METERS
gieng     ftgen     20, 0, 32, -2, 2, 950, 9000, .9, 4, 850, 6500, 1.7, 8, 650, 6200, 2.4, 6, 480, 2600, 3.6, 1, 1500, 11000, .45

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

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kcyl      table     gkkind*4, 20
klow      table     gkkind*4+1, 20
khigh     table     gkkind*4+2, 20
kgas      portk     gkgas, .25        ; IT HAS A FLYWHEEL
kun       jspline   gkidle*.035*(1.2-kgas), 2, 9
krpm      =         klow*((khigh/klow)^kgas)*(1+kun)*kcps/261.626
kfir      =         krpm/120*kcyl     ; EACH CYLINDER FIRES IN EVERY SECOND TURN
apls      mpulse    1, 1/kfir
aenv      follow2   apls, .0003, .006
anoi      rand      1, 2
aout      =         aenv*(1+anoi*.5)*2.5
aout      butterlp  aout, 1200
kenv      madsr     .05, .1, 1, .2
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
kkind     Control   "kind", 3
gkkind    =         int(kkind*4+.5)
kgas      Control   "gas", 4
gkgas     =         kgas
kidle     Control   "idle", 6
gkidle    =         kidle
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
