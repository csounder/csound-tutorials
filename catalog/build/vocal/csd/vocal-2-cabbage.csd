<Cabbage>
form caption("Build a vocal synthesizer 2") size(742, 292), colour(20, 22, 42), pluginId("Ka8p")
label bounds(14, 12, 460, 20) text("One vowel") align("left") fontColour(255, 210, 31)
combobox bounds(552, 10, 176, 24) channel("learn") value(1) text("MIDI learn off", "Output Volume", "Mouth Vowel", "Mouth Second vowel", "Mouth Time to move", "Mouth Size", "Voice Cords", "Voice Breath", "Voice Vibrato", "Voice Rate", "Envelope Attack", "Envelope Release", "Choir Singers", "Space Chorus", "Space Delay", "Space Delay time", "Space Reverb")
rslider bounds(14, 46, 88, 88) channel("volume") range(0, 1, 0.7, 1, 0.001) text("Volume") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(36, 134, 44, 22) channel("cc_volume") range(0, 127, 1, 1, 1) fontColour(255, 210, 31)
rslider bounds(118, 46, 88, 88) channel("size") range(0, 1, 0.286, 1, 0.001) text("Size") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(140, 134, 44, 22) channel("cc_size") range(0, 127, 24, 1, 1) fontColour(255, 210, 31)
rslider bounds(222, 46, 88, 88) channel("bright") range(0, 1, 0.6, 1, 0.001) text("Cords") colour(255, 210, 31), trackerColour(255, 210, 31), textColour(233, 235, 250), fontColour(233, 235, 250)
nslider bounds(244, 134, 44, 22) channel("cc_bright") range(0, 127, 25, 1, 1) fontColour(255, 210, 31)
keyboard bounds(14, 184, 714, 96)
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-n -d -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
; vocal-2.csd: One vowel
; Step 2 of 5: Build a vocal synthesizer. Classic style.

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
isize     chnget    "size"
gksize    init      0.8+isize*0.7
ibright   chnget    "bright"
gkbright  init      ibright

; THE FUNCTION TABLES
; FORMANTS OF FIVE VOWELS (A E I O U): FREQUENCY, LEVEL IN DB AND WIDTH, FOR A TENOR
gif1      ftgen     11, 0, 8, -2, 650, 400, 290, 400, 350
gif2      ftgen     12, 0, 8, -2, 1080, 1700, 1870, 800, 600
gif3      ftgen     13, 0, 8, -2, 2650, 2600, 2800, 2600, 2700
gif4      ftgen     14, 0, 8, -2, 2900, 3200, 3250, 2800, 2900
gia2      ftgen     22, 0, 8, -2, -6, -14, -15, -10, -20
gia3      ftgen     23, 0, 8, -2, -7, -12, -18, -12, -17
gia4      ftgen     24, 0, 8, -2, -8, -14, -20, -12, -14
gicos     ftgen     3, 0, 16384, 11, 1  ; COSINE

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

; THE FOUR FORMANTS OF THE MOUTH
          opcode    Mouth, a, ak
ain, kvow xin
kpos      =         kvow*3.999        ; FROM A TO U
kf1       tablei    kpos, 11
kf2       tablei    kpos, 12
kf3       tablei    kpos, 13
kf4       tablei    kpos, 14
ka2       tablei    kpos, 22
ka3       tablei    kpos, 23
ka4       tablei    kpos, 24
a1        reson     ain, kf1*gksize, 80, 1
a2        reson     ain, kf2*gksize, 90, 1
a3        reson     ain, kf3*gksize, 120, 1
a4        reson     ain, kf4*gksize, 130, 1
aout      =         a1+a2*ampdb(ka2)+a3*ampdb(ka3)+a4*ampdb(ka4)
          xout      aout
          endop

          instr     1                 ; ONE NOTE OF THE KEYBOARD
icps      cpsmidi
iamp      ampmidi   .3
kbend     pchbend                     ; FROM -1 TO 1
kcps      =         icps*semitone(kbend*2) ; TWO SEMITONES UP OR DOWN
abuzz     gbuzz     1, kcps, 60, 1, .5+gkbright*.45, 3
amouth    Mouth     abuzz, 0          ; 0 IS THE VOWEL A
kenv      madsr     .05, .1, .9, .2
gaL       =         gaL+amouth*kenv*iamp*4
gaR       =         gaR+amouth*kenv*iamp*4
          endin

          instr     90                ; READS THE MIDI CONTROLLERS
kstatus, kchan, kdata1, kdata2 midiin
gknewcc   =         (kstatus == 176 ? 1 : 0)
gkcc      =         kdata1
gkccval   =         kdata2
kvolume   Control   "volume", 2
gkvolume  =         kvolume
ksize     Control   "size", 6
gksize    =         0.8+ksize*0.7
kbright   Control   "bright", 7
gkbright  =         kbright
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
