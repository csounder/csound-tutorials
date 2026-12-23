<Cabbage>
form caption("Build a helicopter and a jet engine 1") size(742, 292), colour(20, 22, 42), pluginId("Ustt")
label bounds(14, 12, 460, 20) text("Blades") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Aircraft Machine", "Aircraft Power", "Rotor Blades", "Rotor Slap", "Turbine Whine", "Turbine Roar", "Aircraft Starts up", "Sky Flies past", "Sky Time to pass", "Sky How close", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("power") range(0, 1, 0.6, 1, 0.001) text("Power") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_power") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("blades") range(0, 1, 0.333, 1, 0.001) text("Blades") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_blades") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("slap") range(0, 1, 0.6, 1, 0.001) text("Slap") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_slap") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("whine") range(0, 1, 0.4, 1, 0.001) text("Whine") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_whine") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("roar") range(0, 1, 0.6, 1, 0.001) text("Roar") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_roar") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("start") range(0, 1, 0.481, 1, 0.001) text("Starts up") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_start") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; aircraft-1.csd: Blades
; Step 1 of 3: Build a helicopter and a jet engine. Classic style.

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
ipower    chnget    "power"
gkpower   init      ipower
iblades   chnget    "blades"
gkblades  init      int(iblades*3+.5)
islap     chnget    "slap"
gkslap    init      islap
iwhine    chnget    "whine"
gkwhine   init      iwhine
iroar     chnget    "roar"
gkroar    init      iroar
istart    chnget    "start"
gkstart   init      0.1*120^istart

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

; ROTOR, TAIL AND TURBINE
          opcode    Heli, a, kk
krel, kpow xin
kbl       =         gkblades+2
krot      =         (2.4+3.4*kpow)*krel ; TURNS IN A SECOND
kbp       =         krot*kbl
aph       phasor    kbp
anoi      rand      1, 2
awsh      =         (1-aph)^4         ; EACH BLADE PUSHES THE AIR DOWN
aair      butterlp  anoi, 350+1200*kpow
apls      mpulse    1, 1/kbp
asl       reson     apls, 95, 45, 1
as2       butterbp  apls*20, 420, 500
amn       =         aair*awsh*1.4+(asl*26+as2*1.2)*gkslap
atl       vco2      .12, krot*5.1*2, 2, .3 ; THE SMALL ROTOR AT THE TAIL
ktu       =         (1900+1400*kpow)*krel
atu       poscil    .05, ktu
at2       poscil    .03, ktu*1.51
aro       butterbp  anoi, 900, 900
aout      =         amn+atl*.6+(atu+at2)*gkwhine*1.6+aro*gkroar*.16
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .7
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
kup       linseg    .05, i(gkstart), 1, 1, 1
ahel      Heli      kcps/261.626, gkpower*kup
kenv      madsr     .1, .1, 1, .4
gaL       =         gaL+ahel*kenv*.8*iamp
gaR       =         gaR+ahel*kenv*.8*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kpower    Control   "power", 4
gkpower   =         kpower
kblades   Control   "blades", 5
gkblades  =         int(kblades*3+.5)
kslap     Control   "slap", 6
gkslap    =         kslap
kwhine    Control   "whine", 7
gkwhine   =         kwhine
kroar     Control   "roar", 8
gkroar    =         kroar
kstart    Control   "start", 9
gkstart   =         0.1*120^kstart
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
