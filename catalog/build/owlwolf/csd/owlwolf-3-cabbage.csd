<Cabbage>
form caption("Build an owl and a wolf 3") size(742, 292), colour(20, 22, 42), pluginId("G9xf")
label bounds(14, 12, 460, 20) text("The howl") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Night Who", "Voice Breath", "Voice Dark", "Howl Top note", "Howl Hold", "Howl Waver", "Howl Wolves", "Place Night", "Place Distance", "Place Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("who") range(0, 1, 0, 1, 0.001) text("Who") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_who") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("breath") range(0, 1, 0.25, 1, 0.001) text("Breath") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_breath") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("dark") range(0, 1, 0.5, 1, 0.001) text("Dark") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_dark") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("top") range(0, 1, 0.455, 1, 0.001) text("Top note") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_top") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("lng") range(0, 1, 0.596, 1, 0.001) text("Hold") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_lng") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("wav") range(0, 1, 0.4, 1, 0.001) text("Waver") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_wav") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; owlwolf-3.csd: The howl
; Step 3 of 4: Build an owl and a wolf. Classic style.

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
iwho      chnget    "who"
gkwho     init      int(iwho*2+.5)
ibreath   chnget    "breath"
gkbreath  init      ibreath
idark     chnget    "dark"
gkdark    init      idark
itop      chnget    "top"
gktop     init      3+itop*11
ilng      chnget    "lng"
gklng     init      0.5*12^ilng
iwav      chnget    "wav"
gkwav     init      iwav

; THE FUNCTION TABLES
gicos     ftgen     1, 0, 16384, 11, 1  ; COSINE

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

; ONE HOOT. P4 LEVEL, P5 PITCH, P6 PLACE
          instr     10
kmove     linseg    .94, .06, 1.02, p3-.06, .95
aenv      linseg    0, .05, 1, p3-.15, .8, .1, 0
a1        poscil    1, p5*kmove
a2        poscil    .12*(1.2-gkdark), p5*kmove*2
a3        poscil    .1*(1.2-gkdark), p5*kmove*3
anoi      pinker
abr       reson     anoi, p5*kmove, 60, 1
aout      =         (a1+a2+a3)*.6+abr*gkbreath*1.4
aout      =         aout*aenv*p4
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

; ONE HOWL. P4 LEVEL, P5 PITCH, P6 PLACE, P7 WAVER
          instr     11
itop      =         p5*semitone(i(gktop))
kf        transeg   p5*.7, .5, -3, itop, p3*.5, 0, itop*.97, p3*.5-.5, 2, p5*.75
kwav      jspline   .012+.03*gkwav, .7, 4
kvib      poscil    .008*gkwav, 5.2
kbreak    linseg    1, .22+p7, 1, .01, 1.06, .06, 1, 1, 1 ; THE VOICE BREAKS
kfrq      =         kf*(1+kwav+kvib)*kbreak
asrc      gbuzz     1, kfrq, 18, 1, .45*(1.3-gkdark*.7), 1
kopen     linseg    0, p3*.3, 1, p3*.4, 1, p3*.3, 0 ; THE MOUTH: FROM U TO A AND BACK
a1        reson     asrc, 380+280*kopen, 130, 1
a2        reson     asrc, 800+350*kopen, 160, 1
a3        reson     asrc, 2500, 250, 1
anoi      pinker
abr       reson     anoi, 900+500*kopen, 500, 1
aenv      linseg    0, .25, .8, p3*.5, 1, p3*.5-.25, 0
aout      =         (asrc*.25+a1*1.6+a2+a3*.3+abr*gkbreath*.5)*aenv*p4*.8
gaL       =         gaL+aout*sqrt(1-p6)
gaR       =         gaR+aout*sqrt(p6)
          endin

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .5
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
          if        i(gkwho) == 0 then
iow       =         350*icps/261.626
          event_i   "i", 10, 0, .18, iamp*.7, iow, .5
          event_i   "i", 10, .25, .16, iamp*.7, iow, .5
          event_i   "i", 10, .7, .5, iamp, iow, .5
          event_i   "i", 10, 1.55, .38, iamp*.85, iow*.99, .5
          event_i   "i", 10, 2.2, .38, iamp*.8, iow*.99, .5
          elseif    i(gkwho) == 1 then
          event_i   "i", 11, 0, i(gklng)+1.5, iamp, icps, .5, 0
          else
          event_i   "i", 11, 0, i(gklng)+1.5, iamp, icps, .5, 0
          endif
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
kwho      Control   "who", 3
gkwho     =         int(kwho*2+.5)
kbreath   Control   "breath", 4
gkbreath  =         kbreath
kdark     Control   "dark", 5
gkdark    =         kdark
ktop      Control   "top", 6
gktop     =         3+ktop*11
klng      Control   "lng", 7
gklng     =         0.5*12^klng
kwav      Control   "wav", 8
gkwav     =         kwav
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
