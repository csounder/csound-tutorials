<Cabbage>
form caption("Build a speech synthesizer 5") size(742, 410), colour(20, 22, 42), pluginId("Qh8n")
label bounds(14, 12, 460, 20) text("Melody and space") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Speech Word", "Speech Speed", "Speech Glide", "Mouth Phoneme", "Mouth Size", "Sources Voice", "Sources Hiss", "Melody Robot", "Melody Fall", "Envelope Release", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("word") range(0, 1, 0, 1, 0.001) text("Word") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_word") range(0, 127, 21, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("speed") range(0, 1, 0.523, 1, 0.001) text("Speed") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_speed") range(0, 127, 22, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 46, 88, 88) channel("glide") range(0, 1, 0.645, 1, 0.001) text("Glide") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 134, 44, 22) channel("cc_glide") range(0, 127, 23, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 134, 44, 22) channel("cc_size") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 46, 88, 88) channel("voice") range(0, 1, 1, 1, 0.001) text("Voice") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 134, 44, 22) channel("cc_voice") range(0, 127, 26, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 46, 88, 88) channel("hiss") range(0, 1, 1, 1, 0.001) text("Hiss") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 134, 44, 22) channel("cc_hiss") range(0, 127, 27, 1, 1) fontColour(255, 210, 31)
rslider bounds(14, 164, 88, 88) channel("mono") range(0, 1, 0, 1, 0.001) text("Robot") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 252, 44, 22) channel("cc_mono") range(0, 127, 28, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 164, 88, 88) channel("fall") range(0, 1, 0.333, 1, 0.001) text("Fall") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 252, 44, 22) channel("cc_fall") range(0, 127, 14, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 164, 88, 88) channel("rel") range(0, 1, 0.438, 1, 0.001) text("Release") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 252, 44, 22) channel("cc_rel") range(0, 127, 15, 1, 1) fontColour(255, 210, 31)
rslider bounds(326, 164, 88, 88) channel("cho") range(0, 1, 0, 1, 0.001) text("Chorus") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(348, 252, 44, 22) channel("cc_cho") range(0, 127, 16, 1, 1) fontColour(255, 210, 31)
rslider bounds(430, 164, 88, 88) channel("del") range(0, 1, 0, 1, 0.001) text("Delay") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(452, 252, 44, 22) channel("cc_del") range(0, 127, 17, 1, 1) fontColour(255, 210, 31)
rslider bounds(534, 164, 88, 88) channel("dtime") range(0, 1, 0.368, 1, 0.001) text("Delay time") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(556, 252, 44, 22) channel("cc_dtime") range(0, 127, 18, 1, 1) fontColour(255, 210, 31)
rslider bounds(638, 164, 88, 88) channel("rev") range(0, 1, 0.1, 1, 0.001) text("Reverb") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(660, 252, 44, 22) channel("cc_rev") range(0, 127, 19, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 302, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; speech-5.csd: Melody and space
; Step 5 of 5: Build a speech synthesizer. Classic style.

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
iword     chnget    "word"
gkword    init      int(iword*5+.5)
ispeed    chnget    "speed"
gkspeed   init      0.3*10^ispeed
iglide    chnget    "glide"
gkglide   init      2*60^iglide
isize     chnget    "size"
gksize    init      0.8+isize*0.7
ivoice    chnget    "voice"
gkvoice   init      ivoice
ihiss     chnget    "hiss"
gkhiss    init      ihiss
imono     chnget    "mono"
gkmono    init      imono
ifall     chnget    "fall"
gkfall    init      ifall*12
irel      chnget    "rel"
gkrel     init      0.02*100^irel
icho      chnget    "cho"
gkcho     init      icho
idel      chnget    "del"
gkdel     init      idel
idtime    chnget    "dtime"
gkdtime   init      30+idtime*870
irev      chnget    "rev"
gkrev     init      irev

; THE FUNCTION TABLES
gicos     ftgen     3, 0, 16384, 11, 1  ; COSINE
; ONE TABLE FOR EACH THING THE MOUTH DOES, WITH ONE NUMBER PER PHONEME
gif1      ftgen     10, 0, 32, -2, 500, 270, 390, 530, 660, 640, 730, 570, 440, 300, 490, 450, 360, 310, 290, 260, 250, 250, 500, 300, 300, 300, 300, 400, 300, 300, 300, 250, 300, 400 ; FORMANT 1
gif2      ftgen     11, 0, 32, -2, 1500, 2290, 1990, 1840, 1720, 1190, 1090, 840, 1020, 870, 1350, 880, 1000, 1060, 610, 2070, 1000, 1500, 1500, 1700, 1700, 1700, 1100, 1700, 1900, 900, 1700, 900, 1300, 1500 ; FORMANT 2
gif3      ftgen     12, 0, 32, -2, 2500, 3010, 2550, 2480, 2410, 2390, 2440, 2410, 2240, 2240, 1690, 2300, 2600, 1380, 2150, 3020, 2200, 2500, 2500, 2600, 2500, 2600, 2300, 2600, 2500, 2200, 2600, 2200, 2500, 2500 ; FORMANT 3
giav      ftgen     13, 0, 32, -2, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0.7, 0.7, 0.7, 0.7, 0.35, 0.35, 0, 0, 0, 0.4, 0, 0, 0, 0, 0.3, 0.4, 0, 0 ; VOICE
giah      ftgen     14, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0, 0, 0, 0, 0.1, 0.3, 0.4, 0, 0, 0, 0 ; BREATH
giaf      ftgen     15, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.5, 0.5, 0.3, 0.15, 0.7, 0.5, 0.2, 0.4, 0.1, 0.15, 0 ; HISS
giff      ftgen     16, 0, 32, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6500, 2900, 5500, 7500, 4200, 1900, 1000, 3600, 700, 6000, 0 ; PITCH OF THE HISS
gidur     ftgen     17, 0, 32, -2, 80, 150, 110, 130, 160, 110, 170, 170, 110, 150, 170, 150, 80, 80, 80, 70, 90, 80, 80, 130, 130, 100, 110, 45, 50, 45, 45, 45, 90, 55 ; LENGTH IN MS
; THE WORDS, AS NUMBERS OF PHONEMES
giword1   ftgen     30, 0, 16, -2, 18, 3, 12, 11, 9, -1 ; H EH L OW UW
giword2   ftgen     31, 0, 16, -2, 19, 1, 19, 6, 9, 17, 26, -1 ; S IY S AA UW N D
giword3   ftgen     32, 0, 16, -2, 24, 5, 16, 29, 25, 15, 9, 29, 23, 10, -1 ; K AH M GAP P Y UW GAP T ER
giword4   ftgen     33, 0, 16, -2, 16, 15, 9, 21, 2, 29, 24, -1 ; M Y UW Z IH GAP K
giword5   ftgen     34, 0, 16, -2, 26, 6, 29, 24, 29, 23, 10, 27, 1, -1 ; D AA GAP K GAP T ER B IY
giword6   ftgen     35, 0, 16, -2, 14, 5, 17, 29, 23, 9, 28, 13, 1, -1 ; W AH N GAP T UW TH R IY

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

; A MOUTH WITH THREE FORMANTS
          opcode    Mouth3, a, akkk
ain, kf1, kf2, kf3 xin
a1        reson     ain, kf1*gksize, 70, 1
a2        reson     ain, kf2*gksize, 100, 1
a3        reson     ain, kf3*gksize, 140, 1
aout      =         a1+a2*.6+a3*.35
          xout      aout
          endop

; CHORUS, STEREO DELAY AND REVERB FOR THE WHOLE INSTRUMENT
          opcode    Space, aa, aakkkk
aL, aR, kcho, kdel, kms, krev xin
alfo      poscil    2.5, .4
alfo2     poscil    2.5, .53
ac1       vdelay3   aL, 14+alfo, 50
ac2       vdelay3   aR, 17+alfo2, 50
aL        =         aL+ac2*kcho       ; THE CHORUS CROSSES THE SIDES
aR        =         aR+ac1*kcho
adL       init      0
adR       init      0
ams       interp    kms
abL       delayr    1.1
atL       deltap3   ams/1000
          delayw    aL+adR*.45
abR       delayr    1.1
atR       deltap3   ams/1000
          delayw    aR+adL*.45
adL       tone      atL, 4500
adR       tone      atR, 4500
aL        =         aL+adL*kdel
aR        =         aR+adR*kdel
arL, arR  reverbsc  aL, aR, .85, 8000
aL        =         aL+arL*krev
aR        =         aR+arR*krev
          xout      aL, aR
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
iword     =         30+i(gkword)      ; THE TABLE OF THE WORD
kn        init      0
kt        init      0
kph       table     kn, iword
kend      =         (kph < 0 ? 1 : 0) ; -1 IS THE END OF THE WORD
kph       =         (kph < 0 ? 0 : kph)
kdur      table     kph, 17
kt        =         kt+1000*ksmps/sr*gkspeed
          if        kt > kdur && kend == 0 then
kt        =         0
kn        =         kn+1              ; THE NEXT PHONEME
          endif
kf1       table     kph, 10
kf2       table     kph, 11
kf3       table     kph, 12
kav       table     kph, 13
kah       table     kph, 14
kaf       table     kph, 15
kff       table     kph, 16
kgl       =         gkglide/1000
kf1       portk     kf1, kgl, 500     ; THE TONGUE NEEDS TIME TO MOVE
kf2       portk     kf2, kgl, 1500
kf3       portk     kf3, kgl, 2500
kav       portk     kav, .008
kah       portk     kah, .006
kaf       portk     kaf, .006
kline     line      0, 1, -1  ; THE PITCH FALLS DURING THE WORD
kline     limit     kline, -1, 0
kjit      jitter    .5, 3, 8
kpit      =         kcps*semitone((kline*gkfall+kjit)*(1-gkmono))
abuzz     gbuzz     1, kpit, 50, 1, .85, 3
anoise    rand      1, 2
asrc      =         abuzz*kav*gkvoice+anoise*kah*gkhiss*.5
amouth    Mouth3    asrc, kf1, kf2, kf3
ahiss     butterbp  anoise, kff+100, 1800
aout      =         amouth*4+ahiss*kaf*gkhiss
kenv      madsr     .005, .1, 1, i(gkrel)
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
kword     Control   "word", 3
gkword    =         int(kword*5+.5)
kspeed    Control   "speed", 4
gkspeed   =         0.3*10^kspeed
kglide    Control   "glide", 5
gkglide   =         2*60^kglide
ksize     Control   "size", 7
gksize    =         0.8+ksize*0.7
kvoice    Control   "voice", 8
gkvoice   =         kvoice
khiss     Control   "hiss", 9
gkhiss    =         khiss
kmono     Control   "mono", 10
gkmono    =         kmono
kfall     Control   "fall", 11
gkfall    =         kfall*12
krel      Control   "rel", 12
gkrel     =         0.02*100^krel
kcho      Control   "cho", 13
gkcho     =         kcho
kdel      Control   "del", 14
gkdel     =         kdel
kdtime    Control   "dtime", 15
gkdtime   =         30+kdtime*870
krev      Control   "rev", 16
gkrev     =         krev
          endin

          instr     95                ; THE OUTPUT FOR ALL NOTES TOGETHER
aL        =         gaL*gkvolume*gkvolume*2
aR        =         gaR*gkvolume*gkvolume*2
aL, aR    Space     aL, aR, gkcho, gkdel, gkdtime, gkrev
          outs      tanh(aL), tanh(aR) ; TANH KEEPS A FULL CHORD FROM CLIPPING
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
