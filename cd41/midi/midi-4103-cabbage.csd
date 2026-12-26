<Cabbage>
form caption("A talking saxophone - Csound Book 4103") size(720, 456), colour(20, 22, 42), pluginId("Drjc")
label bounds(14, 12, 460, 22) text("4103  A talking saxophone") align("left") fontColour(255, 210, 31)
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
; midi-4103.csd: A talking saxophone, MIDI instrument
; After Ileana Perez. From The Csound Book, CD-ROM chapter 41. Classic style.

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
gitalk    ftgen     1, 0, 0, 1, "talk.flac", 0, 0, 1
gisax     ftgen     3, 0, 0, 1, "altosax.aif", 0, 0, 1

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
aph       phasor    sr/ftlen(1)
avx       tablei    aph, 1, 1
asx       phasor    kcps/261.626*sr/30000
asx1      tablei    asx*30000+8000, 3
asx2      =         frac(asx+.5)
asx2      tablei    asx2*30000+8000, 3
awn       =         sin(3.1416*asx)
acr       =         asx1*awn+asx2*abs(cos(3.1416*asx))
acr       =         tanh(acr*4)
av1       butterbp  avx, 250, 75
kv1       rms       av1, 25
ac1       butterbp  acr, 250, 75
av2       butterbp  avx, 420, 126
kv2       rms       av2, 25
ac2       butterbp  acr, 420, 126
av3       butterbp  avx, 700, 210
kv3       rms       av3, 25
ac3       butterbp  acr, 700, 210
av4       butterbp  avx, 1100, 330
kv4       rms       av4, 25
ac4       butterbp  acr, 1100, 330
av5       butterbp  avx, 1700, 510
kv5       rms       av5, 25
ac5       butterbp  acr, 1700, 510
av6       butterbp  avx, 2600, 780
kv6       rms       av6, 25
ac6       butterbp  acr, 2600, 780
av7       butterbp  avx, 3900, 1170
kv7       rms       av7, 25
ac7       butterbp  acr, 3900, 1170
av8       butterbp  avx, 6000, 1800
kv8       rms       av8, 25
ac8       butterbp  acr, 6000, 1800
aout      =         (ac1*kv1+ac2*kv2+ac3*kv3+ac4*kv4+ac5*kv5+ac6*kv6+ac7*kv7+ac8*kv8)*iamp*30
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   0.05
kbend     pchbend                     ; -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iatt      chnget    "attack"          ; A FADER IN THE MIDDLE: AS DESIGNED
irls      chnget    "release"
kenv      madsr     limit(.02*300^(2*iatt-1), 0, 6), .1, 1, limit(.2*30^(2*irls-1), 0, 12) ; ATTACK, DECAY, SUSTAIN, RELEASE
; THE DESIGN, TWICE: A LITTLE FLAT ON THE LEFT, A LITTLE SHARP ON THE RIGHT
aL        Voice     iamp, kcps*1, icps*1, 0
aR        Voice     iamp, kcps*1, icps*1, 1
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
