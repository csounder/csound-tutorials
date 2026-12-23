<Cabbage>
form caption("Build an auto-tune 3") size(742, 410), colour(20, 22, 42), pluginId("Iuuv")
label bounds(14, 12, 460, 20) text("Voice and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Sound Source", "Output Effect", "Notes Scale", "Notes Key", "Correction Speed", "Correction Amount", "Correction Melody range", "Voice Transpose", "Voice Mouth", "Voice Double", "Voice Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("src") range(0, 1, 1, 1, 0.001) text("Source") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_src") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("mix") range(0, 1, 1, 1, 0.001) text("Effect") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_mix") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("scale") range(0, 1, 0.5, 1, 0.001) text("Scale") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_scale") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("key") range(0, 1, 0, 1, 0.001) text("Key") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_key") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("speed") range(0, 1, 0, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_speed") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("amt") range(0, 1, 1, 1, 0.001) text("Amount") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_amt") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("range") range(0, 1, 0.333, 1, 0.001) text("Melody range") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_range") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("trans") range(0, 1, 0.5, 1, 0.001) text("Transpose") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_trans") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("mouth") range(0, 1, 1, 1, 0.001) text("Mouth") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_mouth") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("dbl") range(0, 1, 0, 1, 0.001) text("Double") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_dbl") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("room") range(0, 1, 0.15, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_room") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; autotune-3.csd: Voice and space
; Step 3 of 3: Build an auto-tune. Classic style.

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
iscale    chnget    "scale"
gkscale   init      int(iscale*4+.5)
ikey      chnget    "key"
gkkey     init      int(ikey*11+.5)
ispeed    chnget    "speed"
gkspeed   init      1*400^ispeed
iamt      chnget    "amt"
gkamt     init      iamt
irange    chnget    "range"
gkrange   init      irange*3
itrans    chnget    "trans"
gktrans   init      -12+itrans*24
imouth    chnget    "mouth"
gkmouth   init      int(imouth*1+.5)
idbl      chnget    "dbl"
gkdbl     init      idbl
iroom     chnget    "room"
gkroom    init      iroom

; THE FUNCTION TABLES
gisrc     ftgen     1, 0, 4, -2, 0, 2, 3, 4 ; THE NUMBERS OF THE RECORDINGS
gidru     ftgen     2, 0, 0, 1, "drumloop.aif", 0, 0, 0
gigui     ftgen     3, 0, 0, 1, "guitar.aif", 0, 0, 0
gispe     ftgen     4, 0, 0, 1, "speech1.aiff", 0, 0, 0
gigan     ftgen     5, 0, 4, -2, 1, 1.1, 1.3, 2.4 ; THEIR LEVELS
giscl     ftgen     20, 0, 64, -2, \
          1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, \
          1, 0, 1, 0, 1, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, \
          1, 0, 1, 1, 0, 1, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, \
          1, 0, 0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0 ; SEMITONES, MAJOR, MINOR, PENTATONIC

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

; HOW HIGH IS IT? A PITCH THAT YOU CAN TRUST
          opcode    Pitch, kk, a
ain       xin
alow      butterlp  ain, 1200
kraw, kdb ptrack    alow, 512
kloud     rms       ain, 20
kgood     init      180
          if        kraw > 60 && kraw < 1000 && kloud > .008 then
kgood     =         kraw              ; ONLY WHEN IT IS LOUD ENOUGH AND MAKES SENSE
          endif
kpit      mediank   kgood, 9, 17      ; THE MIDDLE OF THE LAST VALUES: ERRORS DISAPPEAR
          xout      kpit, kloud
          endop

; MOVES A PITCH TO THE NEAREST NOTE OF A SCALE
          opcode    Snap, k, kkk
kfrq, kgrid, kkey xin
knote     =         69+12*log2(limit(kfrq, 20, 9999)/440)
kbest     =         knote
          if        kgrid == 4 then     ; ONLY ONE NOTE, IN THE NEAREST OCTAVE
kbest     =         kkey+12*int((knote-kkey)/12+.5)
          else
kdist     =         99
ki        =         -3
          while     ki <= 3 do
ktry      =         int(knote+.5)+ki
kin       table     ((ktry-kkey+1200)%12)+(kgrid)*16, 20 ; IS THIS NOTE IN THE SCALE?
          if        kin > 0 && abs(ktry-knote) < kdist then
kdist     =         abs(ktry-knote)
kbest     =         ktry
          endif
ki        =         ki+1
          od
          endif
          xout      kbest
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
kscale    Control   "scale", 5
gkscale   =         int(kscale*4+.5)
kkey      Control   "key", 6
gkkey     =         int(kkey*11+.5)
kspeed    Control   "speed", 7
gkspeed   =         1*400^kspeed
kamt      Control   "amt", 8
gkamt     =         kamt
krange    Control   "range", 9
gkrange   =         krange*3
ktrans    Control   "trans", 10
gktrans   =         -12+ktrans*24
kmouth    Control   "mouth", 11
gkmouth   =         int(kmouth*1+.5)
kdbl      Control   "dbl", 12
gkdbl     =         kdbl
kroom     Control   "room", 13
gkroom    =         kroom
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
ain       =         (aL+aR)*.5
kpit, kloud Pitch   ain
know      =         69+12*log2(limit(kpit, 20, 9999)/440)
kwish     =         60+(know-60)*gkrange ; EXAGGERATE THE MELODY, OR MAKE IT FLAT
kgoal     Snap      cpsmidinn(kwish), gkscale, gkkey
kerr      =         kgoal-know        ; SO MUCH IS IT WRONG
kerr      portk     kerr*gkamt, gkspeed/1000
kall      =         semitone(kerr+gktrans)
fana      pvsanal   ain, 1024, 128, 1024, 1
fstay     pvscale   fana, kall, 1
fmove     pvscale   fana, kall
astay     pvsynth   fstay
amove     pvsynth   fmove
avox      =         (gkmouth == 1 ? astay : amove)
acop      vdelay3   avox, a(18+3*poscil:k(1, .4)), 60
awL       =         avox+acop*gkdbl*.7
awR       =         avox-acop*gkdbl*.7
arL, arR  reverbsc  avox, avox, .86, 8000
awL       =         awL+arL*gkroom
awR       =         awR+arR*gkroom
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
