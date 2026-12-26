<Cabbage>
form caption("The voice of Incantation - Csound Book 1101") size(720, 456), colour(20, 22, 42), pluginId("Cxan")
label bounds(14, 12, 460, 22) text("1101  The voice of Incantation") align("left") fontColour(255, 210, 31)
label bounds(476, 16, 90, 16) text("MIDI learn") fontColour(169, 175, 208)
combobox bounds(568, 12, 138, 24) channel("learn") value(1) text("off", "Volume", "Pan", "Filter cutoff", "Filter feedback", "Delay send", "Delay time", "Delay feedback", "Chorus send", "Reverb send", "Reverb time", "Attack", "Release")
rslider bounds(14, 46, 74, 94) channel("attack") range(0, 1, 0.5, 1, 0.001) text("Attack") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(87, 78, 38, 30) channel("cc_attack") range(0, 127, 21, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(131, 46, 74, 94) channel("release") range(0, 1, 0.5, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(204, 78, 38, 30) channel("cc_release") range(0, 127, 22, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(248, 46, 74, 94) channel("cutoff") range(0, 1, 0.85, 1, 0.001) text("Cutoff") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(321, 78, 38, 30) channel("cc_cutoff") range(0, 127, 23, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(365, 46, 74, 94) channel("feedback") range(0, 1, 0.1, 1, 0.001) text("Filter fb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(438, 78, 38, 30) channel("cc_feedback") range(0, 127, 24, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(482, 46, 74, 94) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(555, 78, 38, 30) channel("cc_volume") range(0, 127, 1, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(599, 46, 74, 94) channel("pan") range(0, 1, 0.5, 1, 0.001) text("Pan") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(672, 78, 38, 30) channel("cc_pan") range(0, 127, 10, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(14, 166, 74, 94) channel("chorussend") range(0, 1, 0.3, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(87, 198, 38, 30) channel("cc_chorussend") range(0, 127, 27, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(131, 166, 74, 94) channel("reverbsend") range(0, 1, 0.25, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(204, 198, 38, 30) channel("cc_reverbsend") range(0, 127, 28, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(248, 166, 74, 94) channel("reverbtime") range(0, 1, 0.6, 1, 0.001) text("Rvb time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(321, 198, 38, 30) channel("cc_reverbtime") range(0, 127, 16, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(365, 166, 74, 94) channel("delaysend") range(0, 1, 0.15, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(438, 198, 38, 30) channel("cc_delaysend") range(0, 127, 25, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(482, 166, 74, 94) channel("delaytime") range(0, 1, 0.4, 1, 0.001) text("Dly time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(555, 198, 38, 30) channel("cc_delaytime") range(0, 127, 26, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
rslider bounds(599, 166, 74, 94) channel("delayfb") range(0, 1, 0.35, 1, 0.001) text("Dly fb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(672, 198, 38, 30) channel("cc_delayfb") range(0, 127, 12, 1, 1) text("CC") fontColour(255, 210, 31), textColour(169, 175, 208)
label bounds(14, 290, 62, 18) text("Presets") align("left") fontColour(169, 175, 208)
combobox bounds(78, 286, 300, 26) channel("presets") channelType("string") populate("*.snaps") automatable(0)
filebutton bounds(386, 286, 150, 26) channel("savePreset") text("Save as", "Save as") populate("*.snaps", "test") mode("named preset")
filebutton bounds(544, 286, 162, 26) channel("deletePreset") text("Delete", "Delete") populate("*.snaps", "test") mode("remove preset")
keyboard bounds(14, 332, 692, 108)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; midi-1101.csd: The voice of Incantation, MIDI instrument
; After Jean Piché and Alexandre Burton. From The Csound Book, CD-ROM chapter 11. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaL       init      0                 ; EVERY NOTE ADDS ITS SOUND TO THESE TWO
gaR       init      0
gaChoL    init      0                 ; THE SENDS TO THE EFFECTS
gaChoR    init      0
gaDelL    init      0
gaDelR    init      0
gaRevL    init      0
gaRevR    init      0
gkcc      init      0                 ; THE LAST CONTROLLER THAT CAME IN
gkccval   init      0
gknewcc   init      0
          massign   0, 1              ; ALL MIDI CHANNELS PLAY INSTR 1
gaOutL    init      0
gaOutR    init      0

; THE FUNCTION TABLES
gisine    ftgen     1, 0, 8192, 10, 1
girise    ftgen     2, 0, 8192, 19, .25, 1, 0, 0
gigroups  ftgen     3, 0, 8192, 10, 2, 0, 0, 0, 0, 0, 0, 0, 0, .1, .1, 0, 0, .1
givow1    ftgen     11, 0, 8, -2, 877, 1235, 2750, 0
givow2    ftgen     12, 0, 8, -2, 583, 906, 2735, 0
givow3    ftgen     13, 0, 8, -2, 437, 2499, 3082, 0
givow4    ftgen     14, 0, 8, -2, 308, 2782, 3316, 0
givow5    ftgen     15, 0, 8, -2, 378, 962, 2660, 0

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

; THE DESIGN
          opcode    Voice, a, ikii
iamp, kcps, icps, iside xin
ivow      random    0, 4.99
ivow2     random    0, 4.99
iv1       =         11+int(ivow)
iv2       =         11+int(ivow2)
kmix      linseg    0, .6, 0, 1.2, 1, 1, 1
if1a      table     0, iv1
if1b      table     0, iv2
if2a      table     1, iv1
if2b      table     1, iv2
if3a      table     2, iv1
if3b      table     2, iv2
kvc       expseg    .001, 1.2, .02, 2, .004, 1, .004
kvib      oscili    kvc, 5.3, 1
kbend     expseg    .92, .15, 1, 1, 1
kf        =         kcps*kbend*(1+kvib)
koct      linseg    .4, .3, 0, 3, 0, 1.5, .5, 1, .5
a1        fof       1, kf, if1a+(if1b-if1a)*kmix, koct, 80, .003, .02, .007, 100, 1, 2, 3600
a2        fof       .4, kf, if2a+(if2b-if2a)*kmix, koct, 90, .003, .02, .007, 100, 1, 2, 3600
a3        fof       .2, kf, if3a+(if3b-if3a)*kmix, koct, 130, .003, .02, .007, 100, 1, 2, 3600
aout      =         (a1+a2+a3)*iamp
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   0.15
kbend     pchbend                     ; -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iatt      chnget    "attack"          ; A FADER IN THE MIDDLE: AS DESIGNED
irls      chnget    "release"
kenv      madsr     limit(.12*300^(2*iatt-1), 0, 6), .1, .9, limit(.5*30^(2*irls-1), 0, 12) ; ATTACK, DECAY, SUSTAIN, RELEASE
; THE DESIGN, TWICE: A LITTLE FLAT ON THE LEFT, A LITTLE SHARP ON THE RIGHT
aL        Voice     iamp, kcps*0.9992, icps*0.9992, 0
aR        Voice     iamp, kcps*1.0008, icps*1.0008, 1
gaL       =         gaL+aL*kenv
gaR       =         gaR+aR*kenv
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
gkvol     Control   "volume", 2
gkpan     Control   "pan", 3
gkcut     Control   "cutoff", 4
gkfb      Control   "feedback", 5
gkdsend   Control   "delaysend", 6
gkdtime   Control   "delaytime", 7
gkdfb     Control   "delayfb", 8
gkcsend   Control   "chorussend", 9
gkrsend   Control   "reverbsend", 10
gkrtime   Control   "reverbtime", 11
gkatt     Control   "attack", 12
gkrel     Control   "release", 13
          endin

          instr     91                ; WARMTH, MOOG FILTER, VOLUME, PAN AND SENDS
idrive    =         1.8
aL        dcblock2  gaL               ; TAKES AWAY ANY DC OFFSET
aR        dcblock2  gaR
aL        =         tanh(aL*idrive)/idrive ; A LITTLE TANH DISTORTION
aR        =         tanh(aR*idrive)/idrive
kcf       =         40*powoftwo(gkcut*8.9) ; 40 HZ TO 19000 HZ
aL        moogladder aL, kcf, gkfb*.95
aR        moogladder aR, kcf, gkfb*.95
kvol      =         gkvol*gkvol*3     ; A CURVE THAT FEELS EVEN
aL        =         aL*kvol*sqrt(2*(1-gkpan))
aR        =         aR*kvol*sqrt(2*gkpan)
gaChoL    =         gaChoL+aL*gkcsend
gaChoR    =         gaChoR+aR*gkcsend
gaDelL    =         gaDelL+aL*gkdsend
gaDelR    =         gaDelR+aR*gkdsend
gaRevL    =         gaRevL+aL*gkrsend
gaRevR    =         gaRevR+aR*gkrsend
gaOutL    =         aL
gaOutR    =         aR
gaL       =         0
gaR       =         0
          endin

          instr     92                ; GLOBAL CHORUS: FOUR MOVING DELAYS
alfo1     poscil    2.5, .31          ; MILLISECONDS
alfo2     poscil    2.5, .43, -1, .25
alfo3     poscil    2.1, .37, -1, .5
alfo4     poscil    2.1, .53, -1, .75
a1        vdelay3   gaChoL, 12+alfo1, 50
a2        vdelay3   gaChoL, 19+alfo2, 50
a3        vdelay3   gaChoR, 14+alfo3, 50
a4        vdelay3   gaChoR, 22+alfo4, 50
aL        =         (a1+a2*.7+a4*.4)*.7
aR        =         (a3+a4*.7+a2*.4)*.7
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaDelL    =         gaDelL+aL*gkdsend ; THE CHORUS GOES TO THE DELAY
gaDelR    =         gaDelR+aR*gkdsend
gaRevL    =         gaRevL+aL*gkrsend ; AND TO THE REVERB
gaRevR    =         gaRevR+aR*gkrsend
gaChoL    =         0
gaChoR    =         0
          endin

          instr     93                ; GLOBAL STEREO DELAY WITH FEEDBACK
atime     interp    .02+gkdtime*1.2   ; 20 MS TO 1.22 SECONDS
aL        init      0
aR        init      0
abufL     delayr    2
aLold     deltap3   atime
          delayw    gaDelL+aR*gkdfb*.95 ; THE SIDES CROSS ON EACH REPEAT
abufR     delayr    2
aRold     deltap3   atime
          delayw    gaDelR+aL*gkdfb*.95
aL        tone      aLold, 5000       ; EACH REPEAT IS A LITTLE DARKER
aR        tone      aRold, 5000
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaRevL    =         gaRevL+aL*gkrsend
gaRevR    =         gaRevR+aR*gkrsend
gaDelL    =         0
gaDelR    =         0
          endin

          instr     94                ; GLOBAL REVERB
aL, aR    reverbsc  gaRevL, gaRevR, .5+gkrtime*.48, 9000
gaOutL    =         gaOutL+aL
gaOutR    =         gaOutR+aR
gaRevL    =         0
gaRevR    =         0
          endin

          instr     95                ; OUTPUT
          outs      tanh(gaOutL), tanh(gaOutR) ; TANH AGAIN: CHORDS NEVER CLIP
          endin

</CsInstruments>
<CsScore>
; THE CONTROLS AND THE EFFECTS ARE ALWAYS ON
i 90 0 z
i 91 0 z
i 92 0 z
i 93 0 z
i 94 0 z
i 95 0 z
</CsScore>
</CsoundSynthesizer>
