<Cabbage>
form caption("Build the sea 3") size(742, 410), colour(20, 22, 42), pluginId("Uwaj")
label bounds(14, 12, 460, 20) text("Pebbles and deep water") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sea Time between waves", "Sea Height", "Sea Deep water", "Beach Breaking", "Beach Foam", "Beach Pebbles", "Sea Irregular", "Sea Ends", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("period") range(0, 1, 0.517, 1, 0.001) text("Time between waves") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_period") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("high") range(0, 1, 0.6, 1, 0.001) text("Height") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_high") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("deep") range(0, 1, 0.4, 1, 0.001) text("Deep water") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_deep") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("break") range(0, 1, 0.6, 1, 0.001) text("Breaking") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_break") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("foam") range(0, 1, 0.5, 1, 0.001) text("Foam") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_foam") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("stone") range(0, 1, 0.3, 1, 0.001) text("Pebbles") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_stone") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("irreg") range(0, 1, 0.4, 1, 0.001) text("Irregular") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_irreg") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("rel") range(0, 1, 0.684, 1, 0.001) text("Ends") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_rel") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; waves-3.csd: Pebbles and deep water
; Step 3 of 4: Build the sea. Classic style.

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
iperiod   chnget    "period"
gkperiod  init      3*6.66667^iperiod
ihigh     chnget    "high"
gkhigh    init      ihigh
ideep     chnget    "deep"
gkdeep    init      ideep
ibreak    chnget    "break"
gkbreak   init      ibreak
ifoam     chnget    "foam"
gkfoam    init      ifoam
istone    chnget    "stone"
gkstone   init      istone
iirreg    chnget    "irreg"
gkirreg   init      iirreg
irel      chnget    "rel"
gkrel     init      0.1*80^irel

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

; ONE BEACH. THE PHASE OF THE WAVE GOES FROM 0 TO 1
          opcode    Beach, a, i
iseed     xin
kvar      randomh   1-gkirreg*.4, 1+gkirreg*.4, 1/gkperiod
kph       phasor    kvar/gkperiod, frac(iseed+.2)
kcome     =         (kph < .35 ? (kph/.35)^2.5 : exp(-(kph-.35)*7)) ; IT GROWS SLOWLY AND FALLS QUICKLY
kbrk      =         (kph > .33 ? exp(-(kph-.33)*13) : 0)
kbrk      portk     kbrk, .04
krun      =         (kph > .36 ? sin(limit((kph-.36)/.5, 0, 1)*3.14159) : 0) ; UP AND BACK
anoi      pinker
awhi      rand      1, 2
aswell    butterlp  anoi, 180+900*kcome
aswell    =         aswell*kcome*2.4
akrach    butterbp  awhi, 700+900*kbrk, 1400 ; THE WAVE FALLS OVER
afoam     butterhp  awhi, 2500+3500*krun
afoam     =         afoam*krun*.35
kback     =         (kph > .55 ? sin(limit((kph-.55)/.42, 0, 1)*3.14159) : 0) ; IT GOES BACK
acl       dust      1, 260*kback+.01
apeb      reson     acl, 2100, 500, 1
apb2      reson     acl, 3400, 700, 1
adeep     tone      anoi, 60
adeep     =         adeep*2.5
aout      =         (aswell+akrach*kbrk*gkbreak*.9+afoam*gkfoam+(apeb+apb2)*kback*gkstone*5+adeep*gkdeep)*1.7
aout      =         aout*(.3+gkhigh)
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .6
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asea      Beach     0
aenv      linsegr   0, .6, 1, 1, 1, i(gkrel), 0
gaL       =         gaL+asea*aenv*iamp
gaR       =         gaR+asea*aenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kperiod   Control   "period", 3
gkperiod  =         3*6.66667^kperiod
khigh     Control   "high", 4
gkhigh    =         khigh
kdeep     Control   "deep", 5
gkdeep    =         kdeep
kbreak    Control   "break", 6
gkbreak   =         kbreak
kfoam     Control   "foam", 7
gkfoam    =         kfoam
kstone    Control   "stone", 8
gkstone   =         kstone
kirreg    Control   "irreg", 9
gkirreg   =         kirreg
krel      Control   "rel", 10
gkrel     =         0.1*80^krel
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
