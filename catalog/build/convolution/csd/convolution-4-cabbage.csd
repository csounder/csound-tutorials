<Cabbage>
form caption("Build a convolution reverb 4") size(742, 410), colour(20, 22, 42), pluginId("Mlej")
label bounds(14, 12, 460, 20) text("Shape the room") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Impulse response Room", "Impulse response Before it starts", "Tone Thin", "Tone Dark", "Tone Width", "Tone Gate")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 0.333, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 0.6, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("ir") range(0, 1, 0, 1, 0.001) text("Room") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_ir") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("pre") range(0, 1, 0, 1, 0.001) text("Before it starts") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_pre") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("low") range(0, 1, 0.2, 1, 0.001) text("Thin") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_low") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("high") range(0, 1, 0.2, 1, 0.001) text("Dark") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_high") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("width") range(0, 1, 1, 1, 0.001) text("Width") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_width") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("gate") range(0, 1, 0, 1, 0.001) text("Gate") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_gate") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; convolution-4.csd: Shape the room
; Step 4 of 4: Build a convolution reverb. Classic style.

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
isrc      chnget    "src"
gksrc     init      int(isrc*3+.5)
imix      chnget    "mix"
gkmix     init      imix
iir       chnget    "ir"
gkir      init      int(iir*4+.5)
ipre      chnget    "pre"
gkpre     init      ipre*200
ilow      chnget    "low"
gklow     init      ilow
ihigh     chnget    "high"
gkhigh    init      ihigh
iwidth    chnget    "width"
gkwidth   init      iwidth
igate     chnget    "gate"
gkgate    init      igate

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giclk     ftgen     6, 0, 32768, 2, 0 ; EMPTY, AND THREE CLICKS
          tableiw   1, 0, 6
          tableiw   .7, 11025, 6
          tableiw   .5, 24000, 6
; TWO ROOMS MADE OF NOISE THAT DIES AWAY, AND A BACKWARD ONE
giroL     ftgen     10, 0, 65536, -7, 0, 65536, 0
giroR     ftgen     11, 0, 65536, -7, 0, 65536, 0
giplL     ftgen     12, 0, 65536, -7, 0, 65536, 0
giplR     ftgen     13, 0, 65536, -7, 0, 65536, 0
gibaL     ftgen     18, 0, 65536, -7, 0, 65536, 0
gibaR     ftgen     19, 0, 65536, -7, 0, 65536, 0
indx      =         0
isoft     =         0
isof2     =         0
          while     indx < 65536 do
in1       random    -1, 1
in2       random    -1, 1
ig        =         .3-.27*exp(-indx/9000) ; THE WALLS EAT THE HIGHS FIRST
isoft     =         isoft+(in1-isoft)*(.33-ig)*2
isof2     =         isof2+(in2-isof2)*(.33-ig)*2
idie      =         exp(-indx/11000)*.045
          tableiw   isoft*idie, indx, 10
          tableiw   isof2*idie, indx, 11
          tableiw   in1*exp(-indx/6000)*.022, indx, 12
          tableiw   in2*exp(-indx/6000)*.022, indx, 13
          tableiw   isoft*idie, 65535-indx, 18
          tableiw   isof2*idie, 65535-indx, 19
indx      +=        1
          od
gisan     ftgen     14, 0, 65536, 1, "santur1.aiff", 0, 0, 0
giflu     ftgen     15, 0, 65536, 1, "stoneflute.aif", 0, 0, 0
indx      =         0
          while     indx < 65536 do   ; MAKE THE RECORDINGS SOFTER AND LET THEM END
ival      tab_i     indx, 14
          tableiw   ival*.03*(1-indx/65536), indx, 14
ival      tab_i     indx, 15
          tableiw   ival*.012*(1-indx/65536), indx, 15
indx      +=        1
          od
gileft    ftgen     20, 0, 8, -2, 10, 12, 14, 15, 18 ; THE ROOMS ON THE LEFT
girigh    ftgen     21, 0, 8, -2, 11, 13, 14, 15, 19 ; AND ON THE RIGHT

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

; FOUR SOUNDS TO WORK WITH. MIDDLE C PLAYS A RECORDING AT ITS OWN SPEED
          opcode    Source, a, k
kcps      xin
isrc      =         i(gksrc)
          if        isrc == 0 then    ; A SYNTHESIZER
a1        vco2      .5, kcps
a2        vco2      .5, kcps*1.004
kcf       expsegr   5000, .5, 900, .3, 300
aout      moogladder a1+a2, kcf, .3
          else                        ; A RECORDING IN A LOOP
ifn       table     isrc, 1
aph       phasor    kcps/261.626*ftsr(ifn)/ftlen(ifn)
aout      table3    aph, ifn, 1
          endif
ilev      table     isrc, 5
aout      =         aout*ilev
          xout      aout
          endop

; THE CHOSEN ROOM, LEFT AND RIGHT
          opcode    Rooms, aa, a
ain       xin
          if        changed2(gkir) == 1 then
          reinit    Again
          endif
Again:
ileft     table     i(gkir), 20
irig      table     i(gkir), 21
aoL       ftconv    ain, ileft, 1024, 0, 65536
aoR       ftconv    ain, irig, 1024, 0, 65536
          rireturn
          xout      aoL, aoR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .8
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
asrc      Source    kcps
kenv      madsr     .003, .1, 1, .08
gaL       =         gaL+asrc*kenv*iamp
gaR       =         gaR+asrc*kenv*iamp
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksrc      Control   "src", 3
gksrc     =         int(ksrc*3+.5)
kmix      Control   "mix", 4
gkmix     =         kmix
kir       Control   "ir", 5
gkir      =         int(kir*4+.5)
kpre      Control   "pre", 6
gkpre     =         kpre*200
klow      Control   "low", 7
gklow     =         klow
khigh     Control   "high", 8
gkhigh    =         khigh
kwidth    Control   "width", 9
gkwidth   =         kwidth
kgate     Control   "gate", 10
gkgate    =         kgate
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
ains      vdelay3   ain, gkpre, 300
ains      atone     ains, 20+gklow*500
ains      tone      ains, 16000*(.08^gkhigh)
awL, awR  Rooms     ains
amid      =         (awL+awR)*.5
aside     =         (awL-awR)*.5*gkwidth
kloud     rms       ain, 20
kgate     portk     (kloud > .03 ? 1 : 1-gkgate), .02
awL       =         (amid+aside)*kgate
awR       =         (amid-aside)*kgate
aL        =         aL*(1-gkmix)+awL*gkmix
aR        =         aR*(1-gkmix)+awR*gkmix
          outs      tanh(aL), tanh(aR) ; TANH KEEPS THE PEAKS FROM CLIPPING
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
